local _, Handlium = ...

Handlium.ClassMacros["DRUID"] = function(CreateNewMacro, specName)
  CreateNewMacro("CatShift", "#showtooltip Cat Form\n/cancelform [noform:3]\n/cast [noform:3] Cat Form", true, true, false)
  CreateNewMacro("BearCharge", "#showtooltip Feral Charge\n/cast [noform:1] Bear Form\n/cast Feral Charge", true, true, false)
  CreateNewMacro("TravelSmart", "#showtooltip\n/cast [swimming] Aquatic Form; Travel Form", true, true, false)
  CreateNewMacro("EmergencyHeal", "#showtooltip Regrowth\n/cancelform\n/cast [@player] Regrowth", true, true, false)
  CreateNewMacro("Bal1", "/castsequence reset=120 Moonfire, Sunfire", true, true, false)
end

Handlium.ClassOverrides["DRUID"] = function(ob, specName)
  ob["Q"] = "MACRO CatShift"
  ob["E"] = "MACRO TravelSmart"
  ob["F"] = "MACRO BearCharge"
  ob["G"] = "MACRO EmergencyHeal"
  ob["SHIFT-F1"] = "SPELL Bear Form"
  ob["SHIFT-F2"] = "SPELL Cat Form"
  ob["SHIFT-F3"] = "SPELL Travel Form"
  ob["SHIFT-F4"] = "SPELL Aquatic Form"
end
