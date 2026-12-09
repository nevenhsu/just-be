#!/usr/bin/env bash
# 用 Higgsfield CLI 生圖（預設 gpt_image_2_6）或細節微調（edit，預設 nano_banana_3＋遮罩），輸出網頁用 JPG。
#
# 用法：
#   scripts/gen-image.sh <輸出路徑.jpg> <landscape|square|portrait|sheet|edit> "<畫面描述>" [參考圖 ...]
#   scripts/gen-image.sh images/cast-xxx.jpg sheet "A shy hedgehog puppet ..." ref/characters/girl-sheet.jpg
#   scripts/gen-image.sh works/x/p1-v2.jpg edit "Keep everything the same; only ..." works/x/p1.jpg ref/characters/girl-sheet.jpg
#
# sheet：角色設定稿構圖（三視圖＋表情＋道具），描述只需寫角色外表與性格。
# edit：改圖。第一張參考圖是要改的底圖，比例跟底圖走，不加風格文字；描述寫要改什麼、其他不變。
#   框選改圖：設 HF_BOX="x,y,w,h"（底圖像素座標，多個框用 ; 隔開），只改框內。
#   nano_banana_3 用真正的遮罩（框外完全不動）；其他模型改用紅框副本當第二張參考圖。
#   edit 預設 nano_banana_3；細節修改都要加 HF_BOX 框住要改的地方。
#   換比例：設 HF_RATIO（如 9:16、16:9），把定稿擴成影片／Story 關鍵幀用的參考圖（預設模型 nano_banana_3）。
# 參考圖：畫面裡出場角色的設定稿，需要時加風格參考圖（如 ref/style-clay.jpg）。
# 畫面描述用英文效果較好。scripts/style-prompt.txt 的共用畫風會自動加在前面。
# 環境變數：HF_STYLE_FILE（預設 scripts/style-prompt.txt，實驗時可換別的風格文字檔）、
#           HF_IMAGE_MODEL（生圖預設 gpt_image_2_6；edit 預設 nano_banana_3，可改 seedream_5_5）、HF_BOX、HF_RATIO、HF_RESOLUTION（預設 2k）、
#           HF_QUALITY（預設 medium；草稿可用 low；只對 gpt_image 有效）、IMAGE_MAX_PX（預設 1600）
set -euo pipefail

if [ $# -lt 3 ]; then
  sed -n '2,20p' "$0" >&2
  exit 1
fi

OUT="$1"; ASPECT="$2"; DESC="$3"; shift 3
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEFAULT_MODEL=gpt_image_2_6
BOX="${HF_BOX:-}"
if [ "$ASPECT" = edit ]; then
  DEFAULT_MODEL=nano_banana_3
fi
MODEL="${HF_IMAGE_MODEL:-$DEFAULT_MODEL}"
RES="${HF_RESOLUTION:-2k}"
QUALITY="${HF_QUALITY:-medium}"
MAX_PX="${IMAGE_MAX_PX:-1600}"
STYLE_FILE="${HF_STYLE_FILE:-$ROOT/scripts/style-prompt.txt}"

case "$ASPECT" in
  landscape) RATIO="3:2" ;;
  square)    RATIO="1:1" ;;
  portrait)  RATIO="2:3" ;;
  sheet)     RATIO="16:9" ;;
  edit)      RATIO="${HF_RATIO:-auto}"; [ $# -ge 1 ] || { echo "edit 要給底圖" >&2; exit 1; } ;;
  *) echo "aspect 必須是 landscape / square / portrait / sheet / edit" >&2; exit 1 ;;
esac

COMPOSITION=""
if [ "$ASPECT" = sheet ]; then
  COMPOSITION="Composition: a character design / model sheet on a plain muted warm-grey studio backdrop. Left: full-body turnaround of the SAME puppet character in three views (front, side profile, back), standing in a row at identical scale. Right: a neat grid of 4 small head studies with different expressions (deadpan neutral plus three that fit the personality). Bottom right: 1-2 small close-up studies of signature props or accessories. Consistent design across every view. Even spacing, no scenery, no text or labels."
fi

REFS=()
for r in "$@"; do
  [ -f "$ROOT/$r" ] || [ -f "$r" ] || { echo "找不到參考圖：$r" >&2; exit 1; }
  [ -f "$ROOT/$r" ] && r="$ROOT/$r"
  REFS+=(--image "$r")
done

