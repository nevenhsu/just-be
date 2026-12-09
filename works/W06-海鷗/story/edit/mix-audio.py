#!/usr/bin/env python3
"""W06 Story 混音：照粗剪時間軸放角色聲音、音效，加浪聲和背景音樂，整體拉到約 -14 LUFS，疊到粗剪做預覽。
提示表：檔案、起始秒、音量 dB。改時間就改 CUES／SFX_CUES。使用者：聲音都不淡出（動物和自然聲很療癒）。"""
import os, re, subprocess
os.chdir(os.path.dirname(os.path.abspath(__file__)))
TOTAL = 15.667  # 2026-12-09 片段 1 v5 剪到按快門（3.25 秒）、片段 4 v7（6 秒）
AUD = '../audio'

def ff(*args):
    subprocess.run(['ffmpeg', '-loglevel', 'error', '-y', *args], check=True)

def ff_stderr(*args):
    return subprocess.run(['ffmpeg', *args, '-f', 'null', '-'], capture_output=True, text=True).stderr

CUES = [  # 角色聲音
  ('gull-distant-a.wav',    0.2,   -10),
  ('gull-snatch-v2.wav',    3.437,  -4),   # v2：低一點、不尖
  ('girl-gasp-a.wav',       3.667,  -1),
  ('girl-laugh-1-a.wav',    6.717,  -3),   # 對上第 2 段她笑出來（來源 4.4 秒）
  ('girl-laugh-2-a.wav',    7.517,  -2),
  ('gull-proud-v3.wav',     8.967,  -4),   # v3：使用者要可愛一點的咕咕聲
  ('gulls-chatter-a.wav',   9.717,  -6),
  ('gull-takeoff-call.wav', 14.45,  -8),   # 精修：最後一隻起飛前輕叫一聲
]
SFX_CUES = [  # 音效：一個動作一個檔
  ('shutter.wav',      3.10,   -3),   # 第 1 段他按下快門 → 黑畫面
  ('focus.wav',        3.337,  -8),   # 第 2 段開頭重新對焦
  ('wings-swoop.wav',  3.347,  -4),   # 海鷗俯衝
  ('chips-fall.wav',   3.817,  -6),   # 薯條掉到沙上
  ('beret-land.wav',   4.667,  -6),   # 帽子落沙
  ('focus.wav',        7.257,  -8),   # 第 3 段開頭重新對焦
  ('shutter.wav',      9.467,  -3),   # 合照按快門 → 黑畫面
  ('chip-tug.wav',     9.817,  -6),   # 兩隻拔河搶同一根薯條（片段 4 v7 約 0.15 秒起）
  ('chip-plop.wav',    11.317, -6),   # 拉斷後小段薯條掉到沙上（v7 約 1.65 秒）
  ('wings-flyoff.wav', 14.567, -6),   # 一隻飛向夕陽（v7 約 4.9 秒）
  ('chip-snap.wav',    10.967, -4),   # 精修：薯條拉斷（v7 約 1.3 秒）
  ('gull-gulp.wav',    11.10,  -6),   # 精修：兩隻仰頭吞下
]

def track(src, cues, out):
    args, fl = [], []
    for i, (f, t, db) in enumerate(cues):
        args += ['-i', f'{src}/{f}']; ms = int(t * 1000)
        fl.append(f'[{i}]aresample=48000,aformat=channel_layouts=stereo,afade=t=in:d=0.01,volume={db}dB,adelay={ms}|{ms}[a{i}]')
    fl.append(''.join(f'[a{i}]' for i in range(len(cues))) + f'amix=inputs={len(cues)}:normalize=0,apad,atrim=0:{TOTAL}[out]')
    ff(*args, '-filter_complex', ';'.join(fl), '-map', '[out]', '-c:a', 'pcm_s24le', out)

track(f'{AUD}/voice/raw', CUES, f'{AUD}/voice.wav')
track(f'{AUD}/sfx/raw', SFX_CUES, f'{AUD}/sfx.wav')

# 浪聲 15 秒不夠長：自己接自己（中間 1 秒交叉銜接，頭尾不淡出）；12.5–14 秒壓低 3 dB（前後 0.5 秒銜接）
DIP = "if(between(t,12,12.5),1-(t-12)*0.584,if(between(t,12.5,14),0.708,if(between(t,14,14.5),0.708+(t-14)*0.584,1)))"
waves = f'{AUD}/ambience/raw/waves.wav'
ff('-i', waves, '-i', waves, '-filter_complex', f"[0][1]acrossfade=d=1,volume=-8dB,atrim=0:{TOTAL},volume='{DIP}':eval=frame[o]",
   '-map', '[o]', '-c:a', 'pcm_s24le', f'{AUD}/ambience.wav')

# 背景音樂：sonilo_music bgm-v3，-14 dB，晚 2 秒進（她伸手托太陽時進來）；模型總在 12 秒左右收尾，延後進場讓餘音收在片尾，不淡出
MUSIC_DELAY = 2000
ff('-i', f'{AUD}/music/raw/bgm-v3.wav', '-af', f'aresample=48000,volume=-14dB,adelay={MUSIC_DELAY}|{MUSIC_DELAY},apad,atrim=0:{TOTAL}',
   '-c:a', 'pcm_s24le', f'{AUD}/music.wav')

stems = [f'{AUD}/{s}.wav' for s in ('voice', 'ambience', 'sfx', 'music')]
ff(*[x for s in stems for x in ('-i', s)], '-filter_complex', 'amix=inputs=4:normalize=0[o]', '-map', '[o]', '-c:a', 'pcm_s24le', f'{AUD}/mix-raw.wav')

# 整體響度：拉到約 -14 LUFS（IG／X 的標準），真峰值限制在 -1 dB
I = float(re.findall(r'I:\s+(-?[\d.]+) LUFS', ff_stderr('-i', f'{AUD}/mix-raw.wav', '-af', 'ebur128'))[-1])
ff('-i', f'{AUD}/mix-raw.wav', '-af', f'volume={-14 - I:.2f}dB,alimiter=limit=0.79:level=disabled', '-c:a', 'pcm_s24le', f'{AUD}/mix-preview.wav')
ff('-i', '../W06-story-roughcut.mp4', '-i', f'{AUD}/mix-preview.wav', '-map', '0:v', '-map', '1:a', '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-shortest', '../W06-story-preview-audio.mp4')
print('max_volume', ff_stderr('-i', f'{AUD}/mix-preview.wav', '-af', 'volumedetect').split('max_volume:')[1].split('\n')[0].strip())
