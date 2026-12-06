hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("SCRIPTS", "$HOME/.local/bin")
hl.env("LANG", "en_US.UTF-8")
hl.env("LC_ALL", "en_US.UTF-8")
hl.env("GTK_THEME", "Tokyo-Night")
hl.env("TERMINAL", "alacritty")
hl.env("GDK_SCALE", "1")
hl.env("QT_SCALE_FACTOR", "1")

-- The shell's own settings (VPN tunnels, UPS, wallpaper) are in
-- ~/.config/fanshell-qs/shell.conf, the same under every window manager.

-- Wayland first for the toolkits, as the oxwc session had it: Electron apps
-- (Discord) run natively instead of through XWayland, and Qt, GTK and
-- Firefox fall back to X11 only where there's no Wayland.
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("MOZ_ENABLE_WAYLAND", "1")
