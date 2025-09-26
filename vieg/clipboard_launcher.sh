#!/usr/bin/env bash
cliphist list | tail -n 50 | cliphist prune
if pidof rofi > /dev/null; then
    pkill rofi
fi

cliphist list | rofi -dmenu -p "Clip" | cliphist decode | wl-copy
