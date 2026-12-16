/// The Guide's reference pages: Terms/Traits (obGameMaster.info 3) and Tile Types (4).
/// Each entry is an icon (or two), a name and a line of text from scText, laid out in
/// two columns that flow top to bottom; the text shrinks a little if a page (or a
/// language) runs long, so everything fits one 1080p page. Traits with their own sound
/// get a small play button that plays it once (no hover: click only).

/// The Terms/Traits entries: { key (scText key; key + ".n" is the name), icons, sound }.
function scGuideTerms()
{
	static _e = [
		{ key: "gt.hv", icons: [spHealthIcon], sound: noone },
		{ key: "gt.av", icons: [spAttackIcon], sound: noone },
		{ key: "gt.strikeback", icons: [], sound: noone },
		{ key: "gt.ranged", icons: [spRangedIcon], sound: noone },
		{ key: "gt.flying", icons: [spFlyingIcon], sound: noone },
		{ key: "gt.healer", icons: [spHealerIcon], sound: snHeal },
		{ key: "gt.fast", icons: [spMoveIcon], sound: noone },
		{ key: "gt.faster", icons: [spMoveIcon, spMoveIcon], sound: noone },
		{ key: "gt.slow", icons: [spSlowIcon], sound: snSlow },
		{ key: "gt.armored", icons: [spArmoredIcon], sound: snArmored },
		{ key: "gt.doublestrike", icons: [spDoubleStrikeIcon], sound: noone },
		{ key: "gt.energize", icons: [spEnergyIcon], sound: snEnergize },
		{ key: "gt.frenzy", icons: [spFrenzyIcon], sound: snFrenzy },
		{ key: "gt.recycle", icons: [spRecycleIcon], sound: noone },
		{ key: "gt.undying", icons: [spUndyingIcon], sound: snUndying },
		{ key: "gt.cripple", icons: [spCrippleIcon], sound: snCripple },
		{ key: "gt.wound", icons: [spWoundIcon], sound: snWound },
		{ key: "gt.vampirism", icons: [spVampirismIcon], sound: snVampirism },
		{ key: "gt.energydrain", icons: [spHealerIconEn], sound: snEnergyDrain }
	];
	return _e;
}

/// The Tile Types entries (as scGuideTerms).
function scGuideTiles()
{
	static _e = [
		{ key: "gl.forest", icons: [spHealthIcon], sound: noone },
		{ key: "gl.spiritoftheforest", icons: [], sound: noone },
		{ key: "gl.hills", icons: [spAttackIcon], sound: noone },
		{ key: "gl.foresthills", icons: [spHealthIcon, spAttackIcon], sound: noone },
		{ key: "gl.mud", icons: [spAttackIconG], sound: noone },
		{ key: "gl.bog", icons: [spMoveIconG], sound: noone },
		{ key: "gl.impassable", icons: [spXSmall], sound: noone },
		{ key: "gl.variable", icons: [spRandomPass], sound: noone },
		{ key: "gl.chaotic", icons: [spChaotic], sound: noone }
	];
	return _e;
}

