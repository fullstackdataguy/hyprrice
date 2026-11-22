-- ============================================================================
-- Rice1: Void — Autostart
-- ============================================================================

hl.on("hyprland.start", function()
    -- Wallpaper daemon
    hl.exec_cmd("swww-daemon")

    -- Desktop shell (Quickshell)
    hl.exec_cmd("quickshell")

    -- Notifications
    hl.exec_cmd("dunst")

    -- Idle daemon
    hl.exec_cmd("hypridle")

    -- Polkit authentication agent
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")

    -- XDG Desktop Portal
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user start xdg-desktop-portal-hyprland")
end)
