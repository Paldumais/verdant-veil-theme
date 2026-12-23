# Verdant Veil

A dark theme for **Omarchy 4.6.2** and **Hyprland 0.57.2**, based on Mindful Palettes No. 004.
Cream text sits on deep green surfaces, with a thin lettuce-green accent marking focus.

![Verdant Veil desktop with Waybar, Neovim editing the Hyprland theme, and Fastfetch over the green ridge wallpaper](preview.png)

This Hyprland screenshot shows a custom Waybar layout and two Alacritty windows.
Neovim displays the theme's own `hyprland.conf`. Fastfetch uses an ASUS Vivobook S 14 OLED profile.

[Download the 3840 × 2160 wallpaper](https://raw.githubusercontent.com/Paldumais/verdant-veil-theme/main/backgrounds/verdant.png)

## Install

Verdant Veil uses the local theme name `verdant-cream`. Omarchy 4.6.2 filters
Lua and terminal overrides from themes installed as Git repositories. For
the full theme, [download the source archive](https://github.com/Paldumais/verdant-veil-theme/archive/refs/heads/main.tar.gz)
and review the configuration files before activating them.

From the folder containing `verdant-veil-theme-main.tar.gz`, run the following
commands. If you already have a `verdant-cream` folder, back up any local edits first.

```bash
theme="$HOME/.config/omarchy/themes/verdant-cream"
mkdir -p "$theme"
tar -xzf verdant-veil-theme-main.tar.gz --strip-components=1 -C "$theme"
omarchy-theme-set verdant-cream
```

Keep `indexed/` and `backgrounds/` inside the theme folder. The terminal palettes
and Hyprlock backdrop use those paths.

## Omarchy

`hyprland.lua` loads `hyprland.conf` as Lua. The native bar, launcher, menu,
notifications and lock prompt use `shell.toml`. If the bar is clear or glassy,
run `omarchy-bar background opaque` to show the theme's 88% fill. This setting
persists across themes. The native workspace widget uses a layout glyph.

GTK pairs Adwaita-dark with Adwaita icons. Papercraft is Omarchy's default
app icon set. Restart Neovim after switching. For standalone Neovim, add
this line to `init.lua` to load the same highlights without LazyVim.

    dofile(vim.fn.expand("~/.config/omarchy/themes/verdant-cream/neovim.lua"))[1].opts.colorscheme()

## Optional apps

These files apply only when you run the corresponding app. Use
`theme="$HOME/.config/omarchy/themes/verdant-cream"` in your shell.

- Waybar uses `waybar -s "$theme/waybar.css"` with the Hyprland workspaces module.
- For Walker, copy `walker.css` to `~/.config/walker/themes/verdant-cream/style.css` and run `walker --theme verdant-cream`.
- Mako uses `mako -c "$theme/mako.ini"`. Run one notification daemon at a time.
- Hyprlock uses `hyprlock -c "$theme/hyprlock.conf"`. This locks the session.

## Color behavior

The three terminal files set ANSI 0–15 explicitly. Omarchy's generic live
OSC updates can alias slot 7 to the foreground. Open a fresh terminal or
tmux session if an existing pane shows cream there. The extended tables
map 16–255 to the same palette, so some indexed colors share a shade.
Applications can still request arbitrary truecolor or supply their own styles.

CSS metadata uses 75% opacity. Text formats without alpha use solid soft
cream. Btop 1.4.8 supports three stops per graph. Evergreen fills the empty
meter and the active gradient runs from teal through lettuce to soft cream.
