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
				draw_text(room_width/2 - 121, room_height/2, "Attacker");
				draw_set_color(c_white);
				draw_text(room_width/2 + 62, room_height/2, ": Choose your Faction");
				break;
			case "brazilian":
				draw_set_color(#E86A17)
				draw_text(room_width/2 - 121, room_height/2, "Atacante");
				draw_set_color(c_white);
				draw_text(room_width/2 + 67, room_height/2, ": Escolha a sua Facção");
				break;
		}
	}
	else 
	{ 
		switch (lang)
		{
			case "english":
				draw_set_color(#1EA7E1)
				draw_text(room_width/2 - 123, room_height/2, "Defender");
				draw_set_color(c_white);
				draw_text(room_width/2 + 65, room_height/2, ": Choose your Faction");
				break;
			case "brazilian":
				draw_set_color(#1EA7E1)
				draw_text(room_width/2 - 123, room_height/2, "Defensor");
				draw_set_color(c_white);
				draw_text(room_width/2 + 67, room_height/2, ": Escolha a sua Facção");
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
			draw_text(room_width / 2, room_height/2, "Choose your Faction");
			break;
		case "brazilian":
			draw_text(room_width / 2, room_height/2, "Escolha a sua Facção");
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
			draw_text(xoff, 260, "Rules of Engagement");
			break;
		case "brazilian":
			draw_text(xoff, 260, "Regras de Combate");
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
			draw_text(xoff, 270, "Thank you for supporting Conquest Reforged!");
			draw_text(xoff, 370, "Designer/Programmer: Seraphall");
			draw_text(xoff1, 450, "Graphics:");
			draw_text(xoff1, 500, "- Aleksandr Makaro -> Faction graphics, effect icons");
			draw_text(xoff1, 540, "- Zeshio Illustrations -> Map tiles");
			draw_text(xoff1, 580, "- cooltext.com -> Title logo, victory text");
			draw_text(xoff1, 620, "- Kenney -> UI elements");
			draw_text(xoff1, 660, "- Leonardo Da Costa -> Unit name font");
			draw_text(xoff1, 700, "- kjpargeter on Freepick -> Guide/RoE background");
			draw_text(xoff2, 450, "Audio:");
			draw_text(xoff2, 500, "- Murray Atkinson -> Music");
			draw_text(xoff2, 540, "- Joel Steudler -> Music");
			draw_text(xoff2, 580, "- JDB Artist -> Music");
			draw_text(xoff2, 620, "- Krotos Sound Library -> SFX");
			draw_text(xoff2, 660, "- Gamemaster Audio -> SFX");
			draw_text(xoff2, 700, "- Kenney -> SFX");
			draw_text(xoff, 820, "Special thanks:");
			draw_text(xoff, 860, "To my family and friends for their support,");
			draw_text(xoff, 900, "and those who spent countless hours helping me test the game.");
			draw_text(xoff, 940, "Without you this wouldn't have been possible!");
			draw_sprite_ext(spHealthIcon, 0, 1280, 945, 2, 2, 0, c_white, 1);
			break;
		case "brazilian":
			draw_text(xoff, 270, "Agradeço por apoiar Conquest Reforged!");
			draw_text(xoff, 370, "Designer/Programador: Seraphall");
			draw_text(xoff1, 450, "Gráficos:");
			draw_text(xoff1, 500, "- Aleksandr Makaro -> Gráficos das facções e efeitos dos ícones");
			draw_text(xoff1, 540, "- Zeshio Illustrations -> Pisos do mapa");
			draw_text(xoff1, 580, "- cooltext.com -> Logo do título e texto da vitória");
			draw_text(xoff1, 620, "- Kenney -> Elementos da I.U.");
			draw_text(xoff1, 660, "- kjpargeter on Freepick -> Fundo do Guia/RdC");
			draw_text(xoff2, 450, "Áudio:");
			draw_text(xoff2, 500, "- Murray Atkinson -> Música");
			draw_text(xoff2, 540, "- Joel Steudler -> Música");
			draw_text(xoff2, 580, "- JDB Artist -> Música");
			draw_text(xoff2, 620, "- Krotos Sound Library -> Efeitos Sonoros");
			draw_text(xoff2, 660, "- Gamemaster Audio -> Efeitos Sonoros");
			draw_text(xoff2, 700, "- Kenney -> Efeitos Sonoros");
			draw_text(xoff, 770, "Tradução -> Thiago Mania");
			draw_text(xoff, 840, "Agradecimentos especiais:");
			draw_text(xoff, 880, "Para a minha família e para os amigos por todo o apoio dado,");
			draw_text(xoff, 920, "e por aqueles que passaram incontáveis horas me ajudando a testar o jogo.");
			draw_text(xoff, 960, "Sem vocês, isso tudo não seria possível!");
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
					draw_text(xoff, 340, "Orcs in the Hills");
					draw_text(xoff, 390, "Objective: Find and destroy the Orcish Outpost.");
					draw_text(xoff, 480, "The Empire's scouts have relayed disturbing reports of Orcish Clan sightings in the nearby mountains.");
					draw_text(xoff, 520, "At the Emperor's request, you have been given command of a small border garrison.");
					draw_text(xoff, 560, "Crush this Orcish menace before it becomes a real threat!");
					break;
				case "brazilian":
					draw_text(xoff, 340, "Ogros nas Colinas");
					draw_text(xoff, 390, "Objetivo: Encontre e destrua o Posto Avançado Ogro.");
					draw_text(xoff, 480, "Os batedores do Império retransmitiram relatos perturbantes sobre um Clã de Ogros avistado nas montanhas próximas.");
					draw_text(xoff, 520, "A pedido do Imperador, você foi concedido o comando de uma pequena guarnição de fronteira.");
					draw_text(xoff, 560, "Acabe com a ameaça Ogra antes que se torne uma ameaça verdadeira!");
				break;
			}
		break;
		
		case "H2":
			switch (lang)
			{
				case "english":
					draw_text(xoff, 340, "Taking Initiative");
					draw_text(xoff, 390, "Objective: Find and destroy the Orcish Settlement.");
					draw_text(xoff, 480, "Now that their outpost has been destroyed, the time to strike is nigh.");
					draw_text(xoff, 520, "The Empire's might will not be brought into question!");
					draw_text(xoff, 560, "Locate their nearest settlement and raze it to the ground.");
					break;
				case "brazilian":
					draw_text(xoff, 340, "Tomando a Iniciativa");
					draw_text(xoff, 390, "Objetivo: Encontre e destrua o Assentamento Ogro.");
					draw_text(xoff, 480, "Agora que o posto avançado foi destruído, a hora de atacar está se aproximando.");
					draw_text(xoff, 520, "A força do Império não será questionada!");
					draw_text(xoff, 560, "Localize seu assentamento mais próximo e dizime-os às cinzas.");
					break;
			}
		break;
		
		case "H3":
			switch (lang)
			{
				case "english":
					draw_text(xoff, 340, "The Heart of the Issue");
					draw_text(xoff, 390, "Objective: Find and destroy the Orcish Capital.");
					draw_text(xoff, 480, "Our victory in this war is now all but assured.");
					draw_text(xoff, 520, "It's time to send the Orcish Clans a message that the Empire is not to be trifled with.");
					draw_text(xoff, 560, "Reduce their nearby capital city to rubble and make them regret their transgression.");
					break;
				case "brazilian":
					draw_text(xoff, 340, "A Origem do Problema");
					draw_text(xoff, 390, "Objetivo: Encontre e destrua a Capital Ogro.");
					draw_text(xoff, 480, "Nossa vitória nesta Guerra está mais próxima do que nunca.");
					draw_text(xoff, 520, "É hora de enviar a mensagem para o Clã de Ogro de que não se deve brincar com o Império.");
					draw_text(xoff, 560, "Reduza sua cidade capital nas proximidades aos destroços e faça-os se arrependerem de suas transgressões.");
					break;
			}
		break;
		
		case "H4":
			switch (lang)
			{
				case "english":
					draw_text(xoff, 340, "Treacherous Territory");
					draw_text(xoff, 390, "Objective: Reach the destination tile with Ryelius. Ryelius must survive.");
					draw_text(xoff, 480, "With the Orcish threat quelled you have been called to a new assignment.");
					draw_text(xoff, 520, "One of the Empire's settlements beyond the swamp to the South has been besieged by the Undead.");
					draw_text(xoff, 560, "Your forces are to escort the Paladin Ryelius across the swamp and reinforce the settlement's defenses.");
					draw_text(xoff, 600, "Ryelius' inspirational influence on the battlefield is invaluable, see to it he does not perish.");
					break;
				case "brazilian":
					draw_text(xoff, 340, "Território Traiçoeiro");
					draw_text(xoff, 390, "Objetivo: Chegar ao destino com Ryelius. Ryelius deve sobreviver.");
					draw_text(xoff, 480, "Com a ameaça Ogra reprimida, você foi convocado para uma nova designação.");
					draw_text(xoff, 520, "Um dos assentamentos do Império, além do pântano ao sul, foi sitiado pelos Mortos-Vivos.");
					draw_text(xoff, 560, "Suas forças são necessárias para escoltar o Paladino Ryelius pelo pântano e reforçar as defesas do assentamento.");
					draw_text(xoff, 600, "A influência inspiradora de Ryelius no campo de batalha é inestimável, garanta que ele não morra.");
					break;
			}
		break;
		
		case "H5":
			//(Brazilian Portuguese: English until it is translated)
			draw_text(xoff, 340, "The Undying Host");
			draw_text(xoff, 390, "Objective: Kill Voranthos. Ryelius must survive.");
			draw_text(xoff, 480, "The settlement holds, but the Undead keep rising from the wastes.");
			draw_text(xoff, 520, "Our scouts have found their master: the Undead lord Voranthos, who lends his host the will to rise again.");
			draw_text(xoff, 560, "Strike him down where he stands and his army will crumble.");
			draw_text(xoff, 600, "Ryelius leads the charge. See to it he does not fall.");
		break;
		
		case "H6":
			//(Brazilian Portuguese: English until it is translated)
			draw_text(xoff, 340, "Hold the Line");
			draw_text(xoff, 390, "Objective: Hold out until turn 30. The town and your base share one health pool.");
			draw_text(xoff, 480, "Ryelius has ridden ahead to face the leader of the Undead, leaving the town in your hands.");
			draw_text(xoff, 520, "With Voranthos fallen his host has no master, and it throws everything it has left at the town.");
			draw_text(xoff, 560, "Every blow against the town weakens your keep. Watch the flanks: some will slip around to it.");
			draw_text(xoff, 600, "Hold until the Emperor's relief column arrives. Beware: rocks will not stop the Ghosts.");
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
	draw_text(_gw / 2, (_gh / 2) - 30, _msg);
	draw_text(_gw / 2, (_gh / 2) + 30, _keys);
	draw_set_valign(fa_top);
}

//Local multiplayer: hide the board between turns
scHandoffDraw();
scAiDraw();

//Match stats: "exported" message (Ctrl+Shift+S)
scStatsDraw();