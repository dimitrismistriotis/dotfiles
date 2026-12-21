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
-- QT_IM_MODULE=wayland: Fcitx's DBus Qt module never got the Greek layout.
o.bind("SUPER + SHIFT + G", "Telegram", { launch = "env QT_IM_MODULE=wayland Telegram" })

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

-- Alt + Shift toggles gb <-> gr. Both layouts live in Fcitx 5
-- (~/.config/fcitx5/profile); Hyprland only knows "gb" (see hypr/input.lua).
--
-- Since Omarchy 4.6 every key goes through Fcitx's input-method grab, so the
-- old `release = true` binds running `hyprctl switchxkblayout` fired only now
-- and then, and a Fcitx hotkey only works when a text field has focus.
-- Hyprland checks binds before handing keys to Fcitx, so these fire on the
-- PRESS of the second key and tell Fcitx to switch.
--
-- Keycodes: 50 = Left Shift, 62 = Right Shift, 64 = Left Alt (Right Alt is
-- AltGr, left alone). Each key is bound with and without its own modifier in
-- the mask, since whether the key being pressed already counts is not
-- guaranteed; only one of each pair can match a given press.
-- Tradeoff: Alt + Shift + <key> chords in apps also flip the layout.
local switch_layout = table.concat({
  -- One press can reach Hyprland twice (the physical key, then Fcitx's
  -- virtual keyboard replaying it), which flipped to Greek and straight back.
  -- Ignore a second trigger within 300 ms.
  'f="$XDG_RUNTIME_DIR/hypr-layout-switch"; now=$(date +%s%3N);',
  '[ $(( now - $(cat "$f" 2>/dev/null || echo 0) )) -lt 300 ] && exit 0; echo "$now" > "$f";',
  '[ "$(fcitx5-remote -n)" = keyboard-gr ] && fcitx5-remote -s keyboard-gb || fcitx5-remote -s keyboard-gr',
}, " ")

for _, keys in ipairs({
  "ALT + code:50", "ALT + SHIFT + code:50",
  "ALT + code:62", "ALT + SHIFT + code:62",
  "SHIFT + code:64", "ALT + SHIFT + code:64",
}) do
  o.bind(keys, "Switch keyboard layout", switch_layout)
end

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
