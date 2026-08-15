
local update_helpers = require("data/update-helpers.lua")

local alter_ingredient_amount = update_helpers.alter_ingredient_amount
local alter_result_amount = update_helpers.alter_result_amount
local replace_ingredient = update_helpers.replace_ingredient
local replace_ingredient_name = update_helpers.replace_ingredient_name

local crate_icon = {icon="__nullius__/graphics/icons/crate.png", icon_size=64}

local FERRONICKEL_TINT = {0.81, 0.96, 0.925}
local NICKEL_TINT = {0.68, 0.94, 0.83}

local function ferronickel_ingot_icon(scale)
  -- scale may be nil
  return {
    icon = "__angelssmeltinggraphics__/graphics/icons/ingot-silver.png",
    icon_size = 64,
    icon_mipmaps = 4,
    scale = scale,
    tint = FERRONICKEL_TINT
  }
end

local function scale_icon(icon, shift, scale)
  local o_shift = {(icon.shift[1] or 0) + shift[1], (icon.shift[2] or 0) + shift[2]}
  local o_scale = (icon.scale or 1) * scale
  local new_icon = {}
  for k, v in pairs(icon) do new_icon[k] = v end
  new_icon.shift = o_shift
  new_icon.scale = o_scale
  return new_icon
end

data:extend({
  {
    type = "recipe",
    name = "lambent-nil-nickel-ore-sorting",
    localised_name = {"recipe-name.lambent-nil-nickel-ore-sorting"},
    enabled = false,
    category = "hand-crafting",
    order = "nullius-c",
    show_amount_in_title = false,
    always_show_made_in = true,
    always_show_products = true,
    allow_decomposition = false,
    allow_as_intermediate = false,
    energy_required = 2,
    ingredients = {
      {type="item", name="nullius-nickel-ore", amount=2}
    },
    results = {
      {type="item", name="stone", amount=1, probability=0.75},
      {type="item", name="iron-ore", amount=1, probability=0.75}
    },
    main_product = "iron-ore"
  },
  {
    type = "recipe",
    name = "nullius-crushed-nickel-ore",
    enabled = false,
    category = "ore-crushing",
    subgroup = "ferronickel-ingot",
    order = "nullius-c",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 4,
    ingredients = {
      {type="item", name="nullius-nickel-ore", amount=4}
    },
    results = {
      {type="item", name="nullius-crushed-nickel-ore", amount=2},
      {type="item", name="nullius-crushed-iron-ore", amount=1},
      {type="item", name="stone", amount=1}
    },
    main_product = "nullius-crushed-nickel-ore"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-crushed-nickel-ore",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-crushed-nickel-ore"}},
    enabled = false,
    category = "ore-crushing",
    subgroup = "boxed-nickel",
    order = "nullius-e-c",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 20,
    ingredients = {
      {type="item", name="nullius-box-nickel-ore", amount=4}
    },
    results = {
      {type="item", name="nullius-box-crushed-nickel-ore", amount=2},
      {type="item", name="nullius-box-crushed-iron-ore", amount=1},
      {type="item", name="nullius-box-stone", amount=1}
    },
    main_product = "nullius-box-crushed-nickel-ore"
  },
  {
    type = "recipe",
    name = "lambent-nil-iron-ore-pelletizing",
    localised_name = {"recipe-name.lambent-nil-iron-ore-pelletizing"},
    icons = {
      {
        icon = "__base__/graphics/icons/iron-ore.png",
        icon_size = 64,
        icon_mipmaps = 4
      },
      {
        icon = "__base__/graphics/icons/utility-science-pack.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.25,
        shift = {6.25, -7}
      },
      {
        icon = "__base__/graphics/icons/stone.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.12,
        shift = {6.25, -4},
        tint = {r=0.6, g=0.4, b=0.2, a=0.75}
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "iron-ingot",
    order = "nullius-c",
    show_amount_in_title = false,
    always_show_products = true,
    always_show_made_in = true,
    energy_required = 30,
    ingredients = {
      {type="item", name="nullius-crushed-iron-ore", amount=15},
      {type="item", name="nullius-geology-pack", amount=1},
    },
    results = {
      {type="item", name="iron-ore", amount=15},
    }
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-ore-roasting-1",
    localised_name = {"", {"recipe-name.lambent-nil-nickel-ore-roasting"}, " ", tostring(1)},
    icons = {
      {
        icon = "__angelsrefininggraphics__/graphics/icons/stone-crushed.png",
        icon_size = 32,
        tint = {172, 212, 192},
      },
      {
        icon = "__base__/graphics/icons/fluid/water.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.24,
        shift = {9, -10}
      }
    },
    enabled = false,
    category = "distillation",
    subgroup = "ferronickel-ingot",
    order = "nullius-d",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 11,
    ingredients = {
      {type="item", name="nullius-nickel-ore", amount=8},
      {type="fluid", name="nullius-oxygen", amount=40},
      {type="fluid", name="nullius-saline", amount=20}
    },
    results = {
      {type="item", name="nullius-nickel-matte", amount=2},
      {type="item", name="iron-ore", amount=2},
      {type="item", name="stone", amount=1},
      {type="fluid", name="nullius-wastewater", amount=20, fluidbox_index=1}
    },
    main_product = "nullius-nickel-matte"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-ore-roasting-2",
    localised_name = {"", {"recipe-name.lambent-nil-nickel-ore-roasting"}, " ", tostring(2)},
    icons = {
      {
        icon = "__angelsrefininggraphics__/graphics/icons/stone-crushed.png",
        icon_size = 32,
        tint = {172, 212, 192},
      },
      {
        icon = "__base__/graphics/icons/fluid/steam.png",
        icon_size = 64,
        icon_mipmaps = 4,
        shift = {9, -8},
        scale = 0.26
      }
    },
    enabled = false,
    category = "combustion",
    subgroup = "ferronickel-ingot",
    order = "nullius-d",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-crushed-nickel-ore", amount=7},
      {type="fluid", name="nullius-oxygen", amount=70},
      {type="fluid", name="nullius-hydrogen", amount=50}
    },
    results = {
      {type="item", name="nullius-nickel-matte", amount=5},
      {type="fluid", name="nullius-sulfur-dioxide", amount=25},
      {type="fluid", name="nullius-steam", amount=80},
    },
    main_product = "nullius-nickel-matte"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-ore-roasting-3",
    localised_name = {"", {"recipe-name.lambent-nil-nickel-ore-roasting"}, " ", tostring(3)},
    icons = {
      {
        icon = "__angelsrefininggraphics__/graphics/icons/stone-crushed.png",
        icon_size = 32,
        tint = {172, 212, 192},
      },
      scale_icon(data.raw.fluid["nullius-oxygen"].icons[2], {10, -8}, 0.42),
      scale_icon(data.raw.fluid["nullius-oxygen"].icons[3], {10, -8}, 0.42),
      scale_icon(data.raw.fluid["nullius-oxygen"].icons[4], {10, -8}, 0.42)
    },
    enabled = false,
    category = "wet-smelting",
    subgroup = "ferronickel-ingot",
    order = "nullius-d",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 5,
    ingredients = {
      {type="item", name="nullius-crushed-nickel-ore", amount=6},
      {type="fluid", name="nullius-oxygen", amount=40}
    },
    results = {
      {type="item", name="nullius-nickel-matte", amount=5},
      {type="fluid", name="nullius-sulfur-dioxide", amount=22}
    },
    main_product = "nullius-nickel-matte"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-ore-roasting",
    localised_name = {"recipe-name.nullius-boxed", {"recipe-name.lambent-nil-nickel-ore-roasting"}},
    enabled = false,
    category = "bulk-smelting",
    subgroup = "boxed-nickel",
    order = "nullius-e-d",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 5,
    ingredients = {
      {type="item", name="nullius-box-crushed-nickel-ore", amount=6},
      {type="fluid", name="nullius-oxygen", amount=200}
    },
    results = {
      {type="item", name="nullius-box-nickel-matte", amount=5},
      {type="fluid", name="nullius-sulfur-dioxide", amount=110}
    },
    main_product = "nullius-box-nickel-matte"
  },
  {
    type = "recipe",
    name = "nullius-nickel-solution",
    enabled = false,
    category = "ore-flotation",
    subgroup = "nickel-ingot",
    order = "nullius-e",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 7,
    ingredients = {
      {type="item", name="nullius-nickel-matte", amount=8},
      {type="fluid", name="nullius-ammonia", amount=50},
      {type="fluid", name="nullius-water", amount=40}
    },
    results = {
      {type="item", name="nullius-iron-oxide", amount=4},
      {type="fluid", name="nullius-nickel-solution", amount=32}
    },
    main_product = "nullius-nickel-solution"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-solution",
    localised_name = {"recipe-name.nullius-boxed", {"fluid-name.nullius-nickel-solution"}},
    icons = {
      crate_icon,
      data.raw.fluid["nullius-nickel-solution"].icons[2],
      data.raw.fluid["nullius-nickel-solution"].icons[3],
      data.raw.fluid["nullius-nickel-solution"].icons[4]
    },
    enabled = false,
    category = "ore-flotation",
    subgroup = "boxed-nickel",
    order = "nullius-e-e",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 35,
    ingredients = {
      {type="item", name="nullius-box-nickel-matte", amount=8},
      {type="fluid", name="nullius-ammonia", amount=250},
      {type="fluid", name="nullius-water", amount=200}
    },
    results = {
      {type="item", name="nullius-box-iron-oxide", amount=4},
      {type="fluid", name="nullius-nickel-solution", amount=160}
    },
    main_product = "nullius-nickel-solution"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-ingot-1",
    localised_name = {"", {"item-name.nullius-ferronickel-ingot"}, " ", tostring(1)},
    enabled = false,
    category = "dry-smelting",
    subgroup = "ferronickel-ingot",
    order = "nullius-f",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-nickel-matte", amount=5}
    },
    results = {
      {type="item", name="nullius-ferronickel-ingot", amount=2},
      {type="item", name="nullius-gravel", amount=1}
    },
    main_product = "nullius-ferronickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-ingot-2",
    localised_name = {"", {"item-name.nullius-ferronickel-ingot"}, " ", tostring(2)},
    icons = {
      ferronickel_ingot_icon(),
      {
        icon = "__base__/graphics/icons/coal.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.25,
        shift = {10, -10}
      }
    },
    enabled = false,
    category = "dry-smelting",
    subgroup = "ferronickel-ingot",
    order = "nullius-g",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 12,
    ingredients = {
      {type="item", name="nullius-nickel-matte", amount=9},
      {type="item", name="nullius-graphite", amount=1}
    },
    results = {
      {type="item", name="nullius-ferronickel-ingot", amount=6},
      {type="item", name="nullius-gravel", amount=2}
    },
    main_product = "nullius-ferronickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-ferronickel-ingot",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-ferronickel-ingot"}},
    icons = {
      crate_icon,
      ferronickel_ingot_icon(0.45)
    },
    enabled = false,
    category = "bulk-smelting",
    subgroup = "boxed-nickel",
    order = "nullius-g",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 12,
    ingredients = {
      {type="item", name="nullius-box-nickel-matte", amount=9},
      {type="item", name="nullius-box-graphite", amount=1}
    },
    results = {
      {type="item", name="nullius-box-ferronickel-ingot", amount=6},
      {type="item", name="nullius-box-gravel", amount=2}
    },
    main_product = "nullius-box-ferronickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-alloying",
    localised_name = {"recipe-name.lambent-nil-nickel-alloying"},
    icons = {
      ferronickel_ingot_icon(),
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-iron.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.22,
        shift = {12, -12}
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.22,
        shift = {-12, -12}
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "ferronickel-ingot",
    order = "nullius-h",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 1.6,
    no_productivity = true,
    ingredients = {
      {type="item", name="nullius-iron-ingot", amount=3},
      {type="item", name="nullius-nickel-ingot", amount=1}
    },
    results = {{type="item", name="nullius-ferronickel-ingot", amount=4}}
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-ferronickel-alloying",
    localised_name = {"recipe-name.nullius-boxed", {"recipe-name.lambent-nil-nickel-alloying"}},
    icons = {
      crate_icon,
      ferronickel_ingot_icon(0.45),
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-iron.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.22,
        shift = {9.2, -9.2}
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.22,
        shift = {-9.2, -9.2}
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 8,
    no_productivity = true,
    ingredients = {
      {type="item", name="nullius-box-iron-ingot", amount=3},
      {type="item", name="nullius-box-nickel-ingot", amount=1}
    },
    results = {{type="item", name="nullius-box-ferronickel-ingot", amount=4}}
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-ingot-1",
    localised_name = {"", {"item-name.nullius-nickel-ingot"}, " ", tostring(1)},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64,
        icon_mipmaps = 4
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-iron.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.22,
        shift = {10, 10}
      }
    },
    enabled = false,
    category = "distillation",
    subgroup = "nickel-ingot",
    order = "nullius-i",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 8,
    ingredients = {
      {type="item", name="nullius-ferronickel-ingot", amount=6},
      {type="fluid", name="nullius-carbon-monoxide", amount=50}
    },
    results = {
      {type="item", name="nullius-nickel-ingot", amount=1},
      {type="item", name="nullius-iron-ingot", amount=3},
      {type="fluid", name="nullius-carbon-dioxide", amount=25}
    },
    main_product = "nullius-nickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-ingot-1",
    localised_name = {"", {"recipe-name.nullius-boxed", {"item-name.nullius-nickel-ingot"}}, " ", tostring(1)},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.45
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-iron.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.2,
        shift = {10, 10}
      }
    },
    enabled = false,
    category = "distillation",
    subgroup = "boxed-nickel",
    order = "nullius-i",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 40,
    ingredients = {
      {type="item", name="nullius-box-ferronickel-ingot", amount=6},
      {type="fluid", name="nullius-carbon-monoxide", amount=250}
    },
    results = {
      {type="item", name="nullius-box-nickel-ingot", amount=1},
      {type="item", name="nullius-box-iron-ingot", amount=3},
      {type="fluid", name="nullius-carbon-dioxide", amount=125}
    },
    main_product = "nullius-box-nickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-ingot-2",
    localised_name = {"", {"item-name.nullius-nickel-ingot"}, " ", tostring(2)},
    enabled = false,
    category = "distillation",
    subgroup = "nickel-ingot",
    order = "nullius-j",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 4,
    ingredients = {
      {type="fluid", name="nullius-nickel-solution", amount=18},
      {type="fluid", name="nullius-hydrogen", amount=20}
    },
    results = {
      {type="item", name="nullius-nickel-ingot", amount=1},
      {type="fluid", name="nullius-ammonia", amount=12},
      {type="fluid", name="nullius-wastewater", amount=10}
    },
    main_product = "nullius-nickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-ingot-2",
    localised_name = {"", {"recipe-name.nullius-boxed", {"item-name.nullius-nickel-ingot"}}, " ", tostring(2)},
    enabled = false,
    category = "distillation",
    subgroup = "boxed-nickel",
    order = "nullius-j",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 20,
    ingredients = {
      {type="fluid", name="nullius-nickel-solution", amount=90},
      {type="fluid", name="nullius-hydrogen", amount=100}
    },
    results = {
      {type="item", name="nullius-box-nickel-ingot", amount=1},
      {type="fluid", name="nullius-ammonia", amount=60},
      {type="fluid", name="nullius-wastewater", amount=50}
    },
    main_product = "nullius-box-nickel-ingot"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-oxidation",
    localised_name = {"recipe-name.lambent-nil-nickel-oxidation"},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-nickel.png",
        icon_size = 64
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        tint = NICKEL_TINT,
        scale = 0.24,
        shift = {-7, -7}
      }
    },
    enabled = false,
    category = "basic-chemistry",
    subgroup = "nickel-ingot",
    order = "nullius-k",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 2,
    crafting_machine_tint = {
      primary = {1,1,1},
      secondary = NICKEL_TINT,
    },
    ingredients = {
      {type="item", name="nullius-nickel-wire", amount=3},
      {type="fluid", name="nullius-water", amount=10},
      {type="fluid", name="nullius-oxygen", amount=20}
    },
    results = {
      {type="item", name="nullius-nickel-oxide", amount=1}
    },
    main_product = "nullius-nickel-oxide"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-oxidation",
    localised_name = {"recipe-name.nullius-boxed", {"recipe-name.lambent-nil-nickel-oxidation"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-nickel.png",
        icon_size = 64,
        scale = 0.45,
        icon_mipmaps = 4
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        tint = NICKEL_TINT,
        scale = 0.21,
        shift = {-7, -6.9}
      }
    },
    enabled = false,
    category = "basic-chemistry",
    subgroup = "boxed-nickel",
    order = "nullius-k",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 10,
    crafting_machine_tint = {
      primary = {1,1,1},
      secondary = NICKEL_TINT,
    },
    ingredients = {
      {type="item", name="nullius-box-nickel-wire", amount=3},
      {type="fluid", name="nullius-water", amount=50},
      {type="fluid", name="nullius-oxygen", amount=100}
    },
    results = {
      {type="item", name="nullius-box-nickel-oxide", amount=1}
    },
    main_product = "nullius-box-nickel-oxide"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-oxide",
    localised_name = {"item-name.nullius-nickel-oxide"},
    enabled = false,
    category = "distillation",
    subgroup = "nickel-ingot",
    order = "nullius-l",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 1,
    ingredients = {
      {type="fluid", name="nullius-nickel-solution", amount=12},
      {type="item", name="nullius-soda-ash", amount=1}
    },
    results = {
      {type="item", name="nullius-nickel-oxide", amount=1},
      {type="fluid", name="nullius-ammonia", amount=9},
      {type="fluid", name="nullius-carbon-dioxide", amount=5},
      {type="fluid", name="nullius-wastewater", amount=5}
    },
    main_product = "nullius-nickel-oxide"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-oxide",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-nickel-oxide"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-nickel.png",
        icon_size = 64,
        scale = 0.45,
        icon_mipmaps = 4
      }
    },
    enabled = false,
    category = "distillation",
    subgroup = "boxed-nickel",
    order = "nullius-l",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 5,
    ingredients = {
      {type="fluid", name="nullius-nickel-solution", amount=60},
      {type="item", name="nullius-box-soda-ash", amount=1}
    },
    results = {
      {type="item", name="nullius-box-nickel-oxide", amount=1},
      {type="fluid", name="nullius-ammonia", amount=45},
      {type="fluid", name="nullius-carbon-dioxide", amount=25},
      {type="fluid", name="nullius-wastewater", amount=25}
    },
    main_product = "nullius-box-nickel-oxide"
  },
  {
    type = "recipe",
    name = "nullius-iron-filings",
    enabled = false,
    category = "ore-crushing",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-iron-rod", amount=5},
      {type="fluid", name="nullius-nitrogen", amount=20}
    },
    results = {{type="item", name="nullius-iron-filings", amount=8}}
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-iron-filings",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-iron-filings"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/powder-iron.png",
        icon_size = 64,
        scale = 0.45,
        icon_mipmaps = 4
      }
    },
    enabled = false,
    category = "ore-crushing",
    subgroup = "boxed-iron",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 30,
    ingredients = {
      {type="item", name="nullius-box-iron-rod", amount=5},
      {type="fluid", name="nullius-nitrogen", amount=100}
    },
    results = {{type="item", name="nullius-box-iron-filings", amount=8}}
  },
  {
    type = "recipe",
    name = "nullius-magnet",
    enabled = false,
    category = "machine-casting",
    order = "nullius-h",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 10,
    ingredients = {
      {type="item", name="nullius-iron-oxide", amount=3},
      {type="item", name="nullius-nickel-oxide", amount=1}
    },
    results = {
      {type="item", name="nullius-magnet", amount=8}
    },
    main_product = "nullius-magnet"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-magnet",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-magnet"}},
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel-product",
    order = "nullius-h",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 50,
    ingredients = {
      {type="item", name="nullius-box-iron-oxide", amount=3},
      {type="item", name="nullius-box-nickel-oxide", amount=1}
    },
    results = {
      {type="item", name="nullius-box-magnet", amount=8}
    },
    main_product = "nullius-box-magnet"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-sheet-1",
    localised_name = {"item-name.nullius-ferronickel-sheet"},
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 7,
    ingredients = {
      {type="item", name="nullius-ferronickel-ingot", amount=4}
    },
    results = {
      {type="item", name="nullius-ferronickel-sheet", amount=4}
    },
    main_product = "nullius-ferronickel-sheet"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-sheet-2",
    localised_name = {"recipe-name.lambent-nil-ferronickel-sheet-2"},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/roll-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      },
      {
        icon = "__angelspetrochemgraphics__/graphics/icons/molecules/hydrogen-chloride.png",
        icon_size = 72,
        scale = 0.16,
        shift = {11, -12}
      }
    },
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-ferronickel-ingot", amount=5},
      {type="fluid", name="nullius-acid-hydrochloric", amount=3}
    },
    results = {
      {type="item", name="nullius-ferronickel-sheet", amount=6},
      {type="fluid", name="nullius-sludge", amount=1}
    },
    main_product = "nullius-ferronickel-sheet"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-ferronickel-sheet",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-ferronickel-sheet"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/roll-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.45,
        tint = FERRONICKEL_TINT
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel-product",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 30,
    ingredients = {
      {type="item", name="nullius-box-ferronickel-ingot", amount=5},
      {type="fluid", name="nullius-acid-hydrochloric", amount=15}
    },
    results = {
      {type="item", name="nullius-box-ferronickel-sheet", amount=6},
      {type="fluid", name="nullius-sludge", amount=5}
    },
    main_product = "nullius-box-ferronickel-sheet"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-rod-1",
    localised_name = {"item-name.nullius-ferronickel-rod"},
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 4,
    ingredients = {
      {type="item", name="nullius-ferronickel-ingot", amount=4}
    },
    results = {
      {type="item", name="nullius-ferronickel-rod", amount=5}
    },
    main_product = "nullius-ferronickel-rod"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-rod-2",
    localised_name = {"recipe-name.lambent-nil-ferronickel-rod-2"},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/rod-steel.png",
        icon_size = 32,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      },
      {
        icon = "__angelspetrochemgraphics__/graphics/icons/molecules/hydrogen-chloride.png",
        icon_size = 72,
        scale = 0.16,
        shift = {-11, -12}
      }
    },
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 4,
    ingredients = {
      {type="item", name="nullius-ferronickel-ingot", amount=5},
      {type="fluid", name="nullius-acid-hydrochloric", amount=4}
    },
    results = {
      {type="item", name="nullius-ferronickel-rod", amount=7},
      {type="fluid", name="nullius-sludge", amount=1}
    },
    main_product = "nullius-ferronickel-rod"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-ferronickel-rod",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-ferronickel-rod"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/rod-steel.png",
        icon_size = 32,
        icon_mipmaps = 4,
        scale = 0.9,
        tint = FERRONICKEL_TINT
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel-product",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 20,
    ingredients = {
      {type="item", name="nullius-box-ferronickel-ingot", amount=5},
      {type="fluid", name="nullius-acid-hydrochloric", amount=20}
    },
    results = {
      {type="item", name="nullius-box-ferronickel-rod", amount=7},
      {type="fluid", name="nullius-sludge", amount=5}
    },
    main_product = "nullius-box-ferronickel-rod"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-wire-1",
    localised_name = {"item-name.nullius-ferronickel-wire"},
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 4,
    ingredients = {
      {type="item", name="nullius-ferronickel-rod", amount=3}
    },
    results = {
      {type="item", name="nullius-ferronickel-wire", amount=4}
    },
    main_product = "nullius-ferronickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-ferronickel-wire-2",
    localised_name = {"recipe-name.lambent-nil-ferronickel-wire-2"},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = FERRONICKEL_TINT
      },
      {
        icon = "__base__/graphics/icons/fluid/lubricant.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.25,
        shift = {12, -10}
      }
    },    
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 5,
    ingredients = {
      {type="item", name="nullius-ferronickel-rod", amount=5},
      {type="fluid", name="nullius-lubricant", amount=1}
    },
    results = {
      {type="item", name="nullius-ferronickel-wire", amount=8}
    },
    main_product = "nullius-ferronickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-ferronickel-wire",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-ferronickel-wire"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.45,
        tint = FERRONICKEL_TINT
      }
    },    
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel-product",
    order = "nullius-eb",
    show_amount_in_title = false,
    always_show_products = true,
    energy_required = 25,
    ingredients = {
      {type="item", name="nullius-box-ferronickel-rod", amount=5},
      {type="fluid", name="nullius-lubricant", amount=5}
    },
    results = {
      {type="item", name="nullius-box-ferronickel-wire", amount=8}
    },
    main_product = "nullius-box-ferronickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-wire-1",
    localised_name = {"item-name.nullius-nickel-wire"},
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    energy_required = 4,
    show_amount_in_title = false,
    always_show_products = true,
    ingredients = {
      {type="item", name="nullius-nickel-ingot", amount=1}
    },
    results = {
      {type="item", name="nullius-nickel-wire", amount=2}
    },
    main_product = "nullius-nickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-nickel-wire-2",
    localised_name = {"recipe-name.lambent-nil-nickel-wire-2"},
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        tint = NICKEL_TINT
      },
      {
        icon = "__angelspetrochemgraphics__/graphics/icons/molecules/nitric-acid.png",
        icon_size = 72,
        scale = 0.17,
        shift = {10, -11}
      },
    },
    enabled = false,
    category = "machine-casting",
    order = "nullius-eb",
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-nickel-ingot", amount=2},
      {type="fluid", name="nullius-acid-nitric", amount=2}
    },
    results = {
      {type="item", name="nullius-nickel-wire", amount=5},
      {type="fluid", name="nullius-sludge", amount=1}
    },
    main_product = "nullius-nickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-boxed-nickel-wire",
    localised_name = {"recipe-name.nullius-boxed", {"item-name.nullius-nickel-wire"}},
    icons = {
      crate_icon,
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.45,
        tint = NICKEL_TINT
      }
    },
    enabled = false,
    category = "machine-casting",
    subgroup = "boxed-nickel-product",
    order = "nullius-eb",
    energy_required = 30,
    ingredients = {
      {type="item", name="nullius-box-nickel-ingot", amount=2},
      {type="fluid", name="nullius-acid-nitric", amount=10}
    },
    results = {
      {type="item", name="nullius-box-nickel-wire", amount=5},
      {type="fluid", name="nullius-sludge", amount=5}
    },
    main_product = "nullius-box-nickel-wire"
  },
  {
    type = "recipe",
    name = "lambent-nil-motor-1-aluminum",
    localised_name = {"recipe-name.nullius-improved", {"item-name.nullius-motor-1"}},
    icons = {
      {
        icon = "__nullius__/graphics/icons/motor1.png",
        icon_size = 64,
        icon_mipmaps = 4
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-tin.png",
        icon_size = 64,
        scale = 0.24,
        shift = {-10, -10}
      }
    },
    enabled = false,
    category = "medium-assembly",
    order = "nullius-dbb",
    always_show_made_in = true,
    energy_required = 6,
    ingredients = {
      {type="item", name="copper-cable", amount=1},
      {type="item", name="nullius-iron-plate", amount=1},
      {type="item", name="nullius-iron-rod", amount=1},
      {type="item", name="nullius-ferronickel-sheet", amount=1}
    },
    results = {{type="item", name="nullius-motor-1", amount=1}}
  },
  {
    type = "recipe",
    name = "lambent-nil-power-pole-1-aluminum",
    localised_name = {"recipe-name.nullius-improved", {"entity-name.nullius-power-pole-1"}},
    icons = {
      {
        icon = "__nullius__/graphics/icons/entity/pole1.png",
        icon_size = 64,
        icon_mipmaps = 4
      },
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-tin.png",
        icon_size = 64,
        scale = 0.24,
        shift = {10, -6}
      }
    },
    enabled = false,
    always_show_made_in = true,
    category = "medium-crafting",
    order = "nullius-bbb",
    energy_required = 2,
    ingredients = {
      {type="item", name="copper-cable", amount=1},
      {type="item", name="nullius-iron-rod", amount=1}
    },
    results = {{type="item", name="small-electric-pole", amount=1}}
  },
  {
    type = "recipe",
    name = "nullius-screen",
    enabled = false,
    always_show_made_in = true,
    show_amount_in_title = false,
    always_show_products = true,
    category = "small-crafting",
    order = "nullius-am",
    energy_required = 6,
    ingredients = {
      {type="item", name="nullius-ferronickel-wire", amount=3}
    },
    results = {
      {type="item", name="nullius-screen", amount=2}
    },
    main_product = "nullius-screen"
  },
})

