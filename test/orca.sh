#!/bin/sh
# The real Orca reads a real window on a screen nobody sees. Run inside dbus-run-session.
set -eu
export DISPLAY=:77 GTK_MODULES=gail:atk-bridge
Xvfb :77 -screen 0 1024x768x24 >/dev/null 2>&1 & X=$!
sleep 1; openbox & sleep 1
gsettings set org.gnome.desktop.interface toolkit-accessibility true || true
/usr/libexec/at-spi-bus-launcher --launch-immediately & sleep 2
parec -d out.monitor --raw --format=s16le --rate=24000 --channels=1 > /tmp/orca.raw & P=$!
orca --replace --debug-file=/tmp/orca.log & O=$!
sleep 10
zenity --info --title "Kanti test" --text "The kettle has finished. Your tea is ready." & Z=$!
sleep 12
import -window root /tmp/orca.png || true
kill $Z $P; kill $O $X || true
