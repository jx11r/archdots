#!/usr/bin/env bash

# system scripts
if [[ -d /etc/X11/xinit/xinitrc.d ]]; then
  for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
    [[ -x $f ]] && . $f
  done
  unset f
fi

# daemons & apps
/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
xfce4-power-manager &
nm-applet &
picom &
wired &
numlockx on &

[[ -f "$HOME/.xinit.sh" ]] && source "$HOME/.xinit.sh"
[[ -f "$HOME/.Xresources" ]] && xrdb -merge "$HOME/.Xresources"

# start wm
exec awesome