-- Nickel alloying for steel
for _, r in pairs({{"nullius-steel-ingot", 1}, {"nullius-steel-ingot-2", 1}, {"nullius-steel-ingot-3", 2}}) do
  local recipe = r[1]
  local count = r[2]
  alter_ingredient_amount(recipe, "nullius-iron-ingot", function(x) return x - count end)
  table.insert(data.raw.recipe[recipe].ingredients,
               {type="item", name="nullius-ferronickel-ingot", amount=count})
end

for _, r in pairs({{"nullius-boxed-steel-ingot-1", 1}, {"nullius-boxed-steel-ingot-2", 2}}) do
  local recipe = r[1]
  local count = r[2]
  alter_ingredient_amount(recipe, "nullius-box-iron-ingot", function(x) return x - count end)
  table.insert(data.raw.recipe[recipe].ingredients,
               {type="item", name="nullius-box-ferronickel-ingot", amount=count})
end

table.insert(data.raw.recipe["nullius-steel-ingot-hydrogen"].ingredients,
             {type="item", name="nullius-box-ferronickel-ingot", amount=1})
alter_result_amount("nullius-steel-ingot-hydrogen", "nullius-box-steel-ingot", function(x) return x + 1 end)

-- Ferronickel in plumbing
replace_ingredient_name("nullius-iron-pipe", "nullius-iron-rod", "nullius-ferronickel-rod")
replace_ingredient_name("nullius-boxed-pipe-iron", "nullius-box-iron-rod", "nullius-box-ferronickel-rod")
replace_ingredient_name("nullius-medium-tank-1", "nullius-iron-rod", "nullius-ferronickel-rod")
replace_ingredient_name("nullius-medium-tank-1", "nullius-iron-sheet", "nullius-ferronickel-sheet")
replace_ingredient_name("nullius-boxed-medium-tank-1", "nullius-box-iron-rod", "nullius-box-ferronickel-rod")
replace_ingredient_name("nullius-boxed-medium-tank-1", "nullius-box-iron-sheet", "nullius-box-ferronickel-sheet")
replace_ingredient_name("nullius-turbine-open-1", "nullius-iron-sheet", "nullius-ferronickel-sheet")
replace_ingredient_name("nullius-boxed-turbine-open-1", "nullius-box-iron-sheet", "nullius-box-ferronickel-sheet")
replace_ingredient_name("nullius-one-way-valve", "nullius-iron-sheet", "nullius-ferronickel-sheet")

