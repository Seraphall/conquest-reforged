/// Player helpers.
/// The two sides are still the persistent objects obPlayer1 and obPlayer2, and each
/// unit points at its side through pController. Shared code takes the side as an
/// argument and uses these helpers, so it works the same for either player (and,
/// later, for online and AI players) without a Player 1 copy and a Player 2 copy.

/// Which way a side's sprites face: 1 (right) for Player 1, -1 (left) for Player 2.
function scFacing(_player)
{
	return (_player == obPlayer2) ? -1 : 1;
}

/// Click on a side's home base. An enemy unit attacks it; one of the owner's own
/// units is promoted to commander (costs 3 energy, from turn 25, not on a deploy tile).
function scBaseClick(_owner)
{
	var _unit = obGameMaster.activePlayer.selectedUnit;
	if _unit == noone { return; }
	var _seat = scSeat(obGameMaster.activePlayer);
	if _unit.pController != _owner
	{
		if _unit.attacks >= 1 { scCommand({ type: "baseAttack", seat: _seat, unit: _unit.uid, base: scSeat(_owner) }); }
	}
	else if obGameMaster.commanderOn == true
	{
		if scCommand({ type: "commander", seat: _seat, unit: _unit.uid })
		{
			if _unit.Tier == 1
			{
				if !steam_get_achievement("HOLDING_OUT_FOR_A_HERO") steam_set_achievement("HOLDING_OUT_FOR_A_HERO");
			}
		}
		else if _owner.command == false && _owner.enAv < 3 && obGameMaster.turnNumber >= scCommanderTurn(_owner)
		{
			sfx(snError, 0);
		}
	}
}

/// Click on one of the tier buttons (T1/T2/T3) on a side's panel.
function scTierButtonClick(_player, _tier)
{
	if obGameMaster.activePlayer == _player && obGameMaster.turnNumber > 0
	{
		sfx(snSelect);
		_player.selecting = true;
		obGameMaster.deployment = true;
		scUnitSelectTier(_player, _tier);
	}
}

/// Open a tier's unit selectors (and upgrade buttons, if enabled) on a side's panel.
function scUnitSelectTier(_player, _tier)
{
	var _dpth = -9000;
	if _player.deployingUnit != "none" { _player.deployingUnit = "none"; }
	if _player != obPlayer1 && _player != obPlayer2 { return; }

	var _p2 = (_player == obPlayer2);
	var _selectorX = _p2 ? 1390 : 520;
	var _upgradeX = _p2 ? 1315 : 600;
	var _rows, _selectors, _upgrades, _upOn;
	switch (_tier)
	{
		case 1:
			_rows = [700, 770, 840];
			_selectors = _p2 ? [obP2T1Selector1, obP2T1Selector2, obP2T1Selector3] : [obP1T1Selector1, obP1T1Selector2, obP1T1Selector3];
			_upgrades = _p2 ? [obP2T1Upgrade1, obP2T1Upgrade2, obP2T1Upgrade3] : [obP1T1Upgrade1, obP1T1Upgrade2, obP1T1Upgrade3];
			_upOn = obGameMaster.t1Up;
			break;
		case 2:
			_rows = [770, 840];
			_selectors = _p2 ? [obP2T2Selector1, obP2T2Selector2] : [obP1T2Selector1, obP1T2Selector2];
			_upgrades = _p2 ? [obP2T2Upgrade1, obP2T2Upgrade2] : [obP1T2Upgrade1, obP1T2Upgrade2];
			_upOn = obGameMaster.t2Up;
			break;
		default:
			_rows = [770, 840];
			_selectors = _p2 ? [obP2T3Selector1, obP2T3Selector2] : [obP1T3Selector1, obP1T3Selector2];
			_upgrades = _p2 ? [obP2T3Upgrade1, obP2T3Upgrade2] : [obP1T3Upgrade1, obP1T3Upgrade2];
			_upOn = obGameMaster.t3Up;
			break;
	}

	if instance_exists(obSelector) { instance_destroy(obSelector); }
	if instance_exists(obUpgrade) { instance_destroy(obUpgrade); }
	for (var i = 0; i < array_length(_selectors); i++)
	{
		instance_create_depth(_selectorX, _rows[i], _dpth, _selectors[i]);
	}
	if obGameMaster.upgradesOn == true && _upOn == true
	{
		for (var i = 0; i < array_length(_upgrades); i++)
		{
			instance_create_depth(_upgradeX, _rows[i], _dpth, _upgrades[i]);
		}
	}
}

