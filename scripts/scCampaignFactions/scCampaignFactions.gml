/// Campaign faction select (rmStartMenuCampaign): which factions have a campaign yet.
///
/// A faction not listed here is greyed out with "Coming Soon" over it.
/// To open a faction's campaign:
///   1. add its name to scCampaignFactionsOpen() below
///   2. give its ob<Faction>Base Mouse_4 a real rmStartMenuCampaign branch
///      (like obEmpireBase: set factions and tileTheme, then room_goto(rmMissionSelect))
///   3. list its missions in scCampaignMissions() below
/// When every faction is open, the scCampaignComingSoonDraw() line in each
/// ob<Faction>Base Draw_64 can be deleted along with this script.

/// factions with a campaign (obPlayer1.faction names)
function scCampaignFactionsOpen()
{
	static _open = ["Empire"];
	return _open;
}

/// true when this faction's campaign can be picked
function scCampaignFactionOpen(_faction)
{
	return array_contains(scCampaignFactionsOpen(), _faction);
}

/// Called from a faction base's Draw GUI: on the campaign faction select, dims a
/// faction that has no campaign yet and writes "Coming Soon" across it.
function scCampaignComingSoonDraw(_faction)
{
	if room != rmStartMenuCampaign { return; }
	if scCampaignFactionOpen(_faction) { return; }

	//dim the base sprite (drawn again on top, darkened)
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, 0.65);

	var _text = "Coming Soon";
	if obGameMaster.lang == "brazilian" { _text = "Em Breve"; }

	var _font = draw_get_font();
	var _col = draw_get_colour();
	draw_set_font(fnMenu);
	var _ty = y - string_height(_text) / 2; //text is drawn centre/top
	draw_set_colour(c_black);
	scDrawText(x + 3, _ty + 3, _text);
	draw_set_colour(c_white);
	scDrawText(x, _ty, _text);
	draw_set_colour(_col);
	draw_set_font(_font);
}


// --- mission select (rmMissionSelect): which missions each faction has, and how far you've got

/// The faction's missions, in order (obGameMaster.mission names). The mission select
/// lists these; a new mission is added here (and to obMissionStartButton and the briefing).
function scCampaignMissions(_faction)
{
	switch (_faction)
	{
		case "Empire": return ["H1", "H2", "H3", "H4", "H5", "H6", "H7", "H8", "H9", "H10"];
	}
	return [];
}

/// How many of the faction's missions you've reached (at least 1: the first is always open).
/// Kept in campaign_progress.json in the save folder (read once, then cached in
/// obGameMaster.campaignReached, a struct of faction -> count).
function scCampaignReached(_faction)
{
	var _gm = obGameMaster;
	if !is_struct(_gm.campaignReached)
	{
		_gm.campaignReached = {};
		if file_exists("campaign_progress.json")
		{
			var _buf = buffer_load("campaign_progress.json");
			if _buf != -1
			{
				var _s = undefined;
				try { _s = json_parse(buffer_read(_buf, buffer_string)); } catch (_e) { _s = undefined; }
				buffer_delete(_buf);
				if is_struct(_s) && variable_struct_exists(_s, "reached") && is_struct(_s.reached) { _gm.campaignReached = _s.reached; }
				if is_struct(_s) && variable_struct_exists(_s, "level") && is_real(_s.level) { _gm.campLevel = clamp(_s.level, 1, 3); }
			}
		}
	}
	var _n = _gm.campaignReached[$ _faction];
	if !is_real(_n) { return 1; }
	return max(1, _n);
}

/// True when the faction's mission number _i (from 0) can be picked on the mission select.
function scCampaignMissionOpen(_faction, _i)
{
	return _i < scCampaignReached(_faction);
}

/// The briefing for _mission has been reached: it and every mission before it stay open
/// on the mission select from now on (campaign_progress.json).
function scCampaignReach(_faction, _mission)
{
	var _i = array_get_index(scCampaignMissions(_faction), _mission);
	if _i < 0 { return; }
	if _i + 1 <= scCampaignReached(_faction) { return; } //(also loads the cache)
	var _gm = obGameMaster;
	_gm.campaignReached[$ _faction] = _i + 1;
	scCampaignProgressSave();
}

/// Write campaign_progress.json: missions reached per faction and the difficulty.
function scCampaignProgressSave()
{
	var _gm = obGameMaster;
	var _json = json_stringify({ reached: _gm.campaignReached, level: _gm.campLevel });
	var _buf = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	buffer_write(_buf, buffer_string, _json);
	buffer_save(_buf, "campaign_progress.json");
	buffer_delete(_buf);
}

/// The campaign difficulty button on the mission select (rmMissionSelect), centred
/// above the Back button (960, 996). Same look as the vs AI one (spDifficulty, 256x64).
#macro CAMP_LEVEL_X 960
#macro CAMP_LEVEL_Y 916

/// Click the difficulty button: the left arrow steps down, anywhere else steps up (both
/// wrap around). The choice is saved at once. True if it was clicked (obMissionSelect Step).
function scCampaignDifficultyClick()
{
	if !mouse_check_button_pressed(mb_left) { return false; }
	if !point_in_rectangle(mouse_x, mouse_y, CAMP_LEVEL_X - 128, CAMP_LEVEL_Y - 32, CAMP_LEVEL_X + 128, CAMP_LEVEL_Y + 32) { return false; }
	sfx(snSelect);
	var _gm = obGameMaster;
	scCampaignReached(obPlayer1.faction); //(loads the saved progress first, so saving keeps it)
	if mouse_x < CAMP_LEVEL_X - 64 { _gm.campLevel = ((_gm.campLevel + 1) mod 3) + 1; }
	else { _gm.campLevel = (_gm.campLevel mod 3) + 1; }
	scCampaignProgressSave();
	return true;
}

/// Draw the difficulty button (obMissionSelect Draw): frame 0 Easy, 1 Normal, 2 Hard.
function scCampaignDifficultyDraw()
{
	scCampaignReached(obPlayer1.faction); //(the saved difficulty is read with the progress)
	var _lvl = clamp(obGameMaster.campLevel, 1, 3);
	draw_sprite(spDifficulty, _lvl - 1, CAMP_LEVEL_X, CAMP_LEVEL_Y);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	draw_set_color(c_white);
	scDrawTextTransformed(CAMP_LEVEL_X, CAMP_LEVEL_Y - 6, scAiLevelName(_lvl), 0.7, 0.7, 0);
	draw_set_valign(fa_top);
}
