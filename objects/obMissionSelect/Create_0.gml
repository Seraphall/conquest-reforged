/// @desc The campaign mission list (rmMissionSelect), shown after picking a faction
//Reached missions are lit and can be picked; the rest are dimmed and locked.
//The list comes from scCampaignMissions, progress from scCampaignReached.
missions = scCampaignMissions(obPlayer1.faction);
panel = [600, 150, 1320, 820];
rowTop = 250;
rowH = 56;
