if room == rmStartMenu
{
	draw_set_halign(fa_center);
	draw_set_font(fnMenu);
	if activePlayer == obPlayer1 
	{ 
		switch (lang)
		{
			case "english":
				draw_set_color(#E86A17)
				scDrawText(room_width/2 - 121, room_height/2, "Attacker");
				draw_set_color(c_white);
				scDrawText(room_width/2 + 62, room_height/2, ": Choose your Faction");
				break;
			case "brazilian":
				draw_set_color(#E86A17)
				scDrawText(room_width/2 - 121, room_height/2, "Atacante");
				draw_set_color(c_white);
				scDrawText(room_width/2 + 67, room_height/2, ": Escolha a sua Facção");
				break;
		}
	}
	else 
	{ 
		switch (lang)
		{
			case "english":
				draw_set_color(#1EA7E1)
				scDrawText(room_width/2 - 123, room_height/2, "Defender");
				draw_set_color(c_white);
				scDrawText(room_width/2 + 65, room_height/2, ": Choose your Faction");
				break;
			case "brazilian":
				draw_set_color(#1EA7E1)
				scDrawText(room_width/2 - 123, room_height/2, "Defensor");
				draw_set_color(c_white);
				scDrawText(room_width/2 + 67, room_height/2, ": Escolha a sua Facção");
				break;
		}
	}
}

scAiLevelDraw(); //vs AI: the difficulty button

if room == rmStartMenuCampaign
{
	draw_set_halign(fa_center);
	draw_set_font(fnMenu);
	switch (lang)
	{
		case "english":
			scDrawText(room_width / 2, room_height/2, "Choose your Faction");
			break;
		case "brazilian":
			scDrawText(room_width / 2, room_height/2, "Escolha a sua Facção");
			break;
	}
}

if info == 3
{
	scGuideDraw("guide.terms", scGuideTerms()); //see scGuide
}
else if info == 4
{
	scGuideDraw("guide.tiles", scGuideTiles());
}
else if room == rmOptions
{
	var xoff = 960;
	draw_set_font(fnGuide)
	draw_set_halign(fa_center);
	draw_set_color(c_black);
	switch (lang)
	{
		case "english":
			scDrawText(xoff, 260, "Rules of Engagement");
			break;
		case "brazilian":
			scDrawText(xoff, 260, "Regras de Combate");
			break;
	}
	draw_set_color(c_white);
}
else if room == rmCredits
{
	var xoff = 960;
	var xoff1 = 570;
	var xoff2 = 1330
	draw_set_font(fnGuide)
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_black);
	switch (lang)
	{
		case "english":
			scDrawText(xoff, 270, "Thank you for supporting Conquest Reforged!");
			scDrawText(xoff, 370, "Designer/Programmer: Seraphall");
			scDrawText(xoff1, 450, "Graphics:");
			scDrawText(xoff1, 500, "- Aleksandr Makaro -> Faction graphics, effect icons");
			scDrawText(xoff1, 540, "- Zeshio Illustrations -> Map tiles");
			scDrawText(xoff1, 580, "- cooltext.com -> Title logo, victory text");
			scDrawText(xoff1, 620, "- Kenney -> UI elements");
			scDrawText(xoff1, 660, "- Leonardo Da Costa -> Unit name font");
			scDrawText(xoff1, 700, "- kjpargeter on Freepick -> Guide/RoE background");
			scDrawText(xoff2, 450, "Audio:");
			scDrawText(xoff2, 500, "- Murray Atkinson -> Music");
			scDrawText(xoff2, 540, "- Joel Steudler -> Music");
			scDrawText(xoff2, 580, "- JDB Artist -> Music");
			scDrawText(xoff2, 620, "- Krotos Sound Library -> SFX");
			scDrawText(xoff2, 660, "- Gamemaster Audio -> SFX");
			scDrawText(xoff2, 700, "- Kenney -> SFX");
			scDrawText(xoff, 820, "Special thanks:");
			scDrawText(xoff, 860, "To my family and friends for their support,");
			scDrawText(xoff, 900, "and those who spent countless hours helping me test the game.");
			scDrawText(xoff, 940, "Without you this wouldn't have been possible!");
			draw_sprite_ext(spHealthIcon, 0, 1280, 945, 2, 2, 0, c_white, 1);
			break;
		case "brazilian":
			scDrawText(xoff, 270, "Agradeço por apoiar Conquest Reforged!");
			scDrawText(xoff, 370, "Designer/Programador: Seraphall");
			scDrawText(xoff1, 450, "Gráficos:");
			scDrawText(xoff1, 500, "- Aleksandr Makaro -> Gráficos das facções e efeitos dos ícones");
			scDrawText(xoff1, 540, "- Zeshio Illustrations -> Pisos do mapa");
			scDrawText(xoff1, 580, "- cooltext.com -> Logo do título e texto da vitória");
			scDrawText(xoff1, 620, "- Kenney -> Elementos da I.U.");
			scDrawText(xoff1, 660, "- kjpargeter on Freepick -> Fundo do Guia/RdC");
			scDrawText(xoff2, 450, "Áudio:");
			scDrawText(xoff2, 500, "- Murray Atkinson -> Música");
			scDrawText(xoff2, 540, "- Joel Steudler -> Música");
			scDrawText(xoff2, 580, "- JDB Artist -> Música");
			scDrawText(xoff2, 620, "- Krotos Sound Library -> Efeitos Sonoros");
			scDrawText(xoff2, 660, "- Gamemaster Audio -> Efeitos Sonoros");
			scDrawText(xoff2, 700, "- Kenney -> Efeitos Sonoros");
			scDrawText(xoff, 770, "Tradução -> Thiago Mania");
			scDrawText(xoff, 840, "Agradecimentos especiais:");
			scDrawText(xoff, 880, "Para a minha família e para os amigos por todo o apoio dado,");
			scDrawText(xoff, 920, "e por aqueles que passaram incontáveis horas me ajudando a testar o jogo.");
			scDrawText(xoff, 960, "Sem vocês, isso tudo não seria possível!");
			draw_sprite_ext(spHealthIcon, 0, 1235, 965, 2, 2, 0, c_white, 1);
			break;
	}
	draw_set_color(c_white);
}
else if room == rmMission
{
	var xoff = 960;
	draw_set_font(fnGuide)
	draw_set_halign(fa_center);
	draw_set_color(c_black);
	switch (mission)
	{
		case "H1":
			switch (lang)
			{
				case "english":
					scDrawText(xoff, 340, "Orcs in the Hills");
					scDrawText(xoff, 390, "Objective: Find and destroy the Orcish Outpost.");
					scDrawText(xoff, 480, "The Empire's scouts have relayed disturbing reports of Orcish Clan sightings in the nearby mountains.");
					scDrawText(xoff, 520, "At the Emperor's request, you have been given command of a small border garrison.");
					scDrawText(xoff, 560, "Crush this Orcish menace before it becomes a real threat!");
					break;
				case "brazilian":
					scDrawText(xoff, 340, "Ogros nas Colinas");
					scDrawText(xoff, 390, "Objetivo: Encontre e destrua o Posto Avançado Ogro.");
					scDrawText(xoff, 480, "Os batedores do Império retransmitiram relatos perturbantes sobre um Clã de Ogros avistado nas montanhas próximas.");
					scDrawText(xoff, 520, "A pedido do Imperador, você foi concedido o comando de uma pequena guarnição de fronteira.");
					scDrawText(xoff, 560, "Acabe com a ameaça Ogra antes que se torne uma ameaça verdadeira!");
				break;
			}
		break;
		
		case "H2":
			switch (lang)
			{
				case "english":
					scDrawText(xoff, 340, "Taking Initiative");
					scDrawText(xoff, 390, "Objective: Find and destroy the Orcish Settlement.");
					scDrawText(xoff, 480, "Now that their outpost has been destroyed, the time to strike is nigh.");
					scDrawText(xoff, 520, "The Empire's might will not be brought into question!");
					scDrawText(xoff, 560, "Locate their nearest settlement and raze it to the ground.");
					break;
				case "brazilian":
					scDrawText(xoff, 340, "Tomando a Iniciativa");
					scDrawText(xoff, 390, "Objetivo: Encontre e destrua o Assentamento Ogro.");
					scDrawText(xoff, 480, "Agora que o posto avançado foi destruído, a hora de atacar está se aproximando.");
					scDrawText(xoff, 520, "A força do Império não será questionada!");
					scDrawText(xoff, 560, "Localize seu assentamento mais próximo e dizime-os às cinzas.");
					break;
			}
		break;
		
		case "H3":
			switch (lang)
			{
				case "english":
					scDrawText(xoff, 340, "The Heart of the Issue");
					scDrawText(xoff, 390, "Objective: Find and destroy the Orcish Capital.");
					scDrawText(xoff, 480, "Our victory in this war is now all but assured.");
					scDrawText(xoff, 520, "It's time to send the Orcish Clans a message that the Empire is not to be trifled with.");
					scDrawText(xoff, 560, "Reduce their nearby capital city to rubble and make them regret their transgression.");
					break;
				case "brazilian":
					scDrawText(xoff, 340, "A Origem do Problema");
					scDrawText(xoff, 390, "Objetivo: Encontre e destrua a Capital Ogro.");
					scDrawText(xoff, 480, "Nossa vitória nesta Guerra está mais próxima do que nunca.");
					scDrawText(xoff, 520, "É hora de enviar a mensagem para o Clã de Ogro de que não se deve brincar com o Império.");
					scDrawText(xoff, 560, "Reduza sua cidade capital nas proximidades aos destroços e faça-os se arrependerem de suas transgressões.");
					break;
			}
		break;
		
		case "H4":
			switch (lang)
			{
				case "english":
					scDrawText(xoff, 340, "Treacherous Territory");
					scDrawText(xoff, 390, "Objective: Reach the destination tile with Ryelius. Ryelius must survive.");
					scDrawText(xoff, 480, "With the Orcish threat quelled you have been called to a new assignment.");
					scDrawText(xoff, 520, "One of the Empire's settlements beyond the swamp to the South has been besieged by the Undead.");
					scDrawText(xoff, 560, "Your forces are to escort the Paladin Ryelius across the swamp and reinforce the settlement's defenses.");
					scDrawText(xoff, 600, "Ryelius' inspirational influence on the battlefield is invaluable, see to it he does not perish.");
					break;
				case "brazilian":
					scDrawText(xoff, 340, "Território Traiçoeiro");
					scDrawText(xoff, 390, "Objetivo: Chegar ao destino com Ryelius. Ryelius deve sobreviver.");
					scDrawText(xoff, 480, "Com a ameaça Ogra reprimida, você foi convocado para uma nova designação.");
					scDrawText(xoff, 520, "Um dos assentamentos do Império, além do pântano ao sul, foi sitiado pelos Mortos-Vivos.");
					scDrawText(xoff, 560, "Suas forças são necessárias para escoltar o Paladino Ryelius pelo pântano e reforçar as defesas do assentamento.");
					scDrawText(xoff, 600, "A influência inspiradora de Ryelius no campo de batalha é inestimável, garanta que ele não morra.");
					break;
			}
		break;
		
		case "H5":
			//(Brazilian Portuguese: English until it is translated)
			scDrawText(xoff, 340, "The Undying Host");
			scDrawText(xoff, 390, "Objective: Kill Voranthos. Ryelius must survive.");
			scDrawText(xoff, 480, "The settlement holds, but the Undead keep rising from the wastes.");
			scDrawText(xoff, 520, "Our scouts have found their master: the Undead lord Voranthos. His very presence inspires his undying host.");
			scDrawText(xoff, 560, "He has taken up a defensive position, slay him and his forces will be significantly crippled.");
			scDrawText(xoff, 600, "Ryelius leads the charge. See to it he does not fall.");
		break;
		
		case "H6":
			//(Brazilian Portuguese: English until it is translated)
			scDrawText(xoff, 340, "Hold the Line");
			scDrawText(xoff, 390, "Objective: Protect the town from the Undead for 30 turns.");
			scDrawText(xoff, 480, "Ryelius has ridden ahead to face the leader of the Undead army.");
			scDrawText(xoff, 520, "With Voranthos fallen, his host is weakened but still a threat.");
			scDrawText(xoff, 560, "Bolster your defenses and hold fast against the Undead.");
			scDrawText(xoff, 600, "Do not allow the town to fall.");
		break;
		
		case "H7":
			//(Brazilian Portuguese: English until it is translated. Draft text.)
			scDrawText(xoff, 340, "Elite Task Force");
			scDrawText(xoff, 390, "Objective: Kill Arcdual, leader of the Undead army. Ryelius must survive.");
			scDrawText(xoff, 480, "Your task force has caught up with Ryelius at the edge of the Undead lands.");
			scDrawText(xoff, 520, "Together you will strike at the leader of the Undead army.");
			scDrawText(xoff, 560, "There are no reinforcements out here. Every soldier counts.");
			scDrawText(xoff, 600, "Arcdual must fall. See to it Ryelius does not.");
		break;
		
		case "H8":
			//(Brazilian Portuguese: English until it is translated. Draft text.)
			scDrawText(xoff, 340, "The Scorched Front");
			scDrawText(xoff, 390, "Objective: Kill Gorg, commander of the Demon Horde. Protect your base.");
			scDrawText(xoff, 480, "With Arcdual fallen, the Undead army is broken, but a new threat burns in the east.");
			scDrawText(xoff, 520, "The Demon Horde pours out of the scorched lands, led by the demon commander Gorg.");
			scDrawText(xoff, 560, "He calls wave after wave of demons to his side. Your Commanders and upgrades are ready from the start.");
			scDrawText(xoff, 600, "Break through and bring Gorg down.");
		break;
		
		case "H9":
			//(Brazilian Portuguese: English until it is translated. Draft text.)
			scDrawText(xoff, 340, "Raze the Huts");
			scDrawText(xoff, 390, "Objective: Destroy all three demon huts. Protect your base.");
			scDrawText(xoff, 480, "Gorg is dead, but the Demon Horde still has a foothold in the scorched lands.");
			scDrawText(xoff, 520, "Three demon huts keep calling more demons through. Each one is guarded.");
			scDrawText(xoff, 560, "Every hut you burn means fewer demons in each wave.");
			scDrawText(xoff, 600, "Burn them all and drive the Horde out.");
		break;
		
		case "H10":
			//(Brazilian Portuguese: English until it is translated. Draft text.)
			scDrawText(xoff, 340, "The Demon Gate");
			scDrawText(xoff, 390, "Objective: Destroy the Demon Horde's base. Protect your base.");
			scDrawText(xoff, 480, "With the huts in ashes, the Horde has fallen back to its stronghold.");
			scDrawText(xoff, 520, "Rocks shut the northern pass, but Ifrits fly over them. Watch your back.");
			scDrawText(xoff, 560, "The whole kingdom stands behind you now: your energy is at its fullest.");
			scDrawText(xoff, 600, "Break the stronghold and end the demon threat.");
		break;
	}
	draw_set_color(c_white);
}

/* OS Font Changer
if os_type == os_windows
{
	//set text for Windows
}
else if os_type == os_android
{
	//set text for Android
}
*/

//Quit/Restart confirmation overlay
//The result banner of a decided match (under the quit/restart question)
scMatchEndDraw();

//Survival levels: the "N turns remaining" banner after you end your turn
scCampaignHoldBannerDraw();

if confirmAction != "none"
{
	var _gw = display_get_gui_width();
	var _gh = display_get_gui_height();
	draw_set_alpha(0.7);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _gw, _gh, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	var _msg, _keys;
	if lang == "brazilian"
	{
		_msg = (confirmAction == "quit") ? "Sair do jogo?" : "Voltar ao menu inicial? O progresso não salvo será perdido.";
		_keys = "S = Sim     N = Não";
	}
	else
	{
		_msg = (confirmAction == "quit") ? "Quit the game?" : "Return to the title screen? Unsaved progress will be lost.";
		_keys = "Y = Yes     N = No";
	}
	scDrawText(_gw / 2, (_gh / 2) - 30, _msg);
	scDrawText(_gw / 2, (_gh / 2) + 30, _keys);
	draw_set_valign(fa_top);
}

//Local multiplayer: hide the board between turns
scHandoffDraw();

//Match stats: "exported" message (Ctrl+Shift+S)
scStatsDraw();