#!/bin/bash

COLOUR="$1"
SCSS_FILE="$HOME/.config/eww/eww.scss"

sed -i "s/^\$barColour:.*/\$barColour: #${COLOUR};/" "$SCSS_FILE"
