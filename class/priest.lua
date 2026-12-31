local _, Handlium = ...

Handlium.ClassMacros["PRIEST"] = function(CreateNewMacro, specName)
  -- Q: Normal = PW:Shield (self only) | Shift = PW:Fortitude (mouseover or self)
  CreateNewMacro("SelfShield", "#showtooltip [mod:shift] Power Word: Fortitude; Power Word: Shield\n/stopcasting\n/cast [mod:shift,@mouseover,help,nodead][mod:shift,@player] Power Word: Fortitude\n/cast [@player] Power Word: Shield", true, true, true)
  -- Shift+Q: Press once per buff, after the GCD (Fortitude -> Inner Fire)
  CreateNewMacro("BuffUp", "#showtooltip\n/castsequence [@player] reset=6 Power Word: Fortitude, Inner Fire", true, true, true)
  -- E: Smart Penance (heals friend on mouseover/target, damages enemy target)
  CreateNewMacro("PenanceSmart", "#showtooltip Penance\n/cast [@mouseover,help,nodead][help,nodead][@target,harm,nodead][@player] Penance", true, true, false)
  -- R: Safe Wand toggle (never cancels Shoot)
  CreateNewMacro("SmartWand", "#showtooltip Shoot\n/cast !Shoot", true, true, false)
  -- F: Mouseover Dispel Magic (cleanses friend or purges enemy)
  CreateNewMacro("DispelSmart", "#showtooltip Dispel Magic\n/cast [@mouseover,exists,nodead][exists,nodead][@player] Dispel Magic", true, true, false)
  -- Alt+G: Mouseover Levitate
  CreateNewMacro("LevitateMouse", "#showtooltip Levitate\n/cast [@mouseover,help,nodead][help,nodead][@player] Levitate", true, true, false)

  if specName == "Discipline" then
    CreateNewMacro("Smite", "#showtooltip\n/cast [mod:shift] Holy Fire; [nomod] Smite", true, false, false)
  end
end

Handlium.ClassOverrides["PRIEST"] = function(ob, specName)
  ob["Q"] = "MACRO SelfShield"
  ob["SHIFT-Q"] = "MACRO BuffUp"
  ob["E"] = "MACRO PenanceSmart"
  ob["R"] = "MACRO SmartWand"
  ob["F"] = "MACRO DispelSmart"
  ob["G"] = "SPELL Fade"
  ob["SHIFT-C"] = "SPELL Psychic Scream"
  ob["ALT-G"] = "MACRO LevitateMouse"

  if specName == "Shadow" then
    ob["|"] = "SPELL Shadowform"
  end
end
