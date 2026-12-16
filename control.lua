script.on_configuration_changed(function(event)
    if not (event.mod_changes and event.mod_changes["aai-loaders-py-stacking"]) then return end
    for _, force in pairs(game.forces) do
        local belt = force.technologies["py-transport-belt-capacity-1"]
        for _, name in ipairs({"aai-loader", "aai-fast-loader", "aai-express-loader"}) do
            local original = force.technologies[name]
            local stacking = force.technologies[name .. "-py-stacking"]
            if belt and belt.researched and original and original.researched and stacking and not stacking.researched then
                stacking.researched = true
            end
        end
    end
end)
