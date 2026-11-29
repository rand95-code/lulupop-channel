#!/bin/bash
# usage: mk.sh video out.jpg "Title"
V=$1; O=$2; T=$3; F=/usr/share/fonts/opentype/inter/InterDisplay-Bold.otf
d=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$V"); t=$(python3 -c "print($d*0.55)")
ffmpeg -v error -y -ss $t -i "$V" -frames:v 1 -filter_complex "[0]split[a][b];[a]scale=-1:1350,crop=1080:1350,boxblur=20:2,eq=brightness=0.06[bg];[b]scale=1080:-1[fg];[bg][fg]overlay=0:(H-h)/2,drawtext=fontfile=$F:text='$T':fontsize=74:fontcolor=white:borderw=7:bordercolor=0x7B3FB5:x=(w-tw)/2:y=170,drawtext=fontfile=$F:text='LuluPop Kids':fontsize=52:fontcolor=white:borderw=6:bordercolor=0xE0559A:x=(w-tw)/2:y=h-230" -q:v 2 "$O"
