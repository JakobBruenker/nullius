-- Functions that apply common changes to prototypes.

local update_helpers = {}

local function clone_table(t)
  u = {}
  for k, v in pairs(t) do
    u[k] = v
  end
  return u
end

-- Find index of value in list.  Return nil if absent.
local function find_index(list, match)
  for i, v in ipairs(list) do
    if match(v) then
      return i
    end
  end
end

local function remove_from_list(list, item_or_match, description, context)
  local matcher
  if type(item_or_match) == "function" then
    matcher = item_or_match
  else
    matcher = function (v) return v == item_or_match end
  end
  local i = find_index(list, matcher)
  if (i == nil) then
    error("Cannot remove " .. description .. " from " .. context)
  end
  table.remove(list, i)
end

local function replace_in_list(list, item_or_match, replacement_or_transform, context)
  local matcher
  if type(item_or_match) == "function" then
    matcher = item_or_match
  else
    matcher = function (v) return v == item_or_match end
  end
  local i = find_index(list, matcher)
  if (i == nil) then
    error("Cannot replace item in " .. context)
  end
  if type(replacement_or_transform) == "function" then
    list[i] = replacement_or_transform(list[i])
  else
    list[i] = replacement_or_transform
  end
end

function update_helpers.remove_ingredient(recipe_name, ingredient_name)
  remove_from_list(
    data.raw.recipe[recipe_name].ingredients,
    function (v) return v.name == ingredient_name end,
    "ingredient " .. ingredient_name,
    "recipe " .. recipe_name
  )
end

function update_helpers.remove_result(recipe_name, result_name)
  remove_from_list(
    data.raw.recipe[recipe_name].results,
    function (v) return v.name == result_name end,
    "result " .. result_name,
    "recipe " .. recipe_name
  )
end

function update_helpers.replace_ingredient(recipe_name, ingredient_name, replacement_or_transform)
  replace_in_list(
    data.raw.recipe[recipe_name].ingredients,
    function (v) return v[1] == ingredient_name or v.name == ingredient_name end,
    replacement_or_transform,
    "recipe " .. recipe_name
  )
end

function update_helpers.replace_ingredient_name(recipe_name, ingredient_name, replacement_name)
  local function replace_name(item)
    item = clone_table(item)
    if item.name ~= nil then
      item.name = replacement_name
    else
      item[1] = replacement_name
    end
    return item
  end
  update_helpers.replace_ingredient(recipe_name, ingredient_name, replace_name)
end

function update_helpers.replace_result(recipe_name, result_name, replacement)
  local recipe = data.raw.recipe[recipe_name]
  if recipe.main_product == result_name then
    recipe.main_product = replacement.name
  end
  if recipe.result == result_name then
    recipe.result = nil
    recipe.results = {replacement}
  else
    replace_in_list(
      recipe.results,
      function (v) return v[1] == ingredient_name or v.name == ingredient_name end,
      replacement,
      "recipe " .. recipe_name
    )
  end
end

function update_helpers.replace_result_name(recipe_name, result_name, replacement_name)
  local recipe = data.raw.recipe[recipe_name]
  if recipe == nil then
    error("Recipe " .. recipe_name .. " does not exist")
  end
  if recipe.main_product == result_name then
    recipe.main_product = replacement_name
  end
  if recipe.result == result_name then
    recipe.result = replacement_name
  else
    local function transform(item)
      item = clone_table(item)
      if item.name ~= nil then
        item.name = replacement_name
      else
        item[1] = replacement_name
      end
      return item
    end
    replace_in_list(
      recipe.results,
      function (v) return v[1] == result_name or v.name == result_name end,
      transform,
      "recipe " .. recipe_name
    )
  end
end

function update_helpers.add_prerequisite(tech_name, new_prerequisite)
  table.insert(data.raw.technology[tech_name].prerequisites, new_prerequisite)
end

function update_helpers.remove_prerequisite(tech_name, prerequisite_name)
  remove_from_list(
    data.raw.technology[tech_name].prerequisites,
    prerequisite_name,
    "prerequisite " .. prerequisite_name,
    "technology " .. tech_name
  )
end

function update_helpers.replace_prerequisite(tech_name, old_prerequisite, new_prerequisite)
  replace_in_list(
    data.raw.technology[tech_name].prerequisites,
    old_prerequisite,
    new_prerequisite,
    "technology " .. tech_name
  )
end

function update_helpers.remove_tech_unlock(tech_name, unlock_name)
  local function match_unlock(e)
    return e.type == "unlock-recipe" and e.recipe == unlock_name
  end
  remove_from_list(
    data.raw.technology[tech_name].effects,
    match_unlock,
    "unlock " .. unlock_name,
    "technology " .. tech_name
  )
end

function update_helpers.add_tech_unlock(tech_name, unlock_name, before_recipe_name)
  -- Make technology tech_name unlock recipe unlock_name.
  -- If before_recipe_name is given, the new unlock is inserted before that
  -- in the unlock list.
  effects_table = data.raw.technology[tech_name].effects
  -- Default is to add at the end of the table
  pos = #effects_table + 1
  if before_recipe_name ~= nil then
    -- Find index of recipe named before_recipe_name
    for i, eff in ipairs(effects_table) do
      if eff.type == "unlock-recipe" and eff.recipe == before_recipe_name then
        pos = i
        break
      end
    end
  end
 
  table.insert(effects_table, pos, {type = "unlock-recipe", recipe = unlock_name})
end

function update_helpers.alter_ingredient_amount(recipe_name, ingredient_name, amount_transform)
  local recipe = data.raw.recipe[recipe_name]
  for _, ingredient in ipairs(recipe.ingredients) do
    if ingredient.name == ingredient_name then
      ingredient.amount = amount_transform(ingredient.amount)
      return
    elseif ingredient[1] == ingredient_name then
      ingredient[2] = amount_transform(ingredient[2])
      return
    end
  end
  error("Cannot find ingredient " .. ingredient_name .. " in " .. recipe_name)
end

function update_helpers.alter_result_amount(recipe_name, result_name, amount_transform)
  local recipe = data.raw.recipe[recipe_name]
  if recipe.results ~= nil then
    for _, result in ipairs(recipe.results) do
      if result.name == result_name then
        result.amount = amount_transform(result.amount)
        return
      elseif result[1] == result_name then
        result[2] = amount_transform(result[2])
        return
      end
    end
  elseif recipe.result == result_name then
    recipe.result_count = amount_transform(recipe.result_count or 1)
    return
  end
  error("Cannot find result " .. result_name .. " in " .. recipe_name)
end

function update_helpers.set_item_hidden(item_name)
  local item = data.raw.item[item_name]
  item.subgroup = "zzz-hidden"
  item.hidden = true
end

return update_helpers
