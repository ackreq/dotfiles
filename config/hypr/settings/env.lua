-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

-- hl.env("GDK_SCALE", "2")
-- hl.env("GDK_DPI_SCALE", "1.5")

hl.env("BROWSER", "google-chrome-stable")
hl.env("TERMINAL", "alacritty")
hl.env("EDITOR", "nvim")
hl.env("PAGER", "bat")

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")