-- Nickel electrical wire
replace_ingredient_name("nullius-power-pole-1", "nullius-iron-wire", "nullius-nickel-wire")
replace_ingredient_name("nullius-motor-1", "nullius-iron-wire", "nullius-nickel-wire")
table.insert(data.raw.recipe["nullius-foundry-1"].ingredients, {type="item", name="nullius-nickel-wire", amount=2})
replace_ingredient_name("nullius-electron-gun", "nullius-graphite", "nullius-nickel-wire")
replace_ingredient_name("lambent-nil-boxed-electron-gun", "nullius-box-graphite", "nullius-box-nickel-wire")
replace_ingredient("nullius-broken-electrolyzer", "nullius-iron-wire", {type="item", name="small-electric-pole", amount=2})
alter_ingredient_amount("nullius-electrolyzer-1", "small-electric-pole", function(x) return 2 end)
table.insert(data.raw.recipe["nullius-electrolyzer-1"].ingredients, {type="item", name="nullius-nickel-wire", amount=3})

-- Ferronickel heating wire
replace_ingredient_name("nullius-small-furnace-1", "nullius-iron-wire", "nullius-ferronickel-wire")
replace_ingredient_name("nullius-small-furnace-3", "nullius-iron-wire", "nullius-ferronickel-wire")

