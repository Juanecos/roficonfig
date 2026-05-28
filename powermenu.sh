#!/usr/bin/env bash

# Opciones del menú
uptime=$(uptime -p | sed -e 's/up //g')
options=" Apagar\n Reiniciar\n Suspender\n Bloquear\n Cerrar sesión"

# Detectar si es Qtile o BSPWM
if pgrep -x "qtile" > /dev/null; then
    WM="qtile"
elif pgrep -x "bspwm" > /dev/null; then
    WM="bspwm"
else
    WM="unknown"
fi

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Tiempo encendido: $uptime" -theme ~/.config/rofi/themes/powermenu_catppuccin.rasi)

case $chosen in
    " Apagar") systemctl poweroff ;;
    " Reiniciar") systemctl reboot ;;
    " Suspender") systemctl suspend ;;
    " Bloquear") 
        # Usar betterlockscreen si está disponible
        if command -v betterlockscreen >/dev/null 2>&1; then
            betterlockscreen -l
        else
            i3lock -c 000000
        fi
        ;;
    " Cerrar sesión") 
        if [ "$WM" = "qtile" ]; then
            # Cerrar Qtile
            pkill -u $USER qtile
        elif [ "$WM" = "bspwm" ]; then
            # Cerrar BSPWM
            bspc quit
        else
            # Método genérico
            pkill -KILL -u $USER
        fi
        ;;
esac
