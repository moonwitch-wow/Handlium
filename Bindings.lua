------------------------------------------------------------------------
-- Localizing and loading the addon DB
------------------------------------------------------------------------
local addonName, Handlium = ...
local bindFrame = CreateFrame("Frame", "HandliumBindFrame")
local handler = CreateFrame("Frame")

------------------------------------------------------------------------
-- Helper: Determine primary talent tree in Classic / WoW Forever
------------------------------------------------------------------------
local function GetPrimaryTalentTree()
  local numTabs = GetNumTalentTabs and GetNumTalentTabs() or 0
  local bestTab = "None"
  local maxPoints = 0

  for i = 1, numTabs do
    -- Classic / Forever signature: name, texture, pointsSpent, fileName
    local name, _, pointsSpent = GetTalentTabInfo(i)
    if name and pointsSpent and pointsSpent > maxPoints then
      maxPoints = pointsSpent
      bestTab = name
    end
  end

  return bestTab
end

------------------------------------------------------------------------
-- ClearAllBindings()
------------------------------------------------------------------------
function ClearAllBindings()
  if InCombatLockdown() then return end

  for i = 1, GetNumBindings() do
    for j = select("#", GetBinding(i)), 2, -1 do
      local b = select(j, GetBinding(i))
      if b then
        SetBinding(b)
      end
    end
  end

  SetBinding("ESCAPE", "TOGGLEGAMEMENU")
  SetBinding("/", "OPENCHATSLASH")
end

------------------------------------------------------------------------
-- Basic Bindings
------------------------------------------------------------------------
local function ApplyMyBindings(silent)
  if InCombatLockdown() then
    print("|cffff6000Handlium:|r Cannot apply bindings while in combat.")
    return
  end

  ClearAllBindings()

  -- Movement
  SetBinding("W", "MOVEFORWARD")
  SetBinding("SHIFT-W", "TOGGLEAUTORUN")
  SetBinding("S", "MOVEBACKWARD")
  SetBinding("SHIFT-S", "SITORSTAND")
  SetBinding("A", "STRAFELEFT")
  SetBinding("SHIFT-A", "TURNLEFT")
  SetBinding("D", "STRAFERIGHT")
  SetBinding("SHIFT-D", "TURNRIGHT")
  SetBinding("SPACE", "JUMP")

  -- Chat
  SetBinding("ENTER", "OPENCHAT")
  SetBinding("/", "OPENCHATSLASH")
  SetBinding("SHIFT-R", "REPLY")

  -- ActionPages
  SetBinding("SHIFT-UP", "PREVIOUSACTIONPAGE")
  SetBinding("SHIFT-MOUSEWHEELUP", "PREVIOUSACTIONPAGE")
  SetBinding("SHIFT-DOWN", "NEXTACTIONPAGE")
  SetBinding("SHIFT-MOUSEWHEELDOWN", "NEXTACTIONPAGE")

  -- Targeting
  SetBinding("TAB", "TARGETNEARESTENEMY")
  SetBinding("SHIFT-TAB", "TARGETNEARESTFRIEND")
  SetBinding("F2", "FOCUSTARGET")
  SetBinding("F3", "TARGETFOCUS")

  -- Attacking
  SetBinding("T", "STARTATTACK")
  SetBinding("SHIFT-T", "ASSISTTARGET")
  SetBinding("ALT-T", "INTERACTTARGET")

  -- UI Panels
  SetBinding("ESCAPE", "TOGGLEGAMEMENU")
  SetBinding("B", "OPENALLBAGS")

  -- Maps 'n Quests
  SetBinding("M", "TOGGLEWORLDMAP")
  SetBinding("SHIFT-M", "TOGGLEBATTLEFIELDMINIMAP")
  SetBinding("L", "TOGGLEQUESTLOG")

  -- Character & Social
  SetBinding("F9", "TOGGLECHARACTER0")
  SetBinding("SHIFT-F9", "TOGGLESPELLBOOK")
  SetBinding("CTRL-F9", "TOGGLETALENTS")
  SetBinding("K", "TOGGLECOLLECTIONS")
  SetBinding("SHIFT-K", "TOGGLECOLLECTIONSMOUNTJOURNAL")
  SetBinding("O", "TOGGLESOCIAL")
  SetBinding("SHIFT-O", "TOGGLEGUILDTAB")
  SetBinding("F11", "TOGGLEDUNGEONSANDRAIDS")

  -- Camera
  SetBinding("MOUSEWHEELUP", "CAMERAZOOMIN")
  SetBinding("MOUSEWHEELDOWN", "CAMERAZOOMOUT")

  -- Addons & Utility
  SetBinding("CTRL-V", "DISMOUNT")
  -- SetBinding("F12", "CLICK CorkFrame:LeftButton")
  SetBinding("SHIFT-F", "SPELL Fishing")
  -- SetBinding("CTRL-F", "ITEM Deadly Iron Trap")
  -- SetBinding("X", "MACRO trinkets")

  if not silent then
    print("|cffff6000Handlium:|r Base bindings applied.")
  end
