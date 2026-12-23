# Verdant Veil

A dark Omarchy theme based on Mindful Palettes No. 004. Cream text and lime accents sit on deep green surfaces.

![Earlier Verdant Veil desktop with a custom Waybar layout and editor highlights](preview.png)

The preview shows an earlier setup. Your bar layout, editor highlights and terminal colors depend on your installed apps and Omarchy templates.

## Install with Omarchy

On Omarchy 4.6.2, first confirm the repository's default branch contains the reviewed, script-free release. Back up local edits in `~/.config/omarchy/themes/verdant-veil/` before reinstalling. The native installer replaces that directory and activates the theme immediately.

```sh
omarchy theme install https://github.com/Paldumais/verdant-veil-theme.git
```

Keep the Git checkout intact so Omarchy can enforce its [Git theme restrictions](https://github.com/basecamp/omarchy/blob/v4.6.2/bin/omarchy-theme-set#L337-L377). No custom installer or elevated privileges are needed.

Upgrading from **Verdant Cream**? This installs a separate **Verdant Veil** entry. Remove any old manual Verdant Cream `dofile` line from your Neovim configuration and check for old terminal or lock-screen imports. The native installer leaves the old theme and backups in place.

## Security & Files Overview

| File | Scope |
| --- | --- |
| `colors.toml` | Native palette, ANSI colors, cursor, selection and border colors. Omarchy generates supported application configs. |
| `shell.toml` | Native bar, controls, launcher, menu, notifications, dialogs, lock prompt and image picker styling. |
| `backgrounds/verdant.png` | 3840 × 2160 wallpaper. |
| `preview.png` | Desktop preview. |
| `btop.theme` | Resource monitor colors and graph gradients. |
| `waybar.css` | Optional Waybar styling. Supplies no modules or actions. |
| `walker.css` | Optional Walker styling. Both stylesheets prefer JetBrainsMono Nerd Font with a monospace fallback. |
| `mako.ini` | Optional notification styling. Timeouts follow your existing policy. |
| `hyprlock.conf` | Optional clock, password field and wallpaper layout. The wallpaper path assumes Verdant Veil is active. |
| `README.md` | Installation, review instructions and palette reference. |

No Lua ships with this version. The former `hyprland.lua` loader, Lua-based `hyprland.conf` and `neovim.lua` highlights were removed. The theme supplies no terminal startup configs, commands, plugins or keybindings. Optional styles only apply when the corresponding app loads them.

## Review releases and updates

Maintainers should publish signed, immutable release tags and the full commit ID. For example, use `v1.0.0` for a reviewed release. This is an example tag.

The [native installer](https://github.com/basecamp/omarchy/blob/v4.6.2/bin/omarchy-theme-install) takes a repository URL and activates the default branch. It cannot pin a tag before activation. For a strict first-install pin, use the native installer with a trusted, frozen mirror whose default branch points to the reviewed commit. Keep the repository name unchanged.

For later updates, switch to another theme first. In the installed Git checkout, substitute the actual release tag below. Verify the signing key fingerprint independently, compare the printed commit ID with the published ID, and review the file modes and full diff before proceeding.

```sh
cd ~/.config/omarchy/themes/verdant-veil
git status --short
git fetch origin tag v1.0.0
git verify-tag v1.0.0
git rev-parse 'v1.0.0^{commit}'
git diff --summary HEAD v1.0.0
git diff HEAD v1.0.0
```

Stop on verification failure, local changes or unexpected files. After approval, check out the verified full commit ID in that same checkout with `git switch --detach <verified-commit-id>`, then select Verdant Veil in Omarchy. Recheck the installed revision after any automated updates.

## Extended palette reference

The original Alacritty, Ghostty and Kitty tables shared these colors. Each row starts with its first index and lists eight consecutive colors. This reference does not override terminal settings.

<details>
<summary>Indexed colors 16–255</summary>

```text
 16  #051914 #003527 #125B49 #2E8B73 #4CA991 #88CCBA #003527 #003527
 24  #125B49 #2E8B73 #4CA991 #88CCBA #125B49 #125B49 #125B49 #63B39B
 32  #4CA991 #88CCBA #9AB87A #9AB87A #63B39B #63B39B #63B39B #88CCBA
 40  #9AB87A #9AB87A #9AB87A #63B39B #63B39B #88CCBA #C2EC89 #C2EC89
 48  #C2EC89 #C2EC89 #88CCBA #88CCBA #125B49 #003527 #9AB87A #2E8B73
 56  #4CA991 #88CCBA #003527 #003527 #125B49 #2E8B73 #4CA991 #88CCBA
 64  #125B49 #125B49 #125B49 #2E8B73 #4CA991 #88CCBA #9AB87A #9AB87A
 72  #9AB87A #63B39B #63B39B #88CCBA #9AB87A #9AB87A #9AB87A #63B39B
 80  #63B39B #88CCBA #C2EC89 #C2EC89 #C2EC89 #C2EC89 #88CCBA #88CCBA
 88  #E06C5A #9AB87A #9AB87A #9AB87A #B8D49A #B8D49A #9AB87A #E06C5A
 96  #9AB87A #9AB87A #4CA991 #88CCBA #9AB87A #9AB87A #125B49 #2E8B73
104  #4CA991 #88CCBA #9AB87A #9AB87A #9AB87A #63B39B #4CA991 #88CCBA
112  #9AB87A #9AB87A #9AB87A #9AB87A #63B39B #88CCBA #C2EC89 #C2EC89
120  #C2EC89 #C2EC89 #88CCBA #88CCBA #E06C5A #9AB87A #9AB87A #9AB87A
128  #B8D49A #B8D49A #E06C5A #E06C5A #9AB87A #9AB87A #B8D49A #B8D49A
136  #9AB87A #9AB87A #F28B7A #9AB87A #B8D49A #88CCBA #9AB87A #9AB87A
144  #9AB87A #63B39B #4CA991 #88CCBA #9AB87A #9AB87A #9AB87A #9AB87A
152  #63B39B #88CCBA #C2EC89 #C2EC89 #C2EC89 #C2EC89 #C2EC89 #88CCBA
160  #E06C5A #E06C5A #B8D49A #B8D49A #B8D49A #B8D49A #E06C5A #E06C5A
168  #B8D49A #B8D49A #B8D49A #B8D49A #ECEABE #E06C5A #F28B7A #B8D49A
176  #B8D49A #B8D49A #ECEABE #ECEABE #ECEABE #F28B7A #B8D49A #B8D49A
184  #ECEABE #ECEABE #ECEABE #ECEABE #ECEABE #88CCBA #C2EC89 #C2EC89
192  #C2EC89 #C2EC89 #C2EC89 #88CCBA #E06C5A #E06C5A #B8D49A #B8D49A
200  #B8D49A #B8D49A #F28B7A #F28B7A #F28B7A #B8D49A #B8D49A #B8D49A
208  #ECEABE #F28B7A #F28B7A #B8D49A #B8D49A #B8D49A #ECEABE #ECEABE
216  #F28B7A #F28B7A #B8D49A #B8D49A #ECEABE #ECEABE #ECEABE #ECEABE
224  #F28B7A #B8D49A #ECEABE #ECEABE #ECEABE #ECEABE #ECEABE #FCF6EB
232  #051914 #051914 #003527 #003527 #125B49 #125B49 #2E8B73 #2E8B73
240  #4CA991 #4CA991 #63B39B #63B39B #9AB87A #9AB87A #88CCBA #88CCBA
248  #B8D49A #B8D49A #C2EC89 #C2EC89 #ECEABE #ECEABE #FCF6EB #FCF6EB
```

</details>
