#!/bin/bash
# Install Files Double Doc for the current user. Run with --remove to uninstall.
set -e
cd "$(dirname "$(readlink -f "$0")")"

bin=$HOME/.local/bin/files-double-doc
app=$HOME/.local/share/applications/files-double-doc.desktop
icon=$HOME/.local/share/icons/hicolor/scalable/apps/files-double-doc.svg

if [[ $1 == --remove ]]; then
  rm -f "$bin" "$app" "$icon"
  echo "Files Double Doc removed."
  exit
fi

install -Dm755 bin/files-double-doc "$bin"
install -Dm644 files-double-doc.svg "$icon"
install -Dm644 files-double-doc.desktop "$app"
# Use the full path so the launcher works even if ~/.local/bin is not on its PATH.
sed -i "s|^Exec=.*|Exec=\"$bin\"|" "$app"
echo "Installed. Open the app launcher and type: files double"
