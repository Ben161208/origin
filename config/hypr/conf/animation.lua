----------------
---Animations---
----------------

hl.curve("easeSteady", { type = "bezier", points = { { 0.43, 0.00 }, { 0.55, 1.00 } } })
hl.curve("fadeIn", { type = "bezier", points = { { 0.43, 0.00 }, { 1.00, 0.55 } } })
hl.curve("fadeOut", { type = "bezier", points = { { 1.00, 0.55 }, { 0.43, 0.00 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 6, bezier = "easeSteady", style = "slide" })

hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "fadeIn", style = "fade" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "fadeOut", style = "fade" })
