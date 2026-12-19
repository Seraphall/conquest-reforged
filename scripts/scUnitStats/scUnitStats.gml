/// Unit stats table
///
/// Every unit's starting stats, in one place. A unit object's Create event calls
/// scApplyUnitStats("Key") instead of setting each stat itself (campaign enemies are
/// the same objects), so a balance change is made once here. Each entry holds exactly the variables the Create events
/// used to set (moves is the moves a unit starts with when deployed).
///
/// Abilities that were already set elsewhere (upgrades, commander, Ryelius's owner...)
/// are unchanged.

function scUnitStats()
{
	if (!variable_global_exists("unitStats"))
	{
		var _t = {};

		//Empire
		_t[$ "Archer"] = { name : "Archer", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : true, flying : false, healer : false };
		_t[$ "Pikeman"] = { name : "Pikeman", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Swordsman"] = { name : "Swordsman", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : false };
		_t[$ "Cavalier"] = { name : "Cavalier", Tier : 2, cost : 2, moves : 1, maxMoves : 2, BAV : 3, AV : 3, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : false };
		_t[$ "Monk"] = { name : "Monk", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : true };
		_t[$ "Griffin"] = { name : "Griffin", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : true, healer : false };
		_t[$ "Paladin"] = { name : "Paladin", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false, armored : true };
		_t[$ "Ryelius"] = { name : "Ryelius", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 8, AV : 8, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : false, healer : true, armored : true };

		//Clan
		_t[$ "Centaur"] = { name : "Centaur", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : true, flying : false, healer : false };
		_t[$ "Goblin"] = { name : "Goblin", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Harpy"] = { name : "Harpy", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : true, healer : false };
		_t[$ "Raider"] = { name : "Raider", Tier : 2, cost : 2, moves : 1, maxMoves : 2, BAV : 4, AV : 4, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : false };
		_t[$ "Shaman"] = { name : "Shaman", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : true };
		_t[$ "Ogre"] = { name : "Ogre", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 6, AV : 6, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : false, healer : false };
		_t[$ "Troll"] = { name : "Troll", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 9, HV : 9, MHV : 9, ranged : false, flying : false, healer : false };

		//Inferno
		_t[$ "Darkhound"] = { name : "Darkhound", Tier : 1, cost : 1, moves : 1, maxMoves : 2, BAV : 2, AV : 2, BHV : 1, HV : 1, MHV : 1, ranged : false, flying : false, healer : false };
		_t[$ "Imp"] = { name : "Imp", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Minion"] = { name : "Minion", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : false };
		_t[$ "Fiend"] = { name : "Fiend", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : true };
		_t[$ "Gog"] = { name : "Gog", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 3, HV : 3, MHV : 3, ranged : true, flying : false, healer : false };
		_t[$ "Daemon"] = { name : "Daemon", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 8, AV : 8, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false };
		_t[$ "Ifrit"] = { name : "Ifrit", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 7, AV : 7, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : true, healer : false };

		//Necropolis
		_t[$ "Skeleton"] = { name : "Skeleton", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Spider"] = { name : "Spider", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 3, HV : 3, MHV : 3, ranged : true, flying : false, healer : false };
		_t[$ "Zombie"] = { name : "Zombie", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : false };
		_t[$ "Ghost"] = { name : "Ghost", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : true, healer : false };
		_t[$ "Necromancer"] = { name : "Necromancer", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : true };
		_t[$ "Darkrider"] = { name : "Darkrider", Tier : 3, cost : 3, moves : 1, maxMoves : 2, BAV : 6, AV : 6, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false };
		_t[$ "Vampire"] = { name : "Vampire", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 9, HV : 9, MHV : 9, ranged : false, flying : false, healer : false };
		_t[$ "Arcdual"] = { name : "Arcdual", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 9, HV : 9, MHV : 9, ranged : false, flying : false, healer : false }; //H7 boss: Vampire stats for now
		_t[$ "Gorg"] = { name : "Gorg", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 3, HV : 3, MHV : 3, ranged : true, flying : false, healer : false }; //H8 boss: Gog stats for now
		_t[$ "Voranthos"] = { name : "Voranthos", Tier : 3, cost : 3, moves : 1, maxMoves : 2, BAV : 6, AV : 6, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false };

		//Tower
		_t[$ "Gargoyle"] = { name : "Gargoyle", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Gremlin"] = { name : "Gremlin", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : true, flying : false, healer : false };
		_t[$ "Mage"] = { name : "Mage", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : true, healer : false };
		_t[$ "Bladedancer"] = { name : "Bladedancer", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : false, healer : false };
		_t[$ "Djinn"] = { name : "Djinn", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : true };
		_t[$ "Golem"] = { name : "Golem", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false, armored : true };
		_t[$ "Titan"] = { name : "Titan", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 6, AV : 6, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : false, healer : false, energize : true };

		//Faeland
		_t[$ "Halfling"] = { name : "Halfling", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : false };
		_t[$ "Pixie"] = { name : "Pixie", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : true, healer : false };
		_t[$ "Stag"] = { name : "Stag", Tier : 1, cost : 1, moves : 1, maxMoves : 2, BAV : 1, AV : 1, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Hunter"] = { name : "Hunter", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 4, HV : 4, MHV : 4, ranged : true, flying : false, healer : false };
		_t[$ "Satyr"] = { name : "Satyr", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : false };
		_t[$ "Druid"] = { name : "Druid", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : false, healer : true };
		_t[$ "Treant"] = { name : "Treant", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 9, HV : 9, MHV : 9, ranged : false, flying : false, healer : false };

		//Ziggurat
		_t[$ "Shooter"] = { name : "Shooter", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : true, flying : false, healer : false };
		_t[$ "Slasher"] = { name : "Slasher", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Wurm"] = { name : "Wurm", Tier : 1, cost : 1, moves : 0, maxMoves : 1, attacks : 1, BAV : 1, AV : 1, BHV : 1, HV : 1, MHV : 1, ranged : false, flying : true, healer : false, doubleStrike : true };
		_t[$ "Mancer"] = { name : "Mancer", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 3, HV : 3, MHV : 3, ranged : false, flying : false, healer : true };
		_t[$ "Stalker"] = { name : "Stalker", Tier : 2, cost : 2, moves : 1, maxMoves : 2, BAV : 5, AV : 5, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : false };
		_t[$ "Dreadfang"] = { name : "Dreadfang", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 6, AV : 6, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : false, healer : false };
		_t[$ "Slitherfang"] = { name : "Slitherfang", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 8, AV : 8, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false };

		//Mountain
		_t[$ "Boltman"] = { name : "Boltman", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : true, flying : false, healer : false };
		_t[$ "Miner"] = { name : "Miner", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 1, AV : 1, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : true, healer : false };
		_t[$ "Spearman"] = { name : "Spearman", Tier : 1, cost : 1, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 2, HV : 2, MHV : 2, ranged : false, flying : false, healer : false };
		_t[$ "Stagbane"] = { name : "Stagbane", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : false };
		_t[$ "Wizard"] = { name : "Wizard", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 2, AV : 2, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : true };
		_t[$ "Bear Rider"] = { name : "Bear Rider", Tier : 3, cost : 3, moves : 1, maxMoves : 2, BAV : 5, AV : 5, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : false, healer : false };
		_t[$ "Yeti"] = { name : "Yeti", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 8, AV : 8, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : false, healer : false };

		//Campaign
		_t[$ "MegaWurm"] = { name : "Wurm", Tier : 1, cost : 1, moves : 1, maxMoves : 2, attacks : 1, BAV : 2, AV : 2, BHV : 6, HV : 6, MHV : 6, ranged : false, flying : true, healer : false, doubleStrike : true };
		//H5 custom undead (Voranthos' guard and the waves' leaders)
		_t[$ "Revenant"] = { name : "Revenant", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : false, wound : true };
		_t[$ "Ghoul"] = { name : "Ghoul", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false, slow : true };
		_t[$ "Necromonger"] = { name : "Necromonger", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : true, cripple : true };
		_t[$ "Vigil Knight"] = { name : "Vigil Knight", Tier : 3, cost : 3, moves : 1, maxMoves : 2, BAV : 6, AV : 6, BHV : 8, HV : 8, MHV : 8, ranged : false, flying : false, healer : false, armored : true };
		_t[$ "Banshee"] = { name : "Banshee", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : true, healer : false, cripple : true };

		//H8 custom demons (Gorg's horde): first pass
		_t[$ "Pit Brute"] = { name : "Pit Brute", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 7, HV : 7, MHV : 7, ranged : false, flying : false, healer : false, armored : true };
		_t[$ "Cerberus"] = { name : "Cerberus", Tier : 2, cost : 2, moves : 1, maxMoves : 2, BAV : 4, AV : 4, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : false, wound : true };
		_t[$ "Fury"] = { name : "Fury", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 5, AV : 5, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : false, healer : false, frenzy : true };
		_t[$ "Sin Eater"] = { name : "Sin Eater", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 3, AV : 3, BHV : 5, HV : 5, MHV : 5, ranged : false, flying : false, healer : true, energyDrain : true };
		_t[$ "Magog"] = { name : "Magog", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 4, HV : 4, MHV : 4, ranged : true, flying : false, healer : false, cripple : true };
		_t[$ "Cinderwing"] = { name : "Cinderwing", Tier : 2, cost : 2, moves : 0, maxMoves : 1, BAV : 4, AV : 4, BHV : 4, HV : 4, MHV : 4, ranged : false, flying : true, healer : false, slow : true };
		_t[$ "Infernal Warden"] = { name : "Infernal Warden", Tier : 3, cost : 3, moves : 0, maxMoves : 1, BAV : 6, AV : 6, BHV : 9, HV : 9, MHV : 9, ranged : false, flying : false, healer : false, armored : true };

		global.unitStats = _t;
	}
	return global.unitStats;
}

/// Set this instance's starting stats from the table
function scApplyUnitStats(_key)
{
	var _table = scUnitStats();
	var _s = _table[$ _key];
	if (is_undefined(_s)) { show_error("scApplyUnitStats: no unit called \"" + string(_key) + "\" in scUnitStats", true); }
	var _names = variable_struct_get_names(_s);
	for (var i = 0; i < array_length(_names); i++)
	{
		variable_instance_set(id, _names[i], _s[$ _names[i]]);
	}
}

/// One stat of a unit from the table, e.g. scUnitStat("Pikeman", "BAV").
/// Anything that SHOWS a unit's stats before it exists on the board (deploy selectors,
/// faction showcases, tutorial text) reads them through here, so the table stays the
/// only place a number is written.
function scUnitStat(_key, _stat)
{
	var _table = scUnitStats();
	var _s = _table[$ _key];
	if (is_undefined(_s)) { show_error("scUnitStat: no unit called \"" + string(_key) + "\" in scUnitStats", true); }
	var _v = _s[$ _stat];
	return is_undefined(_v) ? 0 : _v;
}