
local tech = {}

function tech.trigger_iron_ore(force)
  local tech = force.technologies["lambent-nil-iron-prospecting"]
  if not tech then
    log("Can't find iron ore prospecting technology")
    return
  end

  if tech.enabled and not tech.researched then
    force.script_trigger_research("lambent-nil-iron-prospecting")
  end
end

function tech.reset_special_tech(force)
  local tech_geology_1 = force.technologies["nullius-geology-1"]
  local tech_nickel_2 = force.technologies["lambent-nil-nickel-production-2"]
  local tech_iron = force.technologies["lambent-nil-iron-prospecting"]
  local tech_energy_1 = force.technologies["nullius-energy-distribution-1"]
  local tech_energy_4 = force.technologies["nullius-energy-distribution-4"]
  local recipe_iron1 = force.recipes["lambent-nil-nickel-ore-sorting"]
  recipe_iron1.enabled = tech_geology_1.researched and not tech_iron.researched
  local recipe_iron2 = force.recipes["lambent-nil-iron-ore-pelletizing"]
  recipe_iron2.enabled = tech_nickel_2.researched and not tech_iron.researched
  local recipe_power1 = force.recipes["small-electric-pole"]
  recipe_power1.enabled = tech_energy_1.researched and not tech_energy_4.researched

  if storage.built_iron_mining[force.index] then
    tech.trigger_iron_ore(force)
  end
end

return tech
