#!/bin/bash
if [ "$1" == "up" ]; then
    pamixer -i 5
elif [ "$1" == "down" ]; then
    pamixer -d 5
elif [ "$1" == "toggle" ]; then
    pamixer -t
fi

VOL=$(pamixer --get-volume)
MUTED=$(pamixer --get-mute)

if [ "$MUTED" = "true" ]; then
    dunstify -a "changeVolume" -h string:x-dunst-stack-tag:volume -h int:value:0 -t 800 "Volume Muted"
else
    dunstify -a "changeVolume" -h string:x-dunst-stack-tag:volume -h int:value:$VOL -t 800 "Volume: $VOL%"
fi
