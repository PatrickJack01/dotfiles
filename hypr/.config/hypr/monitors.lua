-- Monitor rules for all setups, matched by description (not port name).
-- Hyprland applies only the rules of monitors that are connected, and
-- re-applies them on hotplug, so no profile switching is needed.
-- Get descriptions with: hyprctl monitors | grep -E "^Monitor|description"
-- Positions are relative to the laptop panel at 0x0 (logical pixels).

-- Laptop panel (2880x1800 @ scale 2 = 1440x900 logical)
hl.monitor({ output = "eDP-1", mode = "2880x1800@60.00", position = "0x0", scale = 2 })

-- Setup 1: LG (left) | PA249 (middle) | laptop (right)
hl.monitor({ output = "desc:Ancor Communications Inc PA249 G6LMQS080200", mode = "1920x1200@59.95", position = "-1920x-224", scale = 1 })
hl.monitor({ output = "desc:LG Electronics L1953TR 0x0001F06B",            mode = "1280x1024@60.02", position = "-3200x-64",  scale = 1 })

-- Setup 2: laptop (left) | BenQ ...585 (middle) | BenQ ...879 (right)
hl.monitor({ output = "desc:BNQ BenQ BL2405 51F01585SL0", mode = "1920x1080@60.00", position = "1440x0", scale = 1 })
hl.monitor({ output = "desc:BNQ BenQ BL2405 51F01879SL0", mode = "1920x1080@60.00", position = "3360x0", scale = 1 })

-- Setup 3: laptop (left) | Philips 27M1N3200V (middle) | Philips 273V7 (right), via Dell dock
hl.monitor({ output = "desc:Philips Consumer Electronics Company 27M1N3200V UK02149009223", mode = "1920x1080@165.00", position = "1440x0", scale = 1 })
hl.monitor({ output = "desc:Philips Consumer Electronics Company PHL 273V7 UHB1713007150",  mode = "1920x1080@60.00", position = "3360x0", scale = 1 })

-- Fallback for any unknown monitor (projectors, new setups): preferred mode, placed to the right
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })


-- Screen mirroring (toggle with SUPER + SHIFT + P, see hyprland.lua)
-- On:  every external monitor mirrors the laptop panel (set at runtime by connector name,
--      because desc: rules are not applied at runtime).
-- Off: reload the config, which re-applies the rules above and clears the mirror.
-- For a monitor that should ALWAYS mirror, add a rule like:
--   hl.monitor({ output = "desc:<description>", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })
function toggle_mirror()
    local mirrored = false
    -- all = true: mirrored monitors are hidden from the default list
    for _, m in ipairs(hl.get_monitors({ all = true })) do
        if m.is_mirror then mirrored = true end
    end

    if mirrored then
        hl.dispatch(hl.dsp.reload_config())
        return
    end

    for _, m in ipairs(hl.get_monitors()) do
        if m.name ~= "eDP-1" then
            hl.monitor({ output = m.name, mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })
        end
    end
end
