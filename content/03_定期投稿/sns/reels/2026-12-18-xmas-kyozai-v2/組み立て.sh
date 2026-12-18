#!/bin/bash
# 12/20 大宮「空飛ぶ乗り物（クリスマス編）」の教材を改良した紹介リール。素材は講師の試作の画面収録1本（2026-12-18 14:06）。
set -e
FF="/opt/homebrew/bin/ffmpeg -nostdin -y -v error"; FP=/opt/homebrew/bin/ffprobe
A="$HOME/Desktop/画面収録 2026-12-18 14.06.05.mov"   # 前半：Studio全画面でマップを歩く・上から見たマップ（ユニオンの選択）／後半：2人のテストで雪合戦（デスクトップに予定のウィジェットが出ているので、ゲーム画面だけ切り出す）
BOX="scale=1080:1201:flags=lanczos,pad=1080:1920:0:440:color=0x16324a"   # テロップの下に置く（まわりは冬の夜の色）
MAP="crop=740:823:450:155,$BOX"    # 上から見たマップ（かまくら・壁）
WALK="crop=740:823:580:155,$BOX"   # 歩く人がほぼ真ん中。右上のランキング（名前）は入らない
# 雪合戦：2人分のゲーム画面を上下に並べる（上=Player1、下=Player2）。右の「当てた数・当てられた数」は入る。上の看板の赤い帯・画面のふちの青い線は外す
TWO="split[a][b];[a]crop=416:215:799:302,scale=1080:558:flags=lanczos[t];[b]crop=416:215:801:800,scale=1080:558:flags=lanczos[u];[t]pad=1080:566:0:0:color=0x16324a[t2];[t2][u]vstack,pad=1080:1920:0:440:color=0x16324a"
seg() { # $1=出力 $2=素材 $3=切り取り $4=開始 $5=終了 $6=速度
  $FF -ss $4 -t $(echo "$5 - $4" | bc) -i "$2" -an \
    -vf "fps=30,$3,setsar=1,setpts=(PTS-STARTPTS)/$6" \
    -r 30 -c:v libx264 -crf 16 -preset veryfast -pix_fmt yuv420p -video_track_timescale 15360 "$1"; }
seg s1.mp4 "$A" "$MAP"  44.0  47.4  1.0   # 上から見たマップ → 最後にユニオンの部品が青く選ばれる
seg s2.mp4 "$A" "$WALK" 6.2   10.2  1.2   # かまくらの横を通る
seg s3.mp4 "$A" "$WALK" 13.0  22.0  1.6   # 雪の壁の間を歩く
seg s4.mp4 "$A" "$TWO"  112.5 119.5 1.3   # 雪合戦：雪玉を持って、ねらう
seg s5.mp4 "$A" "$TWO"  119.5 126.8 1.2   # 当たって、数が増える
LIST="s1 s2 s3 s4 s5"
: > list.txt; : > times.txt; cum=0; i=0
for s in $LIST; do d=$($FP -v error -show_entries format=duration -of csv=p=0 $s.mp4)
  echo "$i $cum $d" >> times.txt; echo "file '$s.mp4'" >> list.txt; cum=$(echo "$cum + $d" | bc -l); i=$((i+1)); done
$FF -f concat -safe 0 -i list.txt -c copy base.mp4
echo "本体 $(printf %.2f $cum)秒（実測 $($FP -v error -show_entries format=duration -of csv=p=0 base.mp4)）"