/// obGameMaster Draw GUI: draw a reference page (title key _title, entries _list) and
/// note where its play buttons are for scGuideStep.
function scGuideDraw(_title, _list)
{
	var _top = 190, _bottom = 1060; //(the title sits between the page arrows, above 190)
	var _cols = [100, 980], _colW = 840; //each column: icon, text, play button
	var _textX = 40, _textW = 760, _sep = 40, _gap = 8;
	draw_set_font(fnGuide);
	draw_set_color(c_black);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	scDrawText(960, 88, scText(_title)); //(level with the arrows: fnGuide text sits ~40 px below its y)

	//The largest text scale (1 down to 0.7) at which both columns fit
	var _n = array_length(_list);
	var _lines = array_create(_n, "");
	for (var i = 0; i < _n; i++) { _lines[i] = scText(_list[i].key + ".n") + ": " + scText(_list[i].key); }
	var _scale = 1, _split = _n, _heights = array_create(_n, 0);
	var _best = infinity; //tallest column at the chosen split (declared here: it is used after the loop)
	while (true)
	{
		var _total = 0;
		for (var i = 0; i < _n; i++)
		{
			_heights[i] = scGuideLineCount(_lines[i], _textW / _scale) * _sep * _scale + _gap;
			_total += _heights[i];
		}
		//Split where the two columns come out most even
		var _acc = 0;
		_best = infinity;
		for (var i = 1; i < _n; i++)
		{
			_acc += _heights[i - 1];
			var _m = max(_acc, _total - _acc);
			if _m < _best { _best = _m; _split = i; }
		}
		if _best <= _bottom - _top || _scale <= 0.7 { break; }
		_scale -= 0.05;
	}
	//A short page spreads its entries out a little instead of bunching at the top
	if _best < _bottom - _top
	{
		var _more = min(32, (_bottom - _top - _best) / max(_split, _n - _split));
		for (var i = 0; i < _n; i++) { _heights[i] += _more; }
	}

	draw_set_halign(fa_left);
	obGameMaster.guideSounds = [];
	var _y = _top, _c = 0;
	for (var i = 0; i < _n; i++)
	{
		if i == _split { _c = 1; _y = _top; }
		var _x = _cols[_c];
		var _e = _list[i];
		//Icon(s), centred on the first line
		var _icons = _e.icons;
		for (var k = 0; k < array_length(_icons); k++)
		{
			draw_sprite(_icons[k], 0, _x + 14 + k * 16 - (array_length(_icons) - 1) * 8, _y + 40 * _scale);
		}
		scDrawTextExtTransformed(_x + _textX, _y, _lines[i], _sep, _textW / _scale, _scale, _scale, 0);
		//Play button for a trait with its own sound
		if _e.sound != noone
		{
			var _bx = _x + _colW - 20, _by = _y + 40 * _scale;
			draw_circle(_bx, _by, 14, true);
			draw_circle(_bx, _by, 13, true);
			draw_triangle(_bx - 4, _by - 7, _bx - 4, _by + 7, _bx + 7, _by, false);
			array_push(obGameMaster.guideSounds, [_bx, _by, _e.sound]);
		}
		_y += _heights[i];
	}
	draw_set_halign(fa_center); //(the rest of the game's drawing expects centred text)
	draw_set_color(c_white);
}

/// How many lines _text takes when wrapped at _w pixels in the current font (the same
/// word wrap draw_text_ext does; fnGuide's lines are spaced by hand, not by its height).
function scGuideLineCount(_text, _w)
{
	var _words = string_split(_text, " ");
	var _count = 1, _line = "";
	for (var i = 0; i < array_length(_words); i++)
	{
		var _try = (_line == "") ? _words[i] : _line + " " + _words[i];
		if _line != "" && string_width(_try) > _w { _count++; _line = _words[i]; }
		else { _line = _try; }
	}
	return _count;
}

/// obGameMaster Step: a click on a Guide page's play button plays that trait's sound.
function scGuideStep()
{
	if room != rmInfoScreen || (obGameMaster.info != 3 && obGameMaster.info != 4) { return; }
	if !mouse_check_button_pressed(mb_left) { return; }
	var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
	var _b = obGameMaster.guideSounds;
	for (var i = 0; i < array_length(_b); i++)
	{
		if point_distance(_mx, _my, _b[i][0], _b[i][1]) <= 16 { sfx(_b[i][2]); return; }
	}
}


/// Audio buttons in the Guide: x of the BGM (_side -1) or SFX (_side 1) group, in the middle of
/// the gap between the page arrow on that side and the page title. The title's width is
/// measured, so the groups follow whichever page (and language) is showing.
function scGuideAudioX(_side)
{
	var _font = draw_get_font();
	draw_set_font(fnGuide);
	var _half = string_width(scText(obGameMaster.info == 4 ? "guide.tiles" : "guide.terms")) / 2;
	draw_set_font(_font);
	if _side < 0
	{
		var _arrow = instance_exists(obArrowLeft) ? obArrowLeft.bbox_right : 182;
		return round((_arrow + 960 - _half) / 2);
	}
	var _arrowR = instance_exists(obArrowRight) ? obArrowRight.bbox_left : 1682;
	return round((960 + _half + _arrowR) / 2);
}

/// y of the audio buttons in the Guide: level with the page arrows and the title
#macro GUIDE_AUDIO_Y 128
