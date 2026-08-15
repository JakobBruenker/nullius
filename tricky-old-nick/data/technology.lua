
local update_helpers = require("data/update-helpers.lua")

local add_tech_unlock = update_helpers.add_tech_unlock
local remove_tech_unlock = update_helpers.remove_tech_unlock
local add_prerequisite = update_helpers.add_prerequisite
local replace_prerequisite = update_helpers.replace_prerequisite
local remove_prerequisite = update_helpers.remove_prerequisite

local FERRONICKEL_TINT = {0.81, 0.96, 0.925}

local function overlay_no(icons)
  -- Create a copy of icons with the "no" symbol overlaid.
  local tbl = {}
  for i, x in ipairs(icons) do
    table.insert(tbl, x)
  end
  table.insert(tbl, {
    icon = "__tricky-old-nick__/graphics/icons/no.png",
    icon_size = 64,
    icon_mipmaps = 3
  })
  return tbl
end

local function obsoletes_effect(localized_recipe_name, recipe_icons)
  -- A research effect that removes a technology.  The actual removal is handled by script.
  return {
    type = "nothing",
    effect_description = {"effect-description.lambent-nil-obsoletes", localized_recipe_name},
    icons = overlay_no(recipe_icons)
  }
end

data:extend({
  {
    type = "technology",
    name = "lambent-nil-nickel-production-1",
    order = "nullius-ba",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64
      }
    },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-ingot-1",
      }
    },
    unit = {
      count = 2,
      ingredients = {{"nullius-geology-pack", 1}},
      time = 6
    },
    prerequisites = {"nullius-iron-working-2", "nullius-carbon-sequestration-2"},
    ignore_tech_cost_multiplier = true
  },
  {
    type = "technology",
    name = "lambent-nil-wire-drawing",
    order = "nullius-bb",
    icons = {{
      icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-silver.png",
      icon_size = 64,
      icon_mipmaps = 4,
      tint = {0.8, 0.95, 0.825}
    }},
    effects = {
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-ferronickel-wire-1",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-wire-1",
      },
      {
        type = "unlock-recipe",
        recipe = "nullius-screen",
      },
    },
    unit = {
      count = 2,
      ingredients = {{"nullius-geology-pack", 1}},
      time = 6
    },
    prerequisites = {"lambent-nil-nickel-production-1"},
    ignore_tech_cost_multiplier = true
  },
  {
    type = "technology",
    name = "lambent-nil-nickel-production-2",
    order = "nullius-ca",
    icons = {{
      icon = "__angelssmeltinggraphics__/graphics/icons/ingot-silver.png",
      icon_size = 64,
      icon_mipmaps = 4,
      scale = scale,
      tint = FERRONICKEL_TINT
    }},
    effects = {
      {
        type = "unlock-recipe",
        recipe = "nullius-crushed-nickel-ore",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-ore-roasting-2",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-ferronickel-ingot-2",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-iron-ore-pelletizing",
      }
    },
    unit = {
      count = 5,
      ingredients = {{"nullius-geology-pack", 1}, {"nullius-mechanical-pack", 1}},
      time = 8
    },
    prerequisites = {"nullius-iron-smelting-2", "nullius-checkpoint-energy-storage"},
    ignore_tech_cost_multiplier = true
  },
  {
    type = "technology",
    name = "lambent-nil-magnetization",
    order = "nullius-ca",
    icons = {
      {
        icon = "__tricky-old-nick__/graphics/technology/transformer_core.png",
        icon_size = 256
      }
    },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "nullius-iron-filings",
      },
      {
        type = "unlock-recipe",
        recipe = "nullius-iron-oxidation",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-oxidation",
      },
      {
        type = "unlock-recipe",
        recipe = "nullius-magnet",
      }
    },
    unit = {
      count = 6,
      ingredients = {{"nullius-geology-pack", 1}, {"nullius-mechanical-pack", 1}},
      time = 8
    },
    prerequisites = {"nullius-metallurgy-2", "lambent-nil-nickel-production-2"},
    ignore_tech_cost_multiplier = true
  },
  {
    type = "technology",
    name = "lambent-nil-iron-prospecting",
    order = "nullius-de",
    icons = {
      { 
        icon = "__base__/graphics/icons/iron-ore.png",
        icon_size = 64
      },
      {
        icon = "__nullius__/graphics/icons/checkpoint.png",
        icon_size = 64,
	tint = {0.6, 0.6, 0.6, 0.6}
      }
    },
    effects = {
      obsoletes_effect(
        {"recipe-name.lambent-nil-nickel-ore-sorting"},
        {{
          icon = "__base__/graphics/icons/iron-ore.png",
          icon_size = 64,
          icon_mipmaps = 4
        }}
      ),
      obsoletes_effect(
        {"recipe-name.lambent-nil-iron-ore-pelletizing"},
        data.raw.recipe["lambent-nil-iron-ore-pelletizing"].icons
      )
    },
    research_trigger = {
      type="scripted",
      trigger_description={"technology-trigger.lambent-nil-iron-prospecting"},
      icon="__base__/graphics/icons/iron-ore.png"
    },
    prerequisites = {"nullius-logistics-2"}
  },
  {
    type = "technology",
    name = "lambent-nil-nickel-production-3",
    order = "nullius-ca",
    icons = {
      {
        icon = "__angelssmeltinggraphics__/graphics/icons/ingot-nickel.png",
        icon_size = 64
      }
    },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "nullius-nickel-solution",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-boxed-nickel-solution",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-ingot-2",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-boxed-nickel-ingot-2",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-nickel-oxide",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-boxed-nickel-oxide",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-ferronickel-alloying",
      },
      {
        type = "unlock-recipe",
        recipe = "lambent-nil-boxed-ferronickel-alloying",
      }
    },
    unit = {
      count = 1800,
      ingredients = {{"nullius-geology-pack", 1}, {"nullius-climatology-pack", 1},
                     {"nullius-mechanical-pack", 1}, {"nullius-electrical-pack", 1},
                     {"nullius-chemical-pack", 2}, {"nullius-physics-pack", 1}},
      time = 45
    },
    prerequisites = {"nullius-battery-storage-3"}
  },
})

