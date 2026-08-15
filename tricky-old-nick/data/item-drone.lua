
-- This section is copied from Nullius

local ICONPATH = "__nullius__/graphics/icons/"
local ENTITYPATH = "__nullius__/graphics/entity/"

local item_sounds = require("__base__.prototypes.item_sounds")

local function create_drone(base_name, group, suborder, base_suffix, stack, flare, drone_icons, remote_icons, number)
  local prefix = "nullius-"..base_name
  local suffix = ""
  if (base_suffix ~= nil) then
    suffix = "-"..base_suffix
  end
  local suffix1 = suffix
  if (number ~= nil) then
    suffix = suffix.."-"..number
  end
  local drone_name = prefix.."-drone"..suffix
  local drone_icon = {
    icon = ICONPATH .. base_name..suffix..".png",
    icon_size = 64
  }
  if (drone_icons == nil) then
    drone_icons = { drone_icon }
  end
  if (remote_icons == nil) then
    remote_icons = {
      {
        icon = ICONPATH .. "target.png",
        icon_size = 64
      },
      drone_icon
    }
  end

  if (flare == nil) then
    flare = drone_name
    data:extend({
      {
        type = "capsule",
        name = prefix.."-remote"..suffix,
        icons = remote_icons,
        flags = {"spawnable", "only-in-cursor", "not-stackable"},
        hidden_in_factoriopedia = true,
        capsule_action = {
          type = "artillery-remote",
          flare = prefix.."-flare"..suffix
        },
        subgroup = group.."-remote",
        order = "nullius-"..suborder,
        stack_size = 1
      }
    })
  end

  local lname = nil
  if (number ~= nil) then
    lname = {"", {"item-name."..prefix.."-drone"..suffix1}, " ", tostring(number)}
  end

  data:extend({
    {
      type = "ammo",
      name = drone_name,
      localised_name = lname,
      icons = drone_icons,
      subgroup = group,
      order = "nullius-"..suborder,
      stack_size = stack,
      ammo_category = flare,
      ammo_type = {
        target_type = "position",
        action = {
          type = "direct",
          action_delivery = {
            type = "artillery",
            projectile = prefix.."-drone-projectile"..suffix,
            starting_speed = 1,
            direction_deviation = 0,
            range_deviation = 0,
            source_effects = {
              type = "create-explosion",
              entity_name = "artillery-cannon-muzzle-flash"
            }
          }
        }
      }
    }
  })
end

local function create_miner(mineral, suborder, group, landfill, iname, isize, itint)
  local drone_icons1 = {
    {
      icon = ICONPATH .. "asteroid-miner-1.png",
      icon_size = 64
    },
    {
      icon = iname,
      icon_size = isize,
      tint = itint,
      scale = (0.5 * (32 / isize)),
      shift = {0, 7}
    }
  }
  local drone_icons2 = {
    {
      icon = ICONPATH .. "asteroid-miner-2.png",
      icon_size = 64
    },
    {
      icon = iname,
      icon_size = isize,
      tint = itint,
      scale = (0.6 * (32 / isize)),
      shift = {0, 8}
    }
  }
  local remote_icons = {
    {
      icon = ICONPATH .. "target.png",
      icon_size = 64
    },
    {
      icon = iname,
      icon_size = isize,
      tint = itint,
      scale = (0.75 * (32 / isize)),
      shift = {0, -2}
    }
  }
  local sg = "asteroid-"..group
  create_drone("guide", sg, suborder.."b", mineral, 10, "nullius-guide-drone-"..mineral, drone_icons1, remote_icons, 1)
  create_drone("guide", sg, suborder.."c", mineral, 5, "nullius-guide-drone-"..mineral, drone_icons2, remote_icons, 2)
  data:extend({
    {
      type = "capsule",
      name = "nullius-guide-remote-"..mineral,
      icons = remote_icons,
      flags = {"spawnable", "only-in-cursor","not-stackable"},
      hidden_in_factoriopedia = true,
      capsule_action = {
        type = "artillery-remote",
        flare = "nullius-guide-flare-"..mineral
      },
      subgroup = sg,
      order = "nullius-"..suborder.."e",
      inventory_move_sound = item_sounds.artillery_remote_inventory_move,
      pick_sound = item_sounds.mechanical_inventory_pickup,
      drop_sound = item_sounds.artillery_remote_inventory_move,
      stack_size = 1
    },
    {
      type = "recipe",
      name = "nullius-guide-drone-"..mineral.."-redeploy",
      localised_name = {"recipe-name.nullius-redeploy", {"item-name.nullius-guide-drone-"..mineral}},
      icons = {
        {
          icon = ICONPATH .. "asteroid-miner-1.png",
          icon_size = 64
        },
        {
          icon = iname,
          icon_size = isize,
          tint = itint,
          scale = (0.4 * (32 / isize)),
          shift = {10, 10}
        }
      },
      enabled = false,
      always_show_made_in = true,
      always_show_products = true,
      allow_as_intermediate = false,
      allow_decomposition = false,
      no_productivity = true,
      category = "huge-crafting",
      subgroup = sg,
      order = "nullius-"..suborder.."d",
      energy_required = 20,
      ingredients = {
        {type = "item", name = "nullius-guide-drone-"..mineral.."-1", amount = 2},
        {type = "item", name = "nullius-box-astronomy-pack", amount = 1}
      },
      results = {
				{type="item", name="nullius-asteroid-miner-1", amount = 1}
			}
    },
    {
      type = "recipe",
      name = "nullius-guide-drone-"..mineral.."-2",
      enabled = false,
      always_show_made_in = true,
      always_show_products = true,
      category = "huge-crafting",
      energy_required = 30,
      ingredients = {
        {type = "item", name = "nullius-guide-drone-"..mineral.."-1", amount = 40},
        {type = "item", name = "nullius-relay-3", amount = 1}
      },
      results = {
				{type="item", name="nullius-guide-drone-"..mineral.."-2", amount = 1}
			}
    }
  })
end

-- End section copied from nullius

create_miner("nickel", "b", 3, "red", "__base__/graphics/icons/iron-ore-2.png", 64, {0.98, 1, 0.8})
