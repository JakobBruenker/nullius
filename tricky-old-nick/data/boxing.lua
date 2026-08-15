
-- The following code for making boxed items and boxing/unboxing
-- recipes is copied from nullius.
local box_stack_size = {
  [10] = 5,
  [20] = 10,
  [50] = 20,
  [100] = 50,
  [200] = 100,
  [500] = 100
}


local function create_boxed_item(base_name, group, box_order,
        full_name, category, stack_size)
  if (full_name == nil) then
    full_name = "nullius-"..base_name
  end
  if (category == nil) then
    category = "item"
  end
  if (group == nil) then
    group = "misc"
  end
  local item = data.raw[category][full_name]
  if (stack_size == nil) then
    stack_size = item.stack_size
  end
  local ratio = 5
  if (stack_size > 300) then
    ratio = 10
  end
  local box_stack = box_stack_size[stack_size]
  if (box_stack == nil) then
    box_stack = math.max(1, math.floor((2 * stack_size / ratio)))
  elseif (item.subgroup == "research-pack") then
    box_stack = box_stack * 2
  end

  local localname = {"item-name."..full_name}
  if (item.localised_name ~= nil) then
    localname = item.localised_name
  elseif (item.place_result ~= nil) then
    localname = {"entity-name."..item.place_result}
  elseif (item.place_as_equipment_result ~= nil) then
    localname = {"equipment-name."..item.place_as_equipment_result}
  end

  data:extend({
    {
      type = "item",
      name = "nullius-box-"..base_name,
      localised_name = {"item-name.nullius-box", localname},
      subgroup = "boxing-"..group,
      order = "nullius-"..box_order,
      stack_size = box_stack
    },
    {
      type = "recipe",
      name = "nullius-box-"..base_name,
      localised_name = {"recipe-name.nullius-boxing", localname},
      category = "packaging",
      enabled = false,
      always_show_made_in = true,
      show_amount_in_title = false,
      always_show_products = true,
      allow_as_intermediate = false,
      no_productivity = true,
	  hide_from_stats = true,
	  requester_paste_multiplier = 5,
      energy_required = 1,
      ingredients = {
        {type="item", name= full_name, amount = 4*ratio}
      },
       results = {
			  {type="item", name="nullius-box-"..base_name, amount = 4}
		  }
    },
    {
      type = "recipe",
      name = "nullius-unbox-"..base_name,
      localised_name = {"recipe-name.nullius-unbox", localname},
      category = "packaging",
      subgroup = "unboxing-"..group,
      order = "nullius-"..box_order,
      enabled = false,
      always_show_made_in = true,
      show_amount_in_title = false,
      always_show_products = true,
      allow_decomposition = false,
      allow_as_intermediate = false,
      no_productivity = true,
	  hide_from_stats = true,
	  requester_paste_multiplier = 4,
      energy_required = 0.2,
      ingredients = {
        {type="item", name="nullius-box-"..base_name, amount = 1}
      },
       results = {
			  {type="item", name=full_name, amount = ratio}
		  }
    }
  })
end

local function change_boxed_subgroup(base_name, group, box_order)
   data.raw.item["nullius-box-" .. base_name].subgroup = "boxing-" .. group
   data.raw.recipe["nullius-unbox-" .. base_name].subgroup = "unboxing-" .. group
   if box_order ~= nil then
     data.raw.item["nullius-box-" .. base_name].order = "nullius-" .. box_order
     data.raw.recipe["nullius-unbox-" .. base_name].order = "nullius-" .. box_order
   end
end

-- End of copied code

create_boxed_item("nickel-ore", "iron", "f-a")
create_boxed_item("crushed-nickel-ore", "iron", "f-b")
create_boxed_item("nickel-matte", "iron", "f-c")
create_boxed_item("nickel-oxide", "iron", "f-d")
create_boxed_item("ferronickel-ingot", "iron", "f-e")
create_boxed_item("nickel-ingot", "iron", "f-f")

change_boxed_subgroup("iron-plate", "iron-product")
change_boxed_subgroup("iron-rod", "iron-product")
change_boxed_subgroup("iron-sheet", "iron-product")
change_boxed_subgroup("iron-gear", "iron-product")

create_boxed_item("iron-filings", "iron-product", "k")
create_boxed_item("ferronickel-rod", "iron-product", "l-b")
create_boxed_item("ferronickel-sheet", "iron-product", "l-c")
create_boxed_item("ferronickel-wire", "iron-product", "l-d")
create_boxed_item("nickel-wire", "iron-product", "l-e")
create_boxed_item("magnet", "iron-product", "m")
