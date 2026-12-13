// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scP1Theme(fac){
	var ranTheme = irandom_range(1, 3);
	switch (fac)
	{
		case "Empire":
			if ranTheme == 1 { p1theme = snEmpire1; }
			else if ranTheme == 2 { p1theme = snEmpire2; }
			else if ranTheme == 3 { p1theme = snEmpire3; }
			break;
		case "Clan":
			if ranTheme == 1 { p1theme = snClan1; }
			else if ranTheme == 2 { p1theme = snClan2; }
			else if ranTheme == 3 { p1theme = snClan3; }
			break;
		case "Inferno":
			if ranTheme == 1 { p1theme = snInferno1; }
			else if ranTheme == 2 { p1theme = snInferno2; }
			else if ranTheme == 3 { p1theme = snInferno3; }
			break;
		case "Necropolis":
			if ranTheme == 1 { p1theme = snNecropolis1; }
			else if ranTheme == 2 { p1theme = snNecropolis2; }
			else if ranTheme == 3 { p1theme = snNecropolis3; }
			break;
		case "Tower":
			if ranTheme == 1 { p1theme = snTower1; }
			else if ranTheme == 2 { p1theme = snTower2; }
			else if ranTheme == 3 { p1theme = snTower3; }
			break;
		case "Faeland":
			if ranTheme == 1 { p1theme = snFaeland1; }
			else if ranTheme == 2 { p1theme = snFaeland2; }
			else if ranTheme == 3 { p1theme = snFaeland3; }
			break;
		case "Ziggurat":
			if ranTheme == 1 { p1theme = snZiggurat1; }
			else if ranTheme == 2 { p1theme = snZiggurat2; }
			else if ranTheme == 3 { p1theme = snZiggurat3; }
			break;
		case "Mountain":
			if ranTheme == 1 { p1theme = snMountain1; }
			else if ranTheme == 2 { p1theme = snMountain2; }
			else if ranTheme == 3 { p1theme = snMountain3; }
			break;
	}
}