/// Whether a side has bought an upgrade. _flag is the variable name, e.g. "T1AUp".
function scHasUpgrade(_player, _flag)
{
	var _owned = false;
	with (_player) { _owned = variable_instance_get(id, _flag); }
	return _owned;
}

/// Click on an upgrade button: buy it if the side can afford it.
function scUpgradeBuy(_player, _flag, _cost)
{
	if scHasUpgrade(_player, _flag) == false
	{
		if scCommand({ type: "upgrade", seat: scSeat(_player), flag: _flag }) { instance_destroy(); }
		else sfx(snError, 0);
	}
}

/// Draw an upgrade button: lit when affordable, greyed out otherwise, then its
/// faction icon (_icon is one of scT1Up1 ... scT3Up2).
function scUpgradeDraw(_player, _flag, _cost, _icon)
{
	//Only Local VS shows both sides' upgrades; elsewhere the opponent's purchases stay hidden
	var _local = (obGameMaster.gameType == "MP" && obGameMaster.localPlayer == noone);
	if !_local && _player != scFogViewer() { exit; }
	if scHasUpgrade(_player, _flag) == false
	{
		image_speed = 0;
		if _player.enAv >= _cost { image_index = 0; }
		else { image_index = 1; }
		draw_self();
		_icon(_player.faction);
	}
}

/// Click on a side's deployment tile: deploy the chosen unit there, or move a
/// unit that is already on a deploy tile onto this one.
function scDeployTileClick(_owner)
{
	var _seat = scSeat(_owner);
	if obGameMaster.activePlayer != _owner || occupied == true { return; }
	if obGameMaster.deployment == true && _owner.deployingUnit != "none"
	{
		//Still closing the unit picker (see scSelectorPick)
		if _owner.selecting == true { return; }
		scCommand({ type: "deploy", seat: _seat, name: _owner.deployingUnit, tier: obGameMaster.deployTier, col: scHexCol(x), row: scHexRow(x, y) });
	}
	else if occupier == noone && _owner.deployingUnit == "none"
	{
		var _unit = _owner.selectedUnit;
		if _unit != noone && _unit.tile == "D"
		{
			scCommand({ type: "redeploy", seat: _seat, unit: _unit.uid, col: scHexCol(x), row: scHexRow(x, y) });
		}
	}
}

/// Move a unit from one of its deploy tiles to another (run in the new tile's scope).
function scRedeploy(_unit)
{
	if obGameMaster.sfxVol > 0
	{
		switch (sprite_index)
		{
			case spGrass:
				sfx(snMoveGrass);
				break;
			case spGrass2:
				sfx(snMoveGrass);
				break;
			case spScorched:
				sfx(snMoveDirt);
				break;
			case spScorched2:
				sfx(snMoveDirt);
				break;
			case spWasteland:
				sfx(snMoveStone);
				break;
			case spWasteland2:
				sfx(snMoveStone);
				break;
			case spDirt:
				sfx(snMoveDirt);
				break;
			case spDirt2:
				sfx(snMoveDirt);
				break;
			case spSand:
				sfx(snMoveSand);
				break;
			case spSand2:
				sfx(snMoveSand);
				break;
			case spFaeland:
				sfx(snMoveGrass);
				break;
			case spFaeland2:
				sfx(snMoveGrass);
				break;
			case spSwamp:
				sfx(snMoveSwamp);
				break;
			case spSwamp2:
				sfx(snMoveSwamp);
				break;
			case spSnow:
				sfx(snMoveSnow);
				break;
			case spSnow2:
				sfx(snMoveSnow);
				break;
			case spWasteland3:
				sfx(snMoveStone);
				break;
		}
	}
	occupier = _unit;
	_unit.x = x;
	_unit.y = y;
	alarm[0] = 15;
}

