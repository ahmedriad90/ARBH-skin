#!/bin/sh
# ARBH skin installer for Enigma2 (OpenBH/ipk images)
USER_REPO="ahmedriad90/ARBH-skin"
BASE="https://raw.githubusercontent.com/$USER_REPO/main"
set -e
# Only the first line of "version" is the version string (the file may carry md5= on a later line).
VER=$(wget -qO- "$BASE/version" | head -1 | tr -d '\r ')
[ -n "$VER" ] || { echo "cannot read version"; exit 1; }
F="enigma2-plugin-skins-arbh_${VER}_all.ipk"
echo "Installing ARBH $VER ..."
wget -O "/tmp/$F" "$BASE/$F" || { echo "download failed: $BASE/$F"; exit 1; }
opkg install --force-reinstall "/tmp/$F"
rm -f "/tmp/$F"
echo "ARBH $VER installed. Rebooting enigma2..."
sync; init 4; sleep 2; init 3
