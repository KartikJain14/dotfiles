#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
backup=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
echo "Backup directory $backup"
git ls-files -z -- .config .local .bashrc .bash_profile .bash_logout .profile .zshrc .XCompose |
  while IFS= read -r -d '' path; do
    target="$HOME/$path"
    if [[ -e "$target" || -L "$target" ]]; then
      if [[ "$path" == .config/git/config ]]; then
        echo "Merge Git preferences with your existing identity in $target"
        continue
      fi
      mkdir -p "$backup/$(dirname "$path")"
      cp -a "$target" "$backup/$path"
    fi
    mkdir -p "$(dirname "$target")"
    tmp=$(mktemp "$(dirname "$target")/.dotfile.XXXXXXXX")
    if [[ "$path" == *.desktop || "$path" == .local/share/dbus-1/services/*.service || "$path" == .config/gtk-3.0/bookmarks ]]; then
      sed "s|/home/jkartik/|$HOME/|g" "$path" >"$tmp"
    else
      cat "$path" >"$tmp"
    fi
    chmod --reference="$path" "$tmp"
    mv -T "$tmp" "$target"
  done

# Restore the stock media from the local Omarchy packages.
for manifest in .config/omarchy/themes/*/backgrounds.txt; do
  while read -r stock image; do
    source="/usr/share/omarchy/themes/$stock/backgrounds/$image"
    target="$HOME/$(dirname "$manifest")/backgrounds/$image"
    if [[ ! -e "$target" ]]; then
      install -D -m 644 "$source" "$target"
    fi
  done < "$manifest"
done
