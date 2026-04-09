# TempleOS

TempleOS-inspired light rice for `sway`.

## What gets customized

- `sway`: keybinds, borders, gaps, wallpaper, keyboard layout switching, screenshot shortcuts
- `waybar`: workspaces, app strip, Wi-Fi, brightness, audio, battery, clipboard, Telegram status
- `rofi`: launcher theme and window switcher style
- `alacritty`: palette, font, padding, cursor
- `mako`: notification colors, borders, typography
- `fastfetch`: custom logo and TempleOS-styled output
- `nvim`: modern plugin-based setup with `lazy.nvim`, `treesitter`, `telescope`, `oil`, `cmp`, `mason`
- `nano`: light retro palette and comfortable defaults
- GTK: font, cursor, icon and basic theme settings
- `fontconfig`: system font aliases
- optional Firefox theme: `userChrome.css`, `userContent.css`, `user.js`

## Structure

- `home/` mirrors files that are installed into `$HOME`
- `extras/firefox/` contains the optional Firefox theme
- `scripts/` contains helper scripts for setup
- `packages-arch.txt` lists the base packages used by this rice

## Install

1. Install the packages from `packages-arch.txt`.
2. Run `./scripts/check-deps.sh`.
3. Run `./install.sh`.
4. Reload `sway` or log in again.
5. Run `./scripts/install-firefox.sh` if you want the Firefox theme too.

The installer writes backups to:

`~/.local/state/my-rices/backups/`

## GitHub

If you want to publish this directory as a repository:

```bash
cd TempleOS
git init -b main
git add .
git config user.name "YOUR_NAME"
git config user.email "YOUR_EMAIL"
git commit -m "Initial commit"
git remote add origin git@github.com:YOUR_USERNAME/TempleOS.git
git push -u origin main
```

If you use HTTPS instead of SSH:

```bash
git remote add origin https://github.com/YOUR_USERNAME/TempleOS.git
git push -u origin main
```

## Notes

- Paths inside the public files use a placeholder and are rendered to your real `$HOME` during installation.
- `gopls` is not bundled in the repo.
- Firefox is optional and installed separately.
