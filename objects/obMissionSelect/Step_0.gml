/// @desc Pick a reached mission: on to its briefing (locked ones only buzz)
if !mouse_check_button_pressed(mb_left) { exit; }
if scCampaignDifficultyClick() { exit; } //Easy / Normal / Hard
var _faction = obPlayer1.faction;
for (var i = 0; i < array_length(missions); i++)
{
	var _y = rowTop + i * rowH;
	if point_in_rectangle(mouse_x, mouse_y, panel[0] + 20, _y - rowH / 2, panel[2] - 20, _y + rowH / 2)
	{
		if !scCampaignMissionOpen(_faction, i) { sfx(snError); exit; }
		sfx(snFactionSelect);
		obGameMaster.mission = missions[i];
		room_goto(rmMission);
		exit;
	}
}
