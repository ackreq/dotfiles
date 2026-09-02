-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input

hl.config({
    input = {
        kb_layout  = "us, ir",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:alt_caps_toggle",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity = 0.4,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
        
    gestures = {
        workspace_swipe_distance = 700,
        workspace_swipe_cancel_ratio = 0.2,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = true,
    }

    -- fingers = 3,
    -- direction = "swipe",
    -- action = "move",

    -- fingers = 2,
    -- direction = "pinch",
    -- action = "float",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})
