-- ============================================================================
-- Rice1: Void — Animations (Cyberpunk)
-- Sharp, glitchy, fast — digital dystopia feel
-- ============================================================================

hl.config({
    animations = {
        enabled = true,

        bezier = {
            { name = "cyber",  points = { 0.05, 0.9, 0.1, 1.05 } },
            { name = "glitch", points = { 0.33, 1.0, 0.68, 1.0 } },
            { name = "neon",   points = { 0.0, 1.2, 0.2, 1.0 } },
        },

        animation = {
            { name = "windows",     bezier = "cyber",  duration_ms = 300, style = "slide" },
            { name = "windowsOut",  bezier = "glitch", duration_ms = 200, style = "slide" },
            { name = "fade",        bezier = "glitch", duration_ms = 250 },
            { name = "fadeOut",     bezier = "glitch", duration_ms = 200 },
            { name = "border",      bezier = "neon",   duration_ms = 500 },
            { name = "borderangle", bezier = "cyber",  duration_ms = 800, style = "loop" },
            { name = "workspaces",  bezier = "cyber",  duration_ms = 350, style = "slidevert" },
        },
    },
})
