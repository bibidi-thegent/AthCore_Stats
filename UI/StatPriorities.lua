-- UI/StatPriorities.lua
-- Stat priority bars with live combat ratings and guide notes.

local A = AthStats
A.StatPriorities = {}
local SP = A.StatPriorities

local function T() return A.GetTheme() end
local function S() return A.GetShared() end
local function U() return A.GetUtils() end

local function RGBA(c, a)
    return c.r, c.g, c.b, a ~= nil and a or (c.a or 1)
end

-- Use WoW's own global CR_* constants
local STAT_CR = {
    Haste       = CR_HASTE_MELEE,
    Crit        = CR_CRIT_MELEE,
    Mastery     = CR_MASTERY,
    Versatility = CR_VERSATILITY_DAMAGE_DONE,
    Vers        = CR_VERSATILITY_DAMAGE_DONE,
}

local STAT_TOOLTIP = {
    Crit        = "Critical Strike increases the chance for your attacks and heals to deal double damage or healing.",
    Haste       = "Haste increases casting and attack speed, reduces the Global Cooldown, and adds ticks to periodic effects.",
    Mastery     = "Mastery enhances a spec-specific bonus. The effect varies by specialization.",
    Versatility = "Versatility provides a flat increase to damage and healing done, and reduces damage taken by half that amount.",
    Vers        = "Versatility provides a flat increase to damage and healing done, and reduces damage taken by half that amount.",
}

-- Layout constants
local ROW_H    = 28
local BAR_MAX_W = 180
local ICON_SIZE = 22

-- Internal state
local scrollFrame  = nil
local scrollChild  = nil
local panel        = nil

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

local function FormatNumber(n)
    local u = U()
    if u and u.FormatNumber then return u.FormatNumber(n) end
    if not n then return "0" end
    if n >= 1000000 then return string.format("%.1fM", n / 1000000)
    elseif n >= 1000 then return string.format("%.1fK", n / 1000)
    end
    return tostring(n)
end

-- ── Build ────────────────────────────────────────────────────────────────────

function SP.Build(parent)
    panel = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    panel:SetAllPoints(parent)

    local s = S()
    local t = T()

    if s then
        scrollFrame, scrollChild = s.MakeScrollFrame(
            panel, 4, -4,
            parent:GetWidth() - 8,
            parent:GetHeight() - 8,
            0)
    else
        -- Fallback scroll frame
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

