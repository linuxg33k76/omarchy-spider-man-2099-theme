#!/bin/bash
# Install the "Spider Man 2099" Omarchy theme and its fastfetch about.txt logo.
#
# Usage: ./install.sh [--no-apply] [--logo-only]
#
#   --no-apply   Install the theme and branding without switching themes now.
#   --logo-only  Install only the fastfetch about.txt logo.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

DO_THEME=1
DO_APPLY=1
LOGO_ONLY=0

for arg in "$@"; do
  case "$arg" in
    --no-apply) DO_APPLY=0 ;;
    --logo-only) LOGO_ONLY=1 ;;
    -h|--help)
      sed -n '2,7p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

if (( LOGO_ONLY )); then
  DO_THEME=0
fi

THEME_NAME="spider-man-2099"
THEME_DEST="$HOME/.config/omarchy/themes/$THEME_NAME"
BRAND_DIR="$HOME/.config/omarchy/branding"
ABOUT_DEST="$BRAND_DIR/about.txt"
HOOK_SRC="$SCRIPT_DIR/hooks/spider-man-2099-branding"
HOOK_DIR="$HOME/.config/omarchy/hooks/theme-set.d"

install_theme() {
  if [[ -L $THEME_DEST && "$(readlink -f "$THEME_DEST")" == "$(readlink -f "$SCRIPT_DIR")" ]]; then
    echo "==> Theme already linked at $THEME_DEST"
    return 0
  fi

  echo "==> Installing theme to $THEME_DEST"
  mkdir -p "$THEME_DEST"
  for entry in "$SCRIPT_DIR"/*; do
    local name
    name=$(basename -- "$entry")
    case "$name" in
      install.sh|uninstall.sh) continue ;;
    esac
    cp -a "$entry" "$THEME_DEST/"
  done
}

install_hook() {
  [[ -f $HOOK_SRC ]] || return 0
  echo "==> Installing theme-set branding hook"
  if command -v omarchy >/dev/null 2>&1; then
    omarchy hook install theme-set "$HOOK_SRC"
  else
    mkdir -p "$HOOK_DIR"
    cp -- "$HOOK_SRC" "$HOOK_DIR/spider-man-2099-branding"
    chmod 755 "$HOOK_DIR/spider-man-2099-branding"
  fi
}

install_fastfetch_logo() {
  echo "==> Installing fastfetch about.txt logo"
  mkdir -p "$BRAND_DIR"
  if [[ -e $ABOUT_DEST || -L $ABOUT_DEST ]]; then
    if ! cmp -s "$SCRIPT_DIR/about.txt" "$ABOUT_DEST" 2>/dev/null; then
      cp -a "$ABOUT_DEST" "$ABOUT_DEST.bak.$(date +%s)"
      if (( DO_THEME )) && [[ ! -e $BRAND_DIR/about.txt.pre-spider-man-2099 && ! -L $BRAND_DIR/about.txt.pre-spider-man-2099 ]]; then
        cp -a "$ABOUT_DEST" "$BRAND_DIR/about.txt.pre-spider-man-2099"
      fi
    fi
  fi
  cp "$SCRIPT_DIR/about.txt" "$ABOUT_DEST"
}

if (( DO_THEME )); then
  install_theme
  install_hook
fi

install_fastfetch_logo

if (( DO_THEME && DO_APPLY )); then
  if command -v omarchy >/dev/null 2>&1; then
    echo "==> Applying theme"
    omarchy theme set "$THEME_NAME"
  elif command -v omarchy-theme-set >/dev/null 2>&1; then
    echo "==> Applying theme"
    omarchy-theme-set "$THEME_NAME"
  else
    echo "!! 'omarchy' not found; skipping apply. Run 'omarchy theme set \"$THEME_NAME\"' yourself." >&2
  fi
fi

echo
echo "Done. Preview the logo any time with: fastfetch"
