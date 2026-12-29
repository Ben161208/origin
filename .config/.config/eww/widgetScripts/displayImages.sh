#!/bin/bash
wallpaperDir="/home/personal/Pictures/wallpaper"
listImageLocation=("$wallpaperDir"/*)

printf -v joined '"%s",' "${listImageLocation[@]}"
echo "[${joined%,}]"
