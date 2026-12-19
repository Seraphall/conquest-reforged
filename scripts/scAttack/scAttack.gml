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
	if attacker.ranged == true { scProjectile(attacker, id); }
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
	if ranged == true { scProjectile(id, _foe); }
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

/// Ranged attacks fly a projectile from the shooter to what it shoots at. It is only a
/// picture: the hit and the damage keep their own timers (hit at 30 frames, damage at 60),
/// and the projectile is timed to land on the hit, so nothing about the game changes.
///  _from   the unit that shoots
///  _to     the unit, base or building it shoots at
function scProjectile(_from, _to)
{
	if !instance_exists(_from) || !instance_exists(_to) { exit; }
	var _kind = scProjectileKind(_from.name);
	if _kind == undefined { exit; }
	var _p = instance_create_depth(_from.x, _from.y, -9500, obProjectile);
	with (_p)
	{
		src = _from;
		dst = _to;
		spr = _kind.spr;
		partLeft = _kind.part * 8; //spElementalProjectiles holds four 8x8 projectiles side by side
		arc = _kind.arc;
		wait = _kind.release; //frames until the attack animation lets go
		flight = max(1, PROJECTILE_HIT - wait); //land when the hit animation starts
		x0 = _from.x + 12 * sign(_to.x - _from.x); //from the front of the shooter
		y0 = _from.y - 6;
		x1 = _to.x;
		y1 = _to.y - 4;
		x = x0;
		y = y0;
		angle = point_direction(x0, y0, x1, y1);
	}
}

#macro PROJECTILE_HIT 30   //the target's hit animation starts 30 frames after the attack (scAttack)
#macro PROJECTILE_SCALE 1  //size of the projectile sprites (they are 8x8)

/// Which projectile a ranged unit shoots: sprite, frame of spElementalProjectiles (0 for
/// the single-image sprites), the attack frame it leaves the unit on (attack animations
/// run at 10 fps, so one animation frame = 6 game frames) and how high it arcs in px.
/// Change a unit's projectile here. Units not listed shoot nothing.
function scProjectileKind(_name)
{
	switch (_name)
	{
		case "Archer":
		case "Centaur":
		case "Hunter":
			return { spr : spArrow, part : 0, release : 18, arc : 14 };
		case "Shooter":
			return { spr : spLizardArrow, part : 0, release : 18, arc : 14 };
		case "Boltman":
			return { spr : spBolt, part : 0, release : 8, arc : 0 };
		case "Gremlin":
			return { spr : spBullet, part : 0, release : 6, arc : 0 };
		case "Gog":
			return { spr : spFireball, part : 0, release : 12, arc : 6 };
		case "Spider":
			return { spr : spVenom, part : 0, release : 10, arc : 4 };
	}
	return undefined;
}

/// obProjectile Step: wait for the release, then fly, then vanish on landing.
function scProjectileStep()
{
	if wait > 0 { wait--; exit; }
	t++;
	var _p = min(1, t / flight);
	x = lerp(x0, x1, _p);
	y = lerp(y0, y1, _p) - arc * 4 * _p * (1 - _p);
	//point along the path (the slope of the arc at this point)
	angle = point_direction(0, 0, x1 - x0, (y1 - y0) - arc * 4 * (1 - 2 * _p));
	if t >= flight { instance_destroy(); }
}

/// obProjectile Draw: the 8x8 projectile, centred on (x, y) and turned along its path.
/// Hidden while the shot hasn't left yet, and when the fog hides both ends of it.
function scProjectileDraw()
{
	if wait > 0 { exit; }
	var _seen = (instance_exists(src) && src.visible) || (instance_exists(dst) && dst.visible);
	if !_seen { exit; }
	var _h = 4 * PROJECTILE_SCALE; //half the projectile's size
	//draw_sprite_general turns around the part's top-left corner, so start from there
	var _tx = x - lengthdir_x(_h, angle) - lengthdir_x(_h, angle - 90);
	var _ty = y - lengthdir_y(_h, angle) - lengthdir_y(_h, angle - 90);
	draw_sprite_general(spr, 0, partLeft, 0, 8, 8, _tx, _ty, PROJECTILE_SCALE, PROJECTILE_SCALE, angle, c_white, c_white, c_white, c_white, 1);
}
