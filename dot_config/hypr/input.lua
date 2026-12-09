-- Personal input overrides for Omarchy 4 ("Quarto").
-- Loaded by ~/.config/hypr/hyprland.lua via require("hypr.input"), after
-- Omarchy's defaults, so the keys set here win.
--
-- NOTE: the old ~/.config/hypr/input.conf is dead under Quarto. Nothing
-- sources .conf files any more; only the .lua files are required.

hl.config({
  input = {
    -- UK only here. Greek lives in Fcitx 5 (~/.config/fcitx5/profile, as
    -- keyboard-gr). Alt + Shift is a Hyprland bind in hypr/bindings.lua that
    -- tells Fcitx to switch.
    --
    -- Since Omarchy 4.6 Fcitx sits between the keyboard and Hyprland: its
    -- virtual keyboard is Hyprland's main keyboard, and it sets the keymap
    -- itself. The old setup (kb_layout = "gb,gr" + release binds running
    -- `hyprctl switchxkblayout`) needed several presses because the Alt/Shift
    -- releases went through Fcitx's grab and the bind often never saw them.
    --
    -- Hyprland still resolves keybindings against "gb", so SUPER + <letter>
    -- keeps working while typing Greek.
    kb_layout = "gb",

    -- compose:caps                -> Caps Lock acts as the compose key (Omarchy default)
    -- shift:both_capslock_cancel  -> both Shifts together = Caps Lock (Omarchy default)
    kb_options = "compose:caps,shift:both_capslock_cancel",
  },
})
