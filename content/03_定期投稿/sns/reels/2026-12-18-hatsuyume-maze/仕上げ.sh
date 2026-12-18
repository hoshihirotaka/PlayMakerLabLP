#!/bin/bash
# テロップを焼き込んで完成版とSRTを書き出す。build.sh のあとに実行。音声なし（BGMはInstagram側で）。
set -e
OUT="$HOME/Movies/hatsuyume/リール_1月のお題_初夢の迷路"
swift telop.swift items.txt tp 2>&1 | grep -v -i deprecat | tail -1
awk -F'|' -v T=times.txt 'BEGIN{while((getline l < T)>0){split(l,a," "); st[a[1]]=a[2]; du[a[1]]=a[3]}}
 {s=st[$1]; e=st[$2]+du[$2]; printf "%d|%.3f|%.3f|%s|%s\n", NR-1, s, e, $3, $4}' items.txt > timed.txt
# テロップの帯は y=260〜444（PNGの上10pxは透明）。y=130だとInstagramの上の「リール」の文字に重なった（12/18 本人）
LEN=$(/opt/homebrew/bin/ffprobe -v error -show_entries format=duration -of csv=p=0 base.mp4)
IN="-i base.mp4"; FC=""; prev="0:v"; k=0
while IFS='|' read -r idx s e m sub; do
  IN="$IN -loop 1 -t $LEN -i tp_$(printf %02d $idx).png"   # 1枚の画像は最初のフレームで終わるので、動画の長さぶん繰り返す
  FC="$FC[$prev][$((k+1)):v]overlay=0:250:enable='between(t,$s,$e)'[o$k];"; prev="o$k"; k=$((k+1))
done < timed.txt
/opt/homebrew/bin/ffmpeg -nostdin -y -v error $IN -filter_complex "$FC[$prev]format=yuv420p[v]" -map "[v]" -c:v libx264 -crf 18 -preset medium -t $LEN "$OUT.mp4"
awk -F'|' 'function ts(x){h=int(x/3600);m=int(x/60)%60;s=int(x)%60;ms=int((x-int(x))*1000+.5);return sprintf("%02d:%02d:%02d,%03d",h,m,s,ms)}
 {print NR; print ts($2)" --> "ts($3); print $4; if($5!="")print $5; print ""}' timed.txt > "$OUT.srt"
echo "完成: $(/opt/homebrew/bin/ffprobe -v error -show_entries format=duration -of csv=p=0 "$OUT.mp4")秒"
