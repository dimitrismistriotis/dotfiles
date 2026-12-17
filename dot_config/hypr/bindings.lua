-- Personal keybinding overrides for Omarchy 4 ("Quarto").
-- Loaded by ~/.config/hypr/hyprland.lua via require("hypr.bindings"), after
-- Omarchy's defaults.
--
-- Ported from the old dot_config/hypr/bindings.conf, which Quarto no longer
-- reads (nothing sources .conf any more; only the .lua files are required).
--
-- Anything that merely restated an Omarchy default was dropped in the port --
-- Super+Return, Super+Shift+B/F/N/A/E/Y/X, Super+Shift+D (lazydocker) and the
-- HEY/WhatsApp/Google Messages web apps all still work without being repeated
-- here. Only genuine divergences from the defaults live below.
--
-- To change a key Omarchy already binds, hl.unbind() it first, then rebind.
-- See the current set with: omarchy menu keybindings --print

-- Activity monitor. No Omarchy default on this key, so no unbind needed.
o.bind("SUPER + SHIFT + T", "Activity", { tui = "btop" })

-- Obsidian, with software rendering and Wayland IME.
hl.unbind("SUPER + SHIFT + O")
o.bind("SUPER + SHIFT + O", "Obsidian", {
  launch = "obsidian -disable-gpu --enable-wayland-ime",
  focus = "^obsidian$",
})

-- Typora in place of Omawrite.
hl.unbind("SUPER + SHIFT + W")
o.bind("SUPER + SHIFT + W", "Typora", { launch = "typora --enable-wayland-ime" })

-- Telegram in place of Signal.
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "Telegram", { launch = "Telegram" })

-- Chromium in place of the HEY calendar web app.
hl.unbind("SUPER + SHIFT + C")
o.bind("SUPER + SHIFT + C", "Chromium", { launch = "chromium" })

-- PyCharm in place of Google Photos.
-- Anchored to the window class: a bare "pycharm" also matches window titles,
-- so any browser tab or terminal mentioning PyCharm got focused instead.
hl.unbind("SUPER + SHIFT + P")
o.bind("SUPER + SHIFT + P", "PyCharm", { launch = "pycharm", focus = "^jetbrains-pycharm$" })

-- Lollypop in place of Spotify.
hl.unbind("SUPER + SHIFT + M")
o.bind("SUPER + SHIFT + M", "Music", { launch = "lollypop", focus = "lollypop" })

-- hyprwhspr speech-to-text: press once to start, again to stop.
-- Installed by `yay -S hyprwhspr` (see arch_additional in the Makefile).
o.bind("SUPER + ALT + D", "Speech-to-text", "/usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record")

-- Alt + Shift cycles the keyboard layout (gb <-> gr, set in hypr/input.lua).
--
-- Done here rather than with xkb's grp:alt_shift_toggle, which is unusable
-- alongside shift:both_capslock_cancel -- see the comment in hypr/input.lua.
--
-- Fires on the key-DOWN of whichever of the two is pressed second. This used to
-- be a `release = true` bind, but since Hyprland 0.57 a release bind only fires
-- if its press matched too, and a quick tap never matched -- the switch needed
-- Shift held past repeat_delay (250ms) to register. (2026-12-07)
--
-- Whether the pressed modifier counts in its own modmask is not something to
-- rely on, so both forms are bound; only one can match a given keypress, and
-- the first key of the pair matches neither, so it toggles exactly once.
-- Tradeoff: Alt + Shift + <key> chords in apps also flip the layout.
--
-- Keycodes, not keysyms: shift:both_capslock_cancel makes <LFSH> resolve to
-- Caps_Lock at level 2, so by the time Shift is released with Shift held its
-- keysym is no longer Shift_L and a "ALT + SHIFT + Shift_L" bind never fires.
--   code:50 = Left Shift, code:62 = Right Shift, code:64 = Left Alt.
-- Right Alt is left out on purpose -- it is ISO_Level3_Shift (AltGr) and is
-- needed for composing.
--
-- "all" rather than "current": the Keychron V3 Max registers as several
-- keyboard devices and each keeps its own layout index, so switching only the
-- active one leaves the rest behind.
local switch_layout = "hyprctl switchxkblayout all next"

-- Shift pressed while Alt is held.
o.bind("ALT + code:50", "Switch keyboard layout", switch_layout)
o.bind("ALT + code:62", "Switch keyboard layout", switch_layout)
o.bind("ALT + SHIFT + code:50", "Switch keyboard layout", switch_layout)
o.bind("ALT + SHIFT + code:62", "Switch keyboard layout", switch_layout)
-- Alt pressed while Shift is held.
o.bind("SHIFT + code:64", "Switch keyboard layout", switch_layout)
o.bind("ALT + SHIFT + code:64", "Switch keyboard layout", switch_layout)

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
