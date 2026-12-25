# Omarchy dotfiles

My Omarchy 4.6.3 setup uses Hyprland, Last Horizon, Foot, Brave, Neovim and Voxtype. Active settings live under .config and .local. The archive/hypr directory preserves the older Hyprland configuration for reference.

| Shortcut | Action |
| --- | --- |
| Super + Shift + F | Open Nautilus |
| Super + Alt + Shift + F | Open the current terminal directory in Nautilus |
| Super + C | Capture a region |
| Super + Shift + W | Open Typora |
| Super + Q | Close the window |

## Restore

Run these commands on an existing Omarchy installation from the repository root.

~~~bash
omarchy pkg add $(cat packages.txt)
omarchy theme set "Last Horizon"
./restore.sh
hyprctl reload
xdg-mime query default inode/directory
~~~

The script backs up existing files under a new ~/.dotfiles-backup.* directory before replacing them. It skips an existing Git configuration so you can merge the aliases and preferences with your identity. Check the backup for private shell exports, browser extensions and personal Compose shortcuts. Keep local shell exports in ~/.zshrc.local. Add personal Compose shortcuts to ~/.XCompose locally.

## Nautilus file dialogs

The folder default and browser file dialogs have separate settings. The Hyprland portal configuration selects the Nautilus chooser for Open and Save with GTK as a fallback. The user service loads the installed portal descriptors and the Nautilus descriptor at startup. The D-Bus helper starts Nautilus on the first request so it can initialize after the portal is ready. This setup uses python-gobject and the system Python interpreter.

Log out and back in after restoring the files to load the service overrides. The folder default should be org.gnome.Nautilus.desktop. The dock and both Hyprland file shortcuts also use Nautilus.

The bar uses the plugins listed in plugins.txt, with their upstream URLs and revisions. Install them under ~/.config/omarchy/plugins/<id> and install Voxtype for the dictation widget. The AppImage menu uses [Omarchy AppImage Installer](https://github.com/raavail-lasso/Omarchy-AppImage-Installer). The Zsh configuration uses Oh My Zsh, zsh-autosuggestions and zsh-syntax-highlighting. The Aether palette lives under .config/aether/theme.

The monitor settings target DP-3 at 1.6× and use 1.35× as a fallback. The audio setup targets a Realtek ALC887. The local model service requires llama.cpp and model files in ~/.local/share/llm/models. Review hardware-specific settings before enabling services on a different machine.
