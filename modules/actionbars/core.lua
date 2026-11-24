local _, ns = ...
local MODULE = ns.E:GetModule("ActionBars")

-- Tainted calls PostInit right after Init builds the bars.
-- UpdateActionBar1/2/3 are added to Tainted's module; a Tainted method with the same name would be replaced.
function MODULE:PostInit()
    -- bars are nil when action bars are disabled in Tainted
    if not self.ActionBar1 then return end

    -- stacked bottom-up; bar 3 takes bar 1's spot, so it runs before bar 1 moves
    self:UpdateActionBar3()
    self:UpdateActionBar2()
    self:UpdateActionBar1()

    -- extra and zone buttons sat at fixed offsets above bar 1; keep Tainted's 10px gap between them
    local bar1 = self.ActionBar1
    local spacing = bar1.spacing
    local zone, extra = _G.TaintedZoneAbilityHolder, _G.TaintedExtraAbilityHolder
    if zone then
        zone:ClearAllPoints()
        zone:SetPoint("BOTTOM", bar1, "TOP", 0, spacing)
    end
    if extra then
        extra:ClearAllPoints()
        extra:SetPoint("BOTTOM", bar1, "TOP", 0, spacing + 10)
    end
end
