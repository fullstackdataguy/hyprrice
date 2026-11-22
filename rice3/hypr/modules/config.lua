-- ============================================================================
-- Rice3: Arctic — Core Configuration
-- Frosted glass nordic theme
-- ============================================================================

-- ── Environment Variables ─────────────────────────────────────────────────
hl.config({
    env = {
        { name = "XCURSOR_SIZE",           value = "24" },
        { name = "QT_QPA_PLATFORM",        value = "wayland;xcb" },
        { name = "QT_QPA_PLATFORMTHEME",   value = "qt6ct" },
        { name = "QT_WAYLAND_DISABLE_WINDOWDECORATION", value = "1" },
        { name = "GDK_BACKEND",            value = "wayland,x11,*" },
        { name = "SDL_VIDEODRIVER",         value = "wayland" },
        { name = "CLUTTER_BACKEND",        value = "wayland" },
        { name = "XDG_CURRENT_DESKTOP",    value = "Hyprland" },
        { name = "XDG_SESSION_TYPE",       value = "wayland" },
        { name = "XDG_SESSION_DESKTOP",    value = "Hyprland" },
        { name = "MOZ_ENABLE_WAYLAND",     value = "1" },
    },
})

-- ── Monitor ───────────────────────────────────────────────────────────────
hl.config({
    monitor = {
        { name = "HDMI-A-1", resolution = "1920x1080@60", position = "0x0", scale = 1 },
    },
})

-- ── General ───────────────────────────────────────────────────────────────
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        ["col.active_border"] = "rgba(89b4faee) rgba(cba6f7ee) 45deg",
        ["col.inactive_border"] = "rgba(31345088)",
        layout = "dwindle",
        allow_tearing = false,
    },
})

-- ── Decoration (Heavy frosted glass) ─────────────────────────────────────
hl.config({
    decoration = {
        rounding = 14,
        active_opacity = 0.92,
        inactive_opacity = 0.82,
        dim_inactive = true,
        dim_strength = 0.12,

        shadow = {
            enabled = true,
            range = 20,
            render_power = 2,
            ["color"] = "rgba(89b4fa18)",
        },

        blur = {
            enabled = true,
            size = 12,
            passes = 4,
            vibrancy = 0.3,
            noise = 0.015,
            contrast = 1.0,
            brightness = 1.05,
        },
    },
})

-- ── Input ─────────────────────────────────────────────────────────────────
hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            drag_lock = false,
        },
    },
})

-- ── Dwindle ───────────────────────────────────────────────────────────────
hl.config({
    dwindle = {
        pseudotile = true,
        preserve_split = true,
        force_split = 2,
    },
})

-- ── Misc ──────────────────────────────────────────────────────────────────
hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        vrr = 0,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },
})

-- ── XWayland ──────────────────────────────────────────────────────────────
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})
