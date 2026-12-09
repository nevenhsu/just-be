#!/bin/zsh
# W06 Story 無聲粗剪：4 段定稿 → 第 2、3 段疊觀景窗＋開頭重新對焦 → 1→2、3→4 插 2 格黑畫面（快門）→ 1080×1920 24fps。
# 剪點（來源秒數）改這裡；音軌之後另外疊。
set -e
cd "${0:A:h}"
F=../final; OV=viewfinder-9x16.png; OUT=../W06-story-roughcut.mp4
# 段：檔案 入點 出點 是否觀景窗 速度
C1=($F/clip1.mp4 0.0 3.25 0 1.0)  # v5 真實速度；使用者：男生按下快門（約 3.1 秒）就切
C2=($F/clip2.mp4 1.0 4.9 1 1.0)
C3=($F/clip3.mp4 0.8 3.1 1 1.0)   # 使用者：合照笑完就卡，不要後面的點頭
C4=($F/clip4.mp4 0.0 6.0 0 1.0)   # v7（6 秒）：拔河→斷掉吞下→頭靠頭→一隻飛向夕陽，整段保留
BLACK=0.0833   # 2 格 @24fps
seg(){ # $1 輸入 $2 入 $3 出 $4 觀景窗 $5 速度 $6 輸出
  local vf="setpts=PTS/$5,scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=24,setsar=1"
  if [[ $4 == 1 ]]; then
    # 觀景窗段開頭加「重新對焦」：一開始失焦 → 快對上 → 稍微跑焦 → 對準（約 0.65 秒），框本身不糊。
    local W="if(lt(T,0.25),1-3.2*T,if(lt(T,0.4),0.2+(T-0.25)/0.15*0.25,if(lt(T,0.65),0.45*(1-(T-0.4)/0.25),0)))"
    ffmpeg -loglevel error -y -ss $2 -to $3 -i $1 -i $OV -filter_complex "[0]$vf,split[a][b];[b]gblur=sigma=14[bl];[a][bl]blend=all_expr='A*(1-($W))+B*($W)',vignette=angle=PI/6[v];[v][1]overlay,format=yuv420p" -an -c:v libx264 -crf 16 $6
  else
    ffmpeg -loglevel error -y -ss $2 -to $3 -i $1 -vf "$vf,format=yuv420p" -an -c:v libx264 -crf 16 $6
  fi
}
mkdir -p tmp
seg ${C1[@]} tmp/s1.mp4; seg ${C2[@]} tmp/s2.mp4; seg ${C3[@]} tmp/s3.mp4; seg ${C4[@]} tmp/s4.mp4
ffmpeg -loglevel error -y -f lavfi -i color=c=black:s=1080x1920:r=24:d=$BLACK -c:v libx264 -crf 16 -pix_fmt yuv420p tmp/black.mp4
printf "file '%s'\n" s1.mp4 black.mp4 s2.mp4 s3.mp4 black.mp4 s4.mp4 > tmp/list.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i tmp/list.txt -c:v libx264 -crf 18 -pix_fmt yuv420p $OUT
for s in s1 s2 s3 s4; do echo "$s $(ffprobe -v error -show_entries format=duration -of csv=p=0 tmp/$s.mp4)"; done
echo "total $(ffprobe -v error -show_entries format=duration -of csv=p=0 $OUT)"
