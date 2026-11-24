local _, ns = ...
local MODULE = ns.E:GetModule("ActionBars")

-- bar 1: on top of bar 2
function MODULE:UpdateActionBar1()
    local element = self.ActionBar1
    element:ClearAllPoints()
    element:SetPoint("BOTTOM", self.ActionBar2, "TOP", 0, element.spacing)
end
