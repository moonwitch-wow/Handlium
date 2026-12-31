local _, Handlium = ...

Handlium.ClassMacros = Handlium.ClassMacros or {}
Handlium.ClassOverrides = Handlium.ClassOverrides or {}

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

Handlium.GetPrimaryTalentTree = GetPrimaryTalentTree

function Handlium.ApplyMyMacros()
  if InCombatLockdown() then return end

  local _, class = UnitClass("player")
  local specName = GetPrimaryTalentTree()

  -- Global Macros
  CreateNewMacro("Fish", "#showtooltip Fishing\n/equip [noequipped:Fishing Pole] Fishing Pole\n/cast [equipped:Fishing Pole] Fishing", false, false, false)

  local classFn = Handlium.ClassMacros[class]
  if classFn then
    classFn(CreateNewMacro, specName)
  end
end