function SP.Render(specKey)
    if not scrollChild then return end
    ClearChildren(scrollChild)

    local t = T()
    local s = S()

    local specData = A.StatsData and A.StatsData.specs and A.StatsData.specs[specKey]
    if not specData then
        local noData = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        noData:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 10, -10)
        noData:SetTextColor(RGBA(t.textMuted))
        noData:SetText("No stat data found for this spec.")
        scrollChild:SetHeight(40)
        return
    end

    local prio  = specData.statPriority or {}
    local yOfs  = -8
    local maxW  = math.max(BAR_MAX_W, 1)

    -- Column positions
    local COL_PRIO   = 6
    local COL_STAT   = 28
    local COL_WEIGHT = 144

    -- Header row
    local hdr = CreateFrame("Frame", nil, scrollChild)
    hdr:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
    hdr:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
    hdr:SetHeight(16)

    local function HdrText(parent, x, text)
        local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("LEFT", parent, "LEFT", x, 0)
        fs:SetJustifyH("LEFT")
        fs:SetTextColor(RGBA(t.accent))
        fs:SetText(text)
        return fs
    end

    HdrText(hdr, COL_PRIO,   "Prio")
    HdrText(hdr, COL_STAT,   "Stat")
    HdrText(hdr, COL_WEIGHT, "Weight")

    local hdrCurrent = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hdrCurrent:SetPoint("RIGHT", hdr, "RIGHT", -6, 0)
    hdrCurrent:SetJustifyH("RIGHT")
    hdrCurrent:SetTextColor(RGBA(t.accent))
    hdrCurrent:SetText("Current")

    yOfs = yOfs - 18

    -- Find max weight for bar scaling
    local maxWeight = 1
    for _, entry in ipairs(prio) do
        local w = tonumber(entry.weight) or 0
        if w > maxWeight then maxWeight = w end
    end

    for i, entry in ipairs(prio) do
        local statName = entry.stat or ("Stat " .. i)
        local weight   = tonumber(entry.weight) or 0

        -- Row background
        local row = CreateFrame("Frame", nil, scrollChild, "BackdropTemplate")
        row:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  6, yOfs)
        row:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -6, yOfs)
        row:SetHeight(ROW_H)
        if s then
            s.SetBackdrop(row, (i % 2 == 0) and t.rowEven or t.rowOdd, nil)
        end

        -- Prio number
        local rankFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        rankFS:SetPoint("LEFT", row, "LEFT", COL_PRIO, 0)
        rankFS:SetWidth(20)
        rankFS:SetJustifyH("LEFT")
        rankFS:SetTextColor(RGBA(t.textMuted))
        rankFS:SetText(i .. ".")

        -- Stat name
        local nameFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        nameFS:SetPoint("LEFT", row, "LEFT", COL_STAT, 0)
        nameFS:SetWidth(110)
        nameFS:SetJustifyH("LEFT")
        nameFS:SetTextColor(RGBA(t.textPri))
        nameFS:SetText(statName)

        -- Generic stat tooltip on hover
        local tipText = STAT_TOOLTIP[statName]
        if tipText then
            row:EnableMouse(true)
            row:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:AddLine(statName, RGBA(t.accent))
                GameTooltip:AddLine(tipText, 1, 1, 1, true)
                GameTooltip:Show()
            end)
            row:SetScript("OnLeave", function() GameTooltip:Hide() end)
        end

        -- Weight bar background
        local barBG = row:CreateTexture(nil, "ARTWORK")
        barBG:SetPoint("LEFT", row, "LEFT", COL_WEIGHT, 0)
        barBG:SetSize(maxW, 10)
        barBG:SetColorTexture(0.1, 0.1, 0.2, 0.8)

        -- Weight bar fill
        local barFill = row:CreateTexture(nil, "OVERLAY")
        local fillW   = math.max(2, math.floor((weight / maxWeight) * maxW))
        barFill:SetPoint("LEFT", barBG, "LEFT", 0, 0)
        barFill:SetSize(fillW, 10)
        local brightness = weight / maxWeight
        barFill:SetColorTexture(
            0.30 + 0.32 * brightness,
            0.10 + 0.22 * brightness,
            0.70 + 0.30 * brightness,
            1.0)

        -- Live rating and percentage
        local crIdx = STAT_CR[statName]
        if crIdx then
            local rating  = GetCombatRating(crIdx) or 0
            local pct     = GetCombatRatingBonus(crIdx) or 0.0

            local pctFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            pctFS:SetPoint("RIGHT", row, "RIGHT", -6, 0)
            pctFS:SetJustifyH("RIGHT")
            pctFS:SetTextColor(RGBA(t.teal))
            pctFS:SetText(string.format("(%.1f%%)", pct))

            local ratingFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            ratingFS:SetPoint("RIGHT", pctFS, "LEFT", -6, 0)
            ratingFS:SetJustifyH("RIGHT")
            ratingFS:SetTextColor(RGBA(t.teal))
            ratingFS:SetText(FormatNumber(rating))
        end

        yOfs = yOfs - ROW_H - 2
    end

    -- Guide notes section
    local notes = specData.statNotes
    if notes then
        yOfs = yOfs - 12

        local notesHdr = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        notesHdr:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 8, yOfs)
        notesHdr:SetTextColor(RGBA(t.accent))
        notesHdr:SetText("Guide Notes" .. (notes.mastery and ("  --  " .. notes.mastery) or ""))
        yOfs = yOfs - 18

        -- General note
        if notes.general then
            local genFS = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            genFS:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  12, yOfs)
            genFS:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -12, yOfs)
            genFS:SetJustifyH("LEFT")
            genFS:SetTextColor(RGBA(t.textMuted))
            genFS:SetText(notes.general)
            genFS:SetWordWrap(true)
            yOfs = yOfs - genFS:GetStringHeight() - 8
        end

        -- Per-stat notes
        for _, entry in ipairs(prio) do
            local statName = entry.stat
            local note = notes[statName]
            if note then
                local labelFS = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                labelFS:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 12, yOfs)
                labelFS:SetTextColor(RGBA(t.accent))
                labelFS:SetText(statName .. ":")
                yOfs = yOfs - 14

                local noteFS = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                noteFS:SetPoint("TOPLEFT",  scrollChild, "TOPLEFT",  20, yOfs)
                noteFS:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -12, yOfs)
                noteFS:SetJustifyH("LEFT")
                noteFS:SetTextColor(RGBA(t.textPri))
                noteFS:SetText(note)
                noteFS:SetWordWrap(true)
                yOfs = yOfs - noteFS:GetStringHeight() - 8
            end
        end

        -- Attribution
        local srcFS = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        srcFS:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 12, yOfs)
        srcFS:SetTextColor(RGBA(t.textMuted))
        srcFS:SetText("Source: Wowhead class guides")
        yOfs = yOfs - 16
    end

    scrollChild:SetHeight(math.abs(yOfs) + 10)
end

-- ── Refresh ──────────────────────────────────────────────────────────────────

function SP.Refresh()
    local specKey = A.MainFrame.GetCurrentSpecKey()
    SP.Render(specKey)
end
