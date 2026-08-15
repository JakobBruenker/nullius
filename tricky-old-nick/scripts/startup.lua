
miner_effects = require("scripts.miner")
tech = require("scripts.tech")

local _ROCK_TYPES = {"huge-rock-black", "big-rock-black"}

local function init_nickel()

  -- Multiply the amount of nickel in the starting area by 7.25
  local surface = game.surfaces[1]
  local resource_entities = surface.find_entities_filtered{
    position={0,0}, radius=280,
    name="nullius-nickel-ore"}
  for _, e in pairs(resource_entities) do
    local pos = e.bounding_box.left_top
    local x = pos.x or bbox[1]
    local y = pos.y or bbox[2]
    local r = x * x + y * y
    if r < 20000 then r = 20000 end
    e.amount = math.floor(e.amount * ((7.25 * 20000) / r))
  end

  if #resource_entities == 0 then
    log("Error: No nickel was found in the starting area.")
    return
  end

  -- Spawn some iron rocks on top of the nickel
  local count = 0
  while count < 9 do
    local e = resource_entities[math.floor(math.random(1, #resource_entities))]
    local r = math.floor(math.random() * 256)
    local rock_type = _ROCK_TYPES[(r % 2) + 1]
    local position = e.bounding_box.left_top
    position = {x = position.x + math.random(-1, 2),
                y = position.y + math.random(-1, 2)}
    if surface.can_place_entity{name=rock_type, position=position} then
      surface.create_entity{name=rock_type, position=position}
    end
    count = count + 1
  end
end

script.on_init(
  function()
    init_nickel()
    miner_effects.init_globals()
    for _, force in pairs(game.forces) do
      tech.reset_special_tech(force)
    end
  end
)
