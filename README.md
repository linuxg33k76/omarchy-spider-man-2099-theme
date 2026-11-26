# Spider-Man 2099

An [Omarchy](https://omarchy.org/) theme inspired by Spider-Man 2099 (Miguel O'Hara): a deep midnight slate background (`#111322`), crimson reds (`#d85a4e` / `#ff7a69`), and neon 2099 blues (`#6e81c3` / `#91a3f8`), paired with themed wallpapers and a custom Spider-Man `about.txt` fastfetch logo.

## What's included

- **`colors.toml` & app configs** — Omarchy theme palette plus terminal, Hyprland, btop, Neovim, VS Code, Zed, Zellij, waybar, wofi, walker, mako, and swayosd styles.
- **`backgrounds/`** — 8 Spider-Man 2099 wallpapers.
- **`about.txt`** — Custom Spider-Man ANSI ASCII art logo for `fastfetch` / Omarchy About (`~/.config/omarchy/branding/about.txt`).
- **`hooks/spider-man-2099-branding`** — Optional Omarchy `theme-set` hook that installs `about.txt` when switching to Spider-Man 2099 and restores your previous logo when switching to another theme.
- **`install.sh` / `uninstall.sh`** — Installer script that sets up the theme, fastfetch logo, and `theme-set` hook.

## Install

### Option 1: Install script (recommended — installs theme + `about.txt` logo)

```bash
git clone git@github.com:linuxg33k76/omarchy-spider-man-2099-theme.git
cd omarchy-spider-man-2099-theme
./install.sh
```

This installs the theme to `~/.config/omarchy/themes/spider-man-2099`, installs `hooks/spider-man-2099-branding` as a `theme-set` hook, backs up any existing `~/.config/omarchy/branding/about.txt`, installs this theme's `about.txt`, and applies the theme.

Options:

```bash
./install.sh --no-apply    # Install theme, hook, and logo without switching themes now
./install.sh --logo-only   # Install only the fastfetch about.txt logo
```

To remove the theme, hook, and restore your previous `about.txt`:

```bash
./uninstall.sh             # or --keep-theme
```

### Option 2: `omarchy theme install`

Because `omarchy theme install` only stages theme files and does not automatically modify `~/.config/omarchy/branding/about.txt`, install the included `theme-set` hook and re-apply the theme:

```bash
omarchy theme install https://github.com/linuxg33k76/omarchy-spider-man-2099-theme.git
omarchy hook install theme-set ~/.config/omarchy/themes/spider-man-2099/hooks/spider-man-2099-branding
omarchy theme set spider-man-2099
```

Or copy the fastfetch logo manually:

```bash
cp ~/.config/omarchy/themes/spider-man-2099/about.txt ~/.config/omarchy/branding/about.txt
```

## Preview fastfetch logo

```bash
fastfetch
```

