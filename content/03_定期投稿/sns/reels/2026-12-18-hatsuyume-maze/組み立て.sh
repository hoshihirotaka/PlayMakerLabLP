#!/bin/bash
# 1月のお題（初夢の迷路・E0-10）の紹介リール。素材は講師の試作の画面収録2本と、教材の見本の迷路（SVG）。
set -e
FF="/opt/homebrew/bin/ffmpeg -nostdin -y -v error"; FP=/opt/homebrew/bin/ffprobe
A="$HOME/Movies/202701お題/画面収録 2026-12-18 10.27.33.mov"   # スタートからクリアまでのプレイ（最後の数秒はStudioの編集画面で上から見た迷路）
B="$HOME/Movies/202701お題/画面収録 2026-12-18 10.34.08.mov"   # グリッドの床だけのステージ1（最初の2秒はデスクトップなので使わない）
M="$HOME/curriculum/E0-Roblox体験会/E0-10-初夢の迷路/骨子/迷路見本"
BOX="scale=1080:1211:flags=lanczos,pad=1080:1920:0:455:color=0x1a1630"   # 横幅を広めに切り出し、テロップの下に置く（まわりは夜の色）。テロップを下げたので 340→455（12/18）
PLAY="crop=660:740:652:160,$BOX"   # 画面中央の案内文（約630px）が切れない幅。下の案内文の帯は外す
EDIT="crop=660:740:652:180,$BOX"   # 編集画面の中央。いちばん上のメニューバー（カレンダーの通知）は外れる
seg() { # $1=出力 $2=素材 $3=切り取り $4=開始 $5=終了 $6=速度
  $FF -ss $4 -t $(echo "$5 - $4" | bc) -i "$2" -an \
    -vf "fps=30,$3,setsar=1,setpts=(PTS-STARTPTS)/$6" \
    -r 30 -c:v libx264 -crf 16 -preset veryfast -pix_fmt yuv420p -video_track_timescale 15360 "$1"; }
card() { # $1=出力 $2=画像 $3=秒  見本の迷路を、夜の色の上に置く
  $FF -loop 1 -framerate 30 -t $3 -i "$2" -f lavfi -i "color=0x1a1630:s=1080x1920:r=30:d=$3" -filter_complex \
    "[0:v]scale=1000:-2:flags=lanczos[m];[1][m]overlay=40:455,setsar=1" \
    -r 30 -c:v libx264 -crf 16 -preset veryfast -pix_fmt yuv420p -video_track_timescale 15360 "$1"; }
for x in A_行き止まり B_輪 C_広場; do [ -f "maze_${x%%_*}.png" ] || swift svg2png.swift "$M/6x6_見本$x.svg" "maze_${x%%_*}.png" 540 580 2>&1 | grep -v -i deprecat; done
seg  s1.mp4 "$A" "$PLAY" 0.5   4.5   1.0   # だるまさんが真横に来て、捕まる
seg  s2.mp4 "$A" "$PLAY" 76.0  84.0  1.6   # 人形にされる → 見られて「見つかった！もう一度」
seg  s3.mp4 "$A" "$PLAY" 136.0 142.5 1.3   # 人形で自分の体（イス）にたどり着いて、元にもどる
seg  s4.mp4 "$B" "$PLAY" 6.0   12.0  1.2   # 方眼の床だけのステージ1（ここに自分の迷路を作る）
card s5.mp4 maze_A.png 1.7                 # 見本A：行き止まり
card s6.mp4 maze_B.png 1.7                 # 見本B：ぐるっと回れる輪
card s7.mp4 maze_C.png 1.7                 # 見本C：広場
seg  s8.mp4 "$A" "$EDIT" 172.5 177.5 1.0   # 上から見た迷路（Studioの編集画面）
seg  s9.mp4 "$A" "$PLAY" 160.0 168.0 1.6   # ベッドで眠る → 「ぜんぶクリア！おはよう！」
LIST="s1 s2 s3 s4 s5 s6 s7 s8 s9"
: > list.txt; : > times.txt; cum=0; i=0
for s in $LIST; do d=$($FP -v error -show_entries format=duration -of csv=p=0 $s.mp4)
  echo "$i $cum $d" >> times.txt; echo "file '$s.mp4'" >> list.txt; cum=$(echo "$cum + $d" | bc -l); i=$((i+1)); done
$FF -f concat -safe 0 -i list.txt -c copy base.mp4
echo "本体 $(printf %.2f $cum)秒（実測 $($FP -v error -show_entries format=duration -of csv=p=0 base.mp4)）"
