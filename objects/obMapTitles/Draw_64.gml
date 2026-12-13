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
			draw_text(xoff, yoff, "Around the Mountain");
		break;
		
		case rmThroughthePass:
			draw_text(xoff, yoff, "Through the Pass");
		break;
		
		case rmBetweenHardPlaces:
			draw_text(xoff, yoff, "Between Hard Places");
		break;
		
		case rmTheOutback:
			draw_text(xoff, yoff, "The Outback");
		break;
		
		case rmKingOfTheHill:
			draw_text(xoff, yoff, "King of the Hill");
		break;
		
		case rmTheSwamp:
			draw_text(xoff, yoff, "The Swamp");
		break;
		
		case rmCompletelyCustom:
			draw_text(xoff, yoff, "Completely Custom");
		break;
	}
}
else if  obGameMaster.lang == "brazilian"
{
	switch (room)
	{
		case rmAroundTheMountain:
			draw_text(xoff, yoff, "Entorno da Montanha");
		break;
		
		case rmThroughthePass:
			draw_text(xoff, yoff, "Através da Passagem");
		break;
		
		case rmBetweenHardPlaces:
			draw_text(xoff, yoff, "Entre Lugares Difíceis");
		break;
		
		case rmTheOutback:
			draw_text(xoff, yoff, "Sertão");
		break;
		
		case rmKingOfTheHill:
			draw_text(xoff, yoff, "Rei da Colina");
		break;
		
		case rmTheSwamp:
			draw_text(xoff, yoff, "O Pântano");
		break;
		
		case rmCompletelyCustom:
			draw_text(xoff, yoff, "Completamente Personalizado");
		break;
	}	
}
