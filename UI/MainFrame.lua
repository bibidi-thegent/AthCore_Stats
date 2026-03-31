-- UI/MainFrame.lua
-- Standalone window with sub-tabs: Stats | Consumables

local A = AthStats
A.MainFrame = {}
local MF = A.MainFrame

local frame     = nil
local subTabs   = {}
local activeTab = "stats"
local panels    = {}

local SUB_TAB_H = 28
local SPEC_BAR_H = 36

-- Internal references
local classDD   = nil
local specDD    = nil

local function T() return A.GetTheme() end
local function S() return A.GetShared() end
local function U() return A.GetUtils() end

-- ── Colour helper (inline fallback when AthCore.Utils is absent) ─────────────

local function RGBA(c, a)
    return c.r, c.g, c.b, a ~= nil and a or (c.a or 1)
end

-- ── Friendly name helper ─────────────────────────────────────────────────────

local function FriendlyName(key)
    return (key:gsub("(%a+)", function(w)
        return w:sub(1,1):upper() .. w:sub(2):lower()
    end):gsub("_", " "))
end

-- ── Dropdown data builders ───────────────────────────────────────────────────

local function BuildClassItems()
    local seen  = {}
    local items = {}
    if not A.StatsData or not A.StatsData.specs then return items end
    for specKey in pairs(A.StatsData.specs) do
        local cls = specKey:match("^([^_]+)")
        if cls and not seen[cls] then
            seen[cls] = true
            table.insert(items, { text = FriendlyName(cls), value = cls })
        end
    end
    table.sort(items, function(a, b) return a.text < b.text end)
    return items
end

local function BuildSpecItemsForClass(clsKey)
    local items = {}
    if not A.StatsData or not A.StatsData.specs then return items end
    for specKey in pairs(A.StatsData.specs) do
        local cls, spec = specKey:match("^([^_]+)_(.+)$")
        if cls == clsKey then
            table.insert(items, { text = FriendlyName(spec), value = specKey })
        end
    end
    table.sort(items, function(a, b) return a.text < b.text end)
    return items
end

-- ── Helper: current spec key ─────────────────────────────────────────────────

local function GetCurrentSpecKey()
    local charDB = A.CharDB or {}
    local cls    = charDB.lastClass or ""
    local spec   = charDB.lastSpec  or ""
    if cls == "" or spec == "" then
        local u = U()
        if u and u.GetPlayerSpecInfo then
            local detCls, detSpec = u.GetPlayerSpecInfo()
            cls  = detCls  or ""
            spec = detSpec or ""
        else
            -- Minimal fallback without AthCore
            local _, classKey = UnitClass("player")
            cls = classKey or ""
            local specIndex = GetSpecialization and GetSpecialization()
            if specIndex then
                local specID, specName = GetSpecializationInfo(specIndex)
                spec = (specName or ""):gsub("%s+", ""):upper()
            end
        end
        if A.CharDB then
            A.CharDB.lastClass = cls
            A.CharDB.lastSpec  = spec
        end
    end
    return (cls ~= "" and spec ~= "") and (cls:upper() .. "_" .. spec:upper()) or nil
end

-- Expose for other modules
MF.GetCurrentSpecKey = GetCurrentSpecKey
MF.FriendlyName      = FriendlyName

-- ── Sub-tab switcher ─────────────────────────────────────────────────────────

local function ShowSubTab(key)
    activeTab = key
    if A.CharDB then A.CharDB.activeSubTab = key end

    local t = T()
    for k, data in pairs(subTabs) do
        if k == key then
            data.fs:SetTextColor(t.textPri.r, t.textPri.g, t.textPri.b)
            data.btn:SetBackdropColor(t.tabActive.r, t.tabActive.g, t.tabActive.b, t.tabActive.a)
        else
            data.fs:SetTextColor(t.textMuted.r, t.textMuted.g, t.textMuted.b)
            data.btn:SetBackdropColor(t.tabInact.r, t.tabInact.g, t.tabInact.b, t.tabInact.a)
        end
    end

    for k, p in pairs(panels) do
        p:SetShown(k == key)
    end

    -- Refresh active panel
    if key == "stats" and A.StatPriorities and A.StatPriorities.Refresh then
        A.StatPriorities.Refresh()
    elseif key == "consumables" and A.Consumables and A.Consumables.Refresh then
        A.Consumables.Refresh()
    end
end

-- ── Build ────────────────────────────────────────────────────────────────────

