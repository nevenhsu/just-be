#!/bin/zsh
# 產生 9:16 觀景窗疊框（PNG，透明視窗），樣式同 scripts/viewfinder.sh：黑框、小圓角、中央裂像對焦圈＋微稜鏡環，沒有測光燈、沒有文字。
# 用法：viewfinder-overlay.sh <輸出.png>
set -e
OUT=$1
W=1080; H=1920; MX=68; MY=120; R=20
WW=$((W - 2*MX)); WH=$((H - 2*MY))
CX=$((W/2)); CY=$((H/2)); R1=49; R2=94; L=49
ffmpeg -loglevel error -y -f lavfi -i color=c=black@0:s=${W}x${H}:d=1,format=rgba -vf "
geq=r='if(lt(abs(hypot(X-$CX,Y-$CY)-$R1),1.3)+lt(abs(hypot(X-$CX,Y-$CY)-$R2),1.3)+lt(abs(Y-$CY),1)*lt(abs(X-$CX),$L),255,11)':
g='if(lt(abs(hypot(X-$CX,Y-$CY)-$R1),1.3)+lt(abs(hypot(X-$CX,Y-$CY)-$R2),1.3)+lt(abs(Y-$CY),1)*lt(abs(X-$CX),$L),255,10)':
b='if(lt(abs(hypot(X-$CX,Y-$CY)-$R1),1.3)+lt(abs(hypot(X-$CX,Y-$CY)-$R2),1.3)+lt(abs(Y-$CY),1)*lt(abs(X-$CX),$L),255,9)':
a='if(gt(hypot(max(0,abs(X-$CX)-($WW/2-$R)),max(0,abs(Y-$CY)-($WH/2-$R))),$R),255,
 if(lt(abs(hypot(X-$CX,Y-$CY)-$R1),1.3)+lt(abs(hypot(X-$CX,Y-$CY)-$R2),1.3)+lt(abs(Y-$CY),1)*lt(abs(X-$CX),$L),110,
 if(lt(hypot(X-$CX,Y-$CY),$R2)*gt(hypot(X-$CX,Y-$CY),$R1),18,0)))'
" -frames:v 1 "$OUT"
