local _, Handlium = ...
Handlium.ClassOverrides = Handlium.ClassOverrides or {}


Handlium.ClassMacros["MAGE"] = function(CreateNewMacro, specName)
  CreateNewMacro("Interrupt", "#showtooltip\n/stopcasting\n/cast Counterspell", true, true, false)
  CreateNewMacro("Buff", "#showtooltip\n/cast [mod:shift] Arcane Intellect; Frost Armor", true, true, false)
  CreateNewMacro("Arc Mis", "#showtooltip\n/cast [nochanneling:Arcane Missiles] Arcane Missiles", true, true, false)
  CreateNewMacro("CC", "#showtooltip\n/cast [@focus,harm,nodead][] Polymorph", true, true, false)
  CreateNewMacro("FS", "#showtooltip\n/cast [mod:shift] Frost Nova; Frostbolt", true, true, false)
end