/// Base Create: faction sprite and its small position nudge, then health.
function scBaseInit(_player)
{
	//faction: [sprite, x nudge, y nudge]
	static _bases = {
		Empire: [spEmpireBase, 7, 6],
		Clan: [spClanBase, 8, 7],
		Inferno: [spInfernoBase, 8, 5],
		Ziggurat: [spZigguratBase, 8, 4],
		Faeland: [spFaelandBase, 8, 5],
		Tower: [spTowerBase, 8, 5],
		Necropolis: [spNecropolisBase, 8, 5],
		Mountain: [spMountainBase, 8, 5],
	};
	var _b = _bases[$ _player.faction];
	if !is_undefined(_b)
	{
		sprite_index = _b[0];
		x += (_player == obPlayer2 && _player.faction == "Empire") ? 9 : _b[1];
		y -= _b[2];
	}
	MHV = obGameMaster.pHealth;
	HV = obGameMaster.pHealth;
	LHV = 0;
	dead = false;
	xOffset = 25;
	depth = -1000;
}

/// Base Step: when a base falls, the other side wins.
function scBaseStep(_owner)
{
	LHV = MHV - HV;
	if LHV > 10 { LHV = 10; }
	if HV <= 0 && dead == false
	{
		dead = true;
		var _winner = (_owner == obPlayer2) ? "P1" : "P2"; //(scMatchEnd tells obEndMaster, which a tutorial battle may not have)
		var _winnerBase = (_owner == obPlayer2) ? obPlayer1Base : obPlayer2Base;
		if instance_exists(_winnerBase)
		{
			if _winnerBase.HV == 1
			{
				scAchieve("NEAR_DEATH_EXPERIENCE", (_owner == obPlayer2) ? obPlayer1 : obPlayer2);
			}
		}
		scMatchEnd(_winner, "base"); //last blow plays out, banner, then the game over screen
	}
}

/// Base Draw: health and energy pips (growing away from the screen edge), the
/// tier counters (see below), and the commander button.
function scBaseDraw(_owner)
{
	if obGameMaster.turnNumber > 0
	{
		var _p2 = (_owner == obPlayer2);
		var _step = _p2 ? 25 : -25;
		var _hpX = _p2 ? x - 55 : x + 50;
		var _enX = _p2 ? x - 42 : x + 38;
		var _tierX = _p2 ? x - 2 : x;
		for (var i = 0; i < MHV; i++) { draw_sprite(spHealthIcon, 0, _hpX + i * _step, y - 200); }
		for (var i = 0; i < LHV; i++) { draw_sprite(spHealthIconEmpty, 0, _hpX + i * _step, y - 200); }
		for (var i = 0; i < _owner.enTo; i++) { draw_sprite(spEnergyIconEmpty, 0, _enX + i * _step, y - 180); }
		for (var i = 0; i < _owner.enAv; i++) { draw_sprite(spEnergyIcon, 0, _enX + i * _step, y - 180); }

		//Local VS: the player whose turn it is. Anywhere else (online, LAN, vs AI,
		//campaign): always your own, never your opponent's.
		var _gm = obGameMaster;
		var _showTiers = (_gm.gameType == "MP" && _gm.localPlayer == noone) ? (_gm.activePlayer == _owner) : (scFogViewer() == _owner);
		if _showTiers
		{
			draw_sprite(spIconBorderT1Small, 0, _tierX, y + 200);
			scDrawText(_tierX, y + 190, string(_owner.T1Count) + "/" + string(_owner.T1Cap))
			draw_sprite(spIconBorderT2Small, 0, _tierX, y + 240);
			scDrawText(_tierX, y + 230, string(_owner.T2Count) + "/" + string(_owner.T2Cap))
			draw_sprite(spIconBorderT3Small, 0, _tierX, y + 280);
			scDrawText(_tierX, y + 270, string(_owner.T3Count) + "/" + string(_owner.T3Cap))
		}
	}

	draw_self();

	if _owner.command == false && obGameMaster.turnNumber >= scCommanderTurn(_owner) && obGameMaster.commanderOn == true
	{
		if _owner.enAv >= 3 { draw_sprite(spCommanderUp, 0, x, y + 40); }
		else { draw_sprite(spCommanderUpG, 0, x, y + 40); }
	}
}