add_tech_unlock("nullius-geology-1", "lambent-nil-nickel-ore-sorting")
replace_prerequisite("nullius-iron-smelting-1", "nullius-geology-1", "nullius-water-filtration-1")
remove_prerequisite("nullius-plumbing-1", "nullius-climatology-1")
add_tech_unlock("nullius-iron-smelting-1", "lambent-nil-nickel-ore-roasting-1", "nullius-iron-ingot")
add_tech_unlock("nullius-iron-smelting-1", "lambent-nil-ferronickel-ingot-1", "nullius-iron-ingot")
add_tech_unlock("nullius-iron-working-1", "lambent-nil-ferronickel-rod-1", "nullius-iron-sheet")
add_tech_unlock("nullius-iron-working-1", "lambent-nil-ferronickel-sheet-1", "nullius-broken-pylon")
remove_tech_unlock("nullius-iron-working-2", "nullius-iron-wire")
add_prerequisite("nullius-electromagnetism-1", "lambent-nil-wire-drawing")
add_prerequisite("nullius-metallurgy-1", "lambent-nil-wire-drawing")

-- Player needs stone pipe early, so move sandstone block to an earlier tech
add_tech_unlock("nullius-masonry-1", "nullius-sandstone-block", "nullius-crushed-stone")
remove_tech_unlock("nullius-masonry-2", "nullius-sandstone-block")
replace_prerequisite("nullius-plumbing-2", "nullius-masonry-1", "nullius-masonry-2")


add_prerequisite("nullius-storage-2", "lambent-nil-magnetization")
remove_tech_unlock("nullius-steelmaking-2", "nullius-iron-oxidation")

