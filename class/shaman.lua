local _, Handlium = ...

Handlium.ClassMacros["SHAMAN"] = function(CreateNewMacro, specName)
  -- Q: Cheap Rank 1 Earth Shock interrupt; Shift for max rank damage
  CreateNewMacro("Interrupt", "#showtooltip\n/stopcasting\n/cast [mod:shift] Earth Shock; Earth Shock(Rank 1)", true, true, false)

  -- Shift-Q: Offensive Purge on enemy, Cure Poison on friendly/mouseover
  CreateNewMacro("Dispel", "#showtooltip\n/cast [@mouseover,help,nodead][help] Cure Poison; [@mouseover,harm,nodead][] Purge", true, true, false)

  -- E: Healing Wave (base) / Lesser Healing Wave (shift) with mouseover support
  CreateNewMacro("Heal", "#showtooltip\n/cast [mod:shift,@mouseover,help,nodead][mod:shift] Lesser Healing Wave; [@mouseover,help,nodead][] Healing Wave", true, true, false)

  -- 1: Lightning Bolt (base) / Chain Lightning (shift, lvl 32+)
  CreateNewMacro("Lightning", "#showtooltip\n/cast [mod:shift] Chain Lightning; Lightning Bolt", true, true, false)

  -- 2: Consolidated Shocks + /startattack for smooth melee weaving
  CreateNewMacro("Shocks", "#showtooltip\n/startattack\n/cast [mod:shift] Earth Shock; [mod:alt] Frost Shock; Flame Shock", true, true, false)

  -- G: Weapon Imbues (Base: Rockbiter, Shift: Flametongue, Alt: Windfury at lvl 30)
  CreateNewMacro("Imbues", "#showtooltip\n/cast [mod:shift] Flametongue Weapon; [mod:alt] Windfury Weapon; Rockbiter Weapon", true, true, false)

  -- Totems (replacing dead MultiCastActionButtons)
  CreateNewMacro("TotemsEarth", "#showtooltip\n/cast [mod:shift] Earthbind Totem; Stoneskin Totem", true, true, false)
  CreateNewMacro("TotemsFire", "#showtooltip\n/cast [mod:shift] Fire Nova Totem; Searing Totem", true, true, false)
  CreateNewMacro("TotemsWater", "#showtooltip\n/cast [mod:shift] Poison Cleansing Totem; Healing Stream Totem", true, true, false)
end

Handlium.ClassOverrides["SHAMAN"] = function(ob, specName)
  -- Core utility around WASD (respects global SHIFT-F Fishing & T StartAttack)
  ob["Q"] = "MACRO Interrupt"
  ob["SHIFT-Q"] = "MACRO Dispel"
  ob["E"] = "MACRO Heal"
  ob["SHIFT-E"] = "SPELL Ancestral Spirit"
  ob["F"] = "SPELL Ghost Wolf"
  ob["G"] = "MACRO Imbues"
  ob["V"] = "SPELL Lightning Shield"
  ob["U"] = "SPELL Far Sight"

  -- Totem binds (HOME/END/PGUP)
  ob["HOME"] = "MACRO TotemsEarth"
  ob["END"] = "MACRO TotemsFire"
  ob["PGUP"] = "MACRO TotemsWater"
end
