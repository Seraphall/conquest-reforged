/// Game random numbers
///
/// Every roll that changes the game (damage, recoil, armour blocks, healing,
/// vampirism, undying, chaos tiles...) goes through scRoll(). Rolls that only
/// change how things look or sound (which hit sound, which tile sprite, which
/// background) keep using irandom_range().
///
/// Why: those cosmetic rolls used to share GameMaker's random generator with
/// the gameplay rolls, and the sound ones only ran when sound was on. Two
/// players with different sound settings would therefore get different
/// damage from the same seed. Online play needs both machines to roll exactly
/// the same numbers, so the gameplay rolls get their own generator, which is
/// seeded once per game and saved with the game.
///
/// The generator is xorshift32: small, fast and identical on every platform.

/// Start the generator from a seed (any whole number)
function scRandomSeed(_seed)
{
	var _s = int64(_seed) & $FFFFFFFF;
	if (_s == 0) { _s = $9E3779B9; } //xorshift needs a non-zero state
	global.gameRandomState = _s;
}

/// Next raw 32-bit value
function scRandomNext()
{
	if (!variable_global_exists("gameRandomState")) { scRandomSeed(irandom(2147483646) + 1); }
	var _s = int64(global.gameRandomState);
	_s = (_s ^ (_s << 13)) & $FFFFFFFF;
	_s = _s ^ (_s >> 17);
	_s = (_s ^ (_s << 5)) & $FFFFFFFF;
	global.gameRandomState = _s;
	return _s;
}

/// Tutorial lessons: the next scRoll calls return these values (each kept within that
/// roll's range), in order, e.g. [2, 1] = a hit rolls 2, then the armour roll is 1
/// (a block). [] clears them. Never used outside the tutorial.
function scRollForce(_values)
{
	global.forcedRolls = [];
	for (var i = 0; i < array_length(_values); i++) { array_push(global.forcedRolls, _values[i]); }
}

/// Whole number from _a to _b, both included. Works like irandom_range:
/// if _a is bigger than _b the two are swapped (the damage rules rely on this).
function scRoll(_a, _b)
{
	var _lo = min(_a, _b);
	var _hi = max(_a, _b);
	//Tutorial lessons can line up the next results (see scRollForce)
	if variable_global_exists("forcedRolls") && array_length(global.forcedRolls) > 0
	{
		return clamp(array_shift(global.forcedRolls), _lo, _hi);
	}
	var _span = _hi - _lo + 1;
	return _lo + (scRandomNext() mod _span);
}
