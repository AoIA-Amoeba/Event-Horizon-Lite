-- =====================================================================
-- Event Horizon Lite — extra overrides
-- Loaded from hyprland.lua via dofile().
-- =====================================================================

local home = os.getenv("HOME")

-- --- Eye candy -------------------------------------------------------
hl.config({
    decoration = {
        dim_inactive = true,
        dim_strength = 0.15,

        shadow = {
            enabled      = true,
            range        = 18,
            render_power = 3,
            color        = 0x55000000,
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            vibrancy          = 0.2,
            new_optimizations = true,
            ignore_opacity    = true,
        },
    },
})

-- --- Lock the session when the lid closes ----------------------------
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("loginctl lock-session"), { locked = true })

-- --- Native scratchpads ----------------------------------------------
hl.window_rule({
    name      = "scratch-term",
    match     = { class = "^scratch-term$" },
    workspace = "special:S-term silent",
    float     = true,
    size      = "60% 60%",
    center    = true,
})
hl.window_rule({
    name      = "scratch-btop",
    match     = { class = "^scratch-btop$" },
    workspace = "special:S-btop silent",
    float     = true,
    size      = "70% 70%",
    center    = true,
})
hl.window_rule({
    name      = "scratch-music",
    match     = { class = "^scratch-music$" },
    workspace = "special:S-music silent",
    float     = true,
    size      = "60% 60%",
    center    = true,
})

-- --- Battery guard (hibernate/suspend at critical level) ------------
-- Already started from hyprland.lua; keep the script path here so the
-- rule is easy to find.
