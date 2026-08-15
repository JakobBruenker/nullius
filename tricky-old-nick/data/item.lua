
local FERRONICKEL_TINT = {0.81, 0.96, 0.925}
local FERRONICKEL_INGOT_TINT = {0.81, 0.95, 0.92}
local NICKEL_TINT = {0.68, 0.94, 0.83}
local NI_ORE_TINT = {1, 0.96, 0.75}

local FERRONICKEL_INGOT_ICON = {
  icon = "__angelssmeltinggraphics__/graphics/icons/ingot-silver.png",
  icon_size = 64,
  icon_mipmaps = 4,
  tint = FERRONICKEL_TINT
}

data:extend({
  {
    type = "item",
    name = "nullius-nickel-ore",
    icons = {{
      icon = "__base__/graphics/icons/iron-ore-2.png",
      icon_size = 64,
      tint = NI_ORE_TINT
    }},
    pictures = {
      {
        size = 64,
        filename = "__base__/graphics/icons/iron-ore.png",
        scale = 0.5,
        mipmap_count = 4,
        tint = NI_ORE_TINT
      },
      {
        size = 64,
        filename = "__base__/graphics/icons/iron-ore-1.png",
        scale = 0.5,
        mipmap_count = 4,
        tint = NI_ORE_TINT
      },
      {
        size = 64,
        filename = "__base__/graphics/icons/iron-ore-2.png",
        scale = 0.5,
        mipmap_count = 4,
        tint = NI_ORE_TINT
      },
      {
        size = 64,
        filename = "__base__/graphics/icons/iron-ore-3.png",
        scale = 0.5,
        mipmap_count = 4,
        tint = NI_ORE_TINT
      }
    },
    subgroup = "nickel-ingot",
    order = "nullius-b",
    stack_size = 50
  },
  {
    type = "item",
    name = "nullius-crushed-nickel-ore",
    icons = {{
      icon = "__angelsrefininggraphics__/graphics/icons/iron-pebbles.png",
      icon_size = 32,
      tint = {246, 253, 212},
    }},
    subgroup = "nickel-ingot",
    order = "nullius-c",
    stack_size = 50
  },
  {
    type = "item",
    name = "nullius-nickel-matte",
    icons = {{
      icon = "__angelsrefininggraphics__/graphics/icons/stone-crushed.png",
      icon_size = 32,
      tint = {172, 212, 192},
    }},
    subgroup = "nickel-ingot",
    order = "nullius-d",
    stack_size = 50
  },
  {
    type = "item",
    name = "nullius-nickel-oxide",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-nickel.png",
        icon_size = 64,
        icon_mipmaps = 4
      }
    },
    subgroup = "nickel-ingot",
    order = "nullius-d",
    stack_size = 100
  },
  {
    type = "fluid",
    name = "nullius-nickel-solution",
    icons = angelsLegacy.functions.create_liquid_fluid_icon(nil,
      {{40, 160, 144}, {40, 160, 144}, {40, 160, 144}}
    ),
    subgroup = "metalliferous-fluid",
    order = "nullius-ln",
    base_color = {r=40, g=160, b=144},
    flow_color = {r=40, g=160, b=144},
    heat_capacity = "0.075kJ",
    default_temperature = 15,
    max_temperature = 100
  },
  {
    type = "item",
    name = "nullius-ferronickel-ingot",
    icons = {FERRONICKEL_INGOT_ICON},
    subgroup = "nickel-ingot",
    order = "nullius-e",
    stack_size = 100
  },
  {
    type = "item",
    name = "nullius-nickel-ingot",
    icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
    icon_size = 64,
    icon_mipmaps = 4,
    subgroup = "nickel-ingot",
    order = "nullius-f",
    stack_size = 100
  },
  
  {
    type = "item",
    name = "nullius-ferronickel-rod",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/rod-steel.png",
        icon_size = 32,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      }
    },
    subgroup = "nickel-product",
    order = "nullius-b",
    stack_size = 200
  },
  {
    type = "item",
    name = "nullius-ferronickel-sheet",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/roll-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      }
    },
    subgroup = "nickel-product",
    order = "nullius-c",
    stack_size = 100
  },
  {
    type = "item",
    name = "nullius-ferronickel-wire",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      }
    },
    subgroup = "nickel-product",
    order = "nullius-d",
    stack_size = 200
  },
  {
    type = "item",
    name = "nullius-nickel-wire",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = NICKEL_TINT
      }
    },
    subgroup = "nickel-product",
    order = "nullius-h",
    stack_size = 200
  },
  {
    type = "item",
    name = "nullius-iron-filings",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-iron.png",
        icon_size = 64,
        icon_mipmaps = 4
      }
    },
    subgroup = "iron-product",
    order = "nullius-n",
    stack_size = 100
  },
  {
    type = "item",
    name = "nullius-screen",
    icons = {
      {
        icon = "__tricky-old-nick__/graphics/icons/screen.png",
        icon_size = 32
      }
    },
    subgroup = "mechanical-intermediate",
    order = "nullius-b",
    stack_size = 50
  },
  {
    type = "item",
    name = "nullius-magnet",
    icons = {
      {
        icon = "__tricky-old-nick__/graphics/icons/transformer_core.png",
        scale = 0.45
      }
    },
    subgroup = "nickel-product",
    order = "nullius-i",
    stack_size = 100
  },
})

-- If fluorine is enabled, add sulfur hexafluoride
if data.raw.technology["lambent-nil-fluorine-chemistry-1"] ~= nil then

data:extend({
  {
    type = "fluid",
    name = "nullius-sulfur-hexafluoride",
    icons = {{
      icon = "__base__/graphics/icons/fluid/steam.png",
      icon_size = 64,
      icon_mipmaps = 4,
      tint = {r=1, g=0.913, b=0.1}
    }},
    -- hidden=true,
    subgroup = "inorganic-chemistry",
    order = "nullius-f",
    base_color = {r = 192, g = 185, b = 64},
    flow_color = {r = 200, g = 192, b = 64},
    heat_capacity = "0.08kJ",
    default_temperature = 25,
    max_temperature = 100
  }
})

end
