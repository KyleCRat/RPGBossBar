local _, addon = ...

local anchor_points = {
    BOTTOM = true,
    BOTTOMLEFT = true,
    BOTTOMRIGHT = true,
    CENTER = true,
    LEFT = true,
    RIGHT = true,
    TOP = true,
    TOPLEFT = true,
    TOPRIGHT = true,
}

local blend_modes = {
    ADD = true,
    ALPHAKEY = true,
    BLEND = true,
    DISABLE = true,
    MOD = true,
}

local font_outlines = {
    [""] = true,
    OUTLINE = true,
    THICKOUTLINE = true,
    OUTLINESLUG = true,
    MONOCHROMEOUTLINE = true,
    MONOCHROMETHICKOUTLINE = true,
}

-- The settings menu and saved profiles use these positions as bit indices.
-- Append new classifications without reordering existing ones.
addon.nameplateClassifications = {
    {
        key = "elite",
        name = "Elite",
        tooltip = "Stronger than a normal enemy, but not necessarily a boss. Many regular dungeon enemies are elites.",
    },
    {
        key = "worldboss",
        name = "World Boss",
        tooltip = "An enemy WoW lists as a World Boss. This checks the enemy's type, not whether you are outdoors.",
    },
    {
        key = "rareelite",
        name = "Rare Elite",
        tooltip = "A rare enemy with elite strength. Select this to show rare elites without including ordinary elites.",
    },
    {
        key = "rare",
        name = "Rare",
        tooltip = "A rare enemy without elite status. Rare elites have their own option.",
    },
    {
        key = "normal",
        name = "Normal",
        tooltip = "A regular enemy with no rare or elite rank.",
    },
    {
        key = "trivial",
        name = "Trivial",
        tooltip = "An enemy WoW rates as little threat. This checks its listed type rather than comparing its level to yours.",
    },
    {
        key = "minus",
        name = "Minor",
        tooltip = "A weaker-than-normal enemy. WoW calls this the minus type and can show it with a simplified nameplate.",
    },
    {
        key = "boss",
        name = "Game-Identified Boss",
        tooltip = "WoW marks this enemy as a boss, even if its listed type is Elite or Normal. This can show a dungeon boss without showing the other elites around it.",
        nameplateOnly = true,
    },
}
addon.bossClassifications = {}
local classificationBits = {}
addon.classificationBits = classificationBits
for index, option in ipairs(addon.nameplateClassifications) do
    option.index = index
    classificationBits[option.key] = bit.lshift(1, index - 1)
    if not option.nameplateOnly then
        table.insert(addon.bossClassifications, option)
    end
end

