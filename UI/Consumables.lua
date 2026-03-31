-- UI/Consumables.lua
-- Enchants, gems, food, flask, potions, and DK runeforges per spec.

local A = AthStats
A.Consumables = {}
local CO = A.Consumables

local function T() return A.GetTheme() end
local function S() return A.GetShared() end
local function U() return A.GetUtils() end

local function RGBA(c, a)
    return c.r, c.g, c.b, a ~= nil and a or (c.a or 1)
end

-- Layout constants
local ROW_H     = 28
local ICON_SIZE = 22

-- Section order for consumables tab
-- For Death Knights, Runeforges replaces WeaponEnchant
local CONS_SECTIONS = {
    { key = "Runeforges",    label = "Runeforges (DK)", custom = true },
    { key = "WeaponEnchant", label = "Weapon Enchant"  },
    { key = "ArmorEnchants", label = "Armor Enchants"  },
    { key = "RingEnchants",  label = "Ring Enchants"   },
    { key = "Gems",          label = "Gems"             },
    { key = "Flask",         label = "Flask"            },
    { key = "Food",          label = "Food"             },
    { key = "Potion",        label = "Potion"           },
    { key = "Healing",       label = "Healing Potion"  },
    { key = "AugmentRune",   label = "Augment Rune"    },
}

-- Internal state
local scrollFrame = nil
local scrollChild = nil
local panel       = nil

-- ── Helpers ──────────────────────────────────────────────────────────────────

local function ClearChildren(f)
    for _, child in ipairs({ f:GetChildren() }) do
        child:Hide()
        child:SetParent(nil)
    end
    for _, region in ipairs({ f:GetRegions() }) do
        region:Hide()
    end
    f:SetHeight(1)
end

-- ── Build ────────────────────────────────────────────────────────────────────

function CO.Build(parent)
    panel = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    panel:SetAllPoints(parent)

    local s = S()

    if s and s.MakeScrollFrame then
        scrollFrame, scrollChild = s.MakeScrollFrame(
            panel, 4, -4,
            parent:GetWidth() - 8,
            parent:GetHeight() - 8,
            0)
    else
        scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
        scrollFrame:SetPoint("TOPLEFT", 4, -4)
        scrollFrame:SetPoint("BOTTOMRIGHT", -24, 4)
        scrollChild = CreateFrame("Frame", nil, scrollFrame)
        scrollChild:SetWidth(parent:GetWidth() - 28)
        scrollChild:SetHeight(1)
        scrollFrame:SetScrollChild(scrollChild)
    end

    panel:Hide()
    return panel
end

-- ── Render ───────────────────────────────────────────────────────────────────