# 框選：nano_banana_3 傳白框黑底遮罩；其他模型在副本上畫紅框，插在底圖後面當第二張參考圖
EXTRA=()
BOX_NOTE=""
if [ "$ASPECT" = edit ] && [ -n "$BOX" ]; then
  BASE="${REFS[1]}"
  read -r BW BH < <(sips -g pixelWidth -g pixelHeight "$BASE" | awk '/pixelWidth/{w=$2}/pixelHeight/{h=$2}END{print w, h}')
  WORK="$(mktemp -d -t hfbox)"
  trap 'rm -rf "$WORK"' EXIT
  DRAW=""
  IFS=';' read -ra BOXES <<< "$BOX"
  for b in "${BOXES[@]}"; do
    IFS=',' read -r bx by bw bh <<< "$b"
    [ -n "$bh" ] || { echo "HF_BOX 格式：x,y,w,h[;x,y,w,h]" >&2; exit 1; }
    DRAW="${DRAW:+$DRAW,}drawbox=x=$bx:y=$by:w=$bw:h=$bh:color=COLOR:t=THICK"
  done
  if [ "$MODEL" = nano_banana_3 ]; then
    ffmpeg -loglevel error -y -f lavfi -i "color=black:s=${BW}x${BH}" \
      -vf "${DRAW//COLOR:t=THICK/white:t=fill}" -frames:v 1 "$WORK/mask.png"
    MASK="$(higgsfield upload create "$WORK/mask.png" --json | python3 -I -c '
import json, sys; d = json.load(sys.stdin)
print(json.dumps({"id": d["id"], "type": "media_input", "url": d["url"]}))')"
    EXTRA+=(--mask "$MASK")
    BOX_NOTE="Only the masked area may change; keep everything outside it pixel-identical. "
  else
    ffmpeg -loglevel error -y -i "$BASE" -vf "${DRAW//COLOR:t=THICK/red:t=6}" "$WORK/boxed.jpg"
    REFS=(--image "$BASE" --image "$WORK/boxed.jpg" "${REFS[@]:2}")
    BOX_NOTE="The second reference image is the SAME picture with RED BOX(ES) marking the only area(s) to change. Change only inside the box(es); keep everything else identical. Do NOT draw any red box in the result. "
  fi
fi

if [ "$ASPECT" = edit ]; then
  PROMPT="Edit the first reference image. ${BOX_NOTE}${DESC}"
else
  PROMPT="$(cat "$STYLE_FILE")
${COMPOSITION}

Subject: ${DESC}"
fi

# 只有 gpt_image 系列吃 --quality；Seedream 等模型送了會失敗
case "$MODEL" in
  gpt_image*) EXTRA+=(--quality "$QUALITY") ;;
  nano_banana_3) EXTRA+=(--output_format jpg); QUALITY="-" ;;
  *) QUALITY="-" ;;
esac

# 從 JSON 裡找第一個指定 key 的值（回傳可能是物件或陣列）
json_get() { python3 -I -c '
import json, sys
key = sys.argv[1]
def find(o):
    if key == "id" and isinstance(o, list) and o and isinstance(o[0], str):
        return o[0]  # generate create 新版回傳 ["<job id>"]
    if isinstance(o, dict):
        if o.get(key): return o[key]
        o = list(o.values())
    if isinstance(o, list):
        for v in o:
            r = find(v)
            if r: return r
print(find(json.load(sys.stdin)) or "")' "$1"; }

case "$OUT" in /*) DEST="$OUT" ;; *) DEST="$ROOT/$OUT" ;; esac
mkdir -p "$(dirname "$DEST")"
echo "→ Higgsfield 生圖中（$MODEL $RES $QUALITY）：$OUT" >&2

JOB="$(higgsfield generate create "$MODEL" --json \
  --prompt "$PROMPT" --aspect_ratio "$RATIO" --resolution "$RES" \
  ${EXTRA[@]+"${EXTRA[@]}"} ${REFS[@]+"${REFS[@]}"} | json_get id)"
[ -n "$JOB" ] || { echo "建立工作失敗" >&2; exit 1; }

RESULT="$(higgsfield generate wait "$JOB" --json --quiet)"
STATUS="$(printf '%s' "$RESULT" | json_get status)"
URL="$(printf '%s' "$RESULT" | json_get result_url)"
if [ "$STATUS" != completed ] || [ -z "$URL" ]; then
  echo "生圖失敗（job: $JOB，status: ${STATUS:-未知}）" >&2; exit 1
fi

TMP="$(mktemp -t hfimg)"
trap 'rm -f "$TMP"; [ -n "${WORK:-}" ] && rm -rf "$WORK"' EXIT
curl -fsSL "$URL" -o "$TMP"
sips -s format jpeg -s formatOptions 82 -Z "$MAX_PX" "$TMP" --out "$DEST" >/dev/null
echo "$OUT"
