local _, Handlium = ...

local function CreateNewMacro(macroName, macroBody, perCharacter, silent, overwrite)
  if InCombatLockdown() then return end

  local exists = GetMacroInfo(macroName) ~= nil
  if exists and not overwrite then
    return
  end

  if exists and overwrite then
    DeleteMacro(macroName)
  end

  CreateMacro(macroName, "INV_MISC_QUESTIONMARK", macroBody, perCharacter)

  if not silent then
    print("|cffff6000Handlium:|r Macro |cff3399FF" .. macroName .. "|r created.")
  end
end

local function GetPrimaryTalentTree()
  local numTabs = GetNumTalentTabs and GetNumTalentTabs() or 0
  local bestTab = "None"
  local maxPoints = 0

  for i = 1, numTabs do
    local name, _, pointsSpent = GetTalentTabInfo(i)
    if name and pointsSpent and pointsSpent > maxPoints then
      maxPoints = pointsSpent
      bestTab = name
    end
  end

  return bestTab
end

function Handlium.ApplyMyMacros()
  if InCombatLockdown() then return end

  local _, class = UnitClass("player")
  local specName = GetPrimaryTalentTree()

  -- Global Macros
  -- CreateNewMacro("HS", "/use [mod:shift]Garrison Hearthstone;[mod:alt]Dalaran Hearthstone;[nomod]Hearthstone", false, true, false)
  -- CreateNewMacro("Cork", "/click CorkFrame", false, true, false)
  CreateNewMacro("Fish", "#showtooltip Fishing\n/equip [noequipped:Fishing Pole] Fishing Pole\n/cast [equipped:Fishing Pole] Fishing", false, false, false)

  if class == "DRUID" then
    CreateNewMacro("Bal1", "/castsequence reset=120 Moonfire, Sunfire", true, true, false)

elseif class == "PRIEST" then
    CreateNewMacro("SelfShield", "#showtooltip Power Word: Shield\n/stopcasting\n/cast [@player] Power Word: Shield", true, true, true)
    CreateNewMacro("LeapOfFaith", "/cast [@mouseover,help,nodead][@player] Leap of Faith", true, true, false)
    CreateNewMacro("SilenceStop", "/stopcasting\n/cast Silence", true, true, false)
    CreateNewMacro("LevitateMouse", "/cast [@mouseover,help,nodead][@player] Levitate", true, true, false)

    if specName == "Discipline" then
      CreateNewMacro("Smite", "/cast [mod:shift]Plea;[nomod]Smite", true, false, false)
    end

  elseif class == "SHAMAN" then
    CreateNewMacro("CC", "#showtooltip\n/focus [@mouseover,exists,nodead][]\n/cast [@focus] Hex", true, true, false)
    CreateNewMacro("Interupt", "/stopcasting\n/cast [@focus,exists,nodead][@target] Wind Shear", true, true, false)
    CreateNewMacro("Shocks", "#showtooltip\n/cast [mod:shift]Earth Shock;[mod:ctrl]Wind Shear;[mod:alt]Frost Shock;Flame Shock", true, true, false)

    if specName == "Elemental" then
      CreateNewMacro("LavaBurst", "#showtooltip\n/cast [mod:shift]Totem Mastery;[mod:alt]Wind Shear;Lava Burst", true, true, false)
      CreateNewMacro("LightningBolt", "#showtooltip\n/cast [mod:shift]Chain Lightning;Lightning Bolt", true, true, false)
      CreateNewMacro("AoE", "#showtooltip\n/cast [mod:shift]Earthquake;Thunderstorm", true, true, false)
      CreateNewMacro("StormAscend", "#showtooltip\n/cast [mod:shift]Ascendance;Stormkeeper", true, true, false)
      CreateNewMacro("Totems1", "#showtooltip\n/cast [mod:shift]Liquid Magma Totem;Wind Rush Totem", true, true, false)
      CreateNewMacro("SlowTotems", "#showtooltip\n/cast [mod:shift]Earthbind Totem;Lightning Surge Totem", true, true, false)
      CreateNewMacro("Elementals", "#showtooltip\n/cast [mod:shift]Fire Elemental;Earth Elemental", true, true, false)
    end
  end
end
