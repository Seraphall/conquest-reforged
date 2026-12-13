/// @desc
//Only the first briefing goes back to Faction Select (later ones follow a won mission)
if obGameMaster.mission != "H1" { instance_destroy(); }