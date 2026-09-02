-- See https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
        border_size = 1,
        gaps_workspaces = 50,

        no_focus_fallback = true,

        col = {
            active_border   = "rgba(7fc8ffff)",
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",

        snap = {
            enabled = true,
            window_gap = 4,
            monitor_gap = 5,
            respect_gaps = true,
        }
    },

    -- See https://wiki.hypr.land/Configuring/Variables/#decoration
    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.1,
        dim_around = 0.5,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 2,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
            new_optimizations = true,
            xray              = true,
            special           = false,
            -- popups = true,
            -- popups_ignorealpha = 0.2,
        },
    },

    animations = {
        enabled = true,
    },
})
