/// Campaign faction select (rmStartMenuCampaign): which factions have a campaign yet.
///
/// A faction not listed here is greyed out with "Coming Soon" over it.
/// To open a faction's campaign:
///   1. add its name to scCampaignFactionsOpen() below
///   2. give its ob<Faction>Base Mouse_4 a real rmStartMenuCampaign branch
///      (like obEmpireBase: set factions, tileTheme, mission, then room_goto(rmMission))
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