end

------------------------------------------------------------------------
-- Override Class / Spec Bindings
------------------------------------------------------------------------
local function ApplyMyOverrideBindings(silent)
  if InCombatLockdown() then
    print("|cffff6000Handlium:|r Cannot apply override bindings in combat.")
    return
  end

  ClearOverrideBindings(bindFrame)

  local _, class = UnitClass("player")
  local specName = GetPrimaryTalentTree()
  local ob = {}

  if class == "DRUID" then
    ob["Q"] = "SPELL Running Wild"
    ob["E"] = "SPELL Darkflight"
    ob["SHIFT-F1"] = "SPELL Bear Form"
    ob["SHIFT-F2"] = "SPELL Cat Form"
    ob["SHIFT-F3"] = "SPELL Travel Form"
    ob["SHIFT-F4"] = "SPELL Flight Form"

  elseif class == "MAGE" then
    ob["Q"] = "SPELL Greater Invisibility"
    ob["T"] = "SPELL Blink"
    ob["C"] = "SPELL Icy Veins"
    ob["F"] = "SPELL Counterspell"
    ob["H"] = "SPELL Spellsteal"
    ob["SHIFT-X"] = "SPELL Evocation"
    ob[" "] = "MACRO Bomb"
    ob["SHIFT- "] = "SPELL Amplify Magic"
    ob["SHIFT-Q"] = "SPELL Ice Block"
    ob["SHIFT-R"] = "SPELL Presence of Mind"

  elseif class == "MONK" then
    ob["Q"] = "SPELL Roll"

  elseif class == "PRIEST" then
    ob["Q"] = "MACRO SelfShield"
    ob["G"] = "SPELL Fade"
    ob["E"] = "SPELL Mass Dispel"
    ob["F"] = "SPELL Power Word: Barrier"
    ob["SHIFT-F"] = "SPELL Clarity of Will"
    ob["SHIFT-C"] = "SPELL Psychic Scream"
    ob["SHIFT-G"] = "MACRO LeapOfFaith"
    ob["SHIFT-H"] = "MACRO SilenceStop"
    ob["ALT-G"] = "MACRO LevitateMouse"

    if specName == "Shadow" then
      ob["SHIFT-X"] = "SPELL Shadow Word: Death"
      ob["|"] = "SPELL Shadowform"
    end

  elseif class == "SHAMAN" then
    ob["Q"] = "MACRO Interupt"
    ob["SHIFT-Q"] = "MACRO CC"
    ob["E"] = "SPELL Astral Shift"
    ob["G"] = "SPELL Ascendance"
    ob["U"] = "SPELL Far Sight"
    ob["SHIFT-V"] = "SPELL Lightning Shield"

    if specName == "Elemental" then
      ob["F"] = "SPELL Shamanistic Rage"
      ob["CTRL-F1"] = "SPELL Fire Elemental Totem"
      ob["CTRL-F2"] = "SPELL Earth Elemental Totem"
      ob["ALT-F2"] = "SPELL Earthgrab Totem"
      ob["SHIFT-Q"] = "SPELL Gift of the Naaru"
    elseif specName == "Restoration" then
      ob["V"] = "SPELL Water Shield"
      ob["SHIFT-V"] = "SPELL Lightning Shield"
      ob["Q"] = "MACRO NO"
      ob["SHIFT-Q"] = "SPELL Elemental Blast"
      ob["F1"] = "SPELL Searing Totem"
      ob["F2"] = "SPELL Spirit Link Totem"
      ob["F3"] = "SPELL Healing Stream Totem"
      ob["F4"] = "SPELL Windwalk Totem"
      ob["CTRL-F1"] = "SPELL Fire Elemental Totem"
      ob["CTRL-F2"] = "SPELL Earth Elemental Totem"
      ob["CTRL-F3"] = "SPELL Healing Tide Totem"
      ob["CTRL-F4"] = "SPELL Capacitor Totem"
      ob["SHIFT-F1"] = "SPELL Totemic Recall"
      ob["SHIFT-F2"] = "SPELL Totemic Projection"
    end

  elseif class == "WARLOCK" then
    ob["Q"] = "SPELL Life Tap"
  end

  for key, action in pairs(ob) do
    SetOverrideBinding(bindFrame, false, key, action)
  end

  if not silent then
    print("|cffff6000Handlium:|r Override bindings applied (Tree: " .. specName .. ").")
  end
