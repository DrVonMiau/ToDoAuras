-- Shaman: weapon imbue, Lightning / Water Shield, totems, Maelstrom Weapon x5 alert.
-- specs: 1 Elemental, 2 Enhancement, 3 Restoration. "specs" sets where an item
-- is ticked by default; ticks are saved per spec.
local ADDON, ns = ...

ns.RegisterClass("SHAMAN", function()
	ns.WeaponImbue({ "Rockbiter Weapon", "Flametongue Weapon", "Frostbrand Weapon", "Windfury Weapon",
		"Earthliving Weapon" },
		{ title = "Weapon imbue", key = "imbue" })
	ns.Aura("Lightning Shield", { key = "shield", charges = 3, specs = { 1, 2 } })
	ns.Aura("Water Shield", { key = "watershield", specs = { 3 } })
	-- drawn by the game itself, so it keeps working in combat
	ns.StackBar({ key = "msbar", title = "Maelstrom Weapon x5 alert", label = "Maelstrom Weapon x5",
		icon = "Interface\\Icons\\Spell_Shaman_MaelstromWeapon", spellIDs = { 408505 }, max = 5, specs = { 2 } })
	ns.Totem(1, "Fire")
	ns.Totem(2, "Earth")
	ns.Totem(3, "Water")
	ns.Totem(4, "Air")
end)