-- Ferronickel screen and structural wire
replace_ingredient_name("nullius-small-cargo-pod-1", "nullius-iron-wire",
                        "nullius-ferronickel-wire")
table.insert(data.raw.recipe["nullius-outfall-1"].ingredients, {type="item", name="nullius-screen", amount=1})
table.insert(data.raw.recipe["nullius-air-filter-1"].ingredients, {type="item", name="nullius-screen", amount=2})
replace_ingredient("nullius-crusher-1", "nullius-iron-wire", {type="item", name="nullius-screen", amount=2})
table.insert(data.raw.recipe["nullius-well-1"].ingredients, {type="item", name="nullius-screen", amount=3})

-- Ferronickel magnetic matrial
table.insert(data.raw.recipe["nullius-motor-1"].ingredients, {type="item", name="nullius-ferronickel-sheet", amount=1})
table.insert(data.raw.recipe["nullius-boxed-motor-1"].ingredients, {type="item", name="nullius-box-ferronickel-sheet", amount=1})

table.insert(data.raw.recipe["nullius-processor-1"].ingredients,
             {type="item", name="nullius-ferronickel-sheet", amount=1})
table.insert(data.raw.recipe["nullius-boxed-processor-1"].ingredients,
             {type="item", name="nullius-box-ferronickel-sheet", amount=1})