end

------------------------------------------------------------------------
-- Action Bar Bindings
------------------------------------------------------------------------
local function ApplyDefaultActionBindings(full, silent)
  if InCombatLockdown() then return end

  SetBinding("1", "ACTIONBUTTON1")
  SetBinding("2", "ACTIONBUTTON2")
  SetBinding("3", "ACTIONBUTTON3")
  SetBinding("4", "ACTIONBUTTON4")
  SetBinding("5", "ACTIONBUTTON5")
  SetBinding("6", "ACTIONBUTTON6")
  SetBinding("7", "ACTIONBUTTON7")
  SetBinding("8", "ACTIONBUTTON8")

  -- Unbind Shift+Number so shift-modifier macros work cleanly
  for _, key in ipairs({ "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=" }) do
    SetBinding("SHIFT-" .. key)
  end

  if not full then
    if not silent then
      print("|cffff6000Handlium:|r Bindings applied for action buttons 1-8.")
    end
    return
  end

  SetBinding("9", "ACTIONBUTTON9")
  SetBinding("0", "ACTIONBUTTON10")
  SetBinding("-", "ACTIONBUTTON11")
  SetBinding("=", "ACTIONBUTTON12")

  if not silent then
    print("|cffff6000Handlium:|r Bindings applied for action buttons 1-12.")
  end
end

------------------------------------------------------------------------
-- Event Wiring & Slash Command
------------------------------------------------------------------------
function Handlium.PLAYER_ENTERING_WORLD()
  if SystemFont_Shadow_Small then
    local fontPath, _, fontFlags = SystemFont_Shadow_Small:GetFont()
    SystemFont_Shadow_Small:SetFont(fontPath or STANDARD_TEXT_FONT, 12, fontFlags or "")
  end

  if Handlium.ApplyMyMacros then
    Handlium.ApplyMyMacros()
  end

  ApplyMyBindings(true)
  ApplyMyOverrideBindings(true)
  ApplyDefaultActionBindings(false, true)
  SaveBindings(1) -- 1: Account Wide, 2: Character Wide
end

function Handlium.CHARACTER_POINTS_CHANGED()
  ApplyMyOverrideBindings(true)
end

function Handlium.PLAYER_TALENT_UPDATE()
  ApplyMyOverrideBindings(false)
end

handler:SetScript("OnEvent", function(self, event, ...)
  if Handlium[event] then
    Handlium[event](self, ...)
  end
end)

handler:RegisterEvent("PLAYER_ENTERING_WORLD")
handler:RegisterEvent("CHARACTER_POINTS_CHANGED")
handler:RegisterEvent("PLAYER_TALENT_UPDATE")

SLASH_HANDLIUM1 = "/handlium"
SlashCmdList["HANDLIUM"] = function()
  Handlium.PLAYER_ENTERING_WORLD()
  print("|cffff6000Handlium:|r Keybindings and macros refreshed.")
end
