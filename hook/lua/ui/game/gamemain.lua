local OldDeselectSelens = DeselectSelens

function DeselectSelens(selection)
    local isShift = IsKeyDown("shift")
    local isAlt = IsKeyDown("menu")
    local isControl = IsKeyDown("control")

    if isShift and isControl then
        local factorySelection = EntityCategoryFilterDown(categories.FACTORY, selection)

        if table.getn(factorySelection) == table.getn(selection) then
            return selection, false
        end

        return factorySelection, true
    end

    if isAlt and isShift then
        local engineerCategories = (categories.ENGINEER - categories.COMMAND) + categories.SUBCOMMANDER
        local engineerSelection = EntityCategoryFilterDown(engineerCategories, selection)
        local newSelection = {}

        for _, unit in engineerSelection do
            if EntityCategoryContains(categories.SUBCOMMANDER, unit) then
                local bp = unit:GetBlueprint()
                local selectionPriority = bp.SelectionPriority or (bp.General and bp.General.SelectionPriority)
                if selectionPriority == 3 then
                    table.insert(newSelection, unit)
                end
            else
                table.insert(newSelection, unit)
            end
        end

        if table.getn(newSelection) == table.getn(selection) then
            return selection, false
        end
        -- If no engineers found, don't clear the selection ? leave it unchanged
        if table.getn(newSelection) == 0 then
            if table.getn(engineerSelection) > 0 then
                return newSelection, true
            end
            return selection, false
        end
        return newSelection, true
    end
    if isShift then
        return selection, false
    end
    return OldDeselectSelens(selection)
end