for _, c in pairs({"nullius-coprocessor-speed-1",
                   "nullius-coprocessor-efficiency-1",
                   "nullius-coprocessor-productivity-1"}) do
  replace_ingredient_name(c, "nullius-aluminum-sheet", "nullius-ferronickel-sheet")
end

-- Magnets
table.insert(data.raw.recipe["nullius-large-chest-1"].ingredients, {type="item", name="nullius-magnet", amount=1})
table.insert(data.raw.recipe["nullius-barrel-pump-1"].ingredients, {type="item", name="nullius-magnet", amount=1})
table.insert(data.raw.recipe["nullius-antenna"].ingredients, {type="item", name="nullius-magnet", amount=1})
table.insert(data.raw.recipe["nullius-boxed-antenna"].ingredients, {type="item", name="nullius-box-magnet", amount=1})
table.insert(data.raw.recipe["nullius-red-wire"].ingredients, {type="item", name="nullius-magnet", amount=1})
table.insert(data.raw.recipe["nullius-boxed-red-wire"].ingredients, {type="item", name="nullius-box-magnet", amount=1})
table.insert(data.raw.recipe["nullius-crusher-2"].ingredients, {type="item", name="nullius-magnet", amount=6})
replace_ingredient("nullius-levitation-field-1", "nullius-iron-rod", {type="item", name="nullius-magnet", amount=2})
replace_ingredient("nullius-boxed-levitation-field-1", "nullius-box-iron-rod", {type="item", name="nullius-box-magnet", amount=2})
table.insert(data.raw.recipe["nullius-power-switch"].ingredients, {type="item", name="nullius-magnet", amount=1})
table.insert(data.raw.recipe["nullius-boxed-power-switch"].ingredients, {type="item", name="nullius-box-magnet", amount=1})

