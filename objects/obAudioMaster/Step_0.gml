/// @description
if room == rmGameOver { placement = "end"; }
//Campaign: nothing sets the placement on the way into a briefing or a level, so follow the room
else if room == rmMission || room == rmMissionSelect { placement = "menu"; }
else if room == rmLevelH1 || room == rmLevelH2 || room == rmLevelH3 || room == rmLevelH4 || room == rmLevelH5 || room == rmLevelH6 || room == rmLevelH7 || room == rmLevelH8 || room == rmLevelH9 || room == rmLevelH10 || room == rmLevelTemplate || scTutorialRoom() { placement = "game"; }
