#!/usr/bin/env bash

current_wallpaper_path=$(swww query | head -n 1 | awk -F'image: ' '{print $2}')
destination_wallpaper_dir="$HOME/.cache/swww"
mkdir -p "$destination_wallpaper_dir"

rm -f "$destination_wallpaper_dir/normal.png"
vips copy "$current_wallpaper_path" "$destination_wallpaper_dir/normal.png"