/// Deploy preview Draw: the unit being placed and its name, on its side's turn.
function scDeployingDraw(_player)
{
	if obGameMaster.activePlayer == _player && _player.deployingUnit != "none"
	{
		scDeploymentVisual(_player.deployingUnit, _player);
		if _player == obPlayer2 { image_xscale = -1; }
		draw_self();
		draw_set_font(fnDeploying);
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		scDeploymentName(_player.deployingUnit) 
		draw_set_font(fnGame);
	}
}

/// Deploy preview: a long right-click cancels the unit being placed.
function scDeployingRelease(_player)
{
	if clickTime >= 15
	{
		if _player.deployingUnit != "none" { _player.deployingUnit = "none"; }
	}
	clickTime = 0;
}

/// Faction showcase "Choose" button. Player 1 picks first and goes back to the
/// menu for Player 2; Player 2's faction also sets the map's tile theme.
function scChooseFaction()
{
	var _faction = undefined, _tileTheme = undefined;
	switch (room)
	{
		case rmEmpireShowcase:		_faction = "Empire";		_tileTheme = "grasslands";	break;
		case rmClanShowcase:		_faction = "Clan";			_tileTheme = "dirt";		break;
		case rmFaelandShowcase:		_faction = "Faeland";		_tileTheme = "faeland";		break;
		case rmInfernoShowcase:		_faction = "Inferno";		_tileTheme = "scorched";	break;
		case rmMountainShowcase:	_faction = "Mountain";		_tileTheme = "snowy";		break;
		case rmNecropolisShowcase:	_faction = "Necropolis";	_tileTheme = "wasteland";	break;
		case rmTowerShowcase:		_faction = "Tower";			_tileTheme = "desert";		break;
		case rmZigguratShowcase:	_faction = "Ziggurat";		_tileTheme = "swamp";		break;
	}
	var _player = obGameMaster.activePlayer;
	if _player != obPlayer1 && _player != obPlayer2 { return; }

	if !is_undefined(_faction) { _player.faction = _faction; }
	if _player == obPlayer2 && scNetGuestPicked() { return; } //Online guest: the host takes it from here
	with (obJukebox) { scPlayerTheme(_player); }
	if _player == obPlayer1
	{
		if scAiPicksDefender() { return; } //vs AI: the bot picks the Defender
		obGameMaster.activePlayer = obPlayer2;
		scMenuUi("menu", "menu");
		room_goto(rmStartMenu);
	}
	else
	{
		if !is_undefined(_tileTheme) { obGameMaster.tileTheme = _tileTheme; }
		scJukeboxTrack(snMapSelect);
		obGameMaster.activePlayer = obPlayer1;
		scMenuUi("game", "game");
		room_goto(rmAroundTheMountain);
	}
}

/// First turn number on which _player can name a Commander. Player 1 can from turn 25 (their 13th
/// turn). Outside the campaign, Player 2 can from turn 24 (their 12th), one turn before Player 1,
/// to offset the first-move advantage. A campaign level can open it sooner with its
/// commanderTurn key (H8: from turn 1).
function scCommanderTurn(_player)
{
	if obGameMaster.gameType != "SP" && _player == obPlayer2 { return 24; }
	if scCampaignActive()
	{
		var _l = scCampaignLevel();
		if variable_struct_exists(_l, "commanderTurn") { return _l.commanderTurn; }
	}
	return 25;
}
