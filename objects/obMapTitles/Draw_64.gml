/// @description Display Map Names
draw_set_valign(fa_middle);
draw_set_font(fnMenu);
var xoff = 960;
var yoff = 20;
if obGameMaster.lang == "english"
{
	switch (room)
	{
		case rmAroundTheMountain:
			scDrawText(xoff, yoff, "Around the Mountain");
		break;
		
		case rmThroughthePass:
			scDrawText(xoff, yoff, "Through the Pass");
		break;
		
		case rmBetweenHardPlaces:
			scDrawText(xoff, yoff, "Between Hard Places");
		break;
		
		case rmTheOutback:
			scDrawText(xoff, yoff, "The Outback");
		break;
		
		case rmKingOfTheHill:
			scDrawText(xoff, yoff, "King of the Hill");
		break;
		
		case rmTheSwamp:
			scDrawText(xoff, yoff, "The Swamp");
		break;
		
		case rmCompletelyCustom:
			scDrawText(xoff, yoff, "Completely Custom");
		break;
	}
}
else if  obGameMaster.lang == "brazilian"
{
	switch (room)
	{
		case rmAroundTheMountain:
			scDrawText(xoff, yoff, "Entorno da Montanha");
		break;
		
		case rmThroughthePass:
			scDrawText(xoff, yoff, "Através da Passagem");
		break;
		
		case rmBetweenHardPlaces:
			scDrawText(xoff, yoff, "Entre Lugares Difíceis");
		break;
		
		case rmTheOutback:
			scDrawText(xoff, yoff, "Sertão");
		break;
		
		case rmKingOfTheHill:
			scDrawText(xoff, yoff, "Rei da Colina");
		break;
		
		case rmTheSwamp:
			scDrawText(xoff, yoff, "O Pântano");
		break;
		
		case rmCompletelyCustom:
			scDrawText(xoff, yoff, "Completamente Personalizado");
		break;
	}	
}
