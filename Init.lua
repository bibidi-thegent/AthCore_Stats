-- Init.lua
-- Event wiring and AthCore registration for AthStats.

local A = AthStats

-- ── Slash command ────────────────────────────────────────────────────────────

SLASH_ATHSTATS1 = "/athstats"

SlashCmdList["ATHSTATS"] = function()
    A.MainFrame.Toggle()
end

-- ── Event frame ──────────────────────────────────────────────────────────────

local eventFrame = CreateFrame("Frame", "AthStatsEventFrame")

eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")

eventFrame:SetScript("OnEvent", function(_, event, ...)
    if event == "ADDON_LOADED" then
        local name = ...
        if name == "AthCore_Stats" then
            A.ConfigInit()
            A.MainFrame.Build()

            -- Register with AthCore if available
            if _G["AthCore"] and AthCore.Registry then
                AthCore.Registry.RegisterModule({
                    id     = "AthStats",
                    label  = "Stats & Consumables",
                    icon   = "Interface\\Icons\\Spell_ChargePositive",
                    toggle = function() A.MainFrame.Toggle() end,
                    show   = function() A.MainFrame.Show() end,
                    hide   = function() A.MainFrame.Hide() end,
                    frame  = A.MainFrame.GetFrame(),
                    slash  = { "stats", "s" },
                    order  = 40,
                })
            end

            print("|cffFFD100[AthStats]|r v" .. A.VERSION .. " loaded. |cffFFD700/athstats|r to open.")
        end

    elseif event == "PLAYER_LOGIN" then
        -- Refresh on login to pick up current spec
        C_Timer.After(1, function()
            A.MainFrame.OnSpecChanged()
        end)

    elseif event == "PLAYER_SPECIALIZATION_CHANGED" then
        local unit = ...
        if unit == "player" then
            A.MainFrame.OnSpecChanged()
        end
    end
end)
