
-- This section is copied from Nullius

local BASEENTITY = "__base__/graphics/entity/"

local function create_flare(base_name, suffix)
  local prefix = "nullius-"..base_name
  if (suffix ~= nil) then
    suffix = "-"..suffix
  else
    suffix = ""
  end
  data:extend({
    {
      type = "artillery-flare",
      name = prefix.."-flare"..suffix,
      icons = data.raw.capsule[prefix.."-remote"..suffix].icons,
      shot_category = prefix.."-drone"..suffix,
      flags = {"placeable-off-grid", "not-on-map"},
      map_color = {r=1, g=0.5, b=0},
      life_time = 60 * 60,
      initial_height = 0,
      initial_vertical_speed = 0,
      initial_frame_speed = 1,
      shots_per_flare = 1,
      early_death_ticks = 3 * 60,
      pictures = data.raw["artillery-flare"]["artillery-flare"].pictures
    }
  })
end


local function create_projectile(base_name, suffix, drone_picture, drone_shadow)
  local prefix = "nullius-"..base_name
  if (drone_picture == nil) then
    drone_picture = {
      filename = BASEENTITY .. "destroyer-robot/hr-destroyer-robot.png",
      width = 88,
      height = 77,
      x = 264,
      scale = 0.5
    }
  end
  if (drone_shadow == nil) then
    drone_shadow = {
      filename = BASEENTITY .. "destroyer-robot/hr-destroyer-robot-shadow.png",
      width = 108,
      height = 66,
      x = 324,
      scale = 0.5
    }
  end

  data:extend({
    {
      type = "artillery-projectile",
      name = prefix.."-drone-projectile-"..suffix,
      flags = {"not-on-map"},
      reveal_map = true,
      map_color = {r=1, g=1, b=0},
      chart_picture = data.raw["artillery-projectile"]["artillery-projectile"].chart_picture,
      height_from_ground = 280 / 64,
      drone_picture,
      drone_shadow,

      action = {
        type = "direct",
        action_delivery = {
          type = "instant",
          target_effects = {
            data.raw.projectile["atomic-rocket"].action.action_delivery.target_effects[6],
            data.raw.projectile["atomic-rocket"].action.action_delivery.target_effects[9],
            {
              type = "nested-result",
              action = {
                type = "area",
                show_in_tooltip = false,
                target_entities = false,
                trigger_from_target = true,
                repeat_count = 1000,
                radius = 45,
                action_delivery = {
                  type = "projectile",
                  projectile = "atomic-bomb-wave-spawns-cluster-nuke-explosion",
                  starting_speed = 0.5,
                  starting_speed_deviation = 0.1
                }
              }
            },
            {
              type = "nested-result",
              action = {
                type = "area",
                show_in_tooltip = false,
                target_entities = false,
                trigger_from_target = true,
                repeat_count = 300,
                radius = 45,
                action_delivery = {
                  type = "projectile",
                  projectile = "atomic-bomb-wave-spawns-nuclear-smoke",
                  starting_speed = 0.9,
                  starting_speed_deviation = 0.1
                }
              }
            },
            data.raw.projectile["atomic-rocket"].action.action_delivery.target_effects[18],
            {
              type = "script",
              effect_id = prefix.."-drone-effect-"..suffix
            }
          }
        }
      }
    }
  })
end

local function create_guide(suffix)
  local picture = data.raw["artillery-projectile"]["nullius-scout-drone-projectile-1"].picture
  local shadow = data.raw["artillery-projectile"]["nullius-scout-drone-projectile-1"].shadow
  create_flare("guide", suffix)
  create_projectile("guide", suffix.."-1", picture, shadow)
  create_projectile("guide", suffix.."-2", picture, shadow)
end

-- end section copied from Nullius

create_guide("nickel")
