#!/bin/sh
# ARBH skin installer for Enigma2 (OpenBH/ipk images)
USER_REPO="ahmedriad90/ARBH-skin"
BASE="https://raw.githubusercontent.com/$USER_REPO/main"
set -e
VER=$(wget -qO- "$BASE/version" | tr -d '\r\n ')
[ -n "$VER" ] || { echo "cannot read version"; exit 1; }
F="enigma2-plugin-skins-arbh_${VER}_all.ipk"
wget -O "/tmp/$F" "$BASE/releases/$F"
opkg install --force-reinstall "/tmp/$F"
rm -f "/tmp/$F"
echo "ARBH $VER installed. Rebooting enigma2..."
sync; init 4; sleep 2; init 3
