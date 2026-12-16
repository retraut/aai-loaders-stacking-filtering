-- Keep AAI's original entity and item names. This preserves placed loaders.
local names = {"aai-loader", "aai-fast-loader", "aai-express-loader"}
local belt_tech = data.raw.technology["py-transport-belt-capacity-1"]
assert(belt_tech and data.raw.item["py-stack-inserter"], "pY stacking prototypes are required")
assert(feature_flags["space_travel"], "Enable All Feature Flags or Space Age is required for belt stacking")

local function double_ingredient(ingredient)
    if ingredient.amount then ingredient.amount = ingredient.amount * 2 end
    if ingredient.amount_min then ingredient.amount_min = ingredient.amount_min * 2 end
    if ingredient.amount_max then ingredient.amount_max = ingredient.amount_max * 2 end
    if ingredient[2] then ingredient[2] = ingredient[2] * 2 end
end

for _, name in ipairs(names) do
    local entity = assert(data.raw["loader-1x1"][name])
    local recipe = assert(data.raw.recipe[name])
    local original_tech = assert(data.raw.technology[name])

    entity.max_belt_stack_size = settings.startup["aai-loaders-stacking-filtering-stack-size"].value
    entity.filter_count = 2
    entity.per_lane_filters = true

    -- The original recipe cannot consume itself. Expand two copies of its
    -- ingredients, then add the pY stack inserters used by the old addon.
    recipe.ingredients = table.deepcopy(recipe.ingredients)
    for _, ingredient in ipairs(recipe.ingredients) do double_ingredient(ingredient) end
    table.insert(recipe.ingredients, {type = "item", name = "py-stack-inserter", amount = 8})
    recipe.enabled = false

    -- Move the recipe unlock behind pY belt research without changing the
    -- original AAI technology or its other effects.
    for _, technology in pairs(data.raw.technology) do
        for i = #(technology.effects or {}), 1, -1 do
            local effect = technology.effects[i]
            if effect.type == "unlock-recipe" and effect.recipe == name then
                table.remove(technology.effects, i)
            end
        end
    end
    local tech = {
        type = "technology",
        name = name .. "-py-stacking",
        icon = original_tech.icon,
        icon_size = original_tech.icon_size,
        icons = table.deepcopy(original_tech.icons),
        localised_name = {"", {"technology-name." .. name}, " (pY stacking)"},
        prerequisites = {name, "py-transport-belt-capacity-1"},
        effects = {{type = "unlock-recipe", recipe = name}},
        unit = table.deepcopy(belt_tech.unit),
    }
    tech.unit.count = math.max(1, math.floor(tech.unit.count / 2))
    data:extend{tech}
end
