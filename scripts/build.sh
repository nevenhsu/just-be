#!/usr/bin/env bash
# 用 StatiCrypt 把所有頁面加密，輸出到 dist/（部署用）
# 密碼來源：環境變數 PASSWORD，否則讀專案根目錄的 .env
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -z "${PASSWORD:-}" && -f .env ]]; then
  set -a; source .env; set +a
fi
if [[ -z "${PASSWORD:-}" ]]; then
  echo "缺少 PASSWORD（設在 .env 或環境變數）" >&2
  exit 1
fi
export STATICRYPT_PASSWORD="$PASSWORD"

rm -rf dist
mkdir -p dist/days
cp -R style.css images dist/
printf 'User-agent: *\nDisallow: /\n' > dist/robots.txt

opts=(
  --short
  --remember 0
  --template-title "動物桃花源"
  --template-instructions "霧很濃。說出暗號，才能聽見樹下的八卦。"
  --template-placeholder "暗號"
  --template-button "進入"
  --template-remember "記住我"
  --template-error "暗號不對。"
  --template-toggle-show "顯示暗號"
  --template-toggle-hide "隱藏暗號"
  --template-color-primary "#c9605a"
  --template-color-secondary "#f4efe6"
)

STATICRYPT="npx -y staticrypt@3.5.4"
$STATICRYPT index.html -d dist "${opts[@]}"
$STATICRYPT days/*.html -d dist/days "${opts[@]}"

echo "完成：dist/"