remove_tech_unlock("nullius-metalworking-2", "nullius-iron-wire-2")
add_tech_unlock("nullius-metalworking-2", "lambent-nil-ferronickel-wire-2", "nullius-steel-sheet-2")
add_tech_unlock("nullius-metalworking-3", "lambent-nil-ferronickel-sheet-2", "nullius-iron-rod-2")
add_tech_unlock("nullius-metalworking-3", "lambent-nil-ferronickel-rod-2", "nullius-steel-rod-2")
add_tech_unlock("nullius-metalworking-3", "lambent-nil-nickel-wire-2")

add_tech_unlock("nullius-electromagnetism-2", "lambent-nil-motor-1-aluminum", "nullius-motor-2")
add_tech_unlock("nullius-energy-distribution-2", "lambent-nil-power-pole-1-aluminum", "nullius-power-pole-2")

add_tech_unlock("nullius-iron-smelting-3", "lambent-nil-nickel-ore-roasting-3", "nullius-iron-oxide")

add_prerequisite("nullius-steelmaking-3", "lambent-nil-nickel-production-3")
replace_prerequisite("nullius-experimental-chemistry-2", "nullius-battery-storage-3",
                     "lambent-nil-nickel-production-3")

for _, t in pairs({"nullius-box-nickel-ore", "nullius-unbox-nickel-ore",
                   "nullius-box-crushed-nickel-ore", "nullius-unbox-crushed-nickel-ore",
                   "nullius-box-nickel-matte", "nullius-unbox-nickel-matte",
                   "nullius-box-ferronickel-ingot", "nullius-unbox-ferronickel-ingot",
                   "nullius-box-nickel-ingot", "nullius-unbox-nickel-ingot",
                   "nullius-box-nickel-oxide", "nullius-unbox-nickel-oxide"}) do
  add_tech_unlock("nullius-packaging-1", t, "nullius-box-bauxite")
end

remove_tech_unlock("nullius-packaging-2", "nullius-box-iron-wire")
remove_tech_unlock("nullius-packaging-2", "nullius-unbox-iron-wire")

for _, t in pairs({"nullius-box-iron-filings", "nullius-unbox-iron-filings",
                   "nullius-box-ferronickel-sheet", "nullius-unbox-ferronickel-sheet",
                   "nullius-box-ferronickel-rod", "nullius-unbox-ferronickel-rod",
                   "nullius-box-ferronickel-wire", "nullius-unbox-ferronickel-wire",
                   "nullius-box-nickel-wire", "nullius-unbox-nickel-wire"}) do
  add_tech_unlock("nullius-packaging-2", t, "nullius-box-steel-plate")
end

add_tech_unlock("nullius-packaging-3", "nullius-box-magnet", "nullius-box-capacitor")
add_tech_unlock("nullius-packaging-3", "nullius-unbox-magnet", "nullius-box-capacitor")

for _, t in pairs({"lambent-nil-boxed-crushed-nickel-ore", "lambent-nil-boxed-nickel-ore-roasting",
                   "lambent-nil-boxed-ferronickel-ingot", "lambent-nil-boxed-nickel-ingot-1",
                   "lambent-nil-boxed-iron-filings", "lambent-nil-boxed-ferronickel-sheet",
                   "lambent-nil-boxed-ferronickel-rod", "lambent-nil-boxed-ferronickel-wire",
                   "lambent-nil-boxed-nickel-wire"}) do
  add_tech_unlock("nullius-mass-production-4", t, "nullius-boxed-steel-ingot-1")
end
remove_tech_unlock("nullius-mass-production-4", "nullius-boxed-iron-wire")

add_tech_unlock("nullius-mass-production-5", "lambent-nil-boxed-magnet", "nullius-boxed-capacitor")
add_tech_unlock("nullius-mass-production-6", "lambent-nil-boxed-nickel-oxidation", "nullius-boxed-graphite-combustion")

local tech = data.raw.technology["nullius-energy-distribution-4"]
table.insert(tech.effects, obsoletes_effect(
               {"entity-name.nullius-power-pole-1"},
               {{icon=data.raw.item["small-electric-pole"].icon}}
))

add_tech_unlock("nullius-asteroid-mining-2", "nullius-guide-drone-nickel-redeploy")
add_tech_unlock("nullius-asteroid-mining-3", "nullius-guide-drone-nickel-2")