addon.db_defaults = {
    frame = {
        track_target = false,
        max_frames = 5,
        boss_classifications = bit.bor(
            classificationBits.elite,
            classificationBits.worldboss,
            classificationBits.rareelite,
            classificationBits.rare
        ),
        track_nearby = true,
        nameplate_classifications = bit.bor(
            classificationBits.boss,
            classificationBits.worldboss,
            classificationBits.rareelite,
            classificationBits.rare
        ),
        hide_blizzard_boss_frames = false,
        width = 1100,
        height = 38,
        vertical = false,
        vertical_offset = 36,
        vertical_secondary_scale = 0.85,
        vertical_secondary_width = 1,
        background_color = { r = 0, g = 0, b = 0, a = 0.8 },
        border = {
            texture = "Interface\\AddOns\\RPGBossBar\\media\\art\\dragonriding_sgvigor_border_dark.tga",
            color = { r = 1, g = 1, b = 1, a = 1 },
            size = 32,
            offset = 4,
        },
        position = {
            x = 0,
            y = -70,
            point = "TOP",
            relative_point = "TOP",
        },
    },
    health = {
        font = {
            enabled = true,
            font = "Interface\\AddOns\\RPGBossBar\\media\\fonts\\Metamorphous-Regular.ttf",
            size = 20,
            outline = "OUTLINESLUG",
            color = { r = 1, g = 1, b = 1, a = 1 },
            offset = {
                y = 0,
            },
        },
        percent_font = {
            enabled = true,
            disable_above = 3,
            outline = "OUTLINESLUG",
            offset = {
                x = -24,
            },
        },
        texture = {
            atlas = true,
            texture = false,
            atlas_texture = "Unit_Priest_Insanity_Fill",
            desaturated = false,
            color = { r = 1, g = 1, b = 1, a = 1 },
        },
        spark = {
            atlas = "GarrMission_EncounterBar-Spark",
            color = { r = 229 / 255, g = 167 / 255, b = 255 / 255, a = 1 },
            blend_mode = "ADD",
            width = 10,
            height_multi = 2.3,
        },
    },
    name = {
        enabled = true,
        offset = {
            y = 2,
        },
        font = {
            font = "Interface\\AddOns\\RPGBossBar\\media\\fonts\\Metamorphous-Regular.ttf",
            size = 32,
            outline = "THICKOUTLINE",
            color = { r = 1, g = 1, b = 1, a = 1 },
        },
    },
    power = {
        enabled = true,
        percent_width = 80,
        height = 12,
        offset_y = 0,
        texture = "Interface\\Buttons\\WHITE8X8",
        color = { r = 1, g = 1, b = 0, a = 1 },
        hide_above = 3,
        border = {
            texture = "Interface\\AddOns\\RPGBossBar\\media\\art\\dragonriding_sgvigor_border_dark.tga",
            color = { r = 1, g = 1, b = 1, a = 1 },
            size = 10,
            offset = 2,
        },
        font = {
            enabled = false,
            show_percent = true,
            font = "Interface\\AddOns\\RPGBossBar\\media\\fonts\\Metamorphous-Regular.ttf",
            size = 16,
            outline = "OUTLINE",
            color = { r = 1, g = 1, b = 1, a = 1 },
            hide_above = 5,
            position = {
                point = "CENTER",
                relative_point = "CENTER",
                x = 0,
                y = 0,
            },
        },
    },
    accents = {
        copy_healthbar_texture_color = false,
        left = {
            color = { r = 70 / 255, g = 34 / 255, b = 106 / 255, a = 1 },
            selected = "sgvigor-dark-side",
            custom_atlas = "",
            desaturated = false,
            scale = 1,
            width_scale = 1,
            height_scale = 1,
            rotation = 0,
            mirror_x = false,
            mirror_y = false,
            offset = {
                x = 0,
                y = 0,
            },
        },
        right = {
            color = { r = 70 / 255, g = 34 / 255, b = 106 / 255, a = 1 },
            selected = "sgvigor-dark-side",
            custom_atlas = "",
            desaturated = false,
            scale = 1,
            width_scale = 1,
            height_scale = 1,
            rotation = 0,
            mirror_x = false,
            mirror_y = false,
            offset = {
                x = 0,
                y = 0,
            },
        },
        center = {
            color = { r = 70 / 255, g = 34 / 255, b = 106 / 255, a = 1 },
            selected = "sgvigor-dark-center",
            custom_atlas = "",
            desaturated = false,
            scale = 1,
            width_scale = 1,
            height_scale = 1,
            rotation = 0,
            mirror_x = false,
            mirror_y = false,
            offset = {
                x = 0,
                y = 0,
            },
        },
    },
}

addon.db_validation = {
    anchor_points = anchor_points,
    blend_modes = blend_modes,
    font_outlines = font_outlines,
    accent_selection_paths = {
        ["accents.center.selected"] = "center",
        ["accents.left.selected"] = "left",
        ["accents.right.selected"] = "right",
    },
    anchor_point_paths = {
        ["frame.position.point"] = true,
        ["frame.position.relative_point"] = true,
        ["power.font.position.point"] = true,
        ["power.font.position.relative_point"] = true,
    },
    blend_mode_paths = {
        ["health.spark.blend_mode"] = true,
    },
    font_outline_paths = {
        ["health.font.outline"] = true,
        ["health.percent_font.outline"] = true,
        ["name.font.outline"] = true,
        ["power.font.outline"] = true,
    },

    -- These fields store raw media references that may intentionally be false.
    -- Validate only the safe value shape; do not require the texture or atlas
    -- to exist locally.
    string_or_false_paths = {
        ["frame.border.texture"] = true,
        ["health.texture.atlas_texture"] = true,
        ["health.texture.texture"] = true,
        ["power.border.texture"] = true,
    },
}
