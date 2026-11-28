-- See https://wiki.hypr.land/Configuring/Variables/#misc
hl.config({
    misc = {
        disable_splash_rendering = true,
        force_default_wallpaper = false,
        disable_hyprland_logo   = true,
        focus_on_activate = true,
    },

    ecosystem = {
    no_donation_nag = true,
    },
})

hl.workspace_rule({ workspace = 1, persistent = true, default_name = "home" })
hl.workspace_rule({ workspace = 2, persistent = true, default_name = "dev" })
hl.workspace_rule({ workspace = 3, persistent = true, default_name = "web", layout = "scrolling" })
hl.workspace_rule({ workspace = 4, persistent = true, default_name = "media", layout = "master" })
