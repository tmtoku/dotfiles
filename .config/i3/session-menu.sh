#!/bin/bash
choice=$(printf 'lock\nlogout\nsuspend\nreboot\npoweroff\n' | rofi -dmenu -i -p session)

case "$choice" in
    lock)     loginctl lock-session ;;
    logout)   i3-msg exit ;;
    suspend)  systemctl suspend ;;
    reboot)   systemctl reboot ;;
    poweroff) systemctl poweroff ;;
esac
