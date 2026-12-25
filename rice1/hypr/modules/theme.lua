-- rice1: look and feel only
-- ── General ───────────────────────────────────────────────────────────────
hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(00f0ffee)", "rgba(7b2ff7ee)" }, angle = 45 },
            inactive_border = "rgba(2a2a3e88)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },
})

-- ── Decoration ────────────────────────────────────────────────────────────
hl.config({
    decoration = {
        rounding = 8,
        active_opacity = 0.95,
        inactive_opacity = 0.85,
        dim_inactive = true,
        dim_strength = 0.15,

        shadow = {
            enabled = true,
            range = 12,
            render_power = 3,
            color = "rgba(00f0ff22)",
        },

        blur = {
            enabled = true,
            size = 10,
            passes = 3,
            vibrancy = 0.17,
            noise = 0.02,
            contrast = 1.1,
            brightness = 0.9,
        },
    },
})

hl.config({ animations = { enabled = true } })
hl.curve("cyber", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.curve("glitch", { type = "bezier", points = { {0.33, 1.0}, {0.68, 1.0} } })
hl.curve("neon", { type = "bezier", points = { {0.0, 1.2}, {0.2, 1.0} } })
hl.animation({ leaf = "windows", enabled = true, speed = 3.0, bezier = "cyber", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.0, bezier = "glitch", style = "slide" })
hl.animation({ leaf = "fade", enabled = true, speed = 2.5, bezier = "glitch" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.0, bezier = "glitch" })
hl.animation({ leaf = "border", enabled = true, speed = 5.0, bezier = "neon" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8.0, bezier = "cyber", style = "loop" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "cyber", style = "slidevert" })
hl.window_rule({ match = { class = "^(cava)$" }, opacity = "0.9 0.8" })
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.9 0.85" })
hl.window_rule({ match = { class = "^(Rofi)$" }, opacity = "0.85 0.8" })
