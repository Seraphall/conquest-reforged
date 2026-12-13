/// @desc Online play (see scNet)
if instance_number(obNet) > 1 { instance_destroy(); exit; }
state = "off"; //off, creating, hosting, joining, waiting (guest), setup (host), match, lost, nosteam
lostWhy = "";
peer = 0; //The other player's Steam id
inbuf = buffer_create(1024, buffer_grow, 1);
snapParts = []; //Guest: pieces of the starting state
inbox = []; //The other player's commands, waiting to be applied
inboxWait = 0;
pickAsked = false; //Host: the guest has been asked to pick a faction
if steam_initialised() { steam_net_packet_set_type(steam_net_packet_type_reliable); }