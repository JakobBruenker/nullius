
local resource_autoplace = require("resource-autoplace")
local update_helpers = require("data/update-helpers.lua")

local add_tech_unlock = update_helpers.add_tech_unlock
local remove_tech_unlock = update_helpers.remove_tech_unlock
local add_prerequisite = update_helpers.add_prerequisite
local replace_prerequisite = update_helpers.replace_prerequisite
local remove_prerequisite = update_helpers.remove_prerequisite

local replace_ingredient = update_helpers.replace_ingredient
local replace_result = update_helpers.replace_result
local replace_ingredient_name = update_helpers.replace_ingredient_name
local replace_result_name = update_helpers.replace_result_name

local function deepcopy(t)
  copy = {}
  for k, v in pairs(t) do
    if type(v) == "table" then
      copy[k] = deepcopy(v)
    else
      copy[k] = v
    end
  end
  return copy
end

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

local function insert_nickel(rock, min, max)
  if rock.minable.results ~= nil then
    table.insert(rock.minable.results, {type="item", name="nullius-nickel-ore", amount_min=min, amount_max=max})
  elseif rock.minable.result ~= nil then
    -- Convert single result to table form
    rock.minable.results = {
      {type="item", name=rock.minable.result, amount_min=rock.minable.count, amount_max=rock.minable.count},
      {type="item", name="nullius-nickel-ore", amount_min=min, amount_max=max}
    }
    rock.minable.result = nil
    rock.minable.count = nil
  end
  if rock.loot ~= nil then
    table.insert(rock.loot, {item="nullius-nickel-ore", probability=1, count_min=min, count_max=max})
  end
end  

-- Nickel in volcanic rocks
for _, rock in pairs(data.raw["simple-entity"]) do
  if string.sub(rock.name, -9, -1) == "-volcanic" or
     string.sub(rock.name, -6, -1) == "-black" then
    if string.sub(rock.name, 1, 10) == "rock-huge-" then
      insert_nickel(rock, 2, 8)
    elseif string.sub(rock.name, 1, 9) == "rock-big-" then
      insert_nickel(rock, 0, 4)
    elseif string.sub(rock.name, 1, 14) == "sand-rock-big-" then
      insert_nickel(rock, 0, 4)
    end
  end
end

-- Override Nullius's default to remove iron from starting area
data.raw.resource["iron-ore"].autoplace =
    resource_autoplace.resource_autoplace_settings {
      name = "iron-ore",
      order = "a-b-b",
      base_density = 9,
      has_starting_area_placement = false,
      regular_rq_factor_multiplier = 1.10,
      starting_rq_factor_multiplier = 1.5,
      candidate_spot_count = 22,
    }

-- Provide one extra distillery, one extra battery, two extra broken solar panels on landing
table.insert(
  data.raw["simple-entity-with-owner"]["nullius-landing-propulsion"].minable.results,
  {type="item", name="nullius-distillery-1", amount=1}
)

for _, product in ipairs(data.raw["simple-entity-with-owner"]["nullius-landing-machine-2"].minable.results) do
  if product.name == "nullius-grid-battery-1" then
    product.amount = product.amount + 1
  end
  if product.name == "nullius-broken-solar-panel" then
    product.amount = product.amount + 2
  end
end

data.raw.item["nullius-iron-wire"].hidden = true
data.raw.item["nullius-box-iron-wire"].hidden = true
data.raw.item["nullius-iron-wire"].subgroup = "hidden"
data.raw.item["nullius-box-iron-wire"].subgroup = "hidden"
data.raw.recipe["nullius-iron-wire"].hidden = true
data.raw.recipe["nullius-iron-wire-2"].hidden = true
data.raw.recipe["nullius-boxed-iron-wire"].hidden = true
data.raw.recipe["nullius-box-iron-wire"].hidden = true
data.raw.recipe["nullius-unbox-iron-wire"].hidden = true

-- Replace the iron ingredient from lambent nil
local battery_iron_amount = 4 * data.raw.recipe["nullius-battery-2"].results[1].amount
replace_ingredient("nullius-battery-2", "nullius-steel-wire",
                   {type="item", name="nullius-iron-filings", amount=battery_iron_amount})
replace_ingredient("nullius-boxed-battery-2", "nullius-box-steel-wire",
                   {type="item", name="nullius-box-iron-filings", amount=battery_iron_amount})

table.insert(data.raw.gun["nullius-drone-cannon"].attack_parameters.ammo_categories,
             "nullius-guide-drone-nickel")

local item = data.raw.item["nullius-asteroid-miner-1"]
for _, p in pairs(item.rocket_launch_products) do
  if p.name == "nullius-guide-drone-iron-1" then
    p.probability = 0.66667 * p.probability
  end
end
table.insert(item.rocket_launch_products, {name="nullius-guide-drone-nickel-1", amount=1, probability=0.2})

local item = data.raw.item["nullius-asteroid-miner-2"]
for _, p in pairs(item.rocket_launch_products) do
  if p.name == "nullius-guide-drone-iron-1" then
    p.probability = 0.66667 * p.probability
  end
end
table.insert(item.rocket_launch_products, {name="nullius-guide-drone-nickel-1", amount=1, probability=0.5})

-- Iron mining checkpoint
add_prerequisite("nullius-geology-2", "lambent-nil-iron-prospecting")
add_prerequisite("nullius-checkpoint-freight-logistics", "lambent-nil-iron-prospecting")

-- If fluorine is enabled, change some technologies
if data.raw.technology["lambent-nil-fluorine-chemistry-1"] ~= nil then

-- Rename Fluorine chemistry (1,2) to Fluorine chemistry (2,3)
for _, t in pairs(data.raw.technology) do
  for i, p in ipairs(t.prerequisites or {}) do
    if p == "lambent-nil-fluorine-chemistry-1" then
      t.prerequisites[i] = "lambent-nil-fluorine-chemistry-2"
    end
  end
end

local fc2 = table.deepcopy(data.raw.technology["lambent-nil-fluorine-chemistry-1"])
fc2.name = "lambent-nil-fluorine-chemistry-2"
data:extend({fc2})

-- Move sulfuric acid and hydrogen fluoride to new fluorine chemistry 1
remove_tech_unlock("nullius-sulfur-processing-1", "nullius-acid-sulfuric")
remove_tech_unlock("lambent-nil-fluorine-chemistry-2", "nullius-hydrogen-fluoride")

-- Add new fluorine chemistry 1
data:extend({
  {
    type = "technology",
    name = "lambent-nil-fluorine-chemistry-1",
    order = "nullius-ba",
    icons = data.raw.fluid["nullius-hydrogen-fluoride"].icons,
    ignore_tech_cost_multiplier = true,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "nullius-acid-sulfuric"
      },
      {
        type = "unlock-recipe",
        recipe = "nullius-hydrogen-fluoride"
      }
    },
    unit = {
      count = 4,
      ingredients = {{"nullius-geology-pack", 1}, {"nullius-climatology-pack", 1},
                     {"nullius-mechanical-pack", 1}},
      time = 5
    },
    prerequisites = {"lambent-nil-phosphorus-chemistry-1", "lambent-nil-nickel-production-2"}
  },         
  fc
})

add_prerequisite("nullius-inorganic-chemistry-2", "lambent-nil-fluorine-chemistry-1")

add_tech_unlock("nullius-energy-distribution-2", "nullius-sulfur-hexafluoride")

end  -- Fluorine