function MF.Build()
    if frame then return end

    local s = S()
    local t = T()

    -- Use AthCore's MakeModuleWindow if available
    if s and s.MakeModuleWindow then
        frame = s.MakeModuleWindow("AthStatsMainFrame", "Stats & Consumables", A.DB.window.width, A.DB.window.height, A.DB.window)
    else
        -- Standalone fallback
        frame = CreateFrame("Frame", "AthStatsMainFrame", UIParent, "BackdropTemplate")
        frame:SetSize(A.DB.window.width or 520, A.DB.window.height or 620)
        frame:SetPoint("CENTER")
        frame:SetMovable(true)
        frame:EnableMouse(true)
        frame:SetClampedToScreen(true)
        frame:SetFrameStrata("MEDIUM")
        if frame.SetBackdrop then
            frame:SetBackdrop({
                bgFile = "Interface\\Buttons\\WHITE8X8",
                edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2,
            })
            frame:SetBackdropColor(t.bg.r, t.bg.g, t.bg.b, t.bg.a)
            frame:SetBackdropBorderColor(t.border.r, t.border.g, t.border.b, t.border.a)
        end
        frame:RegisterForDrag("LeftButton")
        frame:SetScript("OnDragStart", frame.StartMoving)
        frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
        tinsert(UISpecialFrames, "AthStatsMainFrame")

        -- Title bar
        local titleBar = CreateFrame("Frame", nil, frame, "BackdropTemplate")
        titleBar:SetPoint("TOPLEFT", frame, 2, -2)
        titleBar:SetPoint("TOPRIGHT", frame, -2, -2)
        titleBar:SetHeight(32)
        if titleBar.SetBackdrop then
            titleBar:SetBackdrop({
                bgFile = "Interface\\Buttons\\WHITE8X8",
            })
            titleBar:SetBackdropColor(t.bgHeader.r, t.bgHeader.g, t.bgHeader.b, t.bgHeader.a)
        end
        local titleFS = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        titleFS:SetPoint("LEFT", titleBar, "LEFT", 8, 0)
        titleFS:SetTextColor(RGBA(t.accent))
        titleFS:SetText("Stats & Consumables")

        local creditFS = titleBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        creditFS:SetPoint("RIGHT", titleBar, "RIGHT", -30, 0)
        creditFS:SetTextColor(RGBA(t.textMuted))
        creditFS:SetText("Data: MidnightCheatSheet")

        -- Close button
        local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", -2, -2)
        close:SetSize(28, 28)
        frame:Hide()
    end

    -- Resize grip
    if s and s.MakeResizeGrip then
        s.MakeResizeGrip(frame, 420, 400, A.DB.window)
    end

    -- Sub-tab bar (below header)
    local subTabBar = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    subTabBar:SetPoint("TOPLEFT",  frame, 4, -36)
    subTabBar:SetPoint("TOPRIGHT", frame, -4, -36)
    subTabBar:SetHeight(SUB_TAB_H)
    if s then s.SetBackdrop(subTabBar, t.bgHeader, t.borderDim) end

    local tabDefs = {
        { key = "stats",       label = "Stat Priorities" },
        { key = "consumables", label = "Consumables & Enchants" },
    }
    local tabW = math.floor((frame:GetWidth() - 8) / #tabDefs)
    for ti, def in ipairs(tabDefs) do
        local tb = CreateFrame("Button", nil, subTabBar, "BackdropTemplate")
        tb:SetSize(tabW, SUB_TAB_H)
        tb:SetPoint("LEFT", subTabBar, "LEFT", (ti - 1) * tabW, 0)
        if s then s.SetBackdrop(tb, t.tabInact, nil) end

        local fs = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetAllPoints()
        fs:SetJustifyH("CENTER")
        fs:SetText(def.label)
        fs:SetTextColor(t.textMuted.r, t.textMuted.g, t.textMuted.b)

        local capturedKey = def.key
        tb:SetScript("OnClick", function() ShowSubTab(capturedKey) end)
        tb:SetScript("OnEnter", function(self)
            if activeTab ~= capturedKey then self:SetBackdropColor(t.rowHover.r, t.rowHover.g, t.rowHover.b, t.rowHover.a) end
        end)
        tb:SetScript("OnLeave", function(self)
            if activeTab ~= capturedKey then self:SetBackdropColor(t.tabInact.r, t.tabInact.g, t.tabInact.b, t.tabInact.a) end
        end)

        subTabs[def.key] = { btn = tb, fs = fs }
    end

    -- Spec selector bar (below sub-tab bar)
    local specBar = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    specBar:SetPoint("TOPLEFT",  subTabBar, "BOTTOMLEFT",  0, -2)
    specBar:SetPoint("TOPRIGHT", subTabBar, "BOTTOMRIGHT", 0, -2)
    specBar:SetHeight(SPEC_BAR_H)
    if s then s.SetBackdrop(specBar, t.bgHeader, t.borderDim) end

    local specLabel = specBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    specLabel:SetPoint("LEFT", specBar, "LEFT", 8, 0)
    specLabel:SetTextColor(RGBA(t.textMuted))
    specLabel:SetText("Spec:")

    -- Class & Spec dropdowns (require AthCore.Shared.MakeDropdown)
    if s and s.MakeDropdown then
        classDD = s.MakeDropdown(specBar, 140, 24, "Class", function(clsKey)
            if not clsKey then return end
            specDD:Reset("Spec")
            specDD:Populate(BuildSpecItemsForClass(clsKey))
            if A.CharDB then
                A.CharDB.lastClass = clsKey
                A.CharDB.lastSpec  = ""
            end
        end)
        classDD:SetPoint("LEFT", specLabel, "RIGHT", 6, 0)
        classDD:Populate(BuildClassItems())

        specDD = s.MakeDropdown(specBar, 140, 24, "Spec", function(specKey)
            if not specKey then return end
            local cls, spec = specKey:match("^([^_]+)_(.+)$")
            if A.CharDB then
                A.CharDB.lastClass = cls or ""
                A.CharDB.lastSpec  = spec or ""
            end
            MF.Refresh()
        end)
        specDD:SetPoint("LEFT", classDD, "RIGHT", 8, 0)
    end

    -- Auto-detect button
    local autoBtn = CreateFrame("Button", nil, specBar, "UIPanelButtonTemplate")
    autoBtn:SetSize(90, 22)
    if specDD then
        autoBtn:SetPoint("LEFT", specDD, "RIGHT", 8, 0)
    else
        autoBtn:SetPoint("LEFT", specLabel, "RIGHT", 6, 0)
    end
    autoBtn:SetText("Auto-Detect")
    autoBtn:SetScript("OnClick", function()
        if A.CharDB then
            A.CharDB.lastClass = ""
            A.CharDB.lastSpec  = ""
        end
        MF.OnSpecChanged()
    end)

    -- Content area
    local contentTop = 36 + SUB_TAB_H + SPEC_BAR_H + 6

    local content = CreateFrame("Frame", nil, frame)
    content:SetPoint("TOPLEFT",     frame, 0, -contentTop)
    content:SetPoint("BOTTOMRIGHT", frame, 0, 0)

    -- Build sub-panels
    panels.stats       = A.StatPriorities.Build(content)
    panels.consumables = A.Consumables.Build(content)

    -- Default tab
    local startTab = A.CharDB and A.CharDB.activeSubTab or "stats"
    ShowSubTab(startTab)
end

-- ── Refresh ──────────────────────────────────────────────────────────────────

function MF.Refresh()
    if not frame then return end

    local specKey = GetCurrentSpecKey()
    local s = S()

    -- Update cascading dropdowns
    if classDD and specKey then
        local cls, spec = specKey:match("^([^_]+)_(.+)$")
        if cls then
            classDD:SetValue(cls, FriendlyName(cls))
            specDD:Populate(BuildSpecItemsForClass(cls))
            specDD:SetValue(specKey, FriendlyName(spec or ""))
        end
    end

    if A.StatPriorities and A.StatPriorities.Render then
        A.StatPriorities.Render(specKey)
    end
    if A.Consumables and A.Consumables.Render then
        A.Consumables.Render(specKey)
    end

    -- Restore active sub-tab
    local activeSub = (A.CharDB and A.CharDB.activeSubTab) or "stats"
    ShowSubTab(activeSub)
end

-- ── Event callbacks ──────────────────────────────────────────────────────────

function MF.OnSpecChanged()
    local u = U()
    if u and u.GetPlayerSpecInfo then
        local cls, spec = u.GetPlayerSpecInfo()
        if A.CharDB then
            A.CharDB.lastClass = cls or ""
            A.CharDB.lastSpec  = spec or ""
        end
    else
        local _, classKey = UnitClass("player")
        if A.CharDB then
            A.CharDB.lastClass = classKey or ""
        end
        local specIndex = GetSpecialization and GetSpecialization()
        if specIndex then
            local _, specName = GetSpecializationInfo(specIndex)
            if A.CharDB then
                A.CharDB.lastSpec = (specName or ""):gsub("%s+", ""):upper()
            end
        end
    end
    if frame and frame:IsVisible() then
        MF.Refresh()
    end
end

-- ── Public API ───────────────────────────────────────────────────────────────

function MF.GetFrame()
    return frame
end

function MF.Show()
    if not frame then MF.Build() end
    frame:Show()
    MF.Refresh()
end

function MF.Hide()
    if frame then frame:Hide() end
end

function MF.Toggle()
    if not frame then MF.Build() end
    if frame:IsShown() then
        frame:Hide()
    else
        frame:Show()
        MF.Refresh()
    end
end

function MF.IsShown()
    return frame and frame:IsShown()
end