-- Add ingredient here because it was removed from levitation field 1
table.insert(data.raw.recipe["nullius-telekinesis-field-1"].ingredients,
             {type="item", name="nullius-iron-rod", amount=6})

-- Yellow concrete using nickel titanate
data.raw.recipe["nullius-yellow-concrete"].ingredients = {
  {type="item", name="refined-concrete", amount=60},
  {type="item", name="nullius-nickel-oxide", amount=1},
  {type="item", name="nullius-rutile", amount=1},
  {type="fluid", name="nullius-solvent", amount=4},
  {type="fluid", name="nullius-epoxy", amount=3}
}
data.raw.recipe["nullius-boxed-yellow-concrete"].ingredients = {
  {type="item", name="nullius-box-reinforced-concrete", amount=30},
  {type="item", name="nullius-box-nickel-oxide", amount=1},
  {type="item", name="nullius-box-rutile", amount=1},
  {type="fluid", name="nullius-solvent", amount=20},
  {type="fluid", name="nullius-epoxy", amount=15}
}

-- Replace iron wire with filings
replace_ingredient_name("nullius-iron-oxidation", "nullius-iron-wire", "nullius-iron-filings")
replace_ingredient_name("nullius-boxed-iron-oxidation", "nullius-box-iron-wire", "nullius-box-iron-filings")
replace_ingredient("nullius-battery-1", "nullius-iron-oxide",
                   {type="item", name="nullius-nickel-oxide", amount=1})
