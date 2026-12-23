///@desc Turn Count ++

scSetCursor(activePlayer.faction);
turnNumber++;
activePlayer.turnCount++;
scCampaignReinforce(); //H6: help arriving at the start of your turn
//Second-player compensation (not in the campaign): Player 2's energy cap starts at 2 on their
//first turn and stays at 2 on their second, then grows normally (2, 2, 3, 4 ... 10).
var _p2Bonus = (gameType != "SP" && activePlayer == obPlayer2);
if _p2Bonus && activePlayer.turnCount == 2 { } //already at 2 from the first-turn bonus
else if activePlayer.enTo < activePlayer.enMa { activePlayer.enTo++; }
if _p2Bonus && activePlayer.turnCount == 1 { activePlayer.enTo++; }
activePlayer.enAv += pCharge;

//Match stats: the match starts with the first turn (see scStats)
if turnNumber == 1 { scStatsBegin(); }