hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("MOZ_ENABLE_WAYLAND", "1")

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
    input = { kb_layout = "us", follow_mouse = 1, sensitivity = 0, touchpad = { natural_scroll = true } },
    dwindle = { preserve_split = true, force_split = 2 },
    misc = {
        disable_hyprland_logo = true, disable_splash_rendering = true, force_default_wallpaper = 0,
        mouse_move_enables_dpms = true, key_press_enables_dpms = true,
    },
    xwayland = { force_zero_scaling = true },
})
