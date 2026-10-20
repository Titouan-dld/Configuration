#!/bin/bash

DIR="$HOME/.config/hypr"

case "$1" in
    azerty)
        ln -sf "$DIR/hyprland-azerty.conf" "$DIR/hyprland.conf"
        ;;
    qwerty)
        ln -sf "$DIR/hyprland-qwerty.conf" "$DIR/hyprland.conf"
        ;;
    *)
        echo "Usage: $0 [azerty|qwerty]"
        exit 1
        ;;
esac

hyprctl reload

