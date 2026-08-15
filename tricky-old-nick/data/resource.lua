
local resource_autoplace = require("resource-autoplace")
resource_autoplace.initialize_patch_set("nullius-nickel-ore", true)

data.raw.planet["nauvis"].map_gen_settings.autoplace_settings["entity"]["settings"]["nullius-nickel-ore"] = {}
data.raw.planet["nauvis"].map_gen_settings.autoplace_controls["nullius-nickel-ore"] = {}

data:extend({
  {
    type = "autoplace-control",
    name = "nullius-nickel-ore",
    localised_name = {"", "[entity=nullius-nickel-ore] ", {"entity-name.nullius-nickel-ore"}},
    category = "resource",
    richness = true,
    order = "a-b-b-b" -- After iron
  },

  {
    type = "resource",
    name = "nullius-nickel-ore",
    icons = data.raw.item["nullius-nickel-ore"].icons,
    flags = {"placeable-neutral"},
    order = "a-b-b-b",
    map_color = {0.366, 0.56, 0.51},
    mining_visualisation_tint = {r = 0.895, g = 1.0, b = 0.975, a = 1.0},
    tree_removal_probability = 0.6,
    tree_removal_max_distance = 32 * 32,
    minable = {
      mining_particle = "iron-ore-particle",
      mining_time = 1.0,
      result = "nullius-nickel-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    stage_counts = {15000, 9500, 5500, 2900, 1300, 400, 150, 80},
    stages = {
      sheet = {
        filename = "__base__/graphics/entity/iron-ore/iron-ore.png",
        priority = "extra-high",
        tint = {1, 0.98, 0.76},
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },

    autoplace = resource_autoplace.resource_autoplace_settings {
      name = "nullius-nickel-ore",
      order = "a-b-b-b",
      has_starting_area_placement = true,
      base_density = 1.45,
      base_spots_per_km = 1.75,
      regular_rq_factor_multiplier = 1.0,
      starting_rq_factor_multiplier = 1.75,
      candidate_spot_count = 22,
    }
  }
})
