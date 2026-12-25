-- rice2: look and feel only
-- ── General ───────────────────────────────────────────────────────────────
hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 3,
        col = {
            active_border = { colors = { "rgba(8fbc5aee)", "rgba(d4a053ee)" }, angle = 45 },
            inactive_border = "rgba(3a403588)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },
})

-- ── Decoration ────────────────────────────────────────────────────────────
hl.config({
    decoration = {
        rounding = 12,
        active_opacity = 0.95,
        inactive_opacity = 0.88,
        dim_inactive = true,
        dim_strength = 0.1,

        shadow = {
            enabled = true,
            range = 16,
            render_power = 2,
            color = "rgba(1a1e1844)",
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            vibrancy = 0.15,
            noise = 0.01,
            contrast = 1.0,
            brightness = 1.0,
        },
    },
})

hl.config({ animations = { enabled = true } })
hl.curve("organic", { type = "bezier", points = { {0.22, 1.0}, {0.36, 1.0} } })
hl.curve("grow", { type = "bezier", points = { {0.05, 0.7}, {0.1, 1.0} } })
hl.curve("sway", { type = "bezier", points = { {0.4, 0.0}, {0.2, 1.0} } })
hl.animation({ leaf = "windows", enabled = true, speed = 4.0, bezier = "organic", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "organic", style = "popin 80%" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.5, bezier = "grow" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.0, bezier = "grow" })
hl.animation({ leaf = "border", enabled = true, speed = 6.0, bezier = "sway" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 10.0, bezier = "organic", style = "loop" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.0, bezier = "organic", style = "slide" })
hl.window_rule({ match = { class = "^(cava)$" }, opacity = "0.92 0.85" })
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.92 0.88" })
hl.window_rule({ match = { class = "^(Rofi)$" }, opacity = "0.88 0.82" })
