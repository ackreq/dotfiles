-- -----------------------------------------------------
-- ▄▀█ █▄░█ █ █▀▄▀█ ▄▀█ ▀█▀ █ █▀█ █▄░█
-- █▀█ █░▀█ █ █░▀░█ █▀█ ░█░ █ █▄█ █░▀█
--
-- name "Eclipse"
-- -----------------------------------------------------

-- Custom curves
hl.curve("shot",          { type = "bezier", points = { {0.2, 1},    {0.3, 1}    } })
hl.curve("swipe",         { type = "bezier", points = { {0.6, 0},    {0.4, 1}    } })
hl.curve("bounce",        { type = "bezier", points = { {0.1, 1.1},  {0.3, 1.1}  } })
hl.curve("easeInOutExpo", { type = "bezier", points = { {0.87, 0},   {0.13, 1}   } })

-- Windows
hl.animation({ leaf = "windows",     enabled = true, speed = 5, bezier = "bounce", style = "popin 80%" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 5, bezier = "bounce", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 5, bezier = "swipe",  style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "shot",   style = "slide"     })

-- Fade
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 4, bezier = "easeInOutExpo" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 4, bezier = "easeInOutExpo" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 4, bezier = "easeInOutExpo" })

-- Workspaces
hl.animation({ leaf = "workspaces",    enabled = true, speed = 5, bezier = "shot", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 5, bezier = "shot", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 5, bezier = "shot", style = "slide" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 4, bezier = "bounce", style = "slide" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 4, bezier = "bounce", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "swipe",  style = "slide" })