-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Close window with SUPER+Q instead of the default SUPER+W.
hl.unbind("SUPER + W")
o.rebind("SUPER + Q", "Close window", hl.dsp.window.close())

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

-- Personal shortcuts recovered from the earlier Hyprland configuration.
o.rebind("SUPER + SHIFT + F", "File manager", { launch = "env -u GDK_BACKEND nautilus --new-window" })
o.rebind("SUPER + ALT + SHIFT + F", "File manager (cwd)", {
  launch = [[env -u GDK_BACKEND nautilus --new-window "$(omarchy-cmd-terminal-cwd)"]]
})
o.rebind("SUPER + SHIFT + W", "Typora", { launch = "typora --enable-wayland-ime" })
o.rebind("SUPER + C", "Screenshot of region", "omarchy-capture-screenshot region")

-- Everyday apps and project folders
o.bind("SUPER + E", "Files", { launch = "env -u GDK_BACKEND nautilus --new-window" })
o.bind("SUPER + P", "Projects", { launch = [[env -u GDK_BACKEND nautilus --new-window "$HOME/Projects"]] })
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
o.bind("SUPER + W", "WhatsApp", { webapp = "https://web.whatsapp.com/", focus = true })
o.bind("SUPER + SHIFT + H", "GitHub", { webapp = "https://github.com/", focus = true })
o.bind("SUPER + SHIFT + V", "VS Code (current directory)", {
  launch = [[code --reuse-window "$(omarchy-cmd-terminal-cwd)"]]
})

-- In a terminal, carry its directory into the new session.
o.bind("SUPER + SHIFT + R", "Lazygit (current directory)", "omarchy-launch-terminal lazygit")
o.bind("SUPER + SHIFT + Z", "Codex (current directory)", "omarchy-launch-terminal omarchy-agent --inline --agent codex")
o.bind("SUPER + SHIFT + L", "Claude Code (current directory)", "omarchy-launch-terminal omarchy-agent --inline --agent claude")
o.bind("SUPER + SHIFT + U", "System monitor", { tui = "btop", focus = true })

-- Pause or resume the live wallpaper without changing the theme.
o.bind("SUPER + ALT + W", "Toggle wallpaper motion", [[
  if owe status | jq -e '.manual_pause' >/dev/null; then owe resume; else owe pause; fi
]])

o.bind("SUPER + ALT + T", "My themes", { menu = "personal-themes" })
