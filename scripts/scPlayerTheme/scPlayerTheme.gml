/// Pick a random battle theme for a side's faction and store it in the jukebox
/// (p1theme for Player 1, p2theme for Player 2). Run it in obJukebox's scope.
function scPlayerTheme(_player)
{
	static _themes = {
		Empire: [snEmpire1, snEmpire2, snEmpire3],
		Clan: [snClan1, snClan2, snClan3],
		Inferno: [snInferno1, snInferno2, snInferno3],
		Necropolis: [snNecropolis1, snNecropolis2, snNecropolis3],
		Tower: [snTower1, snTower2, snTower3],
		Faeland: [snFaeland1, snFaeland2, snFaeland3],
		Ziggurat: [snZiggurat1, snZiggurat2, snZiggurat3],
		Mountain: [snMountain1, snMountain2, snMountain3],
	};
	var _ranTheme = irandom_range(1, 3);
	var _list = _themes[$ _player.faction];
	if is_undefined(_list) { return; }
	if _player == obPlayer2 { p2theme = _list[_ranTheme - 1]; }
	else { p1theme = _list[_ranTheme - 1]; }
}