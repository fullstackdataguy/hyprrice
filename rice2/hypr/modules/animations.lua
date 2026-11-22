-- ============================================================================
-- Rice2: Forest — Animations (Organic)
-- Smooth, natural, growing — like branches swaying
-- ============================================================================

hl.config({
    animations = {
        enabled = true,

        bezier = {
            { name = "organic", points = { 0.22, 1.0, 0.36, 1.0 } },
            { name = "grow",    points = { 0.05, 0.7, 0.1, 1.0 } },
            { name = "sway",    points = { 0.4, 0.0, 0.2, 1.0 } },
        },

        animation = {
            { name = "windows",     bezier = "organic", duration_ms = 400, style = "popin 80%" },
            { name = "windowsOut",  bezier = "organic", duration_ms = 350, style = "popin 80%" },
            { name = "fade",        bezier = "grow",    duration_ms = 350 },
            { name = "fadeOut",     bezier = "grow",    duration_ms = 300 },
            { name = "border",      bezier = "sway",    duration_ms = 600 },
            { name = "borderangle", bezier = "organic", duration_ms = 1000, style = "loop" },
            { name = "workspaces",  bezier = "organic", duration_ms = 400, style = "slide" },
        },
    },
})