replace_ingredient("nullius-boxed-battery-1", "nullius-box-iron-oxide",
                   {type="item", name="nullius-box-nickel-oxide", amount=1})
replace_ingredient("nullius-boxed-battery-1-copper", "nullius-box-iron-oxide",
                   {type="item", name="nullius-box-nickel-oxide", amount=1})


-- Optional mods
if data.raw.recipe["nullius-broken-align-transponder"] ~= nil then
  replace_ingredient_name("nullius-broken-align-transponder", "nullius-iron-wire", "nullius-nickel-wire")
end
if data.raw.recipe["nullius-bounce-plate"] ~= nil then
  replace_ingredient_name("nullius-bounce-plate", "nullius-iron-wire", "nullius-ferronickel-wire")
end
if data.raw.recipe["nullius-zipline-trolley"] ~= nil then
  replace_ingredient_name("nullius-zipline-trolley", "nullius-iron-wire", "nullius-ferronickel-wire")
end

-- Increase iron usage slightly
local function increment(x)
  return x+1
end

alter_ingredient_amount("nullius-small-assembler-1", "transport-belt", increment)
alter_ingredient_amount("nullius-small-furnace-2", "nullius-steel-plate", increment)
alter_ingredient_amount("nullius-medium-assembler-1", "nullius-steel-beam", increment)
alter_ingredient_amount("nullius-medium-miner-1", "nullius-steel-beam", increment)
alter_ingredient_amount("nullius-pylon-1", "nullius-steel-beam", increment)
alter_ingredient_amount("nullius-boxed-pylon-1", "nullius-box-steel-beam", increment)
alter_ingredient_amount("nullius-efficiency-module-3", "power-switch", increment)
alter_ingredient_amount("nullius-efficiency-module-3", "nullius-transformer", increment)
alter_ingredient_amount("nullius-boxed-efficiency-module-3", "nullius-box-power-switch", increment)
alter_ingredient_amount("nullius-boxed-efficiency-module-3", "nullius-box-transformer", increment)
alter_ingredient_amount("nullius-grid-battery-1", "nullius-steel-sheet", increment)
alter_ingredient_amount("nullius-boxed-grid-battery-1", "nullius-box-steel-sheet", increment)


