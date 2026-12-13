// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scP2Theme(fac){
	var ranTheme = irandom_range(1, 3);
	switch (fac)
	{
		case "Empire":
			if ranTheme == 1 { p2theme = snEmpire1; }
			else if ranTheme == 2 { p2theme = snEmpire2; }
			else if ranTheme == 3 { p2theme = snEmpire3; }
			break;
		case "Clan":
			if ranTheme == 1 { p2theme = snClan1; }
			else if ranTheme == 2 { p2theme = snClan2; }
			else if ranTheme == 3 { p2theme = snClan3; }
			break;
		case "Inferno":
			if ranTheme == 1 { p2theme = snInferno1; }
			else if ranTheme == 2 { p2theme = snInferno2; }
			else if ranTheme == 3 { p2theme = snInferno3; }
			break;
		case "Necropolis":
			if ranTheme == 1 { p2theme = snNecropolis1; }
			else if ranTheme == 2 { p2theme = snNecropolis2; }
			else if ranTheme == 3 { p2theme = snNecropolis3; }
			break;
		case "Tower":
			if ranTheme == 1 { p2theme = snTower1; }
			else if ranTheme == 2 { p2theme = snTower2; }
			else if ranTheme == 3 { p2theme = snTower3; }
			break;
		case "Faeland":
			if ranTheme == 1 { p2theme = snFaeland1; }
			else if ranTheme == 2 { p2theme = snFaeland2; }
			else if ranTheme == 3 { p2theme = snFaeland3; }
			break;
		case "Ziggurat":
			if ranTheme == 1 { p2theme = snZiggurat1; }
			else if ranTheme == 2 { p2theme = snZiggurat2; }
			else if ranTheme == 3 { p2theme = snZiggurat3; }
			break;
		case "Mountain":
			if ranTheme == 1 { p2theme = snMountain1; }
			else if ranTheme == 2 { p2theme = snMountain2; }
			else if ranTheme == 3 { p2theme = snMountain3; }
			break;
	}
}