function CO.Render(specKey)
    if not scrollChild then return end
    ClearChildren(scrollChild)

    local t = T()
    local s = S()

    local specData = A.StatsData and A.StatsData.specs and A.StatsData.specs[specKey]
    if not specData then
        local noData = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        noData:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 10, -10)
        noData:SetTextColor(RGBA(t.textMuted))
        noData:SetText("No consumable data found for this spec.")
        scrollChild:SetHeight(40)
        return
    end

    local yOfs = -8
    local rowI = 0

    -- Determine if current spec belongs to a Death Knight
    local isDK = specKey and specKey:match("^DEATHKNIGHT_") ~= nil

    -- Section header helper
    local function SectionHeader(label)
        local hdrFS = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        hdrFS:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
        hdrFS:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
        hdrFS:SetJustifyH("LEFT")
        hdrFS:SetTextColor(RGBA(t.accent))
        hdrFS:SetText(label)
        yOfs = yOfs - 20

        local div = scrollChild:CreateTexture(nil, "OVERLAY")
        div:SetHeight(1)
        div:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
        div:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
        div:SetColorTexture(RGBA(t.borderDim))
        yOfs = yOfs - 4
    end

    -- Entry row helper (item-based)
    local function EntryRow(itemID, name, note)
        rowI = rowI + 1
        local row = CreateFrame("Frame", nil, scrollChild, "BackdropTemplate")
        row:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
        row:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
        row:SetHeight(ROW_H)
        if s then
            s.SetBackdrop(row, (rowI % 2 == 0) and t.rowEven or t.rowOdd, nil)
        end

        -- Icon
        local iconTex = row:CreateTexture(nil, "ARTWORK")
        iconTex:SetSize(ICON_SIZE, ICON_SIZE)
        iconTex:SetPoint("LEFT", row, "LEFT", 4, 0)
        iconTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        if itemID then
            local iconID = C_Item.GetItemIconByID(itemID)
            if iconID then
                iconTex:SetTexture(iconID)
            else
                iconTex:SetTexture(134400)
            end
        else
            iconTex:SetTexture(134400)
        end

        -- Item name (quality coloured if possible)
        local nameFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        nameFS:SetPoint("LEFT", row, "LEFT", ICON_SIZE + 10, 2)
        nameFS:SetWidth(200)
        nameFS:SetJustifyH("LEFT")

        if itemID then
            local iName, _, quality = GetItemInfo(itemID)
            if iName then
                local r, g, b = GetItemQualityColor(quality or 1)
                nameFS:SetTextColor(r, g, b)
                nameFS:SetText(iName)
            else
                nameFS:SetTextColor(RGBA(t.textPri))
                nameFS:SetText(name or ("Item #" .. itemID))
            end
        else
            nameFS:SetTextColor(RGBA(t.textPri))
            nameFS:SetText(name or "")
        end

        -- Note / label
        if note and note ~= "" then
            local noteFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            noteFS:SetPoint("LEFT",  row, "LEFT",  ICON_SIZE + 216, 0)
            noteFS:SetPoint("RIGHT", row, "RIGHT", -6, 0)
            noteFS:SetJustifyH("LEFT")
            noteFS:SetWordWrap(false)
            noteFS:SetTextColor(RGBA(t.textMuted))
            noteFS:SetText(note)
        end

        -- Tooltip on hover
        if itemID then
            row:EnableMouse(true)
            row:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetItemByID(itemID)
                GameTooltip:Show()
            end)
            row:SetScript("OnLeave", function()
                GameTooltip:Hide()
            end)
        end

        yOfs = yOfs - ROW_H - 2
    end

    -- Lookup tables
    local enchants    = A.StatsData and A.StatsData.enchants    or {}
    local gems        = A.StatsData and A.StatsData.gems        or {}
    local consumables = A.StatsData and A.StatsData.consumables or {}

    -- Render each section
    for _, sec in ipairs(CONS_SECTIONS) do
        -- For DKs: show Runeforges, skip WeaponEnchant
        -- For non-DKs: skip Runeforges, show WeaponEnchant
        if sec.key == "Runeforges" and not isDK then
            -- skip runeforges for non-DK
        elseif sec.key == "WeaponEnchant" and isDK then
            -- skip weapon enchant for DK (they use runeforges instead)
        else
            local secData = specData[sec.key]
            if secData and (#secData > 0 or next(secData)) then
                if sec.key == "Runeforges" then
                    -- Runeforges use spellID, not itemID; render with spell tooltip
                    SectionHeader(sec.label)
                    for _, rf in ipairs(secData) do
                        rowI = rowI + 1
                        local row = CreateFrame("Frame", nil, scrollChild, "BackdropTemplate")
                        row:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
                        row:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
                        row:SetHeight(ROW_H)
                        if s then
                            s.SetBackdrop(row, (rowI % 2 == 0) and t.rowEven or t.rowOdd, nil)
                        end

                        -- Icon (spell icon)
                        local iconTex = row:CreateTexture(nil, "ARTWORK")
                        iconTex:SetSize(ICON_SIZE, ICON_SIZE)
                        iconTex:SetPoint("LEFT", row, "LEFT", 4, 0)
                        iconTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                        local spellInfo = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(rf.spellID)
                        if spellInfo and spellInfo.iconID then
                            iconTex:SetTexture(spellInfo.iconID)
                        else
                            iconTex:SetTexture(135955) -- default rune icon
                        end

                        -- Runeforge name (DK blue)
                        local nameFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                        nameFS:SetPoint("LEFT", row, "LEFT", ICON_SIZE + 10, 2)
                        nameFS:SetWidth(200)
                        nameFS:SetJustifyH("LEFT")
                        nameFS:SetTextColor(0.40, 0.80, 1.00)
                        nameFS:SetText(rf.name or ("Spell #" .. rf.spellID))

                        -- Context label
                        if rf.label and rf.label ~= "" then
                            local noteFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                            noteFS:SetPoint("LEFT",  row, "LEFT",  ICON_SIZE + 216, 0)
                            noteFS:SetPoint("RIGHT", row, "RIGHT", -6, 0)
                            noteFS:SetJustifyH("LEFT")
                            noteFS:SetWordWrap(false)
                            noteFS:SetTextColor(RGBA(t.textMuted))
                            noteFS:SetText(rf.label)
                        end

                        -- Spell tooltip on hover
                        row:EnableMouse(true)
                        row:SetScript("OnEnter", function(self)
                            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                            GameTooltip:SetSpellByID(rf.spellID)
                            GameTooltip:Show()
                        end)
                        row:SetScript("OnLeave", function()
                            GameTooltip:Hide()
                        end)

                        yOfs = yOfs - ROW_H - 2
                    end
                else
                    SectionHeader(sec.label)
                    for _, entry in ipairs(secData) do
                        if type(entry) == "number" then
                            local record = enchants[entry] or gems[entry] or consumables[entry]
                            local name   = record and record.name or nil
                            local note   = record and (record.key or record.quality or record.category) or nil
                            EntryRow(entry, name, note and tostring(note) or nil)
                        elseif type(entry) == "table" then
                            EntryRow(entry.id, entry.name, entry.note)
                        end
                    end
                end
            end
        end
    end

    scrollChild:SetHeight(math.abs(yOfs) + 10)
end

-- ── Refresh ──────────────────────────────────────────────────────────────────

function CO.Refresh()
    local specKey = A.MainFrame.GetCurrentSpecKey()
    CO.Render(specKey)
end
