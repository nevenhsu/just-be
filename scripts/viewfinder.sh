#!/bin/zsh
# 把畫面套成「單眼相機觀景窗」（本機 ffmpeg，不用 AI）。
# 用法：scripts/viewfinder.sh <底圖.jpg> <輸出.jpg> [舊框內縮px，預設 45]
# 底圖是 1600×1600；先裁掉舊的暗框（四邊各內縮 N px），縮進 1400×1400 的觀景窗。
# 觀景窗：黑底、小圓角、邊緣微暗角；中央裂像對焦圈＋微稜鏡環（沒有測光燈、沒有文字）。
set -e
IN=$1; OUT=$2; N=${3:-45}
S=$((1600 - 2 * N))
WX=100; WY=100; W=1400; R=22
CX=$((WX + W / 2)); CY=$((WY + W / 2))
ffmpeg -loglevel error -y -i "$IN" -filter_complex "
color=c=0x0b0a09:s=1600x1600:d=1,format=rgba[bg];
[0]crop=$S:$S:$N:$N,scale=$W:$W,vignette=angle=PI/6,format=rgba,
 geq=r='r(X,Y)':g='g(X,Y)':b='b(X,Y)':a='if(lte(hypot(max(0,abs(X-(W-1)/2)-((W-1)/2-$R)),max(0,abs(Y-(H-1)/2)-((H-1)/2-$R))),$R),255,0)'[win];
[bg][win]overlay=$WX:$WY[v];
color=c=black@0:s=1600x1600:d=1,format=rgba,
 geq=r=255:g=255:b=255:a='if(lt(abs(hypot(X-$CX,Y-$CY)-72),1.6)+lt(abs(hypot(X-$CX,Y-$CY)-140),1.6)+lt(abs(Y-$CY),1.2)*lt(abs(X-$CX),72),110,if(lt(hypot(X-$CX,Y-$CY),140)*gt(hypot(X-$CX,Y-$CY),72),18,0))'[ret];
[v][ret]overlay,format=rgb24
" -frames:v 1 -update 1 -q:v 2 "$OUT"
