
miner_effects = require("scripts.miner")
tech = require("scripts.tech")

local function handle_script_trigger_effect(event_data)
  if event_data.effect_id == "nullius-guide-drone-effect-nickel-1" then
    miner_effects.miner_effect(event_data, "nullius-nickel-ore", 15, 1.2)
  elseif event_data.effect_id == "nullius-guide-drone-effect-nickel-2" then
    miner_effects.miner_effect(event_data, "nullius-nickel-ore", 30, 12.0)
  end
end

local function handle_research_finished_event(event_data)
  tech.reset_special_tech(event_data.research.force)
end

script.on_configuration_changed(
  function(event)
    miner_effects.init_globals()
    for _, force in pairs(game.forces) do
      tech.reset_special_tech(force)
    end
  end
)

script.on_event(defines.events.on_script_trigger_effect,
                handle_script_trigger_effect)

script.on_event(defines.events.on_research_finished,
                handle_research_finished_event)

script.on_event(defines.events.on_research_reversed,
                handle_research_finished_event)

script.on_event(defines.events.on_built_entity,
                function(event_data) miner_effects.on_built_miner(event_data.entity) end,
                {{filter="type", type="mining-drill"}})

script.on_event(defines.events.on_robot_built_entity,
                function(event_data) miner_effects.on_built_miner(event_data.entity) end,
                {{filter="type", type="mining-drill"}})

script.on_event(defines.events.script_raised_built,
                function(event_data) miner_effects.on_built_miner(event_data.entity) end,
                {{filter="type", type="mining-drill"}})
