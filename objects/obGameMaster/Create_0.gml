//If there's more than one of me, destroy myself
if instance_number(obGameMaster) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create

//Randomize the seed
randomize();

/*Seed the gameplay random generator (see scGameRandom). Online play will
replace this with a seed both players share.*/
scRandomSeed(irandom(2147483646) + 1);

//Set the cursor
window_set_cursor(cr_none);
cursor_sprite = spDefaultCursor;
cursorSprite = spDefaultCursor; //the cursor to show while the window has focus (scSetCursor)

//Register current room
gmRoom = room;
mission = "none";

//Set Player 1 as the active player
activePlayer = obPlayer1;

//Set the turn number to 0
turnNumber = 0;

//Set Game Type
gameType = "none";

//Fog of war (see scFog)
localPlayer = noone; //Online / vs AI: this machine's seat. noone = Local hot-seat
handoffOn = true; //Local: show "pass the controls" between turns
handoff = false; //true while that screen is up
handoffReady = false; //the click that ended the turn has been let go

//vs AI (see scAI)
aiPlayer = noone; //the seat the bot plays, noone = no bot
aiTurn = -1; //the turn the bot last started
aiTried = {}; //commands it tried this turn
aiWait = 0; //steps to wait before its next action
aiBusy = 0; //steps spent waiting for animations
aiFresh = false; //a new bot turn has just begun (see scAiReady)
resultDefender = false; //the last result was a survival level held (scMatchEnd: Defender banner)
campTurn = 0;
fogOff = false; //a tutorial lesson shows the whole board (scTutorialRoomStart, scFogUpdate)
tutorialLesson = 0; //the tutorial lesson being played (see scTutorial)
guideSounds = []; //the Guide page's play buttons: [x, y, sound] (scGuideDraw / scGuideStep)
tutorialMatch = false; //lesson 9 is starting: its vs AI match begins at Room Start (scTutorialRoomStart)
tutorialDone = undefined; //finished lessons, read from tutorial.json when first needed (scTutorialProgress)
campaignReached = undefined; //campaign missions reached per faction, read from campaign_progress.json when first needed (scCampaignReached)
campLevel = 2; //campaign difficulty: 1 Easy, 2 Normal, 3 Hard (mission select, scCampaignDifficultyClick; kept in campaign_progress.json)
holdBanner = 0; //survival levels: frames left of the "N turns remaining" banner (scCampaignHoldBanner)
holdBannerTurns = 0;
campBacklog = []; //campaign "backlog" levels: spawns still waiting for room (scCampaignSpawn) //campaign: enemy turns played this level (spawn cycle, see scCampaign)
aiLevel = 2; //difficulty: 1 Easy, 2 Normal, 3 Hard (vs AI faction select, scAiLevelClick)
aiCautionNow = -1; //bot caution while it scores moves (scAiBestMove); -1 = its level's usual
aiIdle = {}; //Easy bot: units it forgets about this turn (scAiContext)
aiIdleTurn = -1;
aiComTurn = -1; //vs AI: the turn Normal last rolled to forget naming its Commander early (scAiCommanderEarly)
aiComForget = false;
aiSettle = 0; //steps the board has been still while the bot waits to end its turn (scAiBoardSettled)
aiSettleBusy = 0; //steps it has waited on something still busy
aiGap = 0; //steps the board has been still since the bot's last action finished (scAiReady)

//Set default game parameters
pHealth = 10;
pEnergy = 10;
pCharge = 5;
limitTurns = false;
turnLimit = 50;
limitTrig = false;
suddenDeath = false;
suddenTurn = 25;
suddenTrig = false;
commanderOn = true;
upgradesOn = true;
t1Limit = 9;
t2Limit = 5;
t3Limit = 3;

//Set deployment variables to default
deployment = false;
deployTier = 0;

//Prime tier upgrade triggers
t1Up = false;
t2Up = false;
t3Up = false;

//Set tile theme to default
tileTheme = "grasslands";

info = 0;

//Set Volume
sfxVol = 0.5;
bgmVol = 0.5;

//Get Game Language
lang = steam_current_game_language();
//Only English and Brazilian Portuguese are translated: fall back to English for every other language
if lang != "brazilian" { lang = "english"; }

//Match stats export message (see scStats)
statsToast = "";
statsToastTime = 0;

//Quit/Restart confirmation ("none", "quit" or "restart")
confirmAction = "none";
matchEnd = undefined; //set while a decided match plays out its ending (see scMatchEnd)

//Save/Load: a loaded save waiting for its room to start
global.pendingLoad = undefined;

//Set NPC turn time
global.turnTime = 300;

//Online play (see scNet)
if !instance_exists(obNet) { instance_create_depth(0, 0, -10000, obNet); }