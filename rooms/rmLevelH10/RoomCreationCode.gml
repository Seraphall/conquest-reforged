window_set_fullscreen(true);
draw_set_font(fnGame);
var backNum = irandom_range(1, 26);
var lay_id = layer_get_id("Background");
var back_id = layer_background_get_id(lay_id);
switch (backNum)
{
    case 1:
		layer_background_sprite(back_id, spBackground);
	break;
	
	case 2:
		layer_background_sprite(back_id, spBackground2);
	break;
	
	case 3:
		layer_background_sprite(back_id, spBackground3);
	break;
	
	case 4:
		layer_background_sprite(back_id, spBackground4);
	break;
	
	case 5:
		layer_background_sprite(back_id, spBackground5);
	break;
	
	case 6:
		layer_background_sprite(back_id, spBackground6);
	break;
	
	case 7:
		layer_background_sprite(back_id, spBackground7);
	break;
	
	case 8:
		layer_background_sprite(back_id, spBackground8);
	break;
	
	case 9:
		layer_background_sprite(back_id, spBackground9);
	break;
	
	case 10:
		layer_background_sprite(back_id, spBackground10);
	break;
	
	case 11:
		layer_background_sprite(back_id, spBackground11);
	break;
	
	case 12:
		layer_background_sprite(back_id, spBackground12);
	break;
	
	case 13:
		layer_background_sprite(back_id, spBackground13);
	break;
	
	case 14:
		layer_background_sprite(back_id, spBackground14);
	break;
	
	case 15:
		layer_background_sprite(back_id, spBackground15);
	break;
	
	case 16:
		layer_background_sprite(back_id, spBackground16);
	break;
	
	case 17:
		layer_background_sprite(back_id, spBackground17);
	break;
	
	case 18:
		layer_background_sprite(back_id, spBackground18);
	break;
	
	case 19:
		layer_background_sprite(back_id, spBackground19);
	break;
	
	case 20:
		layer_background_sprite(back_id, spBackground20);
	break;
	
	case 21:
		layer_background_sprite(back_id, spBackground21);
	break;
	
	case 22:
		layer_background_sprite(back_id, spBackground22);
	break;
	
	case 23:
		layer_background_sprite(back_id, spBackground23);
	break;
	
	case 24:
		layer_background_sprite(back_id, spBackground24);
	break;
	
	case 25:
		layer_background_sprite(back_id, spBackground25);
	break;
	
	case 26:
		layer_background_sprite(back_id, spBackground26);
	break;
}
/*H10: your base, every upgrade and a Commander from turn 1 (scCampaignLevel's commanderTurn),
as in H8 and H9, but 10 energy: a Max of 10, all of it refilled every turn, and you start
with all 10. The Demon Horde's base is the objective*/
obGameMaster.tileTheme = "scorched";
obGameMaster.commanderOn = true;
obGameMaster.upgradesOn = true;
obGameMaster.t1Up = true;
obGameMaster.t2Up = true;
obGameMaster.t3Up = true;
obGameMaster.pCharge = 10;
obGameMaster.pEnergy = 10;
obPlayer1.enMa = 10;
obPlayer1.enAv = 10;
obPlayer1.enTo = 10;
obPlayer1.command = false; //name your own Commander
with obJukebox { scPlayerTheme(obPlayer1); }
obPlayer2.faction = "Inferno";
with obJukebox { scPlayerTheme(obPlayer2); }