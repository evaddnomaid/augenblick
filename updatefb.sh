#!/usr/bin/bash
rightnow=`date +"%l:%M %P"`
magick black.png -gravity south -pointsize 400 -fill pink -stroke red -strokewidth 15 -annotate +0+20 "$rightnow" output.png
ffmpeg -loglevel error -y -i output.png -vf scale=1920:1080 -pix_fmt rgb565le -f rawvideo output.raw
sudo dd if=output.raw of=/dev/fb0 bs=1M status=none
