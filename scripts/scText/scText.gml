/// Text shown to the player, by key, in English and Brazilian Portuguese.
/// New lines go here instead of draw_text calls spread through Draw events.
/// Only English and Brazilian Portuguese are official: a line whose pt is ""
/// (not translated yet) shows the English. Never machine-translate a line.

/// The text for _key in the game's language (the key itself if there's no such line).
function scText(_key)
{
	var _t = scTextTable();
	var _e = _t[$ _key];
	if is_undefined(_e) { return _key; }
	if obGameMaster.lang == "brazilian" && _e.pt != "" { return _e.pt; }
	return _e.en;
}

/// key: { en, pt }
function scTextTable()
{
	static _t = undefined;
	if !is_undefined(_t) { return _t; }
	_t = {};
	//Title screen
	_t[$ "title.tutorial"] = { en: "Tutorial", pt: "" };
	_t[$ "title.new"] = { en: "New?", pt: "" };
	_t[$ "title.startHere"] = { en: "Start here!", pt: "" };

	//Tutorial coach panel
	_t[$ "tut.next"] = { en: "Next", pt: "" };
	_t[$ "tut.finish"] = { en: "Finish", pt: "" };
	_t[$ "tut.restart"] = { en: "Restart lesson", pt: "" };
	_t[$ "tut.skip"] = { en: "Skip lesson", pt: "" };

	//Lesson 1: First Steps
	_t[$ "tut1.title"] = { en: "Lesson 1: First Steps", pt: "" };
	_t[$ "tut1.goal"] = { en: "That is the Clan base. Each heart above it is 1 HV (health). Bring its HV to 0 and the battle is won.", pt: "" };
	_t[$ "tut1.select"] = { en: "This Pikeman is yours. Click it to select it.", pt: "" };
	_t[$ "tut1.moveA"] = { en: "The boot means it can still move. Click hex A.", pt: "" };
	_t[$ "tut1.endTurn"] = { en: "Each unit gets one move and one attack a turn. It has used its move, so end your turn.", pt: "" };
	_t[$ "tut1.enemyTurn"] = { en: "The enemy takes its turn now. Then it's yours again.", pt: "" };
	_t[$ "tut1.moveB"] = { en: "Keep going: move to B, then end your turn.", pt: "" };
	_t[$ "tut1.attack"] = { en: "Move to C. The green arrow means it can still attack. Then click the Clan base.", pt: "" };
	_t[$ "tut1.damage"] = { en: "A hit deals from the unit's Tier up to its AV. A Pikeman is Tier 1 with AV 2, so it deals 1 or 2.", pt: "" };
	_t[$ "tut1.again"] = { en: "The base still stands. End your turn, then strike it again.", pt: "" };
	_t[$ "tut1.won"] = { en: "The Clan base has fallen. Every battle is won this way: bring the enemy base to 0 HV.", pt: "" };
	return _t;
}
