#!/bin/bash
# Remove the "Spider Man 2099" Omarchy theme, branding hook, and fastfetch logo.
#
# Usage: ./uninstall.sh [--keep-theme]
set -euo pipefail

KEEP_THEME=0

for arg in "$@"; do
  case "$arg" in
    --keep-theme) KEEP_THEME=1 ;;
    -h|--help)
      sed -n '2,4p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

THEME_NAME="spider-man-2099"
THEME_DEST="$HOME/.config/omarchy/themes/$THEME_NAME"
BRAND_DIR="$HOME/.config/omarchy/branding"
ABOUT_DEST="$BRAND_DIR/about.txt"
PRE_BACKUP="$BRAND_DIR/about.txt.pre-spider-man-2099"
HOOK_PATH="$HOME/.config/omarchy/hooks/theme-set.d/spider-man-2099-branding"

echo "==> Removing theme-set branding hook"
rm -f "$HOOK_PATH"

echo "==> Restoring fastfetch about.txt"
if [[ -e $PRE_BACKUP || -L $PRE_BACKUP ]]; then
  rm -f "$ABOUT_DEST"
  mv "$PRE_BACKUP" "$ABOUT_DEST"
else
  latest=$(ls -t "$ABOUT_DEST".bak.* 2>/dev/null | head -1) || true
  if [[ -n ${latest:-} ]]; then
    mv "$latest" "$ABOUT_DEST"
    echo "   restored $ABOUT_DEST from $(basename -- "$latest")"
  fi
fi

if (( ! KEEP_THEME )); then
  current=""
  if [[ -f $HOME/.local/state/omarchy/current/theme.name ]]; then
    current=$(<"$HOME/.local/state/omarchy/current/theme.name")
  fi

  if [[ $current == "$THEME_NAME" ]]; then
    echo "!! Spider Man 2099 is your active theme — switch to another theme before" >&2
    echo "   removing it, e.g.: omarchy theme set <name>" >&2
  else
    echo "==> Removing theme from $THEME_DEST"
    rm -rf "$THEME_DEST"
  fi
fi

echo
echo "Done."
