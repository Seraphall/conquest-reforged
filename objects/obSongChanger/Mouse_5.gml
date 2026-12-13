/// @desc Previous Song
if obGameMaster.turnNumber > 0 && room != rmInfoScreen
{
	if obGameMaster.activePlayer == obPlayer1
	{
		switch (obJukebox.p1theme)
		{
			case snClan1:
				audio_stop_sound(snClan1);
				obJukebox.p1theme = snClan3;
			break;
		
			case snClan2:
				audio_stop_sound(snClan2);
				obJukebox.p1theme = snClan1;
			break;
		
			case snClan3:
				audio_stop_sound(snClan3);
				obJukebox.p1theme = snClan2;
			break;
		
			case snEmpire1:
				audio_stop_sound(snEmpire1);
				obJukebox.p1theme = snEmpire3;
			break;
		
			case snEmpire2:
				audio_stop_sound(snEmpire2);
				obJukebox.p1theme = snEmpire1;
			break;
		
			case snEmpire3:
				audio_stop_sound(snEmpire3);
				obJukebox.p1theme = snEmpire2;
			break;
		
			case snFaeland1:
				audio_stop_sound(snFaeland1);
				obJukebox.p1theme = snFaeland3;
			break;
		
			case snFaeland2:
				audio_stop_sound(snFaeland2);
				obJukebox.p1theme = snFaeland1;
			break;
		
			case snFaeland3:
				audio_stop_sound(snFaeland3);
				obJukebox.p1theme = snFaeland2;
			break;
		
			case snInferno1:
				audio_stop_sound(snInferno1);
				obJukebox.p1theme = snInferno3;
			break;
		
			case snInferno2:
				audio_stop_sound(snInferno2);
				obJukebox.p1theme = snInferno1;
			break;
		
			case snInferno3:
				audio_stop_sound(snInferno3);
				obJukebox.p1theme = snInferno2;
			break;
		
			case snMountain1:
				audio_stop_sound(snMountain1);
				obJukebox.p1theme = snMountain3;
			break;
		
			case snMountain2:
				audio_stop_sound(snMountain2);
				obJukebox.p1theme = snMountain1;
			break;
		
			case snMountain3:
				audio_stop_sound(snMountain3);
				obJukebox.p1theme = snMountain2;
			break;
		
			case snNecropolis1:
				audio_stop_sound(snNecropolis1);
				obJukebox.p1theme = snNecropolis3;
			break;
		
			case snNecropolis2:
				audio_stop_sound(snNecropolis2);
				obJukebox.p1theme = snNecropolis1;
			break;
		
			case snNecropolis3:
				audio_stop_sound(snNecropolis3);
				obJukebox.p1theme = snNecropolis2;
			break;
		
			case snTower1:
				audio_stop_sound(snTower1);
				obJukebox.p1theme = snTower3;
			break;
		
			case snTower2:
				audio_stop_sound(snTower2);
				obJukebox.p1theme = snTower1;
			break;
		
			case snTower3:
				audio_stop_sound(snTower3);
				obJukebox.p1theme = snTower2;
			break;
		
			case snZiggurat1:
				audio_stop_sound(snZiggurat1);
				obJukebox.p1theme = snZiggurat3;
			break;
		
			case snZiggurat2:
				audio_stop_sound(snZiggurat2);
				obJukebox.p1theme = snZiggurat1;
			break;
		
			case snZiggurat3:
				audio_stop_sound(snZiggurat3);
				obJukebox.p1theme = snZiggurat2;
			break;
		}
	}
	else
	{
		switch (obJukebox.p2theme)
		{
			case snClan1:
				audio_stop_sound(snClan1);
				obJukebox.p2theme = snClan3;
			break;
		
			case snClan2:
				audio_stop_sound(snClan2);
				obJukebox.p2theme = snClan1;
			break;
		
			case snClan3:
				audio_stop_sound(snClan3);
				obJukebox.p2theme = snClan2;
			break;
		
			case snEmpire1:
				audio_stop_sound(snEmpire1);
				obJukebox.p2theme = snEmpire3;
			break;
		
			case snEmpire2:
				audio_stop_sound(snEmpire2);
				obJukebox.p2theme = snEmpire1;
			break;
		
			case snEmpire3:
				audio_stop_sound(snEmpire3);
				obJukebox.p2theme = snEmpire2;
			break;
		
			case snFaeland1:
				audio_stop_sound(snFaeland1);
				obJukebox.p2theme = snFaeland3;
			break;
		
			case snFaeland2:
				audio_stop_sound(snFaeland2);
				obJukebox.p2theme = snFaeland1;
			break;
		
			case snFaeland3:
				audio_stop_sound(snFaeland3);
				obJukebox.p2theme = snFaeland2;
			break;
		
			case snInferno1:
				audio_stop_sound(snInferno1);
				obJukebox.p2theme = snInferno3;
			break;
		
			case snInferno2:
				audio_stop_sound(snInferno2);
				obJukebox.p2theme = snInferno1;
			break;
		
			case snInferno3:
				audio_stop_sound(snInferno3);
				obJukebox.p2theme = snInferno2;
			break;
		
			case snMountain1:
				audio_stop_sound(snMountain1);
				obJukebox.p2theme = snMountain3;
			break;
		
			case snMountain2:
				audio_stop_sound(snMountain2);
				obJukebox.p2theme = snMountain1;
			break;
		
			case snMountain3:
				audio_stop_sound(snMountain3);
				obJukebox.p2theme = snMountain2;
			break;
		
			case snNecropolis1:
				audio_stop_sound(snNecropolis1);
				obJukebox.p2theme = snNecropolis3;
			break;
		
			case snNecropolis2:
				audio_stop_sound(snNecropolis2);
				obJukebox.p2theme = snNecropolis1;
			break;
		
			case snNecropolis3:
				audio_stop_sound(snNecropolis3);
				obJukebox.p2theme = snNecropolis2;
			break;
		
			case snTower1:
				audio_stop_sound(snTower1);
				obJukebox.p2theme = snTower3;
			break;
		
			case snTower2:
				audio_stop_sound(snTower2);
				obJukebox.p2theme = snTower1;
			break;
		
			case snTower3:
				audio_stop_sound(snTower3);
				obJukebox.p2theme = snTower2;
			break;
		
			case snZiggurat1:
				audio_stop_sound(snZiggurat1);
				obJukebox.p2theme = snZiggurat3;
			break;
		
			case snZiggurat2:
				audio_stop_sound(snZiggurat2);
				obJukebox.p2theme = snZiggurat1;
			break;
		
			case snZiggurat3:
				audio_stop_sound(snZiggurat3);
				obJukebox.p2theme = snZiggurat2;
			break;
		}
	}
}









