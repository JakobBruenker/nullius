
local tech = require("scripts.tech")

-- This section is copied from Nullius

function scout_effect(event, range, halt)
  local source = event.source_entity
  if ((source ~= nil) and source.valid) then
    local s = game.surfaces[event.surface_index]
    local px = event.target_position.x
    local py = event.target_position.y
    local d = 16 + (range * 32)
    local bound = {{x = (px - d), y = (py - d)}, {x = (px + d), y = (py + d)}}
    source.force.chart(s, bound)
	if (halt) then s.force_generate_chunk_requests() end 
  end
end

function area_center(event)
  local px = event.target_position.x + 16
  local py = event.target_position.y + 16
  return {x = (px - (px % 32)), y = (py - (py % 32))}
end

function tile_center(event)
  local px = event.target_position.x
  local py = event.target_position.y
  return {x = ((px - (px % 1)) + 0.5), y = ((py - (py % 1)) + 0.5)}
end

function area_bound(center, size)
  return {{(center.x - size), (center.y - size)}, {(center.x + size), (center.y + size)}}
end

function safe_demolition(event, size)
  local s = game.surfaces[event.surface_index]
  local center = area_center(event)
  local a = area_bound(center, size)
  local source = event.source_entity
  local force = nil
  if ((source ~= nil) and source.valid) then force = source.force end
  s.destroy_decoratives{area=a}
  local entities = s.find_entities(a)
  for _, e in pairs(entities) do
    if (e.valid and e.is_entity_with_health and e.destructible and (e ~= source) and
        (e.type == "simple-entity") and (string.find(e.name, "rock") ~= nil)) then
	  if (force ~= nil) then
        e.damage(30000, force, "explosion", source)
	  else
        e.destroy({do_cliff_correction = true})	    
	  end
    end
  end

  entities = s.find_entities(area_bound(center, (size + 3)))
  for _, e in pairs(entities) do
    if (e.valid and ((e.type == "item-entity") or (e.type == "optimized-decorative") or
          (e.type == "cliff") or (e.type == "rail-remnants") or
		  (e.type == "fish") or (e.type == "tile-ghost") or
      ((e.type == "corpse") and (e.name ~= "transport-caution-corpse") and
                 (e.name ~= "invisible-transport-caution-corpse")))) then
      e.destroy({do_cliff_correction = true})
    end
  end
end

local function clear_radius(event, size)
  scout_effect(event, 1)
  safe_demolition(event, (size+4))
  local s = game.surfaces[event.surface_index]
  local c = tile_center(event)
  local a = area_bound(c, (size+2))
  local newtiles = { }
  local tiles = s.find_tiles_filtered{area=a, position=c, radius=(size+1.5),
    name={"deepwater", "water", "water-shallow",
	    "deepwater-green", "water-green", "water-mud"}}
  local j = 0
  for i, t in pairs(tiles) do
    j = j + 1
    newtiles[j] = {name = "nuclear-ground", position = t.position}
  end
  s.set_tiles(newtiles)
end

function miner_effect(event, ore, size, richness, goal_ind, goal_amount)
  clear_radius(event, size)
  local s = game.surfaces[event.surface_index]
  local c = tile_center(event)
  local a = area_bound(c, (size+2))
  local threshold = size * size * 0.14063
  tiles = s.find_tiles_filtered{area=a, position=c, radius=(size+0.5), collision_mask="ground_tile"}
  for i, t in pairs(tiles) do
    local dx = (t.position.x - c.x)
  local dy = (t.position.y - c.y)
  local dist = (dx * dx) + (dy * dy)
  local value = (5000 + (math.random() * 2000)) * richness
  if (dist > threshold) then
    value = (value * threshold) / dist
  end
  local rpos = {x=(t.position.x+0.5), y=(t.position.y+0.5)}
    local e = s.find_entity(ore, rpos)
  if (e ~= nil) then
    e.amount = e.amount + value
  elseif (s.count_entities_filtered{area={{rpos.x-0.49, rpos.y-0.49},
      {rpos.x+0.49, rpos.y+0.49}}, type="resource"}<1) then
    s.create_entity({name=ore, amount=value, position=rpos})
  end
  end

  local entities = s.find_entities(a)
  for _, e in pairs(entities) do
    if (e.valid and (e.type == "mining-drill")) then
    e.active = false
      e.active = true
  end
  end

  if ((goal_ind ~= nil) and (event.source_entity ~= nil) and
      event.source_entity.valid) then
    bump_mission_goal(goal_ind, goal_amount, event.source_entity.force)
  end
end

-- end section copied from Nullius

local function init_globals()
  if storage.built_iron_mining == nil then
    storage.built_iron_mining = {}
  end
end

local function on_built_miner(entity)
  -- Miner was built.  Check if it satisfies the mining checkpoint.
  if not entity.valid then return end
  local force = entity.force
  if storage.built_iron_mining[force.index] then return end

  local radius = entity.prototype.get_mining_drill_radius()
  local surface = entity.surface
  local position = entity.position
  local x, y
  if position[1] ~= nil then
    x = position[1]
    y = position[2]
  else
    x = position.x
    y = position.y
  end

  local entities = surface.find_entities_filtered{
    area={{x - radius, y - radius}, {x + radius, y + radius}},
    name="iron-ore",
    limit=1
  }
  if #entities > 0 then
    -- Found iron ore under the miner
    storage.built_iron_mining[force.index] = true
    tech.trigger_iron_ore(force)
  end
end

return {
  miner_effect=miner_effect,
  on_built_miner=on_built_miner,
  init_globals=init_globals
}
