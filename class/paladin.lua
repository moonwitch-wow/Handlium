local _, Handlium = ...

Handlium.ClassMacros["PALADIN"] = function(CreateNewMacro, specName)
  CreateNewMacro("PalaCleanse", "#showtooltip Purify\n/cast [@mouseover,help,nodead][help,nodead][@player] Purify", true, true, false)
  CreateNewMacro("PalaHeal", "#showtooltip Flash of Light\n/cast [@mouseover,help,nodead][help,nodead][@player] Flash of Light", true, true, false)
  CreateNewMacro("PalaBuff", "#showtooltip Blessing of Might\n/cast [@mouseover,help,nodead][help,nodead][@player] Blessing of Might", true, true, false)
end

Handlium.ClassOverrides["PALADIN"] = function(ob, specName)
  ob["Q"] = "MACRO PalaCleanse"
  ob["E"] = "MACRO PalaHeal"
  ob["F"] = "SPELL Hammer of Justice"
  ob["G"] = "SPELL Divine Protection"
  ob["SHIFT-Q"] = "MACRO PalaBuff"
end
