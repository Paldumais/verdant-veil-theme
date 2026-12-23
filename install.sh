#!/usr/bin/env bash
set -euo pipefail

die() { printf 'Verdant Veil: %s\n' "$*" >&2; exit 1; }

activate=true
restore=false
for arg in "$@"; do
  case "$arg" in
    --no-activate) activate=false ;;
    --restore) restore=true ;;
    -h|--help)
      echo "Usage: ./install.sh [--no-activate] [--restore]"
      echo "  --no-activate  Install without switching themes."
      echo "  --restore      Swap the installed theme with its most recent backup."
      exit 0 ;;
    *) die "Unknown option '$arg'. Run ./install.sh --help." ;;
  esac
done

(( EUID != 0 )) || die "Run this as your desktop user without sudo."
[[ ${HOME:-} == /* && $HOME != / ]] || die "Set HOME to your home directory."
if $activate && ! command -v omarchy-theme-set >/dev/null; then
  die "Cannot find omarchy-theme-set. Run inside Omarchy or use --no-activate."
fi

src=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
themes="$HOME/.config/omarchy/themes"
dest="$themes/verdant-cream"
history="$HOME/.config/omarchy/theme-backups/verdant-cream"
mkdir -p -- "$themes" "$history"
exec 8<"$history"
flock -n 8 || die "Another install is running."

[[ ! -L $dest && ( ! -e $dest || -d $dest ) ]] || die "Move the file or symlink at $dest first."
[[ ! -e $dest/.git && ! $src -ef $dest ]] || die "Keep the source checkout outside $dest."

if $restore; then
  shopt -s nullglob
  backups=("$history"/backup-*/)
  (( ${#backups[@]} )) || die "No backup found in $history."
  next=${backups[-1]%/}
  [[ -d $next && ! -L $next ]] || die "No backup found in $history."
else
  # Only the files used by Omarchy belong in the local theme.
  files=(
    colors.toml shell.toml hyprland.lua hyprland.conf hyprlock.conf
    neovim.lua btop.theme mako.ini walker.css waybar.css
    alacritty.toml ghostty.conf kitty.conf
    indexed/alacritty.toml indexed/ghostty.conf indexed/kitty.conf
    backgrounds/verdant.png preview.png
  )
  next=$(mktemp -d "$history/.stage-XXXXXX")
  trap 'rm -rf -- "$next"' EXIT
  for file in "${files[@]}"; do
    [[ -s $src/$file && -f $src/$file && ! -L $src/$file ]] || die "Missing or invalid file: $file"
    install -Dm644 -- "$src/$file" "$next/$file"
  done
  if [[ -d $dest ]] && diff -qr --no-dereference "$dest" "$next" >/dev/null; then
    echo "Verdant Veil is already up to date."
    rm -rf -- "$next"
    next=
  fi
  # After an exchange, the staging path holds the user's previous theme.
  trap - EXIT
fi

if [[ -n $next ]]; then
  if [[ -d $dest ]]; then
    mv -T --exchange -- "$next" "$dest"
    if ! $restore; then
      backup="$history/backup-$(date -u +%Y%m%d-%H%M%S-%N)-${next##*-}"
      mv -T -- "$next" "$backup" || die "Previous installation remains in $next."
      next=$backup
    fi
    printf 'Previous installation saved in %s\n' "$next"
  else
    mv -T --no-copy -- "$next" "$dest"
  fi
  printf 'Installed Verdant Veil in %s\n' "$dest"
fi

if $activate; then
  if ! omarchy-theme-set verdant-cream 8<&-; then
    if [[ -n $next && -d $next ]]; then
      mv -T --exchange -- "$next" "$dest"
      # A failed update shouldn't displace the last working backup.
      if ! $restore; then mv -T -- "$next" "$history/.failed-${next##*/}"; fi
      die "Activation failed. Restored the previous files. Reselect your theme in Omarchy."
    fi
    die "Activation failed. Retry with: omarchy-theme-set verdant-cream"
  fi
  echo "Verdant Veil is active. Restart any open Neovim sessions."
else
  echo "Activate later with: omarchy-theme-set verdant-cream"
fi
