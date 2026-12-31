local _, Handlium = ...

Handlium.ClassMacros["SHAMAN"] = function(CreateNewMacro, specName)
  -- Shift-Q: Offensive Purge on enemy, Cure Poison on friendly/mouseover
  CreateNewMacro("Dispel", "#showtooltip\n/cast [@mouseover,help,nodead][help] Cure Poison; [@mouseover,harm,nodead][] Purge", true, true, false)

  -- 1: Lightning Bolt (base) / Chain Lightning (shift, lvl 32+)
  CreateNewMacro("Lightning", "#showtooltip\n/cast [mod:shift] Chain Lightning; Lightning Bolt", true, true, false)

  -- 2: Consolidated Shocks + /startattack for smooth melee weaving
  CreateNewMacro("Shocks", "#showtooltip\n/startattack\n/cast [mod:shift] Earth Shock; [mod:alt] Frost Shock; Flame Shock", true, true, false)

  -- G: Weapon Imbues (Base: Rockbiter, Shift: Flametongue, Alt: Windfury at lvl 30)
  CreateNewMacro("Imbues", "#showtooltip\n/cast [mod:shift] Frostbrand Weapon; [mod:alt] Windfury Weapon; [mod:ctrl] Rockbiter Weapon; Flametongue Weapon", true, true, false)
end

Handlium.ClassOverrides["SHAMAN"] = function(ob, specName)
  -- Core utility around WASD (respects global SHIFT-F Fishing & T StartAttack)
  ob["Q"] = "SPELL Earthshock"
  ob["SHIFT-Q"] = "MACRO Dispel"
  ob["SHIFT-E"] = "SPELL Ancestral Spirit"
  ob["F"] = "SPELL Ghost Wolf"
  ob["G"] = "MACRO Imbues"
  ob["V"] = "SPELL Lightning Shield"
  ob["U"] = "SPELL Far Sight"
  ob["R"] = "SPELL Totemic Call"
end
