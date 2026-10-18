#!/usr/bin/env bash
# 用本機 Codex CLI 生圖，輸出網頁用 JPG。
#
# 用法：
#   scripts/gen-image.sh <輸出路徑.jpg> <landscape|square|portrait|sheet> "<畫面描述>"
#   scripts/gen-image.sh images/day-01-waterwheel.jpg landscape "A stopped water wheel ..."
#
# sheet：角色設定稿構圖（三視圖＋表情＋道具），描述只需寫角色外表與性格。
# 畫面描述用英文效果較好。scripts/style-prompt.txt 的共用畫風會自動加在前面。
# 環境變數：CODEX_IMAGE_MODEL（預設 gpt-5.6-luna）、IMAGE_MAX_PX（預設 1600）
set -euo pipefail

if [ $# -lt 3 ]; then
  sed -n '2,11p' "$0" >&2
  exit 1
fi

OUT="$1"; ASPECT="$2"; DESC="$3"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODEL="${CODEX_IMAGE_MODEL:-gpt-5.6-luna}"
MAX_PX="${IMAGE_MAX_PX:-1600}"
GEN_DIR="$HOME/.codex/generated_images"

case "$ASPECT" in
  landscape) SIZE="wide landscape (3:2)" ;;
  square)    SIZE="square (1:1)" ;;
  portrait)  SIZE="tall portrait (2:3)" ;;
  sheet)     SIZE="wide landscape (3:2)" ;;
  *) echo "aspect 必須是 landscape / square / portrait / sheet" >&2; exit 1 ;;
esac

COMPOSITION=""
if [ "$ASPECT" = sheet ]; then
  COMPOSITION="Composition: a character design / model sheet on a plain light cream background. Left: full-body turnaround of the SAME character in three views (front, three-quarter side, back), standing in a row at identical scale. Right: a neat grid of 4 small head-shot expressions (neutral, nervous or annoyed, sly, surprised) that fit the personality. Bottom right: 1-2 small close-up sketches of signature props or accessories. Consistent design across every view. Even spacing, no scenery, no text or labels."
fi

STYLE="$(cat "$ROOT/scripts/style-prompt.txt")"
mkdir -p "$(dirname "$ROOT/$OUT")"

LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

echo "→ Codex 生圖中（約 1 分鐘）：$OUT" >&2
codex exec --skip-git-repo-check -s read-only -m "$MODEL" --json \
  -c model_reasoning_effort='"low"' \
  "Use your built-in image generation tool to create exactly ONE image, ${SIZE}. Do not write files or run commands; just generate the image and reply 'done'.

${STYLE}
${COMPOSITION}

Subject: ${DESC}" </dev/null >"$LOG" 2>/dev/null || {
  echo "codex exec 失敗：$(sed -n 's/.*"turn.failed","error":{"message":"\([^"]*\)".*/\1/p' "$LOG" | tail -1)" >&2
  exit 1
}

# 圖存在 generated_images/<thread_id>/，用 thread_id 找，並行執行也不會拿錯圖
THREAD="$(sed -n 's/.*"thread_id":"\([^"]*\)".*/\1/p' "$LOG" | head -1)"
SRC="$(ls -t "$GEN_DIR/$THREAD"/*.png "$GEN_DIR/$THREAD"/*.webp "$GEN_DIR/$THREAD"/*.jpg 2>/dev/null | head -1 || true)"
if [ -z "$THREAD" ] || [ -z "$SRC" ]; then
  echo "找不到 Codex 產生的圖（thread: ${THREAD:-無}）" >&2; exit 1
fi

sips -s format jpeg -s formatOptions 82 -Z "$MAX_PX" "$SRC" --out "$ROOT/$OUT" >/dev/null
echo "$OUT"