-- If fluorine is enabled, add sulfur hexafluoride
if data.raw.technology["lambent-nil-fluorine-chemistry-1"] ~= nil then

data:extend({
  {
    type = "recipe",
    name = "nullius-sulfur-hexafluoride",
    enabled = false,
    category = "basic-chemistry",
    subgroup = "organic-chemistry",
    order = "nullius-b",
    energy_required = 5,
    ingredients = {
      {type="fluid", name="nullius-sulfur-dioxide", amount=5, fluidbox_index=1},
      {type="fluid", name="nullius-hydrogen-fluoride", amount=30, fluidbox_index=2}
    },
    results = {
      {type="fluid", name="nullius-steam", amount=5},
      {type="fluid", name="nullius-sulfur-hexafluoride", amount=4}
    },
    main_product = "nullius-sulfur-hexafluoride"
  }
})
table.insert(data.raw.recipe["nullius-power-switch"].ingredients, {type="fluid", name="nullius-sulfur-hexafluoride", amount=1, fluidbox_index=1})
table.insert(data.raw.recipe["nullius-boxed-power-switch"].ingredients, {type="fluid", name="nullius-sulfur-hexafluoride", amount=5, fluidbox_index=1})
table.insert(data.raw.recipe["nullius-transformer"].ingredients, {type="fluid", name="nullius-sulfur-hexafluoride", amount=1, fluidbox_index=1})
table.insert(data.raw.recipe["nullius-boxed-transformer"].ingredients, {type="fluid", name="nullius-sulfur-hexafluoride", amount=5, fluidbox_index=1})

end  -- Fluorine
