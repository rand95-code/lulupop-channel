#!/bin/bash
# usage: make_clip.sh <16:9 video> <start sec> <length sec> <out.mp4> "<title>"
V=$1; SS=$2; L=$3; O=$4; T=$5; F=/usr/share/fonts/opentype/inter/InterDisplay-Bold.otf
FO=$(python3 -c "print($L-0.6)")
ffmpeg -nostdin -v error -y -ss $SS -t $L -i "$V" -filter_complex "[0:v]split[a][b];[a]scale=-1:1920,crop=1080:1920,boxblur=24:2,eq=brightness=0.06[bg];[b]scale=1080:-1[fg];[bg][fg]overlay=0:(H-h)/2,drawtext=fontfile=$F:text='$T':fontsize=78:fontcolor=white:borderw=7:bordercolor=0x7B3FB5:x=(w-tw)/2:y=360,drawtext=fontfile=$F:text='LuluPop Kids':fontsize=56:fontcolor=white:borderw=6:bordercolor=0xE0559A:x=(w-tw)/2:y=h-480,fade=in:0:12,fade=out:st=$FO:d=0.6[v];[0:a]afade=in:d=0.4,afade=out:st=$FO:d=0.6[a]" -map "[v]" -map "[a]" -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p -r 24 -c:a aac -b:a 128k -ar 48000 -movflags +faststart "$O"
