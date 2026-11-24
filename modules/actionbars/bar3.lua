local _, ns = ...
local MODULE = ns.E:GetModule("ActionBars")

-- bar 3: always shown, at the bottom of the stack
function MODULE:UpdateActionBar3()
    local element = self.ActionBar3

    -- drop Tainted's combat fade
    element.UpdateCombatFade = function() end

    -- take bar 1's spot (Tainted's bottom margin); bar 1 has not moved yet
    element:ClearAllPoints()
    element:SetPoint(self.ActionBar1:GetPoint())
end
