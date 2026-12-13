/// scAttack(attacker): runs on the unit being attacked.
///
/// An attack plays out in two beats:
///  1. The attacker strikes. Its hit lands on the defender (hit animation at 30 frames,
///     damage at 60, in Alarm_2).
///  2. If the defender is still alive and can answer (melee vs melee, ranged vs ranged), it
///     strikes back (Alarm_9, 10 frames after its damage lands). Its on-hit effects (slow,
///     cripple, wound, energy drain, vampirism) and its damage roll happen then, so a defender
///     killed by the attack never strikes back.
function scAttack(attacker){
	attacker.battler = true; //show the attacker's stats until the exchange is over (Alarm_7)
	//Damage roll: from the unit's tier (+1 when upgraded) up to its AV
	dam = scAttackRoll(attacker);
	attackerDist = scHexDistance(id, attacker);
	if attacker.ranged == false
	{
		if attackerDist > 1 { exit; }
	}
	else if !(attackerDist > 1 && attackerDist <= scUnitRange(attacker) && attacker.tile != "D") { exit; }

	//Beat 1: the attacker strikes
	scAttackSound();
	target = true;
	attacker.attacks -= 1;
	if attacker.ranged == true { attacker.moves = 0; }
	attacker.state = "attacking";
	attacker.image_index = 0;
	attacker.alarm[5] = 30; //back to idle after the swing
	if attacker.ranged == false
	{
		if attacker.name == "Treant" { scTreantRoots(attacker, x, y); }
		if attacker.energyDrain == true 
		{ 
			sfx(snEnergyDrain, 0);
			pController.enAv--; 
			scStatsDrain(pController);
		}
	}
	if attacker.slow == true 
	{ 
		sfx(snSlow);
		slowed++; 
	}
	if attacker.cripple == true { crippled = true; }
	if attacker.wound == true { wounded = true; }
	if attacker.vampirism == true { scVampireBite(attacker); }
	alarm[3] = 30; //hit animation
	alarm[2] = 60; //take the damage (Alarm_2), then strike back if still standing

	//Beat 2 is decided in Alarm_2, once the damage has landed
	retaliateTo = attacker;
	retaliate = (attacker.ranged == ranged); //melee answers melee, ranged answers ranged
}

/// Strike back at the unit that attacked us (Alarm_9). Runs on the defender.
function scRetaliate(_foe)
{
	if !instance_exists(_foe) || dying == true || _foe.dying == true
	{
		if instance_exists(_foe) { _foe.alarm[7] = 30; } //no strike back after all: the attacker is done
		exit;
	}
	scAttackSound();
	state = "attacking";
	image_index = 0;
	alarm[5] = 30; //back to idle after the swing
	if ranged == false
	{
		if name == "Treant" { scTreantRoots(id, _foe.x, _foe.y); }
		if energyDrain == true 
		{ 
			sfx(snEnergyDrain, 0);
			_foe.pController.enAv--;
			scStatsDrain(_foe.pController);
		}
	}
	if slow == true 
	{ 
		sfx(snSlow, 0);
		if _foe.moves > 0 { _foe.moves--; }
		else { _foe.slowed++; }
	}
	if cripple == true { _foe.crippled = true; }
	if wound == true { _foe.wounded = true; }
	_foe.recoil = scAttackRoll(id);
	_foe.recoilFrom = id; //match stats: who dealt the recoil
	if vampirism == true { scVampireBite(id); }
	_foe.alarm[3] = 30; //hit animation
	_foe.alarm[2] = 60; //take the recoil (Alarm_2, recoil branch)
}

/// Damage roll for an attack by _u: from its tier (+1 when upgraded) up to its AV.
function scAttackRoll(_u)
{
	return scRoll(_u.Tier + (_u.upTrig ? 1 : 0), _u.AV);
}

/// One of the three attack sounds, at random.
function scAttackSound()
{
	if obGameMaster.sfxVol <= 0 { exit; }
	switch (irandom_range(1, 3))
	{
		case 1: sfx(snAttack1); break;
		case 2: sfx(snAttack2); break;
		case 3: sfx(snAttack3); break;
	}
}

/// Treant roots at (_x, _y), facing the way the Treant's player faces.
function scTreantRoots(_treant, _x, _y)
{
	var _obj;
	if _treant.upTrig == false { _obj = (_treant.commander == false) ? obRoots : obRootsC; }
	else { _obj = (_treant.commander == false) ? obRootsU : obRootsCU; }
	var roots = instance_create_depth(_x, _y, -9000, _obj);
	roots.image_xscale = scFacing(_treant.pController);
}

/// Vampirism: half the time, the unit heals 2 (up to its max, +1 in forest).
function scVampireBite(_u)
{
	if scRoll(1, 2) != 1 { exit; }
	sfx(snVampirism, 0);
	_u.BHV += 2;
	_u.HV += 2;
	if _u.HV > _u.MHV
	{
		if _u.tileType != "forest" && _u.tileType != "forhills" { _u.HV = _u.MHV; }
		else { _u.HV = (_u.MHV + 1); }
	}
}
