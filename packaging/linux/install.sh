#!/usr/bin/env bash
# Install ICE from this folder as a desktop application.
#   ./install.sh            per-user: ~/.local/opt/ice (no root needed)
#   sudo ./install.sh --system   system-wide: /opt/ice
#   ./install.sh --uninstall     remove a per-user install (add --system for /opt)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
system=0 uninstall=0
for a in "$@"; do
  case "$a" in
    --system) system=1 ;;
    --uninstall) uninstall=1 ;;
    *) echo "unknown option: $a" >&2; exit 2 ;;
  esac
done
if [ "$system" = 1 ]; then
  prefix=/opt/ice bindir=/usr/local/bin share=/usr/share
else
  prefix="$HOME/.local/opt/ice" bindir="$HOME/.local/bin" share="${XDG_DATA_HOME:-$HOME/.local/share}"
fi

refresh() {
  command -v update-desktop-database >/dev/null && update-desktop-database -q "$share/applications" || true
  command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q -t "$share/icons/hicolor" || true
}

if [ "$uninstall" = 1 ]; then
  rm -rf "$prefix" "$bindir/ice" "$share/applications/ice.desktop"
  rm -f "$share"/icons/hicolor/*/apps/ice.png "$share/icons/hicolor/scalable/apps/ice.svg"
  refresh
  echo "ICE removed. Your profile stays in ~/.config/ice and ~/.local/share/ice."
  exit 0
fi

echo "Installing ICE to $prefix"
rm -rf "$prefix"
mkdir -p "$prefix" "$bindir" "$share/applications"
cp -a "$here/." "$prefix/"
rm -f "$prefix/install.sh"
ln -sf "$prefix/ice" "$bindir/ice"

for png in "$here"/share/icons/ice-*.png; do
  size="$(basename "$png" .png)"; size="${size#ice-}"
  mkdir -p "$share/icons/hicolor/${size}x${size}/apps"
  cp "$png" "$share/icons/hicolor/${size}x${size}/apps/ice.png"
done
mkdir -p "$share/icons/hicolor/scalable/apps"
cp "$here/share/icons/ice.svg" "$share/icons/hicolor/scalable/apps/ice.svg"

sed "s|^Exec=ice|Exec=$prefix/ice|" "$here/share/ice.desktop" > "$share/applications/ice.desktop"
refresh
echo "Done. Launch ICE from your app menu (or run: ice)."
case ":$PATH:" in *":$bindir:"*) ;; *) echo "Note: $bindir is not in PATH." ;; esac
