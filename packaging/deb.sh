#!/bin/sh
# deb.sh VERSION : a .deb for the machine it runs on, for Debian 12, Ubuntu 22.04 and newer.
set -eu
V="$1"; A="$(dpkg --print-architecture)"; D="build/speech-dispatcher-kanti_${V}_$A"
rm -rf "$D"; mkdir -p "$D/DEBIAN" "$D/usr/share/doc/speech-dispatcher-kanti"
make -s install DESTDIR="$D" MODULE_DIR=/usr/lib/speech-dispatcher-modules
strip "$D/usr/lib/speech-dispatcher-modules/sd_kanti"
cat LICENSE NOTICE CMUDICT-LICENSE > "$D/usr/share/doc/speech-dispatcher-kanti/copyright"
echo /etc/speech-dispatcher/modules/kanti.conf > "$D/DEBIAN/conffiles"
cat > "$D/DEBIAN/control" <<C
Package: speech-dispatcher-kanti
Version: $V
Architecture: $A
Maintainer: Kanti AI <desk@kantiai.com>
Depends: speech-dispatcher, libc6 (>= 2.35)
Section: sound
Priority: optional
Homepage: https://kantiai.com/?utm_source=linux&utm_medium=listing
Description: small English voice for screen readers that speaks offline
 Kanti Tiny as a voice for Orca, spd-say and every other program that
 speaks through Speech Dispatcher. The voice and its engine take about 0.3 MB.
C
dpkg-deb --root-owner-group --build "$D" build/
