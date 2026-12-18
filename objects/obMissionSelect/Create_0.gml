/// @desc The campaign mission list (rmMissionSelect), shown after picking a faction
//Reached missions are lit and can be picked; the rest are dimmed and locked.
//The list comes from scCampaignMissions, progress from scCampaignReached.
missions = scCampaignMissions(obPlayer1.faction);
panel = [600, 270, 1320, 870]; //below the music and SFX controls (menu placement: y 72 and 203)
rowTop = 360;
rowH = 52;
