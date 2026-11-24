local _, ns = ...
local MODULE = ns.E:GetModule("ActionBars")

-- bar 2: one row of 12 instead of two halves beside bar 1, on top of bar 3
function MODULE:UpdateActionBar2()
    local element = self.ActionBar2
    local num, size, spacing = element.num, element.size, element.spacing
    element:SetSize(num * size + (num + 1) * spacing, size + 2 * spacing)

    -- the left half becomes the full-row background; button 1 already anchors to it
    element.Left:ClearAllPoints()
    element.Left:SetAllPoints(element)

    -- chain button 7 to button 6, so nothing anchors to the right half anymore
    local button7 = element:GetButton(7)
    button7:ClearAllPoints()
    button7:SetPoint("LEFT", element:GetButton(6), "RIGHT", spacing, 0)
    element.Right:Hide()

    element:ClearAllPoints()
    element:SetPoint("BOTTOM", self.ActionBar3, "TOP", 0, spacing)
end
