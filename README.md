# Quickshell bar

Copy this folder to `~/.config/quickshell/bar/` and run `qs -c bar`.
Autostart: `exec-once = qs -c bar` in hyprland.conf.

Theme: `qs ipc call theme toggle` (or `dark` / `light`).

## Files
- `shell.qml` – entry, one bar per screen, theme IPC
- `Theme.qml` – colors, font, sizes (edit here)
- `Bar.qml` – layout
- `Workspaces.qml` – 1–6, click or scroll to switch
- `ActiveWindow.qml` – app name + title
- `AppMenu.qml` + `Menus.qml` – global menu
- `Clock.qml` – `yyyy-MM-dd CW ww | hh:mm (TZ)`
- `Tray.qml` – tray items, volume, battery, collapse toggle

## Global menu
Wayland apps don't publish their menus to the shell, so menus are defined per app in
`Menus.qml` (keyed by app id from `hyprctl clients`). Each item sends the app's own
keyboard shortcut to the focused window with Hyprland's `sendshortcut`. Add apps there.

When @\vaxryy comes up with an idea, this can be improved. 

## Hyprland settings to match
```
general {
    gaps_in = 6
    gaps_out = 12
    border_size = 2
    col.active_border = rgb(0a84ff)
    col.inactive_border = rgba(ffffff2e)
}
decoration {
    rounding = 0
}
layerrule = blur, quickshell-bar
layerrule = ignorealpha 0.3, quickshell-bar
```
Layer rule syntax changes between Hyprland releases; check the wiki for your version.

## Notes
- Needs Berkeley Mono installed; set another family in `Theme.qml` otherwise.
- Volume/tray icons come from your icon theme; use one with light and dark symbolic
  variants (e.g. Adwaita, Papirus) so they read on both backgrounds.
