/// Unit selector buttons (the T1/T2/T3 pop-up choices next to each player's deploy buttons)

/// Which unit each selector slot offers, per faction: [tier 1 slots, tier 2 slots, tier 3 slots]
function scSelectorUnits()
{
	static _units = {
		Empire : [["Pikeman", "Archer", "Swordsman"], ["Cavalier", "Monk"], ["Griffin", "Paladin"]],
		Clan : [["Goblin", "Centaur", "Harpy"], ["Raider", "Shaman"], ["Ogre", "Troll"]],
		Necropolis : [["Skeleton", "Zombie", "Spider"], ["Necromancer", "Ghost"], ["Darkrider", "Vampire"]],
		Tower : [["Gremlin", "Mage", "Gargoyle"], ["Djinn", "Bladedancer"], ["Titan", "Golem"]],
		Faeland : [["Pixie", "Stag", "Halfling"], ["Hunter", "Satyr"], ["Druid", "Treant"]],
		Inferno : [["Imp", "Minion", "Darkhound"], ["Gog", "Fiend"], ["Daemon", "Ifrit"]],
		Mountain : [["Miner", "Boltman", "Spearman"], ["Stagbane", "Wizard"], ["Bear Rider", "Yeti"]],
		Ziggurat : [["Shooter", "Slasher", "Wurm"], ["Mancer", "Stalker"], ["Slitherfang", "Dreadfang"]]
	};
	return _units;
}

/// Close this player's selector buttons for a tier
function scCloseSelectors(_player, _tier)
{
	var _p1 = (_player == obPlayer1);
	switch (_tier)
	{
		case 1: instance_destroy(_p1 ? obP1T1Selector1 : obP2T1Selector1); instance_destroy(_p1 ? obP1T1Selector2 : obP2T1Selector2); instance_destroy(_p1 ? obP1T1Selector3 : obP2T1Selector3); break;
		case 2: instance_destroy(_p1 ? obP1T2Selector1 : obP2T2Selector1); instance_destroy(_p1 ? obP1T2Selector2 : obP2T2Selector2); break;
		case 3: instance_destroy(_p1 ? obP1T3Selector1 : obP2T3Selector1); instance_destroy(_p1 ? obP1T3Selector2 : obP2T3Selector2); break;
	}
}

/// A selector button was clicked: pick that unit to deploy if the player can afford it
/// and has room under the tier cap, otherwise buzz. Replaces the 14 copies that lived in
/// obP1T1Selector1..obP2T3Selector2 Left Pressed.
function scSelectorPick(_player, _tier, _slot)
{
	var _costs = [1, 3, 5];
	var _counts = [_player.T1Count, _player.T2Count, _player.T3Count];
	var _caps = [_player.T1Cap, _player.T2Cap, _player.T3Cap];
	var _cost = _costs[_tier - 1];
	var _count = _counts[_tier - 1];
	var _cap = _caps[_tier - 1];
	if _player.enAv >= _cost && _count < _cap
	{
		sfx(snSelect);
		var _all = scSelectorUnits();
		var _units = _all[$ _player.faction];
		if !is_undefined(_units)
		{
			var _tierUnits = _units[_tier - 1];
			_player.deployingUnit = _tierUnits[_slot - 1];
			obGameMaster.deployTier = _tier;
			scCloseSelectors(_player, _tier);
			//The top T1 slot clears "selecting" a moment later, as it always has; the others at once
			if _tier == 1 && _slot == 1 { _player.alarm[0] = 15; }
			else { _player.selecting = false; }
		}
	}
	else
	{
		sfx(snError);
		scCloseSelectors(_player, _tier);
		_player.selecting = false;
	}
}