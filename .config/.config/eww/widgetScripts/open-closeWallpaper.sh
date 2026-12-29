#!/bin/bash
source /home/personal/.config/eww/widgetScripts/variableStates.sh

slee 0.25
eww close wallpaperSelector
sleep 0.25

if [ "$wallpaperOpen" == "true" ]; then
    eww close wallpaperSelector
    sed -i 's/^wallpaperOpen=.*/wallpaperOpen=false/' "${locationVaribles}"
elif [ "$wallpaperOpen" == "false" ]; then
    sed -i 's/^isWallPaperLocked=.*/isWallPaperLocked=false/' "${locationVaribles}"
    eww close wallpaperSelector
    eww open wallpaperSelector
    sed -i 's/^wallpaperOpen=.*/wallpaperOpen=true/' "${locationVaribles}"
fi
