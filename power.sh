#!/bin/sh
# Power menu via fuzzel (replaces wlogout, which isn't installed)

choice=$(printf 'LOCK\nSUSPEND\nLOGOUT\nREBOOT\nSHUTDOWN\n' \
    | fuzzel --dmenu --prompt 'PWR> ' --lines 5 --width 20)

case "$choice" in
    LOCK)     swaylock -f -c 0c0c0c ;;
    SUSPEND)  systemctl suspend ;;
    LOGOUT)   swaymsg exit ;;
    REBOOT)   systemctl reboot ;;
    SHUTDOWN) systemctl poweroff ;;
esac
