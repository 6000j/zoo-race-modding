//****************************************************//
//****************************************************//
//**********   THIS IS FOR THE GAME MENU *************//
//****************************************************//
//****************************************************//

//*** FULL GAME VERSION! ***//

//entity te{type = <hannah.mdl>;layer=2;x = 200;y = 0; z = 0;pan= 180;}




var multiplay; // NEW to keep track of multiplayer game!

var_nsave party_level; // to see if ESC was hit or not

string wait_string = "Level Loading\nPlease wait...";
TEXT level_text{layer=7;pos_x=512;pos_y=50;font=bluefont;string=wait_string;flags=center_x;}

var user_snd_vol; // Global variable for sound volume
var user_mus_vol; // Global variable for music volume

// if the escape key is hit
bmap textbox,<textbox.pcx>;   // textbox bitmap
PANEL esc_bitmap{bmap=textbox;flags=refresh,d3d;pos_x=270;pos_y=300;layer=76;}

string escape_string = "Do you want to exit to the main menu?  Y/N";
TEXT esc_text{layer=77;pos_x=512;pos_y=350;font=redfont;string=escape_string;flags=center_x;}

string pressstring = "Press CTRL or MOUSE BUTTON to jump";
TEXT presstext{font = standard_font;layer = 8;pos_X = 512; pos_y = 700;string = pressstring;flags=center_x;}

string foodstring = "FIND FOOD FOR ENERGY\nTO WIN THE RACE";
string obsstring = "AVOID THE OBSTACLES";
TEXT obstext{font = greenfont;layer = 8;pos_X = 750; pos_y = 450;string = foodstring;flags=center_x;}
TEXT foodtext{font = redfont;layer = 8;pos_X = 310; pos_y = 450;string = obsstring;flags=center_x;}

bmap blackback=<menublack.pcx>; // all black background that can fade
panel black {layer=6;pos_x=0;pos_y=0;bmap=blackback;flags=transparent,refresh,d3d;}

bmap foods0 = <food0.pcx>;
bmap foods1 = <food1.pcx>;
bmap foods2 = <food2.pcx>;
bmap foods3 = <food3.pcx>;
bmap obstacles0=<obstacles0.pcx>;
bmap obstacles2=<obstacles2.pcx>;
bmap obstacles3=<obstacles3.pcx>;
bmap obstacles4=<obstacles4.pcx>;
bmap obstacles5=<obstacles5.pcx>;
bmap obstacles6=<obstacles6.pcx>;
bmap obstacles7=<obstacles7.pcx>;
bmap obstacles8=<obstacles8.pcx>;


panel food0 {layer=7;pos_x=650;pos_y= 250;bmap = foods0;flags = overlay,refresh,d3d;}

panel obs0 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles0;flags = overlay,refresh,d3d;}
panel obs2 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles2;flags = overlay,refresh,d3d;}
panel obs3 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles3;flags = overlay,refresh,d3d;}
panel obs4 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles4;flags = overlay,refresh,d3d;}
panel obs5 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles5;flags = overlay,refresh,d3d;}
panel obs6 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles6;flags = overlay,refresh,d3d;}
panel obs7 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles7;flags = overlay,refresh,d3d;}
panel obs8 {layer=7;pos_x=200;pos_y= 150;bmap = obstacles8;flags = overlay,refresh,d3d;}

// below text is for noah end sequence.
TEXT scripture{font = standard_font;layer = 3;pos_X = 10; pos_y = 10;string = biblestring;}

string winner_now[27];
TEXT winner_text{font = redfont;layer = 3;string = winner_now;}


var winner_pos[3] = -9500,-2800,400; // center of podium location
var loser_pos1[3] = -9000,-3150,700; // side of podium
var loser_pos2[3] = -9000,-2850,700; // side of podium
var loser_pos3[3] = -9000,-2550,700; // side of podium
var songplace; // to find out where song is...
var songtype;// what song is it?

var s_diff; // select difficulty variable
//var track;  // to select track level to load
sound selcreature = <selcreature3.wav>;

// place 700 quants ahead of the view - // -430 to the right // and top of screen
entity noah_logo{type=<noah.mdl>;x=700;y = -430;z=100;}

// stuff for shareware version below *****
//bmap notshare = <notshare3.pcx>;
//panel notsharepic {layer=1;pos_x=55;pos_y= 540;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic2 {layer=1;pos_x=550;pos_y= 295;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic3 {layer=1;pos_x=795;pos_y= 295;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic4 {layer=1;pos_x=55;pos_y= 540;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic5 {layer=1;pos_x=315;pos_y= 540;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic6 {layer=1;pos_x=550;pos_y= 540;bmap = notshare;flags = overlay,refresh,d3d;}
//panel notsharepic7 {layer=1;pos_x=795;pos_y= 540;bmap = notshare;flags = overlay,refresh,d3d;}
//****************************************


//bmap sethcolor = <sethcolor3.pcx>; // the default logo in templates
//bmap bethcolor = <bethany.pcx>;
//bmap elicolor = <eli.pcx>;


bmap caverns = <caverns.pcx>;
bmap roads = <rueben.pcx>;
bmap lawns = <lawns.pcx>;
bmap place = <place3.pcx>;
bmap safari = <safari.pcx>;
bmap galaxy = <galaxy.pcx>;
bmap blast = <blaster.pcx>;
bmap turf3 = <turf3.pcx>;

panel showhabitat {pos_x=73;pos_y=310;bmap=lawns;flags=refresh,d3d;}
panel showcavern{bmap=caverns;flags=refresh,d3d;} // shareware's only level

panel showresort {pos_x=570;pos_y=310;bmap=roads;flags=refresh,d3d;}
panel showpathways {pos_x=815;pos_y=310;bmap=place;flags=refresh,d3d;}
panel showstreams {pos_x=73;pos_y=555;bmap=safari;flags=refresh,d3d;}
panel showbushes {pos_x=333;pos_y=555;bmap=galaxy;flags=refresh,d3d;} // changed to Gads Galaxy
panel showexpanse{pos_x=570;pos_y=555;bmap=blast;flags=refresh,d3d;}
panel showlawns {pos_x=815;pos_y=555;bmap=turf3;flags=refresh,d3d;}




//panel sethpic {pos_x=100;pos_y= 570;bmap = sethcolor;flags = overlay,refresh,d3d;}
//panel bethpic {pos_x=360;pos_y= 550;bmap = bethcolor;flags = overlay,refresh,d3d;}// change later!
//panel elipic {pos_x=585;pos_y= 550;bmap = elicolor;flags = overlay,refresh,d3d;}// change later!

//panel leahpic {pos_x=840;pos_y= 570;bmap = sethcolor;flags = overlay,refresh,d3d;}// change later!

entity shem_logo{type = <shem.mdl>;layer=2;x = 700;y = -500; z = 95;}
entity ham_logo{type = <ham.mdl>;layer=4;x = 700;y = -540;z = 95;}
entity japeth_logo{type = <japeth.mdl>;layer=1;x = 700;y = -580;z = 95;}
entity hannah_logo{type = <hannah.mdl>;}
entity cain_logo{type = <cain.mdl>;}
entity pontious_logo{type = <pontious.mdl>;}
entity rahab_logo{type = <rahab.mdl>;}
entity seth_logo{type = <seth.mdl>;}
entity beth_logo{type = <bethany.mdl>;}
entity gad_logo{type = <gad.mdl>;}
entity tamar_logo{type = <tamar.mdl>;}


function start_level();   // starts up all the race levels!
function move_mousy();    // moves mouse on screen
function move_keyboard(); // keeps track of keyboard hits
function move_keyboard2(); // keeps track of keyboard hits

function menu_creatures();// animates creatures on main menu
function menu_creatures2();// animates creatures on SELECT CREATURE menu
function menu_creatures4();// animates creatures on SELECT PARTY menu
function select_track();   // page to select track type
function select_difficulty();// page to select difficulty level
function move_winner(); // move the winner along the path
function loser_stand2();function loser_stand3();function loser_stand4();
var fire_time; // Needed to blast fireworks automatically
function show_bible(); // this is for the end fireworks scene


var menupage; // what page is the menu on?  Zero is the MAIN MENU page
var_nsave s_race=1; // Variables to show blinking box around menu text
var_nsave s_dance=0;
var_nsave s_credits=0;
var_nsave s_story=0;var_nsave s_option=0;var_nsave s_exit=0;
var_nsave s_hannah;var_nsave s_cain;var_nsave s_rahab;
var_nsave s_pontious;var_nsave s_seth;var_nsave s_beth;
var_nsave s_eli;var_nsave s_leah;var_nsave s_back;

var_nsave s_caverns; // - FOR SELECT TRACK PAGE
var_nsave s_habitat;
var_nsave s_roads;
var_nsave s_place;
var_nsave s_safari;
var_nsave s_galaxy;
var_nsave s_blaster;
var_nsave s_turf;

var_nsave s_easy; // for DIFFICULTY MENU PAGE
var_nsave s_medium;
var_nsave s_hard;

var_nsave s_inside;// select which songs - for SONGS MENU PAGE
var_nsave s_love;
var_nsave s_noah;
var_nsave s_lets;
var_nsave s_name;
var_nsave s_thanks;
var_nsave s_him;
var_nsave s_life;
var_nsave s_come;
var_nsave s_create;
var_nsave s_work;
var_nsave s_playall;

var_nsave s_npage; // select next page if applicable

var_nsave s_mvolume;
var_nsave s_svolume;
var_nsave s_test;

string selecttrack = "Select Race Track";
string selectcreature = "Select Creature";
string selectsong = "Select a Song";
string selectdiff = "Select Difficulty";
string selectcontrols = "Controls";
string selectcredits = "Credits";

// Strings for Character Descriptions
string selectteacher = "TEACHER";
string selectadventurer = "ADVENTURER";
string selectviking = "VIKING";
string selectentertainer = "ENTERTAINER";
string selectswimchamp = "SWIM CHAMPION";
string selectcourageous = "COURAGEOUS";
string selectwarrior = "WARRIOR";
string selectlovely = "LOVELY";

// Strings for Creature Names
string selecthannah = "Hannah the Horse";
string selectcain = "Cain the Cougar";
string selectrahab= "Reuben the Rhino";
string selectpontious="Priscilla the Pig";
string selectseth="Seth the Sheep";
string selectbethany="Bethany the Bear";
string selecteli="Gad the Goat";
string selectleah="Tamar the Tiger";

// Strings for Level Names
string selectcavern="Cain's Caverns";
string selectlawns ="Tamar's Turf";
string selectstreams="Seth's Safari";
string selectresort = "Reuben's Roads";
string selectexpressway="Bethany's Blaster"; // switch Gad and Bethany here
string selectbushes = "Gad's Galaxy";
string selecthabitat = "Hannah's Heights";
string selectpathways= "Priscilla's Place";

// Strings for creature description
string hannahdesc = "Running Speed = Good\nSwimming Speed = Poor\nJump Speed = Excellent\nStrength = Average";
text hannahtext{pos_x=70;pos_y=425;font=standard_font;string=hannahdesc;}

string caindesc = "Running Speed = Excellent\nSwimming Speed = Average\nJump Speed = Average\nStrength = Average";
text caintext{pos_x=315;pos_y=425;font=standard_font;string=caindesc;}

string rahabdesc = "Running Speed = Poor\nSwimming Speed = Good\nJump Speed = Poor\nStrength = Knocks down obstacles\n           No speed penalty";
text rahabtext{pos_x=560;pos_y=425;font=standard_font;string=rahabdesc;}

string pontiousdesc = "Running Speed = Average\nSwimming Speed = Excellent\nJump Speed = Poor\nStrength = Average";
text pontioustext{pos_x=800;pos_y=425;font=standard_font;string=pontiousdesc;}

// pos_y=665 later on...
string sethdesc = "Running Speed = Average\nSwimming Speed = Excellent\nJump Speed = Poor\nStrength = Average";
text sethtext{pos_x=70;pos_y=700;font=standard_font;string=sethdesc;}

string bethanydesc = "Running Speed = Average\nSwimming Speed = Average\nJump Speed = Poor\nStrength = Knocks down obstacles\n           No speed penalty";
text bethanytext{pos_x=315;pos_y=700;font=standard_font;string=bethanydesc;}

string elidesc = "Running Speed = Good\nSwimming Speed = Good\nJump Speed = Poor\nStrength = Average";
text elitext{pos_x=560;pos_y=700;font=standard_font;string=elidesc;}

string leahdesc = "Running Speed = Excellent\nSwimming Speed = Average\nJump Speed = Good\nStrength = Average";
text leahtext{pos_x=800;pos_y=700;font=standard_font;string=leahdesc;}


text creaturetext{layer = 1;pos_x = 512;pos_y = 120;font = Garamond_36;string = selectcreature;flags = center_x;} 

text sel_hannah{layer = 1;pos_x = 130;pos_y = 270;font = redfont;string = selecthannah;flags = center_x;}
text sel_teacher{layer = 1;pos_x = 130;pos_y = 270;font = goldfont;string = selectteacher;flags = center_x;}

text sel_cain{layer = 1;pos_x = 380;pos_y = 270;font = redfont;string = selectcain;flags = center_x;}
text sel_adventurer{layer = 1;pos_x = 380;pos_y = 270;font = goldfont;string = selectadventurer;flags = center_x;}

text sel_rahab{layer = 1;pos_x = 620;pos_y = 270;font = redfont;string = selectrahab;flags = center_x;}
text sel_viking{layer = 1;pos_x = 620;pos_y = 270;font = goldfont;string = selectviking;flags = center_x;}

text sel_pontious{layer = 1;pos_x = 870;pos_y = 270;font = redfont;string = selectpontious;flags = center_x;}
text sel_entertainer{layer = 1;pos_x = 870;pos_y = 270;font = goldfont;string = selectentertainer;flags = center_x;}

text sel_seth{layer = 1;pos_x = 130;pos_y = 510;font = redfont;string = selectseth;flags = center_x;}
text sel_swimchamp{layer = 1;pos_x = 130;pos_y = 540;font = goldfont;string = selectswimchamp;flags = center_x;}

text sel_bethany{layer = 1;pos_x = 380;pos_y = 510;font = redfont;string = selectbethany;flags = center_x;}
text sel_courageous{layer = 1;pos_x = 380;pos_y = 540;font = goldfont;string = selectcourageous;flags = center_x;}

text sel_eli{layer = 1;pos_x = 620;pos_y = 510;font = redfont;string = selecteli;flags = center_x;}
text sel_warrior{layer = 1;pos_x = 620;pos_y = 540;font = goldfont;string = selectwarrior;flags = center_x;}

text sel_leah{layer = 1;pos_x = 870;pos_y = 510;font = redfont;string = selectleah;flags = center_x;}
text sel_lovely{layer = 1;pos_x = 870;pos_y = 540;font = goldfont;string = selectlovely;flags = center_x;}


bmap finishblack = <finishblack.pcx>; // the default logo in templates
panel finishpic {
	pos_X = 0; pos_y = 0;
	alpha=77;
	bmap = finishblack;
	layer=0;
	flags = refresh,d3d,transparent;//,visible;
}
string menu1 ="THE ZOO RACE";
string menu2 ="Noah's Adventures 2";

string start_r_text = "Start Race";
string creaturedance = "Creature Party";
string arkstory = "The Story";
string options = "Controls";
string versionnum = "Modded 0.1 Version 1.7";
// string versionnum = "Complete Version 1.7";
string credits = "Credits";
string exitme = "Exit";
string menuback="Back";

string easy = "Easy";string medium = "Medium";string hard = "Hard";

string thestory= "The Story";
text menutext1
	{
	layer = 1;pos_x = 512;pos_y = 77;font = GENUINE_48;
	alpha=100;string = menu1;flags = center_x;
	} 
text menutext2
	{
	layer = 1;pos_x = 633;pos_y = 150;font = redfont;
	alpha=100;string = menu2;flags = center_x;
	} 

text startracetext
	{
	layer = 1;pos_x = 512;pos_y = 330;
	alpha=100;string = start_r_text;
	font = greenfont;flags = center_x;
	} 

text startdance
	{
	layer = 1;pos_x = 512;pos_y = 400;
	alpha=100;string = creaturedance;
	font = greenfont;flags = center_x;
	} 

text startstory
	{
	layer = 1;pos_x = 512;pos_y = 470;
	alpha=100;string = arkstory;
	font = greenfont;flags = center_x;
	} 

text startoptions
	{
	layer = 1;pos_x = 512;pos_y = 540;
	alpha=100;string = options;
	font = greenfont;flags = center_x;
	} 

text startcredits
	{
	layer=1;pos_x=512;pos_y=610;string=credits;font=greenfont;flags=center_x;
	}

text startexit
	{
	layer = 1;pos_x = 512;pos_y = 680;
	alpha=100;string = exitme;
	font = greenfont;flags = center_x;
	} 

text startversion
	{
	layer = 1;pos_x = 5;pos_y = 750;
	alpha=100;string = versionnum;
	font = standard_font;
	} 
string inside = "The Inside";string n_story = "Noahs Story";
string come = "Come and praise the Lord";string thank = "Thank You Lord";
string ballad = "Let's work till the end";
string name = "The Name of the Lord is to be praised";

string love = "Love the Lord your God";string lets_p = "Lets praise His Name";
string t_race = "The race of life";string create = "Create a clean heart";
string him = "Praise Him";string all = " Play all songs";

text insidetext{pos_x =256;pos_y =260;string=inside;font=greenfont;flags=center_x;}  
text n_storytext{pos_x=256;pos_y =330;string=n_story;font=greenfont;flags=center_x;} 
text cometext {pos_x = 256;pos_y =400;string=come;font = greenfont;flags = center_x;} 
text thanktext {pos_x=256;pos_y=470;string=thank;font=greenfont;flags=center_x;}
text balladtext{pos_x=256;pos_y=540;string=ballad;font = greenfont;flags = center_x;} 
text nametext {pos_x = 512;pos_y =610;string=name;font=greenfont;flags =center_x;}

text lovetext{pos_x =768;pos_y =260;string=love;font=greenfont;flags=center_x;}  
text letstext{pos_x=768;pos_y =330;string=lets_p;font=greenfont;flags=center_x;} 
text theracetext {pos_x = 768;pos_y =400;string=t_race;font = greenfont;flags = center_x;} 
text createtext {pos_x=768;pos_y=470;string=create;font=greenfont;flags=center_x;}
text himtext{pos_x=768;pos_y=540;string=him;font = greenfont;flags = center_x;} 

text alltext{pos_x=512;pos_y=680;string=all;font = greenfont;flags = center_x;}

function keysound
{
if (playertype==0){snd_play(horse,77,0);}
if (playertype==1){snd_play(rhinofall,77,0);}
if (playertype==2){snd_play(pig,77,0);}
if (playertype==3){snd_play(cougar,77,0);}
if (playertype==4){snd_play(sheep,77,0);}
if (playertype==5){snd_play(bear,77,0);}
}

text startback{pos_x=13;pos_y=740;string = menuback;font = greenfont;} // Menu BACK text

// BLUE LINE BITMAP SQUARES BELOW!
bmap button1 = <button.pcx>;  // CREATURE PARTY
bmap button2 = <button2.pcx>; // START RACE
bmap button3 = <button3.pcx>; // NOAHS STORY
bmap button4 = <button4.pcx>; // EXIT

bmap button7 = <button7.pcx>; // CREATURE BLINKING BLUE BOX

bmap button8 = <button8.pcx>; // PLAY ALL SONGS
bmap button9 = <button9.pcx>; // LOVE THE LORD YOUR GOD
bmap button10= <button10.pcx>;// MUSIC SLIDER
bmap button11= <button11.pcx>;// THE NAME OF THE LORD

//*** Now the bitmaps and text for the CONTROLS PAGE below
//*** CONTROL MENU STUFF BELOW!
string race_c ="RACE CONTROLS";
text race_ctrls{layer=3;pos_x=645;pos_y=280;font=greenfont;string = race_c;}

//*** This requires 2 panels one for mouse and one for keyboard
string key_ctrl ="   JUMP = CTRL Key\nor right mouse button";
text ctrl{flags=transparent;alpha=70;layer=3;pos_x=588;pos_y=458;font=standard_font;string = key_ctrl;} 
string key_pg ="LOOK UP or DOWN = PAGE UP / PAGE DOWN Keys\n                 or mouse movement";
text pg{flags=transparent;alpha=70;layer=3;pos_x=760;pos_y=360;font=standard_font;string = key_pg;} 
string key_spce ="HONK = SPACE BAR";
text spce{flags=transparent;alpha=70;layer=3;pos_x=790;pos_y=425;font=standard_font;string=key_spce;} 
string key_esc2 ="EXIT = ESC Key";
text escapes{flags=transparent;alpha=70;layer=3;pos_x=565;pos_y=328;font=standard_font;string=key_esc2;} 
string key_arrows ="MOVEMENT KEYS:\nFORWARD = UP ARROW or LEFT MOUSE BUTTON\nSTOP = DOWN ARROW or NO MOUSE BUTTON\nRIGHT = RIGHT ARROW\nLEFT = LEFT ARROW";
text arrows{flags=transparent;alpha=70;layer=3;pos_x=730;pos_y=520;font=standard_font;string=key_arrows;} 
string key_ff1 ="1st Person View = F1\n3rd Person View = F1";
text f1_text{flags=transparent;alpha=70;layer=3;pos_x=680;pos_y=320;font=standard_font;string=key_ff1;} 


bmap k_board = <keyboard.pcx>;
panel keyboard{bmap=k_board;flags=refresh,d3d,transparent;alpha=77;layer=3;pos_x=650;pos_y=370;}

bmap k_pg = <keyarrowup.pcx>;
bmap k_f1 = <keyf1.pcx>;
panel keypg{bmap=k_pg;flags=overlay,refresh,d3d,transparent;alpha=60;layer=4;pos_x=773;pos_y=380;}
panel keyf1{bmap=k_f1;flags=overlay,refresh,d3d,transparent;alpha=60;layer=4;pos_x=668;pos_y=337;}

bmap k_ctrl = <keyshift.pcx>;
panel keyboard2{bmap=k_ctrl;flags=overlay,refresh,d3d,transparent;alpha=60;layer=4;pos_x=648;pos_y=421;}

bmap k_space = <keyarrowdown.pcx>;
panel keyboard3{bmap=k_space;flags=refresh,d3d,transparent;layer=3;alpha=60;pos_x=700;pos_y=425;}

bmap k_esc = <keyr.pcx>;
panel keyboard4{bmap=k_esc;flags=overlay,refresh,d3d,transparent;layer=4;alpha=60;pos_x=612;pos_y=338;}

bmap k_arrows = <arrowkeys.pcx>;
panel keyboard5{bmap=k_arrows;flags=overlay,refresh,d3d,transparent;layer=4;alpha=60;pos_x=755;pos_y=415;}
//*** end of bitmaps for the CONTROL PAGE

// MODDED BELOW
string key_debug ="F10 = TOGGLE POSITION DATA\nF11 = TOGGLE ENGINE DATA";
text text_debug{flags=transparent;alpha=70;layer=3;pos_x=588;pos_y=260;font=standard_font;string = key_debug;} 

string moveModeName = "hihihihihi";
panel debug_panel_data {
	layer=7;
	pos_x=0;
	pos_y= 0;
	digits = 10, 10, "X: %.3f", standard_font, 1,player.x;
	digits = 10, 30, "Y: %.3f", standard_font, 1,player.y;
	digits = 10, 50, "Z: %.3f", standard_font, 1,player.z;

	// FROM movement.wdl
	// DEFINE _FORCE_X,SKILL17;
	// DEFINE _FORCE_Y,SKILL18;
	// DEFINE _FORCE_Z,SKILL19;

	digits = 10, 100, "Forwards Speed: %.3f", standard_font, 1,player.skill11;
	// digits = 10, 120, "Y Velocity: %.3f", standard_font, 1,player.skill12;
	digits = 10, 120, "Z Speed: %.3f", standard_font, 1,player.skill13;
	digits = 10, 140, "entforce: %.3f", standard_font, 1,player._entforce;

	// MOVEMODE Info
	digits = 10, 170, "Movemode: %.0f", standard_font, 1, player._MOVEMODE;

	flags = overlay,refresh,d3d;
}


// var engine_info_x_loc = screen_size.x - 300;


// END OF MODDED


 // play creature sound from mouse!
function play_csound{snd_play(cougar,77,0);}
function play_csound2{snd_play(rhinofall,77,0);}
function play_csound3{snd_play(pig,77,0);}
function play_csound4{snd_play(horse,77,0);}
function play_csound5{snd_play(sheep,77,0);}
function play_csound6{snd_play(bear,77,0);}
function play_csound7{snd_play(goat,77,0);}
function play_csound8{snd_play(tiger,77,0);}

function backtouch {s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_back=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;random_csound();}
function hannahtouch {s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_back=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;play_csound4();}
function caintouch {s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_back=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;play_csound();}
function rahabtouch {s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_back=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;play_csound2();}
function pontioustouch {s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_back=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;play_csound3();}
function sethtouch {s_leah=0;s_eli=0;s_beth=0;s_seth=1;s_back=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;play_csound5();}
function bethtouch {s_leah=0;s_eli=0;s_beth=1;s_seth=0;s_back=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;play_csound6();}
function elitouch {s_leah=0;s_eli=1;s_beth=0;s_seth=0;s_back=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;play_csound7();}
function leahtouch {s_leah=1;s_eli=0;s_beth=0;s_seth=0;s_back=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;play_csound8();}

function backtouch2 {s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=1;s_caverns=0;keysound();}
function caverntouch{s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();}
function habitattouch{s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_back=0;s_caverns=0;keysound();}
function roadstouch{s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();}
function placetouch{s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=1;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();}
function safaritouch{s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();}
function galaxytouch{s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();}
function blastertouch{s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();}
function turftouch{s_turf=1;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();}


function backtouch3 {s_back=1;s_easy=0;s_medium=0;s_hard=0;keysound();}
function easytouch {s_back=0;s_easy=1;s_medium=0;s_hard=0;keysound();}
function mediumtouch{s_back=0;s_easy=0;s_medium=1;s_hard=0;keysound();}
function hardtouch {s_back=0;s_easy=0;s_medium=0;s_hard=1;keysound();}

text starteasy{layer=4;pos_x=600;pos_y=350;string=easy;font=greenfont;flags=center_x;} // Menu EASY text
text startmedium{layer=4;pos_x=600;pos_y=450;string=medium;font=greenfont;flags=center_x;} // Menu MEDIUM text
text starthard{layer=4;pos_x=600;pos_y=550;string=hard;font=greenfont;flags=center_x;} // Menu HARD text

function easy_sel{s_diff=0;start_level();}
function med_sel {s_diff=1;start_level();}
function hard_sel{s_diff=2;start_level();}

function insidetouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=1;keysound();}
function lovetouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=1;s_playall=0;s_inside=0;keysound();}
function letstouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=1;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function noahtouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=1;s_love=0;s_playall=0;s_inside=0;keysound();}
function thankstouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=1;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function nametouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=1;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function himtouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=1;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function lifetouch {s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function createtouch {s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function worktouch {s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}
function cometouch {s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}

function playalltouch {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=0;s_noah=0;s_love=0;s_playall=1;s_inside=0;keysound();}
function backtouch4 {s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_name=0;s_thanks=0;s_lets=0;s_back=1;s_noah=0;s_love=0;s_playall=0;s_inside=0;keysound();}

function inside_sel{songtype=0;start_party();}
function love_sel {songtype=1;start_party();}
function noah_sel{songtype=2;start_party();}
function lets_sel{songtype=3;start_party();}
function thanks_sel{songtype=4;start_party();}
function name_sel{songtype=5;start_party();}
function him_sel{songtype=6;start_party();}
function life_sel{songtype=7;start_party();}
function create_sel{songtype=8;start_party();}
function work_sel{songtype=9;start_party();}
function come_sel{songtype=10;start_party();}

function playall_sel{songtype=77;start_party();}

function backtouch5 {s_back=1;s_npage=0;random_csound();}
function nextptouch {s_back=0;s_npage=1;random_csound();}

// ********* CREDITS MENU BELOW *************

bmap c_music = <notes.bmp>;
panel notes{bmap=c_music;flags=overlay,refresh,d3d;alpha=77;pos_x=250;pos_y=480;}

bmap c_code = <code.pcx>;
panel code{bmap=c_code;flags=transparent,refresh,d3d;alpha=70;pos_x=720;pos_y=110;}

string p_credits ="PROGRAMMING:";
TEXT program{font=bluefont;pos_X=273;pos_y=150;string=p_credits;}// was210

string p_credits2 ="Lead game programming by Randall Alaimo";
TEXT program2{font=redfont;pos_X=270;pos_y=165;string=p_credits2;}// was235

string p_credits3 ="Shader programming by Taco Cohen";
TEXT program3{font=redfont;pos_X=270;pos_y=165;string=p_credits3;}// was235

string p_models ="CREATURE MODELS:";
TEXT models{font=bluefont;pos_X=150;pos_y=230;string=p_models;}

string p_models2 ="Noah and animal models created by Edin Razman";
TEXT models2{font=redfont;pos_X=150;pos_y=255;string=p_models2;}

string p_models6 ="Tamar the Tiger created by Dan Silverman";
TEXT models6{font=redfont;pos_X=150;pos_y=275;string=p_models6;}

string p_levels ="LEVEL DESIGN:";
TEXT levels{font=bluefont;pos_X=300;pos_y=340;string=p_levels;}

string p_levels2 ="Level design by Randall Alaimo and Jason Dube";
TEXT levels2{font=redfont;pos_X=300;pos_y=365;string=p_levels2;}

string p_levels3 ="Tamar's Turf by Randall Alaimo and Dan Silverman";
TEXT levels3{font=redfont;pos_X=300;pos_y=365;string=p_levels3;}


string p_models3 ="OTHER MODELS:";
TEXT models3{font=bluefont;pos_X=150;pos_y=430;string=p_models3;}

string p_models4 ="Ham,Shem and Japeth models by Marek Eby";
TEXT models4{font=redfont;pos_X=150;pos_y=455;string=p_models4;}

string p_models5 ="Cannon model by Rod Fisher";
TEXT models5{font=redfont;pos_X=150;pos_y=455;string=p_models5;}

string p_music ="MUSIC:";
TEXT music{font=bluefont;pos_X=150;pos_y=510;string=p_music;}

string p_music2 ="All music written by Randall Alaimo";
TEXT music2{font=redfont;pos_X=150;pos_y=570;string=p_music2;}

string p_music3 ="All female lead vocals By Tiffany Casto";
TEXT music3{font=redfont;pos_X=150;pos_y=530;string=p_music3;}

string p_music4 ="Vocals on THE INSIDE by Ian Brough";
TEXT music4{font=redfont;pos_X=150;pos_y=550;string=p_music4;}

string p_music5 ="Vocals on NOAH'S STORY by Tom Solanto";
TEXT music5{font=redfont;pos_X=150;pos_y=550;string=p_music5;}

string p_music6 ="Vocals on THE NAME OF THE LORD IS TO BE PRAISED by Don Shortslef";
TEXT music6{font=redfont;pos_X=150;pos_y=550;string=p_music6;}

string p_other ="OTHER CREDITS:";
TEXT other{font=bluefont;pos_X=150;pos_y=630;string=p_other;}

string p_other2 ="Scripture quotations are from The Holy Bible, English Standard Version,";
TEXT other2{font=redfont;pos_X=150;pos_y=650;string=p_other2;}

string p_other3 ="copyright � 2001 by Crossway Bibles, a division of Good News Publishers.";
TEXT other3{font=redfont;pos_X=150;pos_y=670;string=p_other3;}

string p_other4 ="Used by permission. All rights reserved.";
TEXT other4{font=redfont;pos_X=150;pos_y=690;string=p_other4;}

string p_other5 ="Additional Designs: GraFix DESIGN interactive - http://www.grafix-design.de";
TEXT other5{font=redfont;pos_X=150;pos_y=760;string=p_other5;}

string p_other6 ="Special thanks to Dan Olds for inspiration -  http://www.oursalvation.com";
TEXT other6{font=redfont;pos_X=150;pos_y=725;string=p_other6;}

string p_other7 ="Trebuchet model courtesy of Adan Kvitschal";
TEXT other7{font=redfont;pos_X=150;pos_y=790;string=p_other7;}

string p_other8 ="Hannah the lady model by Dan Silverman";
TEXT other8{font=redfont;pos_X=150;pos_y=790;string=p_other8;}

string p_other9 ="Hannah the lady model ANIMATIONS by Jason Dube";
TEXT other9{font=redfont;pos_X=150;pos_y=790;string=p_other9;}

string p_other40 ="PRODUCTION:";
TEXT other40{font=bluefont;pos_X=150;pos_y=630;string=p_other40;}

string p_other41 ="Produced by Randall Alaimo for Cougar Interactive";
TEXT other41{font=redfont;pos_X=150;pos_y=725;string=p_other41;}

string p_other42 ="THE ZOO RACE is Copyright � 2007 by Randall Alaimo";
TEXT other42{font=redfont;pos_X=150;pos_y=725;string=p_other42;}

// *********  END OF CREDITS MENU ***************

//**********  CONTROL MENU STUFF BELOW **********


function testtouch{s_back=0;s_mvolume=0;s_svolume=0;s_test=1;}
function backtouch6{s_back=1;s_mvolume=0;s_svolume=0;s_test=0;}
function soundtouch{s_back=0;s_mvolume=0;s_svolume=1;s_test=0;}
function musictouch{s_back=0;s_mvolume=1;s_svolume=0;s_test=0;}
function testhit{random_csound();}

string s_volume ="Sound Volume";
TEXT soundvolume{font=redfont;pos_X=270;pos_y=500;string=s_volume;}

string m_volume ="Music Volume";
TEXT musicvolume{font=redfont;pos_X=270;pos_y=300;string=m_volume;}

string t_sound ="Sound Test";
TEXT testsound{layer=1;font=bluefont;pos_X=276;pos_y=540;string=t_sound;}

// mouse support for select credits page
panel menu_page10{layer=3;button = 0,730,button4,NULL,null,showmenu,null,backtouch5;}

// For controls page
panel menu_page9 // This is without the sliders
{
layer=3;
digits = 270, 477, 3, standard_font, 1,sound_vol;
hbar 300,478,100,slider_bar,1,100;	// just to draw a bluegreen line

digits = 270, 277, 3, standard_font, 1,midi_vol;
hbar 300,278,100,slider_bar,1,100;	// just to draw a bluegreen line

button = 255,257,button10,null,null,null,null,musictouch;// highlight music volume
button = 255,457,button10,null,null,null,null,soundtouch;// highlight sound volume
button = 267,530,button2,null,null,testhit,null,testtouch;// highlight sound test
button = 0,730,button4,NULL,null,showmenu,null,backtouch6;// back to main menu
}

// display the sliders for MOUSE only
panel menu_page8 {layer=4;hslider 300,474,100,slider_map,0,100,sound_vol; hslider 300,274,100,slider_map,0,100,midi_vol;}


panel menu_page7		// mouse support for select thestory3 page
{
	layer=3;
	button = 0,730,button4,NULL,null,showmenu,null,backtouch5;// back to main menu
}

panel menu_page6		// mouse support for select thestory2 page
{
	layer=2;
	button = 885,730,button2,null,null,select_thestory3,null,nextptouch;	 // next page
	button = 0,730,button4,NULL,null,showmenu,null,backtouch5;// back to main menu
}

panel menu_page5		// mouse support for select thestory page
{
	layer=1;
	button = 885,730,button2,null,null,select_thestory2,null,nextptouch;	 // next page
	button = 0,730,button4,NULL,null,showmenu,null,backtouch5;// back to main menu
}

panel menu_page4		// mouse support for party select page
{
	layer=1;
	button = 188,250,button2,null,null,inside_sel,null,insidetouch;  // The Inside song
	button = 618,250,button9,null,null,love_sel,null,lovetouch;      // Love the Lord your God song
	button = 618,318,button9,null,null,lets_sel,null,letstouch;      // Let's Praise His name song
	button = 145,460,button8,null,null,thanks_sel,null,thankstouch;  // Thank you Lord song
	button = 181,318,button3,null,null,noah_sel,null,noahtouch;      // Noah's Story song
	button = 698,530,button2,null,null,him_sel,null,himtouch;        // Praise Him song
	button = 660,390,button8,null,null,life_sel,null,lifetouch;      // Race of Life song
	button = 618,460,button9,null,null,create_sel,null,createtouch;  // Create a clean heart song
	button = 105,390,button9,null,null,come_sel,null,cometouch;      // Come and praise the Lord song
	button = 105,530,button9,null,null,work_sel,null,worktouch;      // Let's work till the end song
	button = 270,600,button11,null,null,name_sel,null,nametouch;     // Name of the Lord song
	button = 402,667,button8,null,null,playall_sel,null,playalltouch;// playall songs	
	button = 0,730,button4,null,null,showmenu,null,backtouch4;
}

panel menu_page3		// mouse support for difficulty select page
{
	layer=3;
	button = 560,338,button4,null,null,easy_sel,null,easytouch; // easy
	button = 530,438,button2,null,null,med_sel,null,mediumtouch; // medium
	button = 560,540,button4,null,null,hard_sel,null,hardtouch; // hard	
	button = 13,740,button4,NULL,null,showmenu,null,backtouch3;
}


function tracktype{track=0;select_difficulty();}
function tracktype2{track=1;select_difficulty();}
function tracktype3{track=2;select_difficulty();}
function tracktype4{track=3;select_difficulty();}
function tracktype5{track=4;select_difficulty();}
function tracktype6{track=5;select_difficulty();}
function tracktype7{track=6;select_difficulty();}
function tracktype8{track=7;select_difficulty();}

panel menu_page2		// mouse support for select track page
{
	layer=2;
	button = 800,538,button7,null,null,tracktype8,null,turftouch;
	button = 560,538,button7,null,null,tracktype7,null,blastertouch;
	button = 320,538,button7,null,null,tracktype6,null,galaxytouch;
	button = 60,538,button7,null,null,tracktype5,null,safaritouch;
	button = 800,290,button7,null,null,tracktype4,null,placetouch;
	button = 560,290,button7,null,null,tracktype3,null,roadstouch;
	button = 320,290,button7,null,null,tracktype,null,caverntouch;
	button = 60,290,button7,NULL,null,tracktype2,null,habitattouch;	
	button = 13,740,button4,NULL,null,showmenu,null,backtouch2;
}

function hannah_sel{playertype=0;select_track();}
function cain_sel {playertype=3;select_track();}
function rahab_sel{playertype=1;select_track();}
function pontious_sel{playertype=2;select_track();}
function seth_sel{playertype=4;select_track();}
function beth_sel{playertype=5;select_track();}
function eli_sel{playertype=6;select_track();}
function leah_sel{playertype=7;select_track();}


panel menu_page1		// mouse support for select creature page
{
	layer=1;
	button = 800,550,button7,null,null,leah_sel,null,leahtouch;
	button = 555,550,button7,null,null,eli_sel,null,elitouch;
	button = 320,550,button7,null,null,beth_sel,null,bethtouch;
	button = 60,550,button7,null,null,seth_sel,null,sethtouch;
	button = 800,290,button7,NULL,null,pontious_sel,null,pontioustouch;
  	button = 560,290,button7,NULL,null,rahab_sel,null,rahabtouch;
	button = 320,290,button7,NULL,null,cain_sel,null,caintouch;
	button = 60,290,button7,NULL,null,hannah_sel,null,hannahtouch;	
	button = 13,740,button4,NULL,null,showmenu,null,backtouch;
}

panel menu_page0	// mouse support for MAIN page	
{
	layer=0;
	button = 443,318,button2,NULL,null,startrace,null,racetouch;
  	button = 418,390,button1,NULL,null,startparty,null,dancetouch;
	button = 444,460,button2,NULL,null,select_thestory,null,storytouch;
	button = 444,528,button2,NULL,null,select_controls,null,optiontouch;
	button = 444,600,button2,NULL,null,select_credits,null,credittouch;	
	button = 473,672,button4,NULL,null,exitgame,null,exittouch;
}


bmap newsliderb = <sliderbox.pcx>; // This is for the controls page
panel sliderbox {bmap=newsliderb;flags=refresh,d3d;layer=3;pos_x=390;pos_y=274;}
panel sliderbox2 {bmap=newsliderb;flags=refresh,d3d;layer=3;pos_x=390;pos_y=474;}


panel but1{bmap = button1;pos_X = 418; pos_y = 390;}// CREATURE PARTY square
panel but2{bmap = button2;pos_X = 443; pos_y = 318;}// START RACE square
panel but3{bmap = button3;pos_X = 437; pos_y = 460;}// NOAHS STORY square
panel but4{bmap = button2;pos_X = 444; pos_y = 528;}// OPTIONS square
panel but5{bmap = button4;pos_X = 473; pos_y = 600;}// EXIT square
panel but7{bmap = button7;}// CREATURE square

panel but8{bmap = button8;}// PLAY ALL SONGS square
panel but9{bmap = button9;}// LOVE THE LORD YOUR GOD square
panel but10{bmap= button10;}// MUSIC VOLUME square
panel but11{bmap= button11;}// THE NAME OF THE LORD square

function racetouch {s_credits=0;s_race=1;s_dance=0;s_story=0;s_option=0;s_exit=0;play_csound();}
function dancetouch{s_credits=0;s_race=0;s_dance=1;s_story=0;s_option=0;s_exit=0;play_csound();}
function storytouch{s_credits=0;s_race=0;s_dance=0;s_story=1;s_option=0;s_exit=0;play_csound();}
function optiontouch{s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=1;s_exit=0;play_csound();}
function credittouch{s_credits=1;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=0;play_csound();}
function exittouch {s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=1;play_csound();}


function showdescriptions // Had to make this, due to sluggish removal of texts on the menu
{
while (menupage == 1) // while SELECT CREATURE page is displayed!
	{
		if (s_hannah== 1){hannahtext.visible=on;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=off;elitext.visible=off;leahtext.visible=off;}
		if (s_cain== 1){hannahtext.visible=off;caintext.visible=on;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=off;elitext.visible=off;leahtext.visible=off;}
		if (s_rahab== 1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=on;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=off;elitext.visible=off;leahtext.visible=off;}
		if (s_pontious==1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=on;sethtext.visible=off;bethanytext.visible=off;elitext.visible=off;leahtext.visible=off;}
		if (s_seth== 1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=on;bethanytext.visible=off;elitext.visible=off;leahtext.visible=off;}
		if (s_beth==1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=on;elitext.visible=off;leahtext.visible=off;}
		if (s_eli ==1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=off;elitext.visible=on;leahtext.visible=off;}
		if (s_leah==1){hannahtext.visible=off;caintext.visible=off;rahabtext.visible=off;pontioustext.visible=off;sethtext.visible=off;bethanytext.visible=off;elitext.visible=off;leahtext.visible=on;}

	wait(1);
	}
}


function select_creature  // PAGE 1  SELECT CREATURE PAGE!!!
{
snd_play(selcreature,70,0); // play the GOD sound...

menupage=1;// this menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page0.visible=off;
menutext1.visible=off; // the zoo race
menutext2.visible=off; // noahs adventures 2
but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;
noah_logo.visible=off;
shem_logo.visible=off;
ham_logo.visible=off;
japeth_logo.visible=off;

sel_hannah.string=selecthannah;
sel_cain.string = selectcain;

sel_rahab.string = selectrahab;
sel_pontious.string = selectpontious;
sel_seth.string = selectseth;
sel_bethany.string = selectbethany;
sel_eli.string = selecteli;
sel_leah.string = selectleah;

sel_hannah.pos_y=240;sel_cain.pos_y=240;sel_rahab.pos_y=240;sel_pontious.pos_y=240;
sel_seth.pos_y=510;sel_bethany.pos_y=510;sel_eli.pos_y=510;sel_leah.pos_y=510;

creaturetext.pos_y=120;
creaturetext.string = selectcreature;
creaturetext.visible=on; // select creature!
sel_hannah.visible=on;   // Hannah text
sel_cain.visible=on;     // Cain text
sel_rahab.visible=on;    // Rahab text
sel_pontious.visible=on; // Pontious text
sel_seth.visible=on;
sel_bethany.visible=on;
sel_eli.visible=on;
sel_leah.visible=on;

sel_teacher.visible=on;  // creature character descriptions
sel_adventurer.visible=on;
sel_viking.visible=on;
sel_entertainer.visible=on;
sel_swimchamp.visible=on;
sel_courageous.visible=on;
sel_warrior.visible=on;
sel_lovely.visible=on;

startback.visible=on; // Menu BACK button text

hannah_logo.x=777;hannah_logo.y=330;hannah_logo.pan=220;hannah_logo.z=13;
cain_logo.x=777;cain_logo.y=100;cain_logo.pan=200;cain_logo.z=13;
rahab_logo.x=777;rahab_logo.y= -100;rahab_logo.pan=170;rahab_logo.z=13;
pontious_logo.x=777;pontious_logo.y= -300;pontious_logo.pan=150;pontious_logo.z=13;


seth_logo.x=777;seth_logo.y= 330;seth_logo.pan=220;seth_logo.z= -220; // bottom row
beth_logo.x=777;beth_logo.y= 110;beth_logo.pan=200;beth_logo.z= -220; // bottom row
gad_logo.x=777;gad_logo.y= -100;gad_logo.pan=170;gad_logo.z= -220; // bottom row
tamar_logo.x=700;tamar_logo.y= -280;tamar_logo.pan=150;tamar_logo.z=-190;


hannah_logo.tilt=0;cain_logo.tilt=0;rahab_logo.tilt=0;pontious_logo.tilt=0;seth_logo.tilt=0;
beth_logo.tilt=0;gad_logo.tilt=12;tamar_logo.tilt=0;


s_leah=0;s_eli=0;s_beth=0;s_seth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_back=0;

move_keyboard2(); // keyboard support for SELECT CREATURE page
menu_creatures2(); //animate creatures!
menu_page1.visible=on;

showdescriptions();
while (menupage == 1) // while SELECT CREATURE page is displayed!
	{
		if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
		if (s_hannah== 1){but7.pos_X=60;but7.pos_y=290;but7.visible=on;sleep (0.5);if (s_hannah==1){but7.visible=off;sleep(0.5);}}
		if (s_cain== 1){but7.pos_X=320;but7.pos_y=290;but7.visible=on;sleep (0.5);if (s_cain==1){but7.visible=off;sleep(0.5);}}
		if (s_rahab== 1){but7.pos_X=560;but7.pos_y=290;but7.visible=on;sleep (0.5);if (s_rahab==1){but7.visible=off;sleep(0.5);}}		
		if (s_pontious==1){but7.pos_X=800;but7.pos_y=290;but7.visible=on;sleep (0.5);if (s_pontious==1){but7.visible=off;sleep(0.5);}}		
		if (s_seth==1){but7.pos_X=60;but7.pos_y=550;but7.visible=on;sleep (0.5);if (s_seth==1){but7.visible=off;sleep(0.5);}}		
		if (s_beth==1){but7.pos_X=320;but7.pos_y=550;but7.visible=on;sleep (0.5);if (s_beth==1){but7.visible=off;sleep(0.5);}}	
		if (s_eli ==1){but7.pos_X=560;but7.pos_y=550;but7.visible=on;sleep (0.5);if (s_eli==1){but7.visible=off;sleep(0.5);}}
		if (s_leah==1){but7.pos_X=800;but7.pos_y=550;but7.visible=on;sleep (0.5);if (s_leah==1){but7.visible=off;sleep(0.5);}}
		
	wait(1);
	}
menu_page1.visible=off;
}

function random_csound
{
var rand;
rand=int(random(8));// random number from 0-5;
if (rand==0){snd_play(horse,70,0);}
if (rand==1){snd_play(cougar,70,0);}
if (rand==2){snd_play(rhinofall,70,0);}
if (rand==3){snd_play(pig,70,0);}
if (rand==4){snd_play(sheep,70,0);}
if (rand==5){snd_play(bear,70,0);}
if (rand==6){snd_play(goat,70,0);}
if (rand==7){snd_play(tiger,70,0);}
}

function select_party  // PAGE 4  SELECT PARTY PAGE!!!
{
noah_logo.visible=off;
shem_logo.visible=off;
ham_logo.visible=off;
japeth_logo.visible=off;

// default selection below, only if coming from main menu
if (menupage==0)
{s_playall=1;s_work=0;s_come=0;s_create=0;s_noah=0;s_love=0;s_inside=0;s_back=0;s_name=0;s_him=0;s_thanks=0;s_life=0;s_lets=0;}

menu_page0.visible=off;
menupage=4;// this menu is page 4, START RACE or SELECT CREATURE is on page 1
menu_page4.visible=on;// MOUSE SUPPORT

level_load("dummy.wmb"); // a blank level, This clears out previous pics
wait(7);
if(media_playing(songhandle)){random_csound();} // play a creature sound not after party

//*** Play MAIN MENU song below! ***
if(media_playing(songhandle)==0){songhandle = media_loop("love.mp3",null,100);}
black.visible=off;

menutext1.visible=off; // the zoo race
menutext2.visible=off; // noahs adventures 2
but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;


// turn on text below
creaturetext.pos_y=100;
creaturetext.string = selectsong;
creaturetext.visible=on; // select creature! or now it's SONG

insidetext.visible=on;
n_storytext.visible=on;
cometext.visible=on;
thanktext.visible=on;
balladtext.visible=on;
lovetext.visible=on;
letstext.visible=on;
theracetext.visible=on;
createtext.visible=on;
himtext.visible=on;
nametext.visible=on;
alltext.visible=on;

startback.visible=on; // Menu BACK button text

hannah_logo.x=777;hannah_logo.y=250;hannah_logo.pan=220;hannah_logo.z=200;
cain_logo.x=777;cain_logo.y=-250;cain_logo.pan=133;cain_logo.z=200;
rahab_logo.x=777;rahab_logo.y= 275;rahab_logo.pan=220;rahab_logo.z=-270;
pontious_logo.x=777;pontious_logo.y= -275;pontious_logo.pan=150;pontious_logo.z=-270;
hannah_logo.tilt=0;cain_logo.tilt=0;rahab_logo.tilt=0;pontious_logo.tilt=0;
seth_logo.tilt=0;beth_logo.tilt= -30;

seth_logo.x=777;seth_logo.y= 0;seth_logo.pan=180;seth_logo.z=0;
beth_logo.x=777;beth_logo.y= 0;beth_logo.pan=180;beth_logo.z=280;
gad_logo.x=777;gad_logo.y= -400;gad_logo.pan=130;gad_logo.z=0;
tamar_logo.x=777;tamar_logo.y= 400;tamar_logo.pan=220;tamar_logo.z=0;

menu_creatures4(); // animates the creatures

move_keyboard5(); // keyboard support for SELECT PARTY page




while (menupage == 4) // while SELECT PARTY page is displayed!
	{	
		if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
		if (s_inside== 1){but2.pos_X=188;but2.pos_y=250;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
		if (s_love == 1){but9.pos_X=618;but9.pos_y=250;but9.visible=on;sleep (0.5);but9.visible=off;sleep(0.5);}
		if (s_noah == 1){but3.pos_X=181;but3.pos_y=318;but3.visible=on;sleep (0.5);but3.visible=off;sleep(0.5);}
		if (s_lets == 1){but9.pos_X=618;but9.pos_y=318;but9.visible=on;sleep (0.5);but9.visible=off;sleep(0.5);}
		if (s_thanks==1){but8.pos_X=145;but8.pos_y=460;but8.visible=on;sleep (0.5);but8.visible=off;sleep(0.5);}
		if (s_him==1){but2.pos_X=698;but2.pos_y=530;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
		if (s_name==1){but11.pos_X=270;but11.pos_y=600;but11.visible=on;sleep (0.5);but11.visible=off;sleep(0.5);}
		if (s_life==1){but8.pos_X=660;but8.pos_y=390;but8.visible=on;sleep (0.5);but8.visible=off;sleep(0.5);}
		if (s_create==1){but9.pos_X=618;but9.pos_y=460;but9.visible=on;sleep (0.5);but9.visible=off;sleep(0.5);}
		if (s_come==1){but9.pos_X=105;but9.pos_y=390;but9.visible=on;sleep (0.5);but9.visible=off;sleep(0.5);}
		if (s_work==1){but9.pos_X=105;but9.pos_y=530;but9.visible=on;sleep (0.5);but9.visible=off;sleep(0.5);}
		
		if (s_playall==1){but8.pos_X=402;but8.pos_y=667;but8.visible=on;sleep (0.5);but8.visible=off;sleep(0.5);}

	wait(1);
	}
}

function startrace{sleep(0.3);select_creature();wait(3);}
function startparty{sleep(0.3);select_party();wait(3);}

function exitgame{sleep(0.3);exit;wait(3);}


BMAP paw = <pointer3.pcx>; 

function menu_noah_sons
{
var character_animate;
var direction=0;

noah_logo.z=100;noah_logo.x=700;
shem_logo.z=95;shem_logo.x=700;
ham_logo.z=95;ham_logo.x=700;
japeth_logo.z=95;japeth_logo.x=700;

noah_logo.y= -430;shem_logo.y=-500;
ham_logo.y=-540;japeth_logo.y=-580;

noah_logo.visible=on;
shem_logo.visible=on;
ham_logo.visible=on;
japeth_logo.visible=on;

while(menupage == 0)
	{
		if ((noah_logo.y < 575) && (direction == 0))
		{
		character_animate += 17 * time;

		noah_logo.pan=90; // face him left
		ent_animate(noah_logo,"walk",character_animate, ANM_CYCLE);
		noah_logo.y += 3 * time; // Move him to the left

		shem_logo.pan=90; // face him left
		ent_animate(shem_logo,"walk",character_animate, ANM_CYCLE);
		shem_logo.y += 3 * time; // Move him to the left

		ham_logo.pan=90; // face him left
		ent_animate(ham_logo,"walk",character_animate, ANM_CYCLE);
		ham_logo.y += 3 * time; // Move him to the left

		japeth_logo.pan=90; // face him left
		ent_animate(japeth_logo,"walk",character_animate, ANM_CYCLE);
		japeth_logo.y += 3 * time; // Move him to the left

		if (noah_logo.y > 570){noah_logo.y=580;shem_logo.y=640;ham_logo.y=680;japeth_logo.y=720;direction=1;}
		}

		if ((noah_logo.y > -575) && (direction == 1))
		{
		character_animate += 17 * time;

		noah_logo.pan=270; // face him right
		ent_animate(noah_logo,"walk",character_animate, ANM_CYCLE);
		noah_logo.y -= 3 * time; // Move him to the right

		shem_logo.pan=270; // face him right
		ent_animate(shem_logo,"walk",character_animate, ANM_CYCLE);
		shem_logo.y -= 3 * time; // Move him to the right

		ham_logo.pan=270; // face him right
		ent_animate(ham_logo,"walk",character_animate, ANM_CYCLE);
		ham_logo.y -= 3 * time; // Move him to the right

		japeth_logo.pan=270; // face him right
		ent_animate(japeth_logo,"walk",character_animate, ANM_CYCLE);
		japeth_logo.y -= 3 * time; // Move him to the right

		if (noah_logo.y < -570){noah_logo.y= -580;shem_logo.y=-640;ham_logo.y=-680;japeth_logo.y=-720;direction=0;}
		}
	wait(1);
	}
}

// Set user sound volumes
function set_mus_snds{sleep(3);midi_vol=user_mus_vol;sound_vol=user_snd_vol;}

function showmenu  // PAGE 0  MAIN MENU PAGE!!!
{
if (lets){media_STOP(lets);} // for credit menu

menupage=0; // Always start with the first page!
sky_color.red = 1;
sky_color.green = 1;
sky_color.blue = 1; // blacked out sky
black.visible=off;

set_mus_snds(); // make music and sounds according to user settings

but5.visible=off;
level_load("dummy.wmb"); // a blank level, This clears out previous pics
wait(7);

 // Turn off other pages below!
while (menu_page1.visible==on){menu_page1.visible=off;wait(1);}
while (menu_page2.visible==on){menu_page2.visible=off;wait(1);}
while (menu_page3.visible==on){menu_page3.visible=off;wait(1);}
while (menu_page4.visible==on){menu_page4.visible=off;wait(1);}
while (menu_page8.visible==on){menu_page8.visible=off;wait(1);}
while (menu_page9.visible==on){menu_page9.visible=off;wait(1);}
while (menu_page10.visible==on){menu_page10.visible=off;wait(1);}

starteasy.visible=off;startmedium.visible=off;starthard.visible=off;

off_pages();

l5stampede.visible=off; // stampede bitmap
creaturetext.visible=off;
sel_hannah.visible=off;   // Hannah text
sel_cain.visible=off;     // Cain text
sel_rahab.visible=off;    // Rahab text
sel_pontious.visible=off; // Pontious text
sel_seth.visible=off;
sel_bethany.visible=off;
sel_eli.visible=off;
sel_leah.visible=off;
startback.visible=off;

//sethpic.visible=off;

//bethpic.visible=off;
//elipic.visible=off;

//leahpic.visible=off;

but5.visible=off;
but7.visible=off;      

sel_teacher.visible=off;  // creature character descriptions
sel_adventurer.visible=off;
sel_viking.visible=off;
sel_entertainer.visible=off;
sel_swimchamp.visible=off;
sel_courageous.visible=off;
sel_warrior.visible=off;
sel_lovely.visible=off;

hannahtext.visible=off;
caintext.visible=off;
pontioustext.visible=off;
rahabtext.visible=off;
sethtext.visible=off;
bethanytext.visible=off;
elitext.visible=off;
leahtext.visible=off;

showcavern.visible=off;
showlawns.visible=off;
showhabitat.visible=off;
showcavern.visible=off; // show cains caverns bitmap
showresort.visible=off;
showpathways.visible=off;
showstreams.visible=off;
showbushes.visible=off;
showexpanse.visible=off;

insidetext.visible=off;
n_storytext.visible=off;
cometext.visible=off;
thanktext.visible=off;
balladtext.visible=off;
lovetext.visible=off;
letstext.visible=off;
theracetext.visible=off;
createtext.visible=off;
himtext.visible=off;
nametext.visible=off;
alltext.visible=off;

musicvolume.visible=off; // texts
soundvolume.visible=off;
testsound.visible=off;
startback.visible=off;
sliderbox.visible=off;
sliderbox2.visible=off;

keyboard.visible=off; // Keyboard bitmap
keyboard2.visible=off;
ctrl.visible=off;
keypg.visible=off;
pg.visible=off;
keyboard3.visible=off;
spce.visible=off;
keyboard4.visible=off;
escapes.visible=off;
race_ctrls.visible=off; // RACE CONTROLS TEXT
keyboard5.visible=off;
arrows.visible=off;
keyf1.visible=off;
f1_text.visible=off;

// MODDED
text_debug.visible = off;
// END OF DEBUG

bible_logo.visible=off;
showcavern.visible=off;
startback.visible=off;
menu_page10.visible=off;
program.visible=off;
program2.visible=off;
program3.visible=off;
code.visible=off;
models.visible=off;
models2.visible=off;
models3.visible=off;
models4.visible=off;
models5.visible=off;
models6.visible=off;
levels.visible=off;
levels2.visible=off;
levels3.visible=off;
showcavern.visible=off;
music.visible=off;
music2.visible=off;
music3.visible=off;
music4.visible=off;
music5.visible=off;
music6.visible=off;
other.visible=off;
other2.visible=off;
other3.visible=off;
other4.visible=off;
other5.visible=off;
other6.visible=off;
other7.visible=off;
other8.visible=off;
other9.visible=off;
notes.visible=off;

other40.visible=off;
other41.visible=off;
other42.visible=off;

// MODDED DATA BELOW
debug_panel_data.visible=off;
// MODDED DATA ENDS
lensflare_stop(); // stop lensflares
// *** Turn on models here for snapshots only



//te.visible=on;
//te.frame=55;

//while(1){wait(1);}




//*** Play MAIN MENU song below! ***
if(media_playing(songhandle) == 0){songhandle = media_loop("love.mp3",null,100);}


s_race=1; // Make START RACE to blink at start
s_dance=0;// Variables to show blinking box around menu text
s_story=0;
s_option=0;
s_credits=0;
s_exit=0;

mouse_mode = 2; // Move a crosshair 

menutext1.string=menu1;
menutext1.pos_y=77;   // Default Y position changed on story page
menutext1.visible=on; // the zoo race
menutext2.visible=on; // noahs adventures 2

startracetext.visible=on; // show text below
startdance.visible=on;
startstory.visible=on;
startoptions.visible=on;
startcredits.visible=on;
startexit.visible=on;
startversion.visible=on;
menu_page0.visible=on;// Mouse bitmap button stuff

//while (menupage != 0){menupage=0;wait(1);}

menu_noah_sons(); // animate Noah and sons

move_mousy();     // Move the Mouse cursor!
move_keyboard();  // keep track of keyboard!
menu_creatures(); //animate creatures!
startseq=0; // play the "dance party" introduction scene

turn_off_food();//turn off all food texts when exiting a race level...

l0hor.visible=off;   // Turn off all sky cubes
l7hor.visible=off;
l0clouds.visible=off;
cube.visible=off;
cube2.visible=off;
cube3.visible=off;

finish1.visible=off;finish2.visible=off;finish3.visible=off;
finish4.visible=off;finish5.visible=off;finish6.visible=off;
finish7.visible=off;finish8.visible=off;finish9.visible=off;
finish0.visible=off;finishpic.visible=off;
level_text.visible=off;// show LEVEL LOADING...

menupage=0;

reset_all_vars(); // Resets critical variables when entering MENU

bmap_purge(blackback);
bmap_purge(finishblack); // unload from video ram
bmap_purge(arkicon);
bmap_purge(cross_pic);
bmap_purge(k_board); // unload from video ram
bmap_purge(k_pg);
bmap_purge(k_ctrl);
bmap_purge(k_space); // unload from video ram
bmap_purge(k_esc);
bmap_purge(k_arrows);
bmap_purge(k_f1);
bmap_purge(c_music);
bmap_purge(c_code);
bmap_purge(foods0);bmap_purge(foods1);bmap_purge(foods2);bmap_purge(foods3);
bmap_purge(obstacles0);bmap_purge(obstacles2);bmap_purge(obstacles3);
bmap_purge(obstacles4);bmap_purge(obstacles5);bmap_purge(obstacles6);


while (menupage == 0) // move it over the screen
  {  

		if (s_race == 1){but2.pos_X=443;but2.pos_y=318;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
		if (s_dance== 1){but1.pos_X=418;but1.pos_y=390;but1.visible=on;sleep (0.5);but1.visible=off;sleep(0.5);}
		if (s_story== 1){but2.pos_X=444;but2.pos_y=460;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
		if (s_option==1){but4.pos_X=444;but4.pos_y=528;but4.visible=on;sleep (0.5);but4.visible=off;sleep(0.5);}
		if (s_credits==1){but4.pos_X=444;but4.pos_y=600;but4.visible=on;sleep (0.5);but4.visible=off;sleep(0.5);}
		if (s_exit == 1){but5.pos_X=473;but5.pos_y=672;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	
  wait(1);
  }
menu_page0.visible=off;
startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;
}

function menu_creatures
{
var character_animate;
if (d3d_shaderversion > 1119) // must be minimum of 1120 to work correctly
	{
	hannah_logo.material = PPSun;
	rahab_logo.material = PPSun;
	pontious_logo.material = PPSun;
	cain_logo.material = PPSun;
	seth_logo.material = PPSun;
	tamar_logo.material = PPSun;
	noah_logo.material = PPSun;
	ham_logo.material = PPSun;
	shem_logo.material = PPSun;
	japeth_logo.material = PPSun;
	}

hannah_logo.z=-50;hannah_logo.y=110;hannah_logo.x=400; // left side
rahab_logo.z=-50;rahab_logo.y=-150;rahab_logo.x=400;   // right side
hannah_logo.tilt=0;cain_logo.tilt=0;rahab_logo.tilt=0;pontious_logo.tilt=0;

pontious_logo.z=-50;pontious_logo.y=110;pontious_logo.x=400; // left side
cain_logo.z=-50;cain_logo.y=-150;cain_logo.x=400;   // right side

while (menupage == 0) // move it over the screen
  {  
	seth_logo.visible=off;beth_logo.visible=off;gad_logo.visible=off;tamar_logo.visible=off;
		if (s_race == 1)
			{
			cain_logo.visible=off;pontious_logo.visible=off;
			hannah_logo.visible=on;hannah_logo.pan=270;
			rahab_logo.visible=on;rahab_logo.pan=270;
			character_animate += 17 * time;
			ent_animate(hannah_logo,"run",character_animate, ANM_CYCLE);
			ent_animate(rahab_logo,"run",character_animate, ANM_CYCLE);
			}
		if (s_dance== 1)
			{
			hannah_logo.visible=off;rahab_logo.visible=off;
			pontious_logo.visible=on;pontious_logo.pan=180;
			cain_logo.visible=on;cain_logo.pan=180;
			character_animate += 2 * time;
			ent_animate(pontious_logo,"dance",character_animate, ANM_CYCLE);
			ent_animate(cain_logo,"dance",character_animate, ANM_CYCLE);
			}
		if (s_story== 1)
			{
			pontious_logo.visible=off;cain_logo.visible=off;
			hannah_logo.visible=on;hannah_logo.pan=200;
			rahab_logo.visible=on;rahab_logo.pan=160;
			character_animate += 3 * time;
			ent_animate(hannah_logo,"talk",character_animate, ANM_CYCLE);
			ent_animate(rahab_logo,"talk",character_animate, ANM_CYCLE);
			}
		if (s_option== 1)
			{
			hannah_logo.visible=off;rahab_logo.visible=off;
			pontious_logo.visible=on;pontious_logo.pan=270;
			cain_logo.visible=on;cain_logo.pan=270;
			character_animate += 7 * time;
			ent_animate(pontious_logo,"walk",character_animate, ANM_CYCLE);
			ent_animate(cain_logo,"walk",character_animate, ANM_CYCLE);
			}
		if (s_credits== 1)
			{
			hannah_logo.visible=off;rahab_logo.visible=off;
			pontious_logo.visible=on;pontious_logo.pan=180;
			cain_logo.visible=on;cain_logo.pan=180;
			character_animate += 1 * time;
			ent_animate(pontious_logo,"stand",character_animate, ANM_CYCLE);
			ent_animate(cain_logo,"stand",character_animate, ANM_CYCLE);
			}
		if (s_exit== 1)
			{
			pontious_logo.visible=off;cain_logo.visible=off;
			hannah_logo.visible=on;hannah_logo.pan=200;
			rahab_logo.visible=on;rahab_logo.pan=160;
			character_animate += 7 * time;
			ent_animate(hannah_logo,"jump",character_animate, ANM_CYCLE);
			ent_animate(rahab_logo,"jump",character_animate, ANM_CYCLE);
			}
	 // End of IF menu page = 1
	wait(1);
	}
}

function menu_creatures4 // animation creature support for page 4
{
var character_animate;var character_animate2;
while (menupage == 4) // while SELECT PARTY page is displayed!
	{  
	hannah_logo.visible=on;cain_logo.visible=on;rahab_logo.visible=on;pontious_logo.visible=on;
	seth_logo.visible=on;beth_logo.visible=on;gad_logo.visible=on;tamar_logo.visible=on;

	character_animate += 2.3 * time;
	ent_animate(hannah_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(cain_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(rahab_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(pontious_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(seth_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(beth_logo,"dance",character_animate, ANM_CYCLE);
	ent_animate(gad_logo,"dance",character_animate, ANM_CYCLE);

	character_animate2 += 7 * time;
	ent_animate(tamar_logo,"dance",character_animate2, ANM_CYCLE);
	wait(1);
	}
}

function menu_creatures2 // animation creature support for page 1
{
var character_animate;
while (menupage == 1) // while SELECT CREATURE page is displayed!
	{  
	hannah_logo.visible=on;cain_logo.visible=on;rahab_logo.visible=on;pontious_logo.visible=on;
	seth_logo.visible=on;beth_logo.visible=on;gad_logo.visible=on;tamar_logo.visible=on;

	character_animate += 3 * time;
	
	ent_animate(hannah_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(cain_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(rahab_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(pontious_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(seth_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(beth_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(gad_logo,"stand",character_animate, ANM_CYCLE);
	ent_animate(tamar_logo,"stand",character_animate, ANM_CYCLE);
	wait(1);
	}
hannah_logo.visible=off;cain_logo.visible=off;rahab_logo.visible=off;pontious_logo.visible=off;
seth_logo.visible=off;beth_logo.visible=off;gad_logo.visible=off;tamar_logo.visible=off;
}

function move_mousy
{
MOUSE_MAP = paw; // Arrow as Mousepointer!

MOUSE_POS.X = POINTER.X - 100;
MOUSE_POS.Y = POINTER.Y - 100;

while (mouse_mode != 0) // Let MOUSE move it over the screen, IF not turned off!
  	{  
	MOUSE_POS.X = POINTER.X;
	MOUSE_POS.Y = POINTER.Y;
	wait(1);
	}
}

function move_keyboard  // Keyboard support for main menu page
{
var timeran;
timeran=total_secs + 1;// wait .9 second before doing anything

while (menupage == 0) // Let KEYBOARD or JOYSTICK move it over the screen
  	{  
	
	// if up or left arrow is pressed...
	if (s_race == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=1;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_race == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=1;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_dance== 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=0;s_race=1;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_dance== 1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=0;s_race=1;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_story== 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=1;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_story== 1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=1;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_option==1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=1;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_option==1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=1;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_credits==1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=1;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_credits==1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=1;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_exit == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_credits=1;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_exit == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_credits=1;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	// if down or right arrow is pressed...
	if (s_race == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=1;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_race == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=1;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_dance== 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=1;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_dance== 1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=1;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_story== 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=1;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_story== 1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=1;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_option==1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=1;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_option==1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=1;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_credits==1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=1;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_credits==1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=0;s_race=0;s_dance=0;s_story=0;s_option=0;s_exit=1;snd_play(cougar,77,0);sleep(0.7);}};

	if (s_exit == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_credits=0;s_race=1;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.3);}};
	if (s_exit == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_credits=0;s_race=1;s_dance=0;s_story=0;s_option=0;s_exit=0;snd_play(cougar,77,0);sleep(0.7);}};


	// Now do the actions below
	if ((s_race == 1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){select_creature();}}
	if ((s_race == 1) && (timeran < total_secs)){if (joy_1 == 1){select_creature();}}

	if (s_exit == 1){if ((key_space==1) || (key_enter==1)){exit;}}
	if (s_exit == 1){if (joy_1 == 1){exit;}}
	if (key_ESC ==1){exit;}

	if (s_dance== 1){if ((key_space==1) || (key_enter==1)){select_party();}}
	if (s_dance== 1){if (joy_1 == 1){select_party();}}

	if (s_story== 1){if ((key_space==1) || (key_enter==1)){select_thestory();}}
	if (s_story== 1){if (joy_1 == 1){select_thestory();}}

	if (s_option==1){if ((key_space==1) || (key_enter==1)){select_controls();}}
	if (s_option==1){if (joy_1 == 1){select_controls();}}

	if (s_credits==1){if ((key_space==1) || (key_enter==1)){select_credits();}}
	if (s_credits==1){if (joy_1 == 1){select_credits();}}

	wait(1);
	}
}

function move_keyboard2  // Keyboard support for SELECT CREATURE page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 1) // Let KEYBOARD or JOYSTICK 	move it over the screen
  	{  	
	// if left arrow is pressed...
	if (s_hannah==1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.3);}};
	if (s_hannah==1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.7);}};

	if (s_cain == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound4();sleep(0.3);}};
	if (s_cain == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound4();sleep(0.7);}};

	if (s_rahab== 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound();sleep(0.3);}};
	if (s_rahab== 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound();sleep(0.7);}};

	if (s_pontious==1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_seth=0;s_back=0;play_csound2();sleep(0.3);}};
	if (s_pontious==1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_seth=0;s_back=0;play_csound2();sleep(0.7);}};

	if (s_seth == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_seth=0;s_back=0;play_csound3();sleep(0.3);}};
	if (s_seth == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_seth=0;s_back=0;play_csound3();sleep(0.7);}};

	if (s_beth == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.3);}};
	if (s_beth == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.7);}};

	if (s_eli == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.3);}};
	if (s_eli == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.7);}};

	if (s_leah == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.3);}};
	if (s_leah == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.7);}};

	if (s_back == 1){if (key_cul==1){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.3);}};
	if (s_back == 1){if (joy_force.x < 0){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.7);}};

	// if up arrow is pressed...
	if (s_hannah==1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.3);}};
	if (s_hannah==1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.7);}};

	if (s_seth == 1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound4();sleep(0.3);}};
	if (s_seth == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound4();sleep(0.7);}};

	if (s_beth == 1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound();sleep(0.3);}};
	if (s_beth == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound();sleep(0.7);}};

	if (s_eli == 1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_seth=0;s_back=0;play_csound2();sleep(0.3);}};
	if (s_eli == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_seth=0;s_back=0;play_csound2();sleep(0.7);}};

	if (s_leah == 1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_seth=0;s_back=0;play_csound3();sleep(0.3);}};
	if (s_leah == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_seth=0;s_back=0;play_csound3();sleep(0.7);}};

	if (s_back == 1){if (key_cuu==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.3);}};

	// if right arrow is pressed...
	if (s_hannah==1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_back=0;play_csound();sleep(0.3);}};
	if (s_hannah==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=1;s_rahab=0;s_pontious=0;s_back=0;play_csound();sleep(0.7);}};

	if (s_cain == 1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_back=0;play_csound2();sleep(0.3);}};
	if (s_cain == 1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=1;s_pontious=0;s_back=0;play_csound2();sleep(0.7);}};

	if (s_rahab== 1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_back=0;play_csound3();sleep(0.3);}};
	if (s_rahab== 1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=1;s_back=0;play_csound3();sleep(0.7);}};

	if (s_pontious==1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.3);}};
	if (s_pontious==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.7);}};

	if (s_seth==1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.3);}};
	if (s_seth==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.7);}};

	if (s_beth==1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.3);}};
	if (s_beth==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.7);}};

	if (s_eli==1){if (key_cur==1){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.3);}};
	if (s_eli==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.7);}};

	if (s_leah==1){if (key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.3);}};
	if (s_leah==1){if (joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.7);}};

	if (s_back == 1){if(key_cur==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_back=0;play_csound4();sleep(0.3);}};
	if (s_back == 1){if(joy_force.x > 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_back=0;play_csound4();sleep(0.7);}};
	
	// if down arrow is pressed...
	if (s_hannah==1){if (key_cud==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.3);}};
	if (s_hannah==1){if (joy_force.y < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=1;s_back=0;play_csound5();sleep(0.7);}};

	if (s_cain == 1){if (key_cud==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.3);}};
	if (s_cain == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=1;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound6();sleep(0.7);}};

	if (s_rahab== 1){if (key_cud==1){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.3);}};
	if (s_rahab== 1){if (joy_force.y < 0){MOUSE_MODE=0;s_leah=0;s_eli=1;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound7();sleep(0.7);}};

	if (s_pontious==1){if (key_cud==1){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.3);}};
	if (s_pontious==1){if (joy_force.y < 0){MOUSE_MODE=0;s_leah=1;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=0;play_csound8();sleep(0.7);}};

	if (s_seth==1){if (key_cud==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.3);}};
	if (s_seth==1){if (joy_force.y < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=0;s_cain=0;s_rahab=0;s_pontious=0;s_seth=0;s_back=1;random_csound();sleep(0.7);}};

	if (s_back == 1){if(key_cud==1){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_back=0;play_csound4();sleep(0.3);}};
	if (s_back == 1){if(joy_force.y < 0){MOUSE_MODE=0;s_leah=0;s_eli=0;s_beth=0;s_hannah=1;s_cain=0;s_rahab=0;s_pontious=0;s_back=0;play_csound4();sleep(0.7);}};


	//now the actions below
	if (s_back == 1){if ((key_space==1) || (key_enter==1)){showmenu();}}// show main menu page
	if (s_back == 1){if (joy_1 == 1){showmenu();}}
	if (key_ESC ==1){showmenu();}

	if ((s_hannah==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){playertype=0;select_track();}}
	if ((s_hannah==1) && (timeran < total_secs)){if (joy_1 == 1){playertype=0;select_track();}}

	if (s_cain == 1){if ((key_space==1) || (key_enter==1)){playertype=3;select_track();}}
	if (s_cain == 1){if (joy_1 == 1){playertype=3;select_track();}}

	if (s_rahab== 1){if ((key_space==1) || (key_enter==1)){playertype=1;select_track();}}
	if (s_rahab== 1){if (joy_1 == 1){playertype=1;select_track();}}

	if (s_pontious==1){if ((key_space==1) || (key_enter==1)){playertype=2;select_track();}}
	if (s_pontious==1){if (joy_1 == 1){playertype=2;select_track();}}

	if (s_seth==1){if ((key_space==1) || (key_enter==1)){playertype=4;select_track();}}
	if (s_seth==1){if (joy_1 == 1){playertype=4;select_track();}}

	if (s_beth==1){if ((key_space==1) || (key_enter==1)){playertype=5;select_track();}}
	if (s_beth==1){if (joy_1 == 1){playertype=5;select_track();}}

	if (s_eli==1){if ((key_space==1) || (key_enter==1)){playertype=6;select_track();}}
	if (s_eli==1){if (joy_1 == 1){playertype=6;select_track();}}

	if (s_leah==1){if ((key_space==1) || (key_enter==1)){playertype=7;select_track();}}
	if (s_leah==1){if (joy_1 == 1){playertype=7;select_track();}}

	wait(1);
	}
}

function move_keyboard5  // Keyboard support for SELECT PARTY page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 4) // Let KEYBOARD or JOYSTICK move it over the screen
  	{  	

	// if left arrow is pressed...
	if (s_love==1){if (key_cul==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;random_csound();sleep(0.3);}};
	if (s_love==1){if (joy_force.x < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;random_csound();sleep(0.7);}};

	if (s_lets==1){if (key_cul==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_lets==1){if (joy_force.x < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_life==1){if (key_cul==1){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_life==1){if (joy_force.x < 0){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_create==1){if (key_cul==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_create==1){if (joy_force.x < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_him==1){if (key_cul==1){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_him==1){if (joy_force.x < 0){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	// if right arrow is pressed...
	if (s_inside==1){if (key_cur==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=1;s_inside=0;play_csound();sleep(0.3);}};
	if (s_inside==1){if (joy_force.x > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=1;s_inside=0;play_csound();sleep(0.7);}};

	if (s_noah==1){if (key_cur==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.3);}};
	if (s_noah==1){if (joy_force.x > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.7);}};

	if (s_come==1){if (key_cur==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.3);}};
	if (s_come==1){if (joy_force.x > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.7);}};

	if (s_thanks==1){if (key_cur==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.3);}};
	if (s_thanks==1){if (joy_force.x > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.7);}};

	if (s_work==1){if (key_cur==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=1;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.3);}};
	if (s_work==1){if (joy_force.x > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=1;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound();sleep(0.7);}};

	// if down arrow is pressed...
	if (s_inside==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_inside==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_love==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_love==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_noah==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_noah==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_lets==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_lets==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_come==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_come==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_life==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_life==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_thanks==1){if (key_cud==1){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_thanks==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_create==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=1;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_create==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=1;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_work==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_work==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_him==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_him==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_name==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=1;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_name==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=1;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_playall==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.3);}};
	if (s_playall==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;play_csound5();sleep(0.7);}};

	if (s_back==1){if (key_cud==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;play_csound5();sleep(0.3);}};
	if (s_back==1){if (joy_force.y < 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;play_csound5();sleep(0.7);}};

	// if up arrow is pressed...
	if (s_inside==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_inside==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_back==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=1;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_back==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=1;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_playall==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_playall==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=1;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_name==1){if (key_cuu==1){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_name==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=1;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_work==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_work==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=1;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_him==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_him==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=1;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_thanks==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_thanks==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=1;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_create==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_create==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=1;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_come==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_come==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=1;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_life==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_life==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=1;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	if (s_noah==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;random_csound();sleep(0.3);}};
	if (s_noah==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=0;s_inside=1;random_csound();sleep(0.7);}};

	if (s_lets==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=1;s_inside=0;random_csound();sleep(0.3);}};
	if (s_lets==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=0;s_playall=0;s_noah=0;s_love=1;s_inside=0;random_csound();sleep(0.7);}};

	if (s_love==1){if (key_cuu==1){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.3);}};
	if (s_love==1){if (joy_force.y > 0){MOUSE_MODE=0;s_work=0;s_come=0;s_create=0;s_life=0;s_him=0;s_thanks=0;s_lets=0;s_name=0;s_back=1;s_playall=0;s_noah=0;s_love=0;s_inside=0;random_csound();sleep(0.7);}};

	//now the actions below
	if (s_back == 1){if ((key_space==1) || (key_enter==1)){showmenu();}}// show main menu page
	if (s_back == 1){if (joy_1 == 1){showmenu();}}
	if (key_ESC ==1){showmenu();}

	if ((s_playall==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){songtype=77;start_party();}}
	if ((s_playall==1) && (timeran < total_secs)){if (joy_1 == 1){songtype=77;start_party();}}

	if (s_inside==1){if ((key_space==1) || (key_enter==1)){songtype=0;start_party();}}
	if (s_inside==1){if (joy_1 == 1){songtype=0;start_party();}}

	if (s_love==1){if ((key_space==1) || (key_enter==1)){songtype=1;start_party();}}
	if (s_love==1){if (joy_1 == 1){songtype=1;start_party();}}

	if (s_noah==1){if ((key_space==1) || (key_enter==1)){songtype=2;start_party();}}
	if (s_noah==1){if (joy_1 == 1){songtype=2;start_party();}}

	if (s_lets==1){if ((key_space==1) || (key_enter==1)){songtype=3;start_party();}}
	if (s_lets==1){if (joy_1 == 1){songtype=3;start_party();}}

	if (s_thanks==1){if ((key_space==1) || (key_enter==1)){songtype=4;start_party();}}
	if (s_thanks==1){if (joy_1 == 1){songtype=4;start_party();}}

	if (s_name==1){if ((key_space==1) || (key_enter==1)){songtype=5;start_party();}}
	if (s_name==1){if (joy_1 == 1){songtype=5;start_party();}}

	if (s_him==1){if ((key_space==1) || (key_enter==1)){songtype=6;start_party();}}
	if (s_him==1){if (joy_1 == 1){songtype=6;start_party();}}

	if (s_life==1){if ((key_space==1) || (key_enter==1)){songtype=7;start_party();}}
	if (s_life==1){if (joy_1 == 1){songtype=7;start_party();}}

	if (s_create==1){if ((key_space==1) || (key_enter==1)){songtype=8;start_party();}}
	if (s_create==1){if (joy_1 == 1){songtype=8;start_party();}}

	if (s_work==1){if ((key_space==1) || (key_enter==1)){songtype=9;start_party();}}
	if (s_work==1){if (joy_1 == 1){songtype=9;start_party();}}

	if (s_come==1){if ((key_space==1) || (key_enter==1)){songtype=10;start_party();}}
	if (s_come==1){if (joy_1 == 1){songtype=10;start_party();}}

	wait(1);
	}
}

function move_keyboard4  // Keyboard support for SELECT DIFFICULTY page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 3) // Let KEYBOARD or JOYSTICK move it over the screen
  	{  	
	// only four items on this page
	// if up or left arrow is pressed...
	if (s_easy == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=1;s_medium=0;s_easy=0;s_hard=0;keysound();sleep(0.3);}};
	if (s_easy == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=1;s_medium=0;s_easy=0;s_hard=0;keysound();sleep(0.7);}};

	if (s_medium==1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=1;s_hard=0;keysound();sleep(0.3);}};
	if (s_medium==1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=1;s_hard=0;keysound();sleep(0.7);}};

	if (s_hard == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=0;s_medium=1;s_easy=0;s_hard=0;keysound();sleep(0.3);}};
	if (s_hard == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=0;s_medium=1;s_easy=0;s_hard=0;keysound();sleep(0.7);}};

	if (s_back == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=0;s_hard=1;keysound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=0;s_hard=1;keysound();sleep(0.7);}};

	// if down or right arrow is pressed...
	if (s_easy == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=0;s_medium=1;s_easy=0;s_hard=0;keysound();sleep(0.3);}};
	if (s_easy == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=0;s_medium=1;s_easy=0;s_hard=0;keysound();sleep(0.7);}};

	if (s_medium==1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=0;s_hard=1;keysound();sleep(0.3);}};
	if (s_medium==1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=0;s_hard=1;keysound();sleep(0.7);}};

	if (s_hard == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=1;s_medium=0;s_easy=0;s_hard=0;keysound();sleep(0.3);}};
	if (s_hard == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=1;s_medium=0;s_easy=0;s_hard=0;keysound();sleep(0.7);}};

	if (s_back == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=1;s_hard=0;keysound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=0;s_medium=0;s_easy=1;s_hard=0;keysound();sleep(0.7);}};

	//now the actions below
	if (s_back == 1){if ((key_space==1) || (key_enter==1)){showmenu();}}// show main menu page
	if (s_back == 1){if (joy_1 == 1){showmenu();}}
	if (key_ESC ==1){showmenu();}

	if (s_easy==1){if ((key_space==1) || (key_enter==1)){s_diff=0;start_level();}}
	if (s_easy==1){if (joy_1 == 1){s_diff=0;start_level();}}

	if ((s_medium==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){s_diff=1;start_level();}}
	if ((s_medium==1) && (timeran < total_secs)){if (joy_1 == 1){s_diff=1;start_level();}}

	if (s_hard==1){if ((key_space==1) || (key_enter==1)){s_diff=2;start_level();}}
	if (s_hard==1){if (joy_1 == 1){s_diff=2;start_level();}}

	wait(1);
	}
}

function move_keyboard3  // Keyboard support for SELECT TRACK page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 2) // Let KEYBOARD move it over the screen
  	{  	
	// only two items on this page

	// if up is pressed...
	if (s_back == 1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_habitat==1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=1;s_caverns=0;keysound();sleep(0.3);}};
	if (s_habitat==1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=1;s_caverns=0;keysound();sleep(0.7);}};

	if (s_safari==1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_safari==1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_galaxy==1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.3);}};
	if (s_galaxy==1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.7);}};

	if (s_blaster==1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_blaster==1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_turf==1){if (key_cuu==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=1;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_turf==1){if (joy_force.y > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=1;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	// if down or right arrow is pressed...
	if (s_habitat==1){if (key_cud==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_habitat==1){if (joy_force.y < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_caverns==1){if (key_cud==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_caverns==1){if (joy_force.y < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_roads==1){if (key_cud==1){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_roads==1){if (joy_force.y < 0){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_place==1){if (key_cud==1){MOUSE_MODE=0;s_turf=1;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_place==1){if (joy_force.y < 0){MOUSE_MODE=0;s_turf=1;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_safari==1){if (key_cud==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=1;s_caverns=0;keysound();sleep(0.3);}};
	if (s_safari==1){if (joy_force.y < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=1;s_caverns=0;keysound();sleep(0.7);}};

	// if right arrow is pressed...
	
	if (s_habitat==1){if (key_cur==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.3);}};
	if (s_habitat==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.7);}};

	if (s_caverns==1){if (key_cur==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_caverns==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_roads==1){if (key_cur==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=1;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_roads==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=1;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_safari==1){if (key_cur==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_safari==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_galaxy==1){if (key_cur==1){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_galaxy==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_blaster==1){if (key_cur==1){MOUSE_MODE=0;s_turf=1;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_blaster==1){if (joy_force.x > 0){MOUSE_MODE=0;s_turf=1;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	// if left arrow is pressed...
	
	if (s_caverns==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_caverns==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_roads==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.3);}};
	if (s_roads==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=1;keysound();sleep(0.7);}};

	if (s_place==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_place==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=0;s_place=0;s_roads=1;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_galaxy==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_galaxy==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=0;s_safari=1;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_blaster==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_blaster==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=0;s_galaxy=1;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	if (s_turf==1){if (key_cul==1){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.3);}};
	if (s_turf==1){if (joy_force.x < 0){MOUSE_MODE=0;s_turf=0;s_blaster=1;s_galaxy=0;s_safari=0;s_place=0;s_roads=0;s_habitat=0;s_back=0;s_caverns=0;keysound();sleep(0.7);}};

	//now the actions below
	if (s_back == 1){if ((key_space==1) || (key_enter==1)){showmenu();}}// show main menu page
	if (s_back == 1){if (joy_1 == 1){showmenu();}}
	if (key_ESC ==1){showmenu();}

	if (s_caverns == 1){if ((key_space==1) || (key_enter==1)){track=0;keysound();select_difficulty();}}
	if (s_caverns == 1){if (joy_1 == 1){track=0;keysound();select_difficulty();}}

	if ((s_habitat==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){track=1;keysound();select_difficulty();}}
	if ((s_habitat==1) && (timeran < total_secs)){if (joy_1 == 1){track=1;keysound();select_difficulty();}}

	if (s_roads == 1){if ((key_space==1) || (key_enter==1)){track=2;keysound();select_difficulty();}}
	if (s_roads == 1){if (joy_1 == 1){track=2;keysound();select_difficulty();}}

	if (s_place == 1){if ((key_space==1) || (key_enter==1)){track=3;keysound();select_difficulty();}}
	if (s_place == 1){if (joy_1 == 1){track=3;keysound();select_difficulty();}}

	if (s_safari == 1){if ((key_space==1) || (key_enter==1)){track=4;keysound();select_difficulty();}}
	if (s_safari == 1){if (joy_1 == 1){track=4;keysound();select_difficulty();}}

	if (s_galaxy == 1){if ((key_space==1) || (key_enter==1)){track=5;keysound();select_difficulty();}}
	if (s_galaxy == 1){if (joy_1 == 1){track=5;keysound();select_difficulty();}}

	if (s_blaster == 1){if ((key_space==1) || (key_enter==1)){track=6;keysound();select_difficulty();}}
	if (s_blaster == 1){if (joy_1 == 1){track=6;keysound();select_difficulty();}}

	if (s_turf == 1){if ((key_space==1) || (key_enter==1)){track=7;keysound();select_difficulty();}}
	if (s_turf == 1){if (joy_1 == 1){track=7;keysound();select_difficulty();}}

	wait(1);

	} // End of WHILE loop
}

function move_keyboard6  // Keyboard support for SELECT THESTORY page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 5) // Let KEYBOARD move it over the screen
  	{  	
	// only two items on this page

	// if up or left arrow is pressed...
	if (s_back == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.7);}};

	if (s_npage== 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.3);}};
	if (s_npage== 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.7);}};

	// if down or right arrow is pressed...
	if (s_back == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.7);}};

	if (s_npage== 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.3);}};
	if (s_npage== 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.7);}};

	//now the actions below
	// show main menu page
	if ((s_npage==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){random_csound();select_thestory2();}}
	if ((s_npage==1) && (timeran < total_secs)){if (joy_1 == 1){random_csound();select_thestory2();}}

	if (s_back == 1){if ((key_space==1) || (key_enter==1)){random_csound();showmenu();}}
	if (s_back == 1){if (joy_1 == 1){random_csound();showmenu();}}
	if (key_ESC ==1){showmenu();}

	wait(1);
	}
}

function move_keyboard7  // Keyboard support for SELECT THESTORY2 page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 6) // Let KEYBOARD move it over the screen
  	{  	
	// only two items on this page

	// if up or left arrow is pressed...
	if (s_back == 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.7);}};

	if (s_npage== 1){if ((key_cuu==1) || (key_cul==1)){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.3);}};
	if (s_npage== 1){if (joy_force.y > 0){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.7);}};

	// if down or right arrow is pressed...
	if (s_back == 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=0;s_npage=1;random_csound();sleep(0.7);}};

	if (s_npage== 1){if ((key_cud==1) || (key_cur==1)){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.3);}};
	if (s_npage== 1){if (joy_force.y < 0){MOUSE_MODE=0;s_back=1;s_npage=0;random_csound();sleep(0.7);}};

	//now the actions below
	// show main menu page
	if ((s_npage==1) && (timeran < total_secs)){if ((key_space==1) || (key_enter==1)){random_csound();select_thestory3();}}
	if ((s_npage==1) && (timeran < total_secs)){if (joy_1 == 1){random_csound();select_thestory3();}}

	if (s_back == 1){if ((key_space==1) || (key_enter==1)){random_csound();showmenu();}}
	if (s_back == 1){if (joy_1 == 1){random_csound();showmenu();}}
	if (key_ESC ==1){showmenu();}

	wait(1);
	}
}

function move_keyboard8  // Keyboard support for SELECT THESTORY3 page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 7) // Let KEYBOARD move it over the screen
  	{
	if (timeran < total_secs){if ((key_space==1) || (key_enter==1)){random_csound();showmenu();}}
	if (timeran < total_secs){if (joy_1 == 1){random_csound();showmenu();}}
	if (key_ESC ==1){showmenu();}
	wait(1);
	}
}

function move_keyboard9  // Keyboard support for CONTROLS page
{
var timeran;var onet;var onet2;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 8) // Let KEYBOARD move it over the screen
  	{
	// if up arrow is pressed...
	if (s_mvolume==1){if (key_cuu==1){MOUSE_MODE=0;s_back=1;s_mvolume=0;s_svolume=0;s_test=0;random_csound();sleep(0.3);}};
	if (s_mvolume==1){if (joy_force.y > 1){MOUSE_MODE=0;s_back=1;s_mvolume=0;s_svolume=0;s_test=0;random_csound();sleep(0.7);}};

	if (s_svolume==1){if (key_cuu==1){MOUSE_MODE=0;s_back=0;s_mvolume=1;s_svolume=0;s_test=0;random_csound();sleep(0.3);}};
	if (s_svolume==1){if (joy_force.y > 1){MOUSE_MODE=0;s_back=0;s_mvolume=1;s_svolume=0;s_test=0;random_csound();sleep(0.7);}};

	if (s_test == 1){if (key_cuu==1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=1;s_test=0;random_csound();sleep(0.3);}};
	if (s_test == 1){if (joy_force.y > 1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=1;s_test=0;random_csound();sleep(0.7);}};

	if (s_back == 1){if (key_cuu==1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=0;s_test=1;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y > 1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=0;s_test=1;random_csound();sleep(0.7);}};

	// if down arrow is pressed...
	if (s_mvolume==1){if (key_cud==1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=1;s_test=0;random_csound();sleep(0.3);}};
	if (s_mvolume==1){if (joy_force.y < -1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=1;s_test=0;random_csound();sleep(0.7);}};

	if (s_svolume==1){if (key_cud==1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=0;s_test=1;random_csound();sleep(0.3);}};
	if (s_svolume==1){if (joy_force.y < -1){MOUSE_MODE=0;s_back=0;s_mvolume=0;s_svolume=0;s_test=1;random_csound();sleep(0.7);}};

	if (s_test == 1){if (key_cud==1){MOUSE_MODE=0;s_back=1;s_mvolume=0;s_svolume=0;s_test=0;random_csound();sleep(0.3);}};
	if (s_test == 1){if (joy_force.y < -1){MOUSE_MODE=0;s_back=1;s_mvolume=0;s_svolume=0;s_test=0;random_csound();sleep(0.7);}};

	if (s_back == 1){if (key_cud==1){MOUSE_MODE=0;s_back=0;s_mvolume=1;s_svolume=0;s_test=0;random_csound();sleep(0.3);}};
	if (s_back == 1){if (joy_force.y < -1){MOUSE_MODE=0;s_back=0;s_mvolume=1;s_svolume=0;s_test=0;random_csound();sleep(0.7);}};

	//now the actions below
	// show main menu page
	if (s_test==1){if ((key_space==1) || (key_enter==1)){random_csound();wait(1);}}
	if (s_test==1){if (joy_1 == 1){random_csound();wait(1);}}

	if (s_back==1){if ((key_space==1) || (key_enter==1)){random_csound();showmenu();}}
	if (s_back==1){if (joy_1 == 1){random_csound();showmenu();}}
	if (key_ESC ==1){showmenu();}

	// *** The code below is for keyboard support for the sliders on the CONTROL page
	if (s_svolume==1)
		{
			if ((key_cul==1) || (joy_force.x < 0))
			{
			// Below 2 lines are in case user selects mouse first and then keyboard
			if (MOUSE_MODE==2){if(onet2==0){onet2=1;sliderbox2.pos_x = 390;sound_vol=100;}}
			MOUSE_MODE=0;menu_page8.visible=off;sliderbox2.visible=on;sliderbox.visible=on;

			if (sliderbox2.pos_x > 289){sliderbox2.pos_x -= 1;sound_vol -=1;}
			}
		}
	
	if (s_svolume==1)
		{
			if ((key_cur==1) || (joy_force.x > 0))
			{
			// Below 2 lines are in case user selects mouse first and then keyboard
			if (MOUSE_MODE==2){if(onet2==0){onet2=1;sliderbox2.pos_x = 390;sound_vol=100;}}
			MOUSE_MODE=0;menu_page8.visible=off;sliderbox2.visible=on;sliderbox.visible=on;

			if (sliderbox2.pos_x < 391){sliderbox2.pos_x += 1;sound_vol +=1;}
			}
		}

	if ((s_mvolume==1) && (timeran < total_secs))
		{
			if ((key_cul==1) || (joy_force.x < 0))
			{
			// Below 2 lines are in case user selects mouse first and then keyboard
			if (MOUSE_MODE==2){if(onet==0){onet=1;sliderbox.pos_x = 390;midi_vol=100;}}
			MOUSE_MODE=0;menu_page8.visible=off;sliderbox.visible=on;sliderbox2.visible=on;

			if (sliderbox.pos_x > 289){sliderbox.pos_x -= 1;midi_vol -=1;}
			}
		}
	
	if ((s_mvolume==1) && (timeran < total_secs))
		{
			if ((key_cur==1) || (joy_force.x > 0))
			{
			// Below 2 lines are in case user selects mouse first and then keyboard
			if (MOUSE_MODE==2){if(onet==0){onet=1;sliderbox.pos_x = 390;midi_vol=100;}}
			MOUSE_MODE=0;menu_page8.visible=off;sliderbox.visible=on;sliderbox2.visible=on;

			if (sliderbox.pos_x < 391){sliderbox.pos_x += 1;midi_vol +=1;}
			}
		}
	wait(1);
	}
}
function move_keyboard10  // Keyboard support for SELECT CREDITS page
{
var timeran;
timeran=total_secs + 1;// wait 1 second before doing anything
while (menupage == 10) // Let KEYBOARD move it over the screen
  	{
	if (timeran < total_secs){if ((key_space==1) || (key_enter==1)){random_csound();showmenu();}}
	if (timeran < total_secs){if (joy_1 == 1){random_csound();showmenu();}}
	if (key_ESC ==1){showmenu();}
	wait(1);
	}
}

function animate_track_hannah
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	hannah_logo.pan=200;
	hannah_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){hannah_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){hannah_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((hannah_logo.pan > 277) || (hannah_logo.pan < 133)){hannah_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(hannah_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	hannah_logo.visible=off;
}
function animate_track_cain
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	cain_logo.pan=200;
	cain_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){cain_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){cain_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((cain_logo.pan > 277) || (cain_logo.pan < 133)){cain_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(cain_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	cain_logo.visible=off;
}
function animate_track_rahab
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	rahab_logo.pan=200;
	rahab_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){rahab_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){rahab_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((rahab_logo.pan > 277) || (rahab_logo.pan < 133)){rahab_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(rahab_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	rahab_logo.visible=off;
}

function animate_track_pontious
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	pontious_logo.pan=200;
	pontious_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){pontious_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){pontious_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((pontious_logo.pan > 277) || (pontious_logo.pan < 133)){pontious_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(pontious_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	pontious_logo.visible=off;
}

function animate_track_seth
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	seth_logo.pan=200;
	seth_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){seth_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){seth_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((seth_logo.pan > 277) || (seth_logo.pan < 133)){seth_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(seth_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	seth_logo.visible=off;
}

function animate_track_beth
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	beth_logo.pan=200;
	beth_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){beth_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){beth_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((beth_logo.pan > 277) || (beth_logo.pan < 133)){beth_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(beth_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	beth_logo.visible=off;
}

function animate_track_gad
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	gad_logo.pan=200;
	gad_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){gad_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){gad_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((gad_logo.pan > 277) || (gad_logo.pan < 133)){gad_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(gad_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	gad_logo.visible=off;
}

function animate_track_tamar
{
	var character_animate;var random_pan=100;var panme=0;var rpan;

	tamar_logo.pan=200;
	tamar_logo.visible=on;

	var timeran;var onet=0;
	timeran=total_secs + 1;

	while (menupage == 2)
	{
		if ((timeran == total_secs) && (onet==0))// Generate random number 0-200  30 + random(30)
   {onet=1;random_pan = int(random(200));timeran=total_secs + 2;onet=0;rpan = 3 + random(7);}   

   if (random_pan < 50){while ((menupage == 2) && (panme < 33)){tamar_logo.pan += rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
   if (random_pan > 150){while ((menupage == 2) && (panme < 33)){tamar_logo.pan -= rpan * time;panme += 1;wait(1);}panme=0;random_pan=100;}
		// Reset pan if he turns around...
	if ((tamar_logo.pan > 277) || (tamar_logo.pan < 133)){tamar_logo.pan=200;}

		character_animate +=time*23;     
		ent_animate(tamar_logo,"run",character_animate,ANM_CYCLE );
	if (character_animate > 99){character_animate=0;}
	wait(1);
	}// while.
	tamar_logo.visible=off;
}

function select_track  // PAGE 2  SELECT TRACK PAGE!!!
{
menupage=2;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page1.visible=off;// turn off mouse support for page one
wait(3);
menu_page2.visible=on;

creaturetext.string = selecttrack;

but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;
sel_hannah.visible=off;   // Hannah text
sel_cain.visible=off;     // Cain text
sel_rahab.visible=off;    // Rahab text
sel_pontious.visible=off; // Pontious text
sel_seth.visible=off;
sel_bethany.visible=off;
sel_eli.visible=off;
sel_leah.visible=off;

hannahtext.visible=off;
caintext.visible=off;
pontioustext.visible=off;
rahabtext.visible=off;
sethtext.visible=off;
bethanytext.visible=off;
elitext.visible=off;
leahtext.visible=off;

sel_teacher.visible=off;  // creature character descriptions
sel_adventurer.visible=off;
sel_viking.visible=off;
sel_entertainer.visible=off;
sel_swimchamp.visible=off;
sel_courageous.visible=off;
sel_warrior.visible=off;
sel_lovely.visible=off;

					 // play the GOD sound...
if (playertype==0){animate_track_hannah();snd_play(godhannah,70,0);hannah_logo.tilt= -13;hannah_logo.x=777;hannah_logo.y=330;hannah_logo.pan=200;hannah_logo.z=220;}
if (playertype==1){animate_track_rahab();snd_play(godrahab,70,0);rahab_logo.tilt= -13;rahab_logo.x=777;rahab_logo.y=330;rahab_logo.pan=200;rahab_logo.z=220;}
if (playertype==2){animate_track_pontious();snd_play(godpontious,70,0);pontious_logo.tilt= -7;pontious_logo.x=777;pontious_logo.y=330;pontious_logo.pan=200;pontious_logo.z=220;}
if (playertype==3){animate_track_cain();snd_play(godcain,70,0);cain_logo.tilt= -7;cain_logo.x=750;cain_logo.y=330;cain_logo.pan=200;cain_logo.z=220;}
if (playertype==4){animate_track_seth();snd_play(godseth,70,0);seth_logo.tilt= -7;seth_logo.x=750;seth_logo.y=330;seth_logo.pan=200;seth_logo.z=220;}
if (playertype==5){animate_track_beth();snd_play(godbeth,70,0);beth_logo.tilt= -7;beth_logo.x=750;beth_logo.y=330;beth_logo.pan=200;beth_logo.z=220;}
if (playertype==6){animate_track_gad();snd_play(godgad,70,0);gad_logo.tilt= -7;gad_logo.x=750;gad_logo.y=330;gad_logo.pan=200;gad_logo.z=220;}
if (playertype==7){animate_track_tamar();snd_play(godtamar,70,0);tamar_logo.tilt= -7;tamar_logo.x=750;tamar_logo.y=330;tamar_logo.pan=200;tamar_logo.z=220;}



sel_hannah.string=selecthabitat;
sel_cain.string = selectcavern;
sel_rahab.string = selectresort;
sel_pontious.string = selectpathways;
sel_seth.string = selectstreams;
sel_bethany.string = selectbushes;
sel_eli.string = selectexpressway;
sel_leah.string = selectlawns;

sel_hannah.pos_y=270;sel_cain.pos_y=270;sel_rahab.pos_y=270;sel_pontious.pos_y=270;
sel_seth.pos_y=520;sel_bethany.pos_y=520;sel_eli.pos_y=520;sel_leah.pos_y=520;

sel_hannah.visible=on;
sel_cain.visible=on;
sel_rahab.visible=on;
sel_pontious.visible=on;
sel_seth.visible=on;
sel_bethany.visible=on;
sel_eli.visible=on;
sel_leah.visible=on;

showhabitat.visible=on;

showcavern.pos_x=333;showcavern.pos_y=310;
showcavern.visible=on; // show cains caverns bitmap
showresort.visible=on;
showpathways.visible=on;

showstreams.pos_x=73;showstreams.pos_y=555;
showstreams.visible=on;
showbushes.visible=on;
showexpanse.visible=on;
showlawns.visible=on;

s_safari=0;s_place=0;s_roads=0;s_habitat=1;s_caverns=0;
s_galaxy=0;s_blaster=0;s_turf=0;
s_back=0; // default selection

move_keyboard3(); // keyboard support for SELECT TRACK page

hannahtext.visible=off;caintext.visible=off;pontioustext.visible=off;
rahabtext.visible=off;sethtext.visible=off;bethanytext.visible=off;
elitext.visible=off;leahtext.visible=off;

while (menupage == 2) // while SELECT TRACK page is displayed!
	{
	// dont ask me why, but have to put in loop below.
	hannahtext.visible=off;caintext.visible=off;pontioustext.visible=off;
	rahabtext.visible=off;sethtext.visible=off;bethanytext.visible=off;
	elitext.visible=off;leahtext.visible=off;

	//creaturetext.visible=on;startback.visible=on;sel_hannah.visible=on;
	if (playertype==0){hannah_logo.visible=on;}
	if (playertype==1){rahab_logo.visible=on;}
	if (playertype==2){pontious_logo.visible=on;}
	if (playertype==3){cain_logo.visible=on;}
	if (playertype==4){seth_logo.visible=on;}
	if (playertype==5){beth_logo.visible=on;}
	if (playertype==6){gad_logo.visible=on;}
	if (playertype==7){tamar_logo.visible=on;}

	//if (s_caverns == 1){but7.pos_X=60;but7.pos_y=290;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}


	// complete version below
	if (s_habitat== 1){but7.pos_X=60;but7.pos_y=290;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_caverns== 1){but7.pos_X=320;but7.pos_y=290;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_roads== 1){but7.pos_X=560;but7.pos_y=290;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_place== 1){but7.pos_X=800;but7.pos_y=290;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}

	if (s_safari== 1){but7.pos_X=60;but7.pos_y=538;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_galaxy== 1){but7.pos_X=320;but7.pos_y=538;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_blaster== 1){but7.pos_X=560;but7.pos_y=538;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}
	if (s_turf== 1){but7.pos_X=800;but7.pos_y=538;but7.visible=on;sleep (0.5);but7.visible=off;sleep(0.5);}	

	if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	
	wait(1);
	}
menu_page2.visible=off;
showcavern.visible=off;
if (playertype==0){hannah_logo.visible=off;}
if (playertype==1){rahab_logo.visible=off;}
if (playertype==2){pontious_logo.visible=off;}
if (playertype==3){cain_logo.visible=off;}
if (playertype==4){seth_logo.visible=off;}
if (playertype==5){beth_logo.visible=off;}
if (playertype==6){gad_logo.visible=off;}
if (playertype==7){tamar_logo.visible=off;}

sel_cain.visible=off;
showcavern.visible=off;
showlawns.visible=off;
showresort.visible=off;
}

function menu_creatures3 // animation creature support for page 3
{
var character_animate;

if (playertype==0){hannah_logo.X=200;hannah_logo.Y=50;hannah_logo.z= -30;hannah_logo.pan=170;hannah_logo.visible=on;}
if (playertype==1){rahab_logo.X=200;rahab_logo.Y=50;rahab_logo.z= -30;rahab_logo.pan=170;rahab_logo.visible=on;}
if (playertype==2){pontious_logo.X=200;pontious_logo.Y=50;pontious_logo.z= -30;pontious_logo.pan=170;pontious_logo.visible=on;}
if (playertype==3){cain_logo.X=200;cain_logo.Y=50;cain_logo.z= -30;cain_logo.pan=170;cain_logo.visible=on;}
if (playertype==4){seth_logo.X=200;seth_logo.Y=50;seth_logo.z= -30;seth_logo.pan=170;seth_logo.visible=on;}
if (playertype==5){beth_logo.X=200;beth_logo.Y=50;beth_logo.z= -30;beth_logo.pan=170;beth_logo.visible=on;}

while (menupage == 3) // while SELECT DIFFICULTY page is displayed!
	{ 
	character_animate += 3 * time;
	if (playertype==0){hannah_logo.visible=on;ent_animate(hannah_logo,"walk",character_animate, ANM_CYCLE);}
 	if (playertype==1){rahab_logo.visible=on;ent_animate(rahab_logo,"walk",character_animate, ANM_CYCLE);}	
	if (playertype==2){pontious_logo.visible=on;ent_animate(pontious_logo,"walk",character_animate, ANM_CYCLE);}	
	if (playertype==3){cain_logo.visible=on;ent_animate(cain_logo,"walk",character_animate, ANM_CYCLE);}	
	if (playertype==4){seth_logo.visible=on;ent_animate(seth_logo,"walk",character_animate, ANM_CYCLE);}
	if (playertype==5){beth_logo.visible=on;ent_animate(beth_logo,"walk",character_animate, ANM_CYCLE);}
	wait(1);
	}
hannah_logo.visible=off;cain_logo.visible=off;rahab_logo.visible=off;pontious_logo.visible=off;
seth_logo.visible=off;beth_logo.visible=off;
}

function menu_animation3 // animation support for page 5 STORY
{
var dir=0; // for ark
var dir2=0;// for bible

ark_pic.alpha=0; // initialize
while (menupage == 5) // while SELECT STORY page is displayed!
	{ 
   	if ((dir==0) && (ark_pic.alpha < 100))
		{
		ark_pic.alpha += 1 * time;
		if (ark_pic.alpha > 93){dir=1;}
		}
		if ((dir==1) && (ark_pic.alpha > 0))
		{
		ark_pic.alpha -= 1 * time;
		if (ark_pic.alpha < 3){dir=0;}
		}

		if ((dir==0) && (bible_logo.roll < 15))
		{
		bible_logo.roll += 1 * time;
		if (bible_logo.roll < 13){dir2=1;}
		}
 		if ((dir==1) && (bible_logo.roll > -15))
		{
		bible_logo.roll -= 1 * time;
		if (bible_logo.roll > -13){dir2=0;}
		}


	wait(1);
	}// End of WHILE loop
ark_pic.visible=off; // Ark picture
bible_logo.visible=off;
wait(3);
}

function menu_animation4 // animation support for page 6 STORY
{
var character_animate;
while (menupage == 6) // while SELECT STORY2 page is displayed!
	{  
	character_animate += 3 * time;
	ent_animate(hannah_logo,"walk",character_animate, ANM_CYCLE);
	ent_animate(cain_logo,"stand",character_animate, ANM_CYCLE);
	wait(1);
	}
}

function menu_animation5 // animation support for page 7 STORY3
{
var character_animate;
var dir=0;
var timeran;
var timeran2;
var spintime;
var onet=0;
var spintrig;

timeran=total_secs + 5;// 5 seconds

cain_logo.visible=on;cain_logo.pan=180;
cain_logo.x= 1200;cain_logo.y= 210;cain_logo.z= -450;

hannah_logo.visible=on;hannah_logo.pan=180;
hannah_logo.x= 1200;hannah_logo.y= -210;hannah_logo.z= -450;

rahab_logo.visible=on;rahab_logo.pan=180;
rahab_logo.x= 1200;rahab_logo.y= -70;rahab_logo.z= -450;

pontious_logo.visible=on;pontious_logo.pan=180;
pontious_logo.x= 1200;pontious_logo.y= 70;pontious_logo.z= -450;

beth_logo.visible=on;beth_logo.pan=180;
beth_logo.x= 1200;beth_logo.y= 350;beth_logo.z= -450;

seth_logo.visible=on;seth_logo.pan=180;
seth_logo.x= 1200;seth_logo.y= -350;seth_logo.z= -450;

while (menupage == 7) // while SELECT STORY3 page is displayed!
	{ 
	if ((timeran < total_secs) && (onet==0))
		{
		onet=1; // disable
		if (random(1) > 0.5){dir=0;}else {dir=1;} // change direction randomly
		spintime=int(random(13)); // 0-12
		timeran=total_secs + spintime;
		timeran2=total_secs + 1; // 1 second spin only
		spintrig=1; // Trigger the spinning
		onet=0; // enable
		}
	if ((dir==0) && (spintrig==1)){hannah_logo.pan += 37 * time;rahab_logo.pan += 37 * time;pontious_logo.pan += 37 * time;cain_logo.pan += 37 * time;beth_logo.pan += 37 * time;seth_logo.pan += 37 * time;}
	if ((dir==1) && (spintrig==1)){hannah_logo.pan -= 37 * time;rahab_logo.pan -= 37 * time;pontious_logo.pan -= 37 * time;cain_logo.pan -= 37 * time;beth_logo.pan -= 37 * time;seth_logo.pan -= 37 * time;}

	if (timeran2 < total_secs){spintrig=0;timeran2=total_secs + 1;}	

	if (spintrig==0)
		{	
		cain_logo.pan=180;pontious_logo.pan=180;rahab_logo.pan=180;hannah_logo.pan=180;
		beth_logo.pan=180;seth_logo.pan=180;
		character_animate += 2 * time;
		ent_animate(hannah_logo,"dance",character_animate, ANM_CYCLE);
		ent_animate(cain_logo,"dance",character_animate, ANM_CYCLE);
		ent_animate(pontious_logo,"dance",character_animate, ANM_CYCLE);
		ent_animate(rahab_logo,"dance",character_animate, ANM_CYCLE);
		ent_animate(seth_logo,"dance",character_animate, ANM_CYCLE);
		ent_animate(beth_logo,"dance",character_animate, ANM_CYCLE);
		}
	wait(1);
	}
seth_logo.visible=off;seth_logo.visible=off;
}


function select_difficulty  // PAGE 3  SELECT DIFFICULTY PAGE!!!
{
//track=0 = CAINS CAVERNS, track=1 = HANNAHS HABITAT, ect.

menupage=3;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page2.visible=off;
menu_page3.visible=on; // mouse support

starteasy.visible=on;
startmedium.visible=on;
starthard.visible=on;
startback.visible=on; // Menu BACK button text

hannahtext.visible=off;caintext.visible=off;pontioustext.visible=off;
rahabtext.visible=off;sethtext.visible=off;bethanytext.visible=off;
elitext.visible=off;leahtext.visible=off;

creaturetext.string = selectdiff;

but5.visible=off;but7.visible=off;


sel_hannah.visible=off;   // Hannah text
sel_cain.visible=off;     // Cain text
sel_rahab.visible=off;    // Rahab text
sel_pontious.visible=off; // Pontious text
sel_seth.visible=off;
sel_bethany.visible=off;
sel_eli.visible=off;
sel_leah.visible=off;

sel_cain.visible=off;
showcavern.visible=off;
showlawns.visible=off;
//notsharepic.visible=off;
showhabitat.visible=off;
showresort.visible=off;
showpathways.visible=off;

showstreams.visible=off;
showbushes.visible=off;
showexpanse.visible=off;

s_easy=0;s_medium=1;s_hard=0;s_back=0; // default

move_keyboard4(); // keyboard support for SELECT DIFFICULTY page
menu_creatures3();// animation support for SELECT DIFFICULTY page

while (menupage == 3) // while SELECT DIFFICULTY page is displayed!
	{ 
	but7.visible=off; // make sure it stays off!!!  :-0

	if (s_easy == 1){but5.pos_X=560;but5.pos_y=338;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	if (s_medium==1){but4.pos_X=530;but4.pos_y=438;but4.visible=on;sleep (0.5);but4.visible=off;sleep(0.5);}
	if (s_hard == 1){but5.pos_X=560;but5.pos_y=540;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}

	wait(1);
	}
menu_page3.visible=off;
creaturetext.visible=off;startback.visible=off;showcavern.visible=off;
if (playertype==0){hannah_logo.visible=off;}
if (playertype==1){rahab_logo.visible=off;}
if (playertype==2){pontious_logo.visible=off;}
if (playertype==3){cain_logo.visible=off;}
if (playertype==4){seth_logo.visible=off;}

sel_cain.visible=off;
showcavern.visible=off;
showlawns.visible=off;
//notsharepic.visible=off;
}

function select_thestory  // PAGE 5  -THE STORY- PAGE!!!
{

menupage=5;// main menu is page 5, START RACE or SELECT CREATURE is on page 1
menu_page0.visible=off;
menu_page5.visible=on; // mouse support

hannah_logo.visible=off;
rahab_logo.visible=off;
menutext1.visible=off; // the zoo race
noah_logo.visible=off;
shem_logo.visible=off;
ham_logo.visible=off;
japeth_logo.visible=off;
//creaturetext.string = selectdiff;
creaturetext.string = thestory;
creaturetext.pos_y=50;
creaturetext.visible=on;

menutext2.visible=off; // noahs adventures 2
but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;

ark_pic.pos_x=330;ark_pic.pos_y=380;
ark_pic.visible=on; // Ark picture

bible_logo.y=150;bible_logo.z=110;
bible_logo.visible=on;


// Turn on the texts below
bible_story1.visible=on; // The biblical story
bible_story2.visible=on; // The earth was corrupt
bible_story3.visible=on; // Genesis 6:11
bible_story4.visible=on; // Now the earth was corrupt in God's sight
bible_story5.visible=on; // And God saw the earth, and behold
bible_story6.visible=on; // way on the earth. And God said to Noah
bible_story7.visible=on; // for the earth is filled with violence through them
bible_story8.visible=on; // God tells Noah to build an ark, because
bible_story9.visible=on; // GENESIS 6:14-19
bible_story10.visible=on;// Make yourself an ark
bible_story11.visible=on;// with pitch. This is
bible_story12.visible=on;// 50 cubits, and its height
bible_story13.visible=on;// above, and set the door
bible_story14.visible=on;// decks. For behold, I will
bible_story15.visible=on;// which is the breath of life
bible_story16.visible=on;// But I will establish
bible_story17.visible=on;// wife, and your sons'
bible_story18.visible=on;// bring two of every sort
bible_story19.visible=on;// the great flood storm comes


nextpage.visible=on;  // Menu NEXT PAGE button text
startback.visible=on; // Menu BACK button text
s_back=0;s_npage=1;   // default

move_keyboard6(); // keyboard support for SELECT THESTORY page
menu_animation3();// animation support for SELECT THESTORY page

while (menupage == 5) // while SELECT THESTORY page is displayed!
	{	
	if (s_npage== 1){but2.pos_X=885;but2.pos_y=730;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
	if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	wait(1);
	}
bible_story1.visible=off; // The biblical story
bible_story2.visible=off; // The earth was corrupt
bible_story3.visible=off; // Genesis 6:11
bible_story4.visible=off; // Now the earth was corrupt in God's sight
bible_story5.visible=off; // And God saw the earth, and behold
bible_story6.visible=off; // way on the earth. And God said to Noah
bible_story7.visible=off; // for the earth is filled with violence through them
bible_story8.visible=off; // God tells Noah to build an ark, because
bible_story9.visible=off; // GENESIS 6:14-19
bible_story10.visible=off;// Make yourself an ark
bible_story11.visible=off;// with pitch. This is
bible_story12.visible=off;// 50 cubits, and its height
bible_story13.visible=off;// above, and set the door
bible_story14.visible=off;// decks. For behold, I will
bible_story15.visible=off;// which is the breath of life
bible_story16.visible=off;// But I will establish
bible_story17.visible=off;// wife, and your sons'
bible_story18.visible=off;// bring two of every sort
bible_story19.visible=off;
creaturetext.visible=off;
}

function select_thestory2  // PAGE 6  -THE STORY2- PAGE!!!
{

menupage=6;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page5.visible=off;
menu_page6.visible=on; // mouse support


creaturetext.visible=off;

but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

ark_pic.visible=off; // Ark picture
bible_logo.visible=off;

// Turn off the texts below
bible_story1.visible=off; // The biblical story
bible_story2.visible=off; // The earth was corrupt
bible_story3.visible=off; // Genesis 6:11
bible_story4.visible=off; // Now the earth was corrupt in God's sight
bible_story5.visible=off; // And God saw the earth, and behold
bible_story6.visible=off; // way on the earth. And God said to Noah
bible_story7.visible=off; // for the earth is filled with violence through them
bible_story8.visible=off; // God tells Noah to build an ark, because
bible_story9.visible=off; // GENESIS 6:14-19
bible_story10.visible=off;// Make yourself an ark
bible_story11.visible=off;// with pitch. This is
bible_story12.visible=off;// 50 cubits, and its height
bible_story13.visible=off;// above, and set the door
bible_story14.visible=off;// decks. For behold, I will
bible_story15.visible=off;// which is the breath of life
bible_story16.visible=off;// But I will establish
bible_story17.visible=off;// wife, and your sons'
bible_story18.visible=off;// bring two of every sort
bible_story19.visible=off;// the great flood storm comes

bible_story20.visible=on; // THE GREAT STORM
bible_story21.visible=on; // GENESIS 7:17-21
bible_story22.visible=on; // The flood continued
bible_story23.visible=on;
bible_story24.visible=on;
bible_story25.visible=on;
bible_story26.visible=on;
bible_story27.visible=on;
bible_story28.visible=on;

bible_story29.visible=on;// The flood ends and Noah is saved
bible_story30.visible=on;
bible_story31.visible=on;
bible_story32.visible=on;
bible_story33.visible=on;
bible_story34.visible=on;
bible_story35.visible=on;
bible_story36.visible=on;

bible_story37.visible=on;
bible_story38.visible=on;
bible_story39.visible=on;//are you saved?
bible_story40.visible=on;
bible_story41.visible=on;
bible_story42.visible=on;// John 3:16
bible_story43.visible=on;
bible_story44.visible=on;
bible_story45.visible=on;
bible_story46.visible=on;

cross.visible=on; // cross bitmap

cain_logo.visible=on;
cain_logo.x= 1000;cain_logo.y= 37;cain_logo.z=80;
cain_logo.pan=280;

hannah_logo.visible=on;
hannah_logo.x= 1000;hannah_logo.y= -270;hannah_logo.z=80;
hannah_logo.pan=280;

s_back=0;s_npage=1;   // default

move_keyboard7(); // keyboard support for SELECT THESTORY2 page
menu_animation4();// animation support for SELECT THESTORY2 page

while (menupage == 6) // while SELECT THESTORY2 page is displayed!
	{	
	if (s_npage== 1){but2.pos_X=885;but2.pos_y=730;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
	if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	wait(1);
	}
bible_story20.visible=off; // THE GREAT STORM
bible_story21.visible=off; // GENESIS 7:17-21
bible_story22.visible=off; // The flood continued
bible_story23.visible=off;
bible_story24.visible=off;
bible_story25.visible=off;
bible_story26.visible=off;
bible_story27.visible=off;
bible_story28.visible=off;

bible_story29.visible=off;// The flood ends and Noah is saved
bible_story30.visible=off;
bible_story31.visible=off;
bible_story32.visible=off;
bible_story33.visible=off;
bible_story34.visible=off;
bible_story35.visible=off;
bible_story36.visible=off;

bible_story37.visible=off;
bible_story38.visible=off;
bible_story39.visible=off;//are you saved?
bible_story40.visible=off;
bible_story41.visible=off;
bible_story42.visible=off;// John 3:16
bible_story43.visible=off;
bible_story44.visible=off;
bible_story45.visible=off;
bible_story46.visible=off;
cross.visible=off;
}

function select_thestory3  // PAGE 7  -THE STORY3- PAGE!!!
{

menupage=7;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page6.visible=off;
menu_page7.visible=on; // mouse support

creaturetext.visible=off;

but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

// Turn off the texts below

bible_story20.visible=off; // THE GREAT STORM
bible_story21.visible=off; // GENESIS 7:17-21
bible_story22.visible=off; // The flood continued
bible_story23.visible=off;
bible_story24.visible=off;
bible_story25.visible=off;
bible_story26.visible=off;
bible_story27.visible=off;
bible_story28.visible=off;

bible_story29.visible=off;// The flood ends and Noah is saved
bible_story30.visible=off;
bible_story31.visible=off;
bible_story32.visible=off;
bible_story33.visible=off;
bible_story34.visible=off;
bible_story35.visible=off;
bible_story36.visible=off;

bible_story37.visible=off;
bible_story38.visible=off;
bible_story39.visible=off;//are you saved?
bible_story40.visible=off;
bible_story41.visible=off;
bible_story42.visible=off;// John 3:16
bible_story43.visible=off;
bible_story44.visible=off;
bible_story45.visible=off;
bible_story46.visible=off;

cross.visible=off; // cross bitmap

bible_story47.visible=on; // Romans 5:8-11\nBut God shows
bible_story48.visible=on;
bible_story49.visible=on;
bible_story50.visible=on;
bible_story51.visible=on;
bible_story52.visible=on;

bible_story53.visible=on; // The game story
bible_story54.visible=on;
bible_story55.visible=on;


ark_pic.alpha=70;
ark_pic.pos_x=130;ark_pic.pos_y=190;
ark_pic.visible=on; // Ark picture
nextpage.visible=off;

s_npage=1;   // default - do this to prevent immediate exit

move_keyboard8(); // keyboard support for SELECT THESTORY3 page
menu_animation5();// animation support for SELECT THESTORY3 page

while (menupage == 7) // while SELECT THESTORY3 page is displayed!
	{	
	but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);
	wait(1);
	}
bible_story47.visible=off; // Romans 5:8-11\nBut God shows
bible_story48.visible=off;
bible_story49.visible=off;
bible_story50.visible=off;
bible_story51.visible=off;
bible_story52.visible=off;

bible_story53.visible=off; // The game story
bible_story54.visible=off;
bible_story55.visible=off;
ark_pic.visible=off;
}

function select_controls
{
menupage=8;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page0.visible=off;

noah_logo.visible=off;
shem_logo.visible=off;
ham_logo.visible=off;
japeth_logo.visible=off;
cain_logo.visible=off;
pontious_logo.visible=off;
menutext1.visible=off; // the zoo race

creaturetext.string = selectcontrols;
creaturetext.pos_y=100;
creaturetext.visible=on;

menutext2.visible=off; // noahs adventures 2
but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;

musicvolume.visible=on; // texts
soundvolume.visible=on;
testsound.visible=on;
startback.visible=on; // Menu BACK button text

midi_vol=100; // Keep this here for initialization of bitmaps - FOR KEYBOARD SUPPORT
sound_vol=100; // Keep this here for initialization of bitmaps

menu_page9.visible=on; // Draw the blue-green lines and the digits variables

// If mouse enabled, then display mouse sliders.  If not, then emulate with another bitmap
if (mouse_mode==2){menu_page8.visible=on;}// mouse support

sliderbox.pos_x=390;sliderbox.pos_y=274;sliderbox2.pos_x=390;sliderbox2.pos_y=474;
// this is the white box for keyboard support!
if (mouse_mode==0){sliderbox.visible=on;sliderbox2.visible=on;} //only show it in keyboard mode

keyboard.visible=on; // Keyboard bitmap
keyboard2.visible=on;
ctrl.visible=on;
keypg.visible=on;
pg.visible=on;
keyboard3.visible=on;
spce.visible=on;
keyboard4.visible=on;
escapes.visible=on;
race_ctrls.visible=on; // RACE CONTROLS TEXT
keyboard5.visible=on;
arrows.visible=on;

keyf1.visible=on;
f1_text.visible=on;
// MODDED
text_debug.visible = on;
// END OF MODDED
s_back=0;s_mvolume=1;s_svolume=0;s_test=0;  // default

move_keyboard9(); // keyboard support for CONTROLS page

while (menupage == 8) // while SELECT THESTORY page is displayed!
	{	
	if (s_test == 1){but2.pos_X=267;but2.pos_y=530;but2.visible=on;sleep (0.5);but2.visible=off;sleep(0.5);}
	if (s_svolume==1){but10.pos_X=255;but10.pos_y=457;but10.visible=on;sleep (0.5);but10.visible=off;sleep(0.5);}
	if (s_mvolume==1){but10.pos_X=255;but10.pos_y=257;but10.visible=on;sleep (0.5);but10.visible=off;sleep(0.5);}
	if (s_back == 1){but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);}
	wait(1);
	}
user_mus_vol=midi_vol; // load variables
user_snd_vol=sound_vol;// load variables

keyf1.visible=off;
f1_text.visible=off;
// MODDED
text_debug.visible = off;
// END OF MODDED
}

//***************************************//
//******** 	CREDITS MENU BELOW  *********//
//***************************************//

function credit_animation
{
// *** These variables below store the original Y position values of each line. ***
// *** Just using already established variables to save memory here ***



// Reserve variables below to use, in case updated of credits is needed
//var c2_eat=0;var c3_eat=0;var c4_eat=0;



creaturetext.pos_y=750;

code.pos_y=810;

//string p_credits ="PROGRAMMING:";
program.pos_y=850;

//string p_credits2 ="Lead game programming by Randall Alaimo";
program2.pos_y=865;

// Shader Programming by Taco Cohen
program3.pos_y=885;

//string p_models ="CREATURE MODELS:";
models.pos_y=950;

//string p_models2 ="Noah and all animal models created by Edin BLATTSALAT Razman";
models2.pos_y=965;
models6.pos_y=985;//Tamar the tiger by Dan Silverman



showcavern.pos_y=1035;
showcavern.pos_x=170;// LEVEL BITMAP


//string p_levels ="LEVEL DESIGN:";
levels.pos_y=1060;

//string p_levels2 ="Art Level Design by Jason NITRO Dube and Randall Alaimo";
levels2.pos_y=1085;

// Additional level design by Steven Davis
levels3.pos_y=1105;


//string p_models3 ="OTHER MODELS:";
models3.pos_y=1170;


//string p_models4 ="Ham,Shem and Japeth models by Marek Eby";
models4.pos_y=1195;



models5.pos_y=1215; // cannon model

notes.pos_y=1260;


//string p_music ="MUSIC:";
music.pos_y=1280;

//string p_music3 ="All female lead vocals By Tiffany Casto - http://www.purevocals.org";
music3.pos_y=1300;

//string p_music4 ="Vocals on THE INSIDE by Ian Brough";
music4.pos_y=1320;

// Vocals on NOAH'S STORY by Tom Solanto
music5.pos_y=1340;

// Vocals on THE NAME OF THE LORD by Don Shortslef
music6.pos_y=1360;

//string p_music2 ="All music written by Randall Alaimo Copyright � 2005 - Noah's Zoo Songs";
music2.pos_y=1380;


//string p_other ="OTHER CREDITS:";
other.pos_y=1430;

//string p_other2 ="Scripture quotations are from The Holy Bible, English Standard Version,";
other2.pos_y=1450;


//string p_other3 ="copyright � 2001 by Crossway Bibles, a division of Good News Publishers.";
other3.pos_y=1470;

//string p_other4 ="Used by permission. All rights reserved.";
other4.pos_y=1490;

//string p_other6 ="Special thanks to Dan Olds for inspiration -  http://www.oursalvation.com";
other6.pos_y=1525;

//string p_other5 ="Additional Designs: GraFix DESIGN interactive - http://www.grafix-design.de";
other5.pos_y=1560;

other7.pos_y=1595; // 35
other8.pos_y=1630; // 35
other9.pos_y=1665; // 35


// PRODUCTION
other40.pos_y=1725;

showstreams.pos_y=1755;
showstreams.pos_x=150;// SAFARI BITMAP

// Produced by Randall Alaimo
other41.pos_y=1885;


// Copyright 2007 by Randall Alaimo  <LAST TEXT!>
other42.pos_y=1905;


// After positioning, now make things visible below
program.visible=on;
program2.visible=on;
program3.visible=on;

code.visible=on;
notes.visible=on;

models.visible=on;
models2.visible=on;
models3.visible=on;
models4.visible=on;
models5.visible=on;
models6.visible=on;

levels.visible=on;
levels2.visible=on;
levels3.visible=on;

showcavern.visible=on; // LEVEL BITMAP
showstreams.visible=on; //SAFARI BITMAP

music.visible=on;
music2.visible=on;
music3.visible=on;
music4.visible=on;
music5.visible=on;
music6.visible=on;
other.visible=on;
other2.visible=on;
other3.visible=on;
other4.visible=on;
other5.visible=on;
other6.visible=on;
other7.visible=on;
other8.visible=on;
other9.visible=on;

other40.visible=on;
other41.visible=on;
other42.visible=on;

while (menupage == 10) // while SELECT CREDITS page is displayed!
	{

	if (other42.pos_y < 0) // If last text is at the end, then re-show it again!  :-)
		{
		creaturetext.pos_y=750;
		code.pos_y=810;
		program.pos_y=850;
		program2.pos_y=865;
		program3.pos_y=885;
		models.pos_y=950;
		models2.pos_y=965;
		models6.pos_y=985;


		showcavern.pos_y=1035;
		levels.pos_y=1060;
		levels2.pos_y=1085;
		levels3.pos_y=1105;
		models3.pos_y=1170;
		models4.pos_y=1195;
		models5.pos_y=1215; // cannon model by...
		
		notes.pos_y=1260;
		music.pos_y=1280;
		music3.pos_y=1300;
		music4.pos_y=1320;
		music5.pos_y=1340;
		music6.pos_y=1360;
		music2.pos_y=1380;
		other.pos_y=1430;
		other2.pos_y=1450;
		other3.pos_y=1470;
		other4.pos_y=1490;
		other6.pos_y=1525;
		other7.pos_y=1595; // 35
		other8.pos_y=1630; // 35
		other9.pos_y=1665; // 35
		other5.pos_y=1560;
		other40.pos_y=1725;
		showstreams.pos_y=1755;
		other41.pos_y=1885;
		// Copyright 2007 by Randall Alaimo  <LAST TEXT!>
		other42.pos_y=1905;
		}
	creaturetext.pos_y -= 3 * time; // Decrement the Y position and move it upwards now :-)
	code.pos_y -= 3 * time;
	program.pos_y -= 3 * time;
	program2.pos_y -= 3 * time;
	program3.pos_y -= 3 * time;
	models.pos_y -= 3 * time;
	models2.pos_y -= 3 * time;
	models3.pos_y -= 3 * time;
	models4.pos_y -= 3 * time;
	models5.pos_y -= 3 * time;
	models6.pos_y -= 3 * time;
	levels.pos_y -= 3 * time;
	levels2.pos_y -= 3 * time;
	levels3.pos_y -= 3 * time;
	notes.pos_y -= 3 * time;
	showcavern.pos_y -= 3 * time;
	music.pos_y -= 3 * time;
	music2.pos_y -= 3 * time;
	music3.pos_y -= 3 * time;
	music4.pos_y -= 3 * time;
	music5.pos_y -= 3 * time;
	music6.pos_y -= 3 * time;
	other.pos_y -= 3 * time;
	other2.pos_y -= 3 * time;
	other3.pos_y -= 3 * time;
	other4.pos_y -= 3 * time;
	other5.pos_y -= 3 * time;
	other6.pos_y -= 3 * time;
	other7.pos_y -= 3 * time;
	other8.pos_y -= 3 * time;
	other9.pos_y -= 3 * time;
	other40.pos_y -= 3 * time;
	other41.pos_y -= 3 * time;
	showstreams.pos_y -= 3 * time;
	other42.pos_y -= 3 * time;

	wait(2);
	}

}

function select_credits
{

media_STOP(songhandle);
wait(1);
lets=media_loop("race-2.mp3",null,100);// play music till loading done...


menupage=10;// main menu is page 0, START RACE or SELECT CREATURE is on page 1
menu_page0.visible=off;

pontious_logo.visible=off;
menutext1.visible=off; // the zoo race

creaturetext.string = selectcredits;
//creaturetext.pos_y=50;
creaturetext.visible=on;

menutext2.visible=off; // noahs adventures 2
but1.visible=off;but2.visible=off;but3.visible=off;but4.visible=off;but5.visible=off;

startracetext.visible=off; // turn off text below
startdance.visible=off;
startstory.visible=off;
startoptions.visible=off;
startcredits.visible=off;
startexit.visible=off;
startversion.visible=off;

startback.visible=on;
menu_page10.visible=on; // mouse support


noah_logo.visible=off;ham_logo.visible=off;japeth_logo.visible=off;
shem_logo.visible=off;cain_logo.visible=off;rahab_logo.visible=off;
hannah_logo.visible=off;


credit_animation();// animation support for CREDITS page
move_keyboard10(); // keyboard support for CREDITS page

while (menupage == 10) // while SELECT CREDITS page is displayed!
	{	
	but5.pos_X=0;but5.pos_y=730;but5.visible=on;sleep (0.5);but5.visible=off;sleep(0.5);
	wait(1);
	}
code.visible=off;
notes.visible=off;
showcavern.visible=off;

bible_logo.visible=off;
startback.visible=off;
menu_page10.visible=off;
program.visible=off;
program2.visible=off;

models.visible=off;
models2.visible=off;
models3.visible=off;
models4.visible=off;
levels.visible=off;
levels2.visible=off;
music.visible=off;
music2.visible=off;
music3.visible=off;
music4.visible=off;
other.visible=off;
other2.visible=off;
other3.visible=off;
other4.visible=off;
other5.visible=off;
other6.visible=off;
other7.visible=off;
other8.visible=off;
other9.visible=off;
}

//***  End of CREDITS menu code ***//

function reset_all_vars  // Do this when entering main menu, to insure all loops have exited!
{
onetime=0;// for glass breaking
	onetime2=0;// for entering cave
	onetime3=0;// for barrels
	onetime4=0;// for village exit
	onetime5=0;// for tree's
	onetime6=0;// for tree's
	onetime7=0;// for maze
	onetime8=0;// for maze
	onetime9=0;// for hurdles
	onetime10=0;// for maze
	onetime11=0;// for maze
	onetime12=0;// for maze
	onetime13=0;// for maze
	onetime14=0;// for 3rd jolly roger
	onetime15=0;// for 2nd jolly roger
	onetime16=0;// for last glass exit animation
	onetime17=0;// for last glass exit animation also!
	onetime18=0;// for God announcer
	onetime19=0;// for God announcer
	onetime20=0;// for God announcer
	onetime21=0;// for God announcer
	onetime22=0;// for restarting comp players if needed
	onetime23=0;// for last glass exit animation
	onetime24=0;// for added robustness to maze glass breaks
	onetime25=0;// for added robustness to maze glass breaks
	onetime26=0;// for added robustness to maze glass breaks
	onetime27=0;// To report WINNER!
	onetime30=0;// for speed adjustments
	onetime31=0;// for speed adjustments
	onetime32=0;// for speed adjustments
	onetime33=0;// for speed adjustments
	onetime34=0;// for speed adjustments
	onetime35=0;// for speed adjustments
	onetime36=0;// for speed adjustments
	onetime37=0;// for speed adjustments
	onetime38=0;// for speed adjustments
	onetime39=0;// for speed adjustments
	onetime40=0;// for speed adjustments
	onetime41=0;// for speed adjustments
	onetime42=0;// for speed adjustments
	onetime43=0;// for end placement reporting
	onetime44=0;// for end speed adjusting
	onetime45=0;
	onetime46=0;
	onetime47=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	l0fishc1=0;l0fishc2=0;l0fishc3=0;l0fishc4=0;// for fish pond entrance
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
   treemax_x= 5000; // In WED
   treemax_y= -12000;
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	j1=0;j2=0;j3=0;j4=0;	// computer player 1 enable or disable jump
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;
}



//******************************************************
//******************************************************
//***********  PARTY LEVEL BELOW!!! ********************
//******************************************************
//******************************************************

function start_party
{

menupage=77;// exit all routines!
menu_page4.visible=off;

creaturetext.visible=off;
hannah_logo.visible=off;cain_logo.visible=off;rahab_logo.visible=off;pontious_logo.visible=off;
seth_logo.visible=off;beth_logo.visible=off;gad_logo.visible=off;tamar_logo.visible=off;

insidetext.visible=off;
n_storytext.visible=off;
cometext.visible=off;
thanktext.visible=off;
balladtext.visible=off;
lovetext.visible=off;
letstext.visible=off;
theracetext.visible=off;
createtext.visible=off;
himtext.visible=off;
nametext.visible=off;
alltext.visible=off;
startback.visible=off;

fog_color = 0; // no fog <default>
mip_flat = 1; // flat textures are default
mip_shaded=2; // shaded textures are a little sharper

onetime7=0;// LOAD TREES AND MOVE CAMERA TO FADE IN
onetime8=0;// OPEN ARK DOOR
onetime9=0;// CLOSE ARK DOOR
onetime10=0;//TO ENABLE MOUSE PAW ONLY ONCE!
onetime11=0;//START ROTATING DANCE CAMERA
onetime12=0;//GENERIC DANCE ROUTINES
onetime13=0;//FOR CLICK ON A CREATURE TEXT
onetime14=0;//FOR CLICK ON A CREATURE TEXT
onetime15=0;//FOR ONETIME CLICK ON CAIN
onetime16=0;//FOR ONETIME CLICK ON NOAH
onetime17=0;//FOR ONETIME CLICK ON HANNAH
onetime18=0;//FOR ONETIME CLICK ON PONTIOUS
onetime19=0;//FOR ONETIME CLICK ON RAHAB

onetime70=0;// onetime click on seth
onetime71=0;// onetime click on bethany
onetime72=0;// onetime click on gad
onetime73=0;// onetime click on ?


comp1status=0;// FOR PARTICLE LENGTH
playertype=77; // turn off all SPOT lights

//startseq=0; // initialize this from main menu  START UP INTRO!
//startseq= 4; // initialize this from PARTY menu DO NOT START INTRO!

// play whatever the user chooses, 1=inside, 2=love the Lord, 3=noahs story, 77=all
//songtype=0;

ent_purge (noah_logo);ent_purge (shem_logo);ent_purge (ham_logo);
ent_purge (japeth_logo);ent_purge (hannah_logo);ent_purge (rahab_logo);
ent_purge (cain_logo);ent_purge (pontious_logo);ent_purge (bible_logo);

bmap_purge(button1);bmap_purge(button2);bmap_purge(button3);bmap_purge(button4);
bmap_purge(button7);//bmap_purge(sethcolor);bmap_purge(bethcolor);bmap_purge(elicolor);
//bmap_purge(notshare);
bmap_purge(caverns);bmap_purge(lawns);

bmap_purge(blackback);bmap_purge(finishblack);bmap_purge(arkicon);
bmap_purge(cross_pic);bmap_purge(k_board);bmap_purge(k_pg);
bmap_purge(k_ctrl);bmap_purge(k_space);bmap_purge(k_esc);
bmap_purge(k_arrows);bmap_purge(k_f1);bmap_purge(c_music);
bmap_purge(c_code);

mazecnt=77;// now used for particles, so 77 initializes it to show nothing at first
onetime33=0;// enable particles
onetime34=0;

// this gets faded and unloaded later
black.visible=on;black.alpha=100;
mouse_mode=0; // turn off mouse for introduction
	
cain= -1;hannah= -1;rahab= -1;pontious= -1;noah=0; // just stand at first please...
beth= -1;seth= -1;gad= -1;
	// now load the level
level_load("fullparty.wmb");
wait(7); 
while (camera == null){wait(1);}
// freeze the game
freeze_mode = 1;

camera.clip_far=17000; // limit of level
sun_light=0;

l0hor.visible=off;
l0clouds.visible=off;

cube.z=77;
cube.visible=on; // make night sky visible

camera.pan=77;
camera.z=777;
camera.x= -777;
camera.tilt= -13;

// un-freeze the game
freeze_mode = 0;

// SLEEP needed for ent_create's below! - 210 trees and ark ambient, make it darker once lights starts up
if (startseq == 0){sleep(0.7);load_p_tree();4creature.ambient = -12;} 
 // 
	while (media_playing(songhandle))
		{
		if (media_playing(songhandle)){if (midi_vol > 0){midi_vol -= 1 * time;}} // FADE MENU SONG OUT!!!
		if (media_playing(songhandle)){if (midi_vol < 2){media_STOP(songhandle);midi_vol=user_mus_vol;}}
		wait(1);
		}

while(startseq <= 3){wait(1);} // wait until intro is over


// Intro is over if applicable, so setup dance floor and show it now...

d3d_lightres = 1; // improved dynamic lights
4creature.ambient = -77;

// need this below, in case intro was bypassed...
black.visible=off;bmap_purge(blackback);

camera.x= -970;camera.y=4488;camera.z= -240;camera.pan=177;
camera.clip_far=3000; // inside small dance area now
camera.tilt= -13;

start_maindance(); // startup the main dance now

var esc_hit=0;// escape key hit local variable

party_level=0;

var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

while (party_level == 0) // zero means that ESC not hit
	{
	if ((key_esc==1) || (joy_1==1)){esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
	
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				esc_text.visible=off;esc_bitmap.visible=off;
				pressesc.visible=off;party_level=1;
				break;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			if (joy_1 == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.7);}
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

// Fade out music and stop it
black.alpha=0;
black.visible=on;
while (media_playing(songhandle))
	{
	black.alpha += 7*time;
	if (media_playing(songhandle)){if (midi_vol > 2){midi_vol -= 3 * time;}} // FADE MENU SONG OUT!!!
	if (media_playing(songhandle)){if (midi_vol < 3){media_STOP(songhandle);midi_vol=user_mus_vol;}}
	wait(1);
	}
black.alpha=100;
}




//******************************************************
//******************************************************
//***********  RACE LEVELS BELOW!!! ********************
//******************************************************
//******************************************************

function start_level
{
//track=0 = CAINS CAVERNS, track=1 = HANNAHS HEIGHTS, track=2 = RUEBEN'S ROADS, ect.

// in case user interupts player during a slide sequence, then restore...
// Restore back to normal now

// If bethany was picked, do adjustments here
// if bethany was picked as comp player...
if (beth_rueben_sw==1){c2speed=c2speed + 7;c2swimsp=c2swimsp - 3;}
if (cain_gad_sw==1){c1speed=c1speed - 7;}


// Just reset all the onetime variables here below...
onetime=0;// for glass breaking
	onetime2=0;// for entering cave
	onetime3=0;// for barrels
	onetime4=0;// for village exit
	onetime5=0;// for tree's
	onetime6=0;// for tree's
	onetime7=0;// for maze
	onetime8=0;// for maze
	onetime9=0;// for hurdles
	onetime10=0;// for maze
	onetime11=0;// for maze
	onetime12=0;// for maze
	onetime13=0;// for maze
	onetime14=0;// for 3rd jolly roger
	onetime15=0;// for 2nd jolly roger
	onetime16=0;// for last glass exit animation
	onetime17=0;// for last glass exit animation also!
	onetime18=0;// for God announcer
	onetime19=0;// for God announcer
	onetime20=0;// for God announcer
	onetime21=0;// for God announcer
	onetime22=0;// for restarting comp players if needed
	onetime23=0;// for last glass exit animation
	onetime24=0;// for added robustness to maze glass breaks
	onetime25=0;// for added robustness to maze glass breaks
	onetime26=0;// for added robustness to maze glass breaks
	onetime27=0;// To report WINNER!
	onetime28=0;
	onetime29=0;
	onetime30=0;// for speed adjustments
	onetime31=0;// for speed adjustments
	onetime32=0;// for speed adjustments
	onetime33=0;// for speed adjustments
	onetime34=0;// for speed adjustments
	onetime35=0;// for speed adjustments
	onetime36=0;// for speed adjustments
	onetime37=0;// for speed adjustments
	onetime38=0;// for speed adjustments
	onetime39=0;// for speed adjustments
	onetime40=0;// for speed adjustments
	onetime41=0;// for speed adjustments
	onetime42=0;// for speed adjustments
	onetime43=0;// for end placement reporting
	onetime44=0;// for end speed adjusting
	onetime45=0;
	onetime46=0;
	onetime47=0;
	onetime48=0;
	onetime49=0;
	onetime50=0;
	onetime51=0;
	onetime52=0;	
	onetime53=0;
	onetime54=0;
	onetime55=0;
	onetime56=0;
	onetime57=0;
	onetime58=0;
	onetime59=0;
	onetime60=0;
	onetime61=0;
	onetime62=0;
	onetime63=0;
	onetime64=0;
	onetime65=0;
	onetime66=0; // cave jump
	onetime67=0;
	onetime68=0;
	onetime69=0;
	onetime70=0;
	onetime71=0;
	onetime72=0;
	onetime73=0;
	onetime74=0;
	onetime75=0;
	onetime76=0;
	onetime77=0;
	onetime78=0;
	onetime79=0;
	onetime80=0;


endslide7=1; // end the slide...
gnd_fric = 0.5;gravity = 7;wait(1);
astrength[0] = 1;astrength[1] = 3;astrength[2] = 2;
strength[0] = 5;strength[1] = 4;strength[2] = 75;
head_angle.tilt=0;


playerp=4;
cain=0;hannah=0;pontious=0;rahab=0;seth=0;beth=0;gad=0;

menupage=77;// exit all routines!
starteasy.visible=off;startmedium.visible=off;starthard.visible=off;startback.visible=off;
creaturetext.visible=off;startback.visible=off;showcavern.visible=off;hannah_logo.visible=off;cain_logo.visible=off;rahab_logo.visible=off;pontious_logo.visible=off;
sel_cain.visible=off;showcavern.visible=off;showlawns.visible=off;//notsharepic.visible=off;
showresort.visible=off;

levelzero=0; // Level zero startup
levelone=0;  // Level one startup
startseq= 0; // for ark start sequence
fourthcreat=0;//Count 4 creatures to be in Ark!
l1cnt=0;      // Announce counter

c1_eat=0;c2_eat=0;c3_eat=0;c4_eat=0;// eating status

comp1status=0;comp2status=0;comp3status=0;comp4status=0;// status of computer player on map
fog_color = 0; // no fog <default>
mip_flat = 1; // flat textures are default
mip_shaded=1; // shaded textures are default

MOUSE_MODE=0; // turn off mouse pointer

// ***  FREE UP ALL THE VIDEO RAM WE CAN HERE BELOW! ***//
	

	ent_purge (noah_logo);ent_purge (shem_logo);ent_purge (ham_logo);
	ent_purge (japeth_logo);ent_purge (hannah_logo);ent_purge (rahab_logo);
	ent_purge (seth_logo);ent_purge (beth_logo);ent_purge (gad_logo);
	ent_purge (cain_logo);ent_purge (pontious_logo);ent_purge (bible_logo);

	bmap_purge(button1);bmap_purge(button2);bmap_purge(button3);bmap_purge(button4);
	bmap_purge(button7);//bmap_purge(sethcolor);bmap_purge(bethcolor);bmap_purge(elicolor);
	//bmap_purge(notshare);
	bmap_purge(caverns);bmap_purge(lawns);bmap_purge(roads);bmap_purge(place);

	bmap_purge(blackback);bmap_purge(finishblack);bmap_purge(arkicon);
	bmap_purge(cross_pic);bmap_purge(k_board);bmap_purge(k_pg);
	bmap_purge(k_ctrl);bmap_purge(k_space);bmap_purge(k_esc);
	bmap_purge(k_arrows);bmap_purge(k_f1);bmap_purge(c_music);
	bmap_purge(c_code);

menu_page0.visible=off;menu_page1.visible=off;
menu_page2.visible=off;menu_page3.visible=off;
sun_light=50; // default is 50 !  Believe it or not!!!

	// MODDED
	debug_panel_data.visible=on;

	// END OF MODDED

if (track==0) // Cain's Caverns
	{
	l2mazetype=int(random(9)); // 0-8

	// For fog blend in with clipping...
	sky_color.red = 64;
	sky_color.green = 0;
	sky_color.blue = 128;

	cube2.visible=off; // mountain bitmap for Hannah's Habitat
	
	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	l0fishc1=0;l0fishc2=0;l0fishc3=0;l0fishc4=0;// for fish pond entrance
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
   treemax_x= 5000; // In WED
   treemax_y= -12000;
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	j1=0;j2=0;j3=0;j4=0;	// computer player 1 enable or disable jump
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	//wait(3); // make sure all variables reset for some machines

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs0.visible=on;

	food0.bmap=foods0;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load("level.wmb");
	wait(7); 
	while (camera == null){wait(1);}
	while (camera.z != 30000){camera.z=30000;wait(1);}// move camera away from 0,0,0 and fire sounds

// freeze the game
	freeze_mode = 1;

	l0hor.visible=on; // mountain bitmap visible
	l0clouds.visible=on;// turn on clouds

	var esc_hit=0;// escape key hit local variable

	sleep(0.5); //needed for ent_create's below!
	l0maketrees(); // make first half of trees by starting line

	// ***********  NEW Shader code below! ************
	// *** So, make shader model invisible on cards that support no shaders *** //
   // ************************************************************************

	if (d3d_shaderversion < 1120) // Does users graphic card support these WATER shaders?
		{
		while (l0waters == null) {wait(1);}while (l0waters2 == null){wait(1);}
		while (l0waters3 == null){wait(1);}while (l0waters4 == null){wait(1);}

		l0waters3.invisible=on;l0waters4.invisible=on; // make water shader models invisible		
		l0waters.invisible=off;l0waters2.invisible=off;// make water blocks .wmb  visible
		} // no shaders on graphic card, so make water blocks visible

	// *** End of new shader code  4/19/07


// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs0.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	camera.clip_far=17000;
	level_text.visible=off;// show LEVEL LOADING...

lensflare_start();
if (random(1) > 0.5){sun_angle.tilt=33;} // random sun position
		else {sun_angle.tilt=77;}
sun_light=77;


pressesc.visible=on;// "Press escape to exit" text
l0put_foods();
var timeran;
bmap_purge(obstacles0);
// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;

		while (esc_hit==1) // if escape key hit and level enabled
		{
			//if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;l0endcamera.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

midi_vol=user_mus_vol; // proper volume
pressesc.visible=off;
songplace=0;
fog_color = 0; // no fog <default>

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	l0hor.visible=off; // mountain bitmap invisible
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!






//***


		// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	


	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
	{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}	
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}			
			}

		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}

// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***




	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	cube.visible=off; // night sky
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	} // End of IF track == 0


	//**************************************************//

	if (track==1) // Next race level  -  HANNAH'S HEIGHTS
	{
	
	c2poo=0; // Poop var for crow2
	c3poo=0; // Poop var for crow3
	c4poo=0;
	c5poo=0;
	c6poo=0;
	l1c1fall=0;l1c2fall=0;l1c3fall=0;l1c4fall=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	l0fishc1=0;l0fishc2=0;l0fishc3=0;l0fishc4=0;// for fish pond entrance
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
   treemax_x= 5000; // In WED
   treemax_y= -12000;
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	j1=0;j2=0;j3=0;j4=0;	// computer player 1 enable or disable jump
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;
	hurdlepan=0;
	
	//wait(3); // make sure all variables reset for some machines

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs2.visible=on;

	food0.bmap=foods1;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("level1.wmb");
	wait(7); 
	while (camera == null){wait(1);}
	//camera.visible=off; // important for smooth startup

// freeze the game
	freeze_mode = 1;
	cube2.visible=on; // mountain bitmap
	cube2.transparent=off;
	l0clouds.visible=on;// turn on clouds

	var esc_hit=0;// escape key hit local variable

	sleep(0.5); //needed for ent_create's below!
	l1hurdlestart(); // place the road-closed hurdles
	l1put_foods(); // place the food bait

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;


	// put this line below back in after debug!
	//camera.visible=off; // important for smoothe startup

	// Use below if no sky visible
	sky_color.red=100;
	sky_color.green=100;
	sky_color.blue=133;

	//midi_vol=100;
//	media_play("lets-3.mp3",null,73);// play music till loading done...
//	lets=media_handle;
//	media_pause(lets);
//	wait(3); // Needed

//lensflare_start();

	sun_light = 100; // sun
	sun_angle.tilt=23;

	//l0put_foods();
	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs2.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles2);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelone < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		// 6kj: fixed indentation in the below loop
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
			if (key_y==1)
			{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelone=77;
				customcamera.visible=off;l1endcamera.visible=off;showmenu();return;
			}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
			if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
				if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;

	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	cube2.visible=off; // mountain bitmap
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!


	//***
	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	cube.visible=off; // night sky
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text

	}// End of IF track == 1

	if (track==2) // Next race level  - RUEBEN'S ROADS!
	{
	
	l0hurdcnt=0; // for cones!
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;
	myspeeda=0; // for goat stampede
	myspeedb=0;


	l1c1fall=0;l1c2fall=0;l1c3fall=0;l1c4fall=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs3.visible=on;

	food0.bmap=foods2;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("seth.wmb");
	wait(7); 

	while (camera == null){wait(1);}
	while (camera.z != 30000){camera.z=30000;wait(1);}// move camera away from 0,0,0 and water sounds

// freeze the game
	freeze_mode = 1;

	cube3.z= -33;
	cube3.alpha=77;
	cube3.transparent=on;
	cube3.visible=on; // mountain bitmap
	//l0clouds.visible=on;// turn on clouds

	var esc_hit=0;// escape key hit local variable

	sleep(0.5); //needed for ent_create's below!
	l5maketrees();
	l5put_foods();

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;


	sun_light = 100; // sun
	sun_angle.tilt=23;

	//l0put_foods();
	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs3.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles3);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l1endcamera.visible=off;showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;

	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	cube3.visible=off; // mountain bitmap
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!


//***
	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	cube3.visible=off; // rueben sky
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 2

	if (track==3) // Next race level  - PRISCILLA'S PLACE!
	{
	
	l0hurdcnt=0; // for cones!
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;
	myspeeda=0;
	myspeedb=0;


	l1c1fall=0;l1c2fall=0;l1c3fall=0;l1c4fall=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs4.visible=on;

	food0.bmap=foods0;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("level77.wmb");
	wait(7); 

// freeze the game
	freeze_mode = 1;

	l7hor.visible=on; // turn on horizon bitmap
	l0clouds.visible=on; // enhance the clouds

	//*** 0-2 exits right side, 3-5 exits middle, 6-8 exits left side
	l2mazetype=int(random(9)); // 0-8

	var esc_hit=0;// escape key hit local variable

	sleep(0.5); //needed for ent_create's below!
	l7maketrees(); // make the trees near church
	l7makeballoons(); // get the 50 balloons ready!
	l7makefish();// start up 11 Barracuda fish
	l7putfoods();// place the food bait

	// mazetype variable must be set prior...
	l7makemaze(); // this just eliminates un-needed doors and map entities for fps reasons
	l7makebats(); // start up the random bats

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	sky_color.red=1;sky_color.blue=1;sky_color.green=1; // for black fog background
	sun_light = 50; // sun
	d3d_lightres=0; // light resolution

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs4.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles4);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l1endcamera.visible=off;showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l0endcamera.visible=off;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;
	fog_color=0; // turn off fog
	
	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	l7hor.visible=off; // turn off horizon bitmap
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!

//***
	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	l7hor.visible=off; // prissy sky
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 3

	if (track==4) // Next race level  - SETH'S SAFARI!
	{
	
	l0hurdcnt=0; // 
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs5.visible=on;

	food0.bmap=foods2;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("leveltrain.wmb");
	wait(7); 

// freeze the game
	freeze_mode = 1;

	var esc_hit=0;// escape key hit local variable

	sleep(0.5); //needed for ent_create's below!

	l8maketrees(); // make the trees near end terrain
	l8makebarrels(); // startup first row of barrels
	l8makebarrels2();// startup second row of barrels
	l8put_foods();   // place the food

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	sky_color.blue=1;sky_color.red=78;sky_color.green=1; // dark red
	sun_light = 0; // sun
	d3d_lightres=0; // light resolution

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs5.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles5);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l1endcamera.visible=off;showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l0endcamera.visible=off;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;
	fog_color=0; // turn off fog
	
	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!

//***
	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 4

	if (track==5) // Next race level  - GAD'S GALAXY!
	{
	
	l0hurdcnt=0; // 
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs6.visible=on;

	food0.bmap=foods1;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("level101.wmb");
	wait(7); 

// freeze the game
	freeze_mode = 1;

	var esc_hit=0;// escape key hit local variable
	cube.visible=on; // make night sky visible
	sun_light=25;

	sleep(0.5); //needed for ent_create's below!

	if (d3d_shaderversion < 1120) // Does users graphic card support these WATER shaders?
		{
		while (l0waters == null) {wait(1);}while (l0waters2 == null){wait(1);}

		l0waters2.invisible=on; // make water shader model invisible		
		l0waters.invisible=off; // make water block .wmb  visible
		} // no shaders on graphic card, so make water blocks visible

	l9maketrees();    // trees on first terrain only
	l9makefoods();    // all food bait
	l9create_poops(); // for moon crows

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs6.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles6);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l0endcamera.visible=off;snd_stop(walk_handle);showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!

	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l0endcamera.visible=off;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;
	fog_color=0; // turn off fog
	
	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!

//***

	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 5


	if (track==6) // Next race level  - BETHANY'S BLASTER!
	{
	
	l0hurdcnt=0; // 
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs7.visible=on;

	food0.bmap=foods3;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	movecam=0; // for rats
	level_load ("level97.wmb");
	wait(7); 

// freeze the game
	freeze_mode = 1;

	var esc_hit=0;// escape key hit local variable
	l0clouds.visible=on;
	cube3.visible=on;
	sun_angle.tilt=45;sun_angle.pan=222;
	sun_light=77;

	sleep(0.5); //needed for ent_create's below!

	l17_trees(); // place the trees
	l17makefish(); // makes the piranna fish in the river
	l17makerat();
	l17makefoods();

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs7.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles7);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l0endcamera.visible=off;snd_stop(walk_handle);showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!
	movecam=0;
	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l0endcamera.visible=off;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;
	fog_color=0; // turn off fog
	
	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
	cube3.visible=off;
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!

//***

	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 6

	if (track==7) // Next race level  - TAMAR'S TURF!
	{
	
	l0hurdcnt=0; // 
	j1=0;j2=0;j3=0;j4=0;
	endcamera=0;

	endslide7=0;
	playerbar= 0;// for status of player hitting barrels
	c1restart=0;c2restart=0;c3restart=0;c4restart=0;
	l0hurdcnt=0; // hurdle entity index
	mazecnt=0;
	tree_index = 0;
	l0hurd_index = 0;
	startlight=0;// solid red light
	c1animate=0;c2animate=0;c3animate=0;c4animate=0;// to enable animation of computer players
	disable_inputs = 0;
	l1mjmp=0;l1mjmp2=0;

	if (playertype ==0){snd_play (horsey3, 77,0);}
	if (playertype ==1){snd_play (rahabfall,77,0);}
	if (playertype ==2){snd_play (pigfall,77,0);}
	if (playertype ==3){snd_play (cougaryell,77,0);}
	if (playertype ==4){snd_play (sheepfall,77,0);}
	if (playertype ==5){snd_play (bearfall,77,0);}
	if (playertype ==6){snd_play (goatfall,77,0);}
	if (playertype ==7){snd_play (tigerfall,77,0);}

	//load bitmaps here
	black.visible=on; // this gets faded and unloaded later by level code "action l0start_cam"
	black.alpha=100;
	obs8.visible=on;

	food0.bmap=foods3;
	food0.visible=on;
	obstext.visible=on;foodtext.visible=on;presstext.visible=on;
	level_text.visible=on;// show LEVEL LOADING...

	wait(3); 
// now load the level

	level_load ("level99.wmb");
	wait(7); 

// freeze the game
	freeze_mode = 1;

	var esc_hit=0;// escape key hit local variable
	cube2.visible=on; // mountain bitmap
	cube2.z= -50;
	cube2.transparent=on;
	cube2.alpha=70;

	sun_angle.tilt=45;sun_angle.pan=222;
	sun_light=77;

	sleep(0.5); //needed for ent_create's below!

	l99make_trees(); // create 195 tree forest
	l99makefoods(); // create the food bait

	if (d3d_shaderversion < 1120) // Does users graphic card support these WATER shaders?
		{
		while (l0waters == null) {wait(1);}
		while (l0waters3 == null){wait(1);}

		l0waters3.invisible=on;// make water shader models invisible		
		l0waters.invisible=off;// make water blocks .wmb  visible
		} // no shaders on graphic card, so make water blocks visible

// use the new 3rd person camera
	move_view_cap = 1;

// un-freeze the game
	freeze_mode = 0;

	while (4creature==null){wait(1);} // wait until last animal loads - 6 SECONDS LATER!
	obs8.visible=off;
	food0.visible=off;
	obstext.visible=off;foodtext.visible=off;presstext.visible=off;
	//camera.clip_far=23000; // for level1 start only  -  DEFAULT VALUE!
	level_text.visible=off;// show LEVEL LOADING...

	pressesc.visible=on;// "Press escape to exit" text
	bmap_purge(obstacles8);
	var timeran;

// user exits level after hitting SPACE at finish line, or by pressing ESC at any time

mip_flat = 1; // make textures blurry

while (levelzero < 11)
	{
	if (key_esc == 1) {esc_hit=1;esc_bitmap.visible = on;esc_text.visible = on;}
	timeran=total_secs + 0.7;
		while (esc_hit==1) // if escape key hit and level enabled
		{
			// if Y is pressed, then exit level. if N or ESC is pressed, then do not exit
	      if (key_y==1)
				{
				media_stop(lets);esc_text.visible=off;cavecam.visible=off;
				camera.visible=on;esc_bitmap.visible=off;pressesc.visible=off;levelzero=77;
				customcamera.visible=off;l0endcamera.visible=off;snd_stop(walk_handle);showmenu();return;
				}

			// exit key_esc loop  because escape key or N hit again	- // level to not exit	
	      if (key_n == 1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}	

			if (timeran < total_secs)
			{				
	      if (key_esc==1){esc_bitmap.visible=off;esc_text.visible=off;esc_hit=0;sleep(0.3);}				
			}
			wait(1);
		}
	wait(1);
	} // wait here in the LOOP until user exits level!!!
	movecam=0;
	midi_vol=user_mus_vol; // proper volume
	levelone=77;
	l0endcamera.visible=off;
	l1endcamera.visible=off;
	cavecam.visible=off;
	customcamera.visible=off;
	fog_color=0; // turn off fog
	
	// new copy and paste below
	pressesc.visible=off;
	songplace=0;

	finish1.visible=off;finish2.visible=off;finish3.visible=off;
	finish4.visible=off;finish5.visible=off;finish6.visible=off;
	finish7.visible=off;finish8.visible=off;finish9.visible=off;
	finish0.visible=off;finishpic.visible=off;
	bmap_purge(finishblack);
	
	wait(1);
	turn_off_food(); // turns off all food text

	movecam = 0; // initiates noahend camera
	level_load("noahend.wmb");
	wait(7);
// freeze the game
	freeze_mode = 1;
	sun_light=0;// turn off the sun for the fireworks
	l0clouds.visible=off;//turn off clouds for fireworks
	cube2.visible=off;
  	cube.visible=on; // night sky
	camera.visible=on;
	wait(1);
// un-freeze the game
	freeze_mode = 0;

	media_STOP(lets);
	turn_off_food(); // turns off all food text
	songhandle = media_play("gamenoah.mp3",null,77);
	sleep(0.5); //needed for ent_create's below!

//***

	// This is only to prevent double loading of models on podium
		if (playertype == 0){hannah=7;tamar=7;}
		if (playertype == 1){rahab=7;beth=7;}
		if (playertype == 2){pontious=7;seth=7;}
		if (playertype == 3){cain=7;gad=7;}
		if (playertype == 4){seth=7;pontious=7;}
		if (playertype == 5){rahab=7;beth=7;}
		if (playertype == 6){cain=7;gad=7;}
		if (playertype == 7){tamar=7;hannah=7;}

	// if player hits space early, then choose correct positions
	// *** START OF RANDOM PLACEMENT CODE HERE! ***
	// This assigns random values to 2,3,4 place finishers, in case user exits race early
   // before real placement numbers could be established...

	// first we determine, who was in first place???
	if (playerp == 1) // player?
		{
		if (playertype == 0){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
		if (playertype == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
		if (playertype == 2){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
		if (playertype == 3){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
		if (playertype == 4){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
		if (playertype == 5){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}
		if (playertype == 6){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}
		if (playertype == 7){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}
		
		}
	// computer players are first?
	if (hannah == 1){winner_text.string = "Congratulations Hannah the Horse";ent_createlocal ("hannah.mdl", winner_pos, move_winner);}
	if (rahab == 1){winner_text.string = "Congratulations Reuben the Rhino";ent_createlocal ("rahab.mdl", winner_pos, move_winner);}
	if (pontious==1){winner_text.string = "Congratulations Priscilla the Pig";ent_createlocal ("pontious.mdl", winner_pos, move_winner);}
	if (cain == 1){winner_text.string = "Congratulations Cain the Cougar";ent_createlocal ("cain.mdl", winner_pos, move_winner);}
	if (seth == 1){winner_text.string = "Congratulations Seth the Sheep";ent_createlocal ("seth.mdl", winner_pos, move_winner);}
	if (beth == 1){winner_text.string = "Congratulations Bethany the Bear";ent_createlocal ("bethany.mdl", winner_pos, move_winner);}	
	if (gad == 1){winner_text.string = "Congratulations Gad the Goat";ent_createlocal ("gad.mdl", winner_pos, move_winner);}	
	if (tamar == 1){winner_text.string = "Congratulations Tamar the Tiger";ent_createlocal ("tamar.mdl", winner_pos, move_winner);}	

	if (l1cnt < 3) // If space bar was hit early, then do random loser placement below
		{				// First figure out who won, then place randomly
		if (playerp == 1){if (playertype == 0){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		if (playerp == 1){if (playertype == 1){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player rhino won
		if (playerp == 1){if (playertype == 2){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player pig won
		if (playerp == 1){if (playertype == 3){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player cougar won
		if (playerp == 1){if (playertype == 4){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player sheep won
		if (playerp == 1){if (playertype == 5){if (hannah_tamar_sw==0){hannah=2;}if (hannah_tamar_sw==1){tamar=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player bear won
		if (playerp == 1){if (playertype == 6){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (hannah_tamar_sw==0){hannah=4;}if (hannah_tamar_sw==1){tamar=4;}}}// player goat won
		if (playerp == 1){if (playertype == 7){if (beth_rueben_sw==0){rahab=2;}if (beth_rueben_sw==1){beth=2;}if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}}// player horse won
		
		if (rahab==1)// IF computer rhino won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			}
		if (pontious==1)// IF computer pig won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (cain==1)// IF computer cougar won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}

			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		//}
		if (seth==1)// IF computer sheep won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (beth==1)// IF computer bethany won
			{
			if (playertype == 0){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Prissy
			if (playertype == 3){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}} // Seth
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 7){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			
			}
		if (gad==1)// IF computer goat won
			{
			if (playertype == 0){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 1){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 4){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 7){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			
			}
		if (hannah==1)// IF computer horse won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain			
			}

		if (tamar==1)// IF computer tiger won
			{
			if (playertype == 1){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}}
			if (playertype == 2){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 3){playerp=2;if (beth_rueben_sw==0){rahab=3;}if (beth_rueben_sw==1){beth=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			if (playertype == 4){playerp=2;if (cain_gad_sw==0){cain=3;}if (cain_gad_sw==1){gad=3;}if (beth_rueben_sw==0){rahab=4;}if (beth_rueben_sw==1){beth=4;}}
			if (playertype == 5){playerp=2;if (prissy_seth_sw==0){pontious=3;}if (prissy_seth_sw==1){seth=3;}if (cain_gad_sw==0){cain=4;}if (cain_gad_sw==1){gad=4;}}
			if (playertype == 6){playerp=2;if (hannah_tamar_sw==0){hannah=3;}if (hannah_tamar_sw==1){tamar=3;}if (prissy_seth_sw==0){pontious=4;}if (prissy_seth_sw==1){seth=4;}} // Cain
			}
		}
// ***  end of random placement code...


	// Who was in second place???
	if (playerp == 2)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
		}
	if (hannah == 2){ent_createlocal ("hannah.mdl", loser_pos1, loser_stand2);}
	if (rahab == 2){ent_createlocal ("rahab.mdl", loser_pos1, loser_stand2);}
	if (pontious==2){ent_createlocal ("pontious.mdl", loser_pos1, loser_stand2);}
	if (cain == 2){ent_createlocal ("cain.mdl", loser_pos1, loser_stand2);}
	if (seth == 2){ent_createlocal ("seth.mdl", loser_pos1, loser_stand2);}
	if (beth == 2){ent_createlocal ("bethany.mdl", loser_pos1, loser_stand2);}
	if (gad == 2){ent_createlocal ("gad.mdl", loser_pos1, loser_stand2);}
	if (tamar == 2){ent_createlocal ("tamar.mdl", loser_pos1, loser_stand2);}
	// Who was in third place???
	if (playerp == 3)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
		}
	if (hannah == 3){ent_createlocal ("hannah.mdl", loser_pos2, loser_stand3);}
	if (rahab == 3){ent_createlocal ("rahab.mdl", loser_pos2, loser_stand3);}
	if (pontious==3){ent_createlocal ("pontious.mdl", loser_pos2, loser_stand3);}
	if (cain == 3){ent_createlocal ("cain.mdl", loser_pos2, loser_stand3);}
	if (seth == 3){ent_createlocal ("seth.mdl", loser_pos2, loser_stand3);}
	if (beth == 3){ent_createlocal ("bethany.mdl", loser_pos2, loser_stand3);}
	if (gad == 3){ent_createlocal ("gad.mdl", loser_pos2, loser_stand3);}
	if (tamar == 3){ent_createlocal ("tamar.mdl", loser_pos2, loser_stand3);}
	// Who was in fourth place???
	if (playerp == 4)
		{
		if (playertype == 0){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
		if (playertype == 1){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
		if (playertype == 2){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
		if (playertype == 3){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
		if (playertype == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
		if (playertype == 5){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
		if (playertype == 6){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
		if (playertype == 7){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
		}
	if (hannah == 4){ent_createlocal ("hannah.mdl", loser_pos3, loser_stand4);}
	if (rahab == 4){ent_createlocal ("rahab.mdl", loser_pos3, loser_stand4);}
	if (pontious==4){ent_createlocal ("pontious.mdl", loser_pos3, loser_stand4);}
	if (cain == 4){ent_createlocal ("cain.mdl", loser_pos3, loser_stand4);}
	if (seth == 4){ent_createlocal ("seth.mdl", loser_pos3, loser_stand4);}
	if (beth == 4){ent_createlocal ("bethany.mdl", loser_pos3, loser_stand4);}
	if (gad == 4){ent_createlocal ("gad.mdl", loser_pos3, loser_stand4);}
	if (tamar == 4){ent_createlocal ("tamar.mdl", loser_pos3, loser_stand4);}
//***


	num_valleygrass = 233; // this valley will have 233 GRASSES
   generate_valleygrass();// This lays down random GRASS
	wait(1);
  
	grassforend(); // start the grass generation

	var screentext;  // Local var for scrolling text
	var screentext2; // Local var for y position
	
	screentext = screen_size.x; // Initially read in res screen size
	winner_text.visible=on; // Turn on the winner text
	fire_time = total_secs + 1; // Start firing after one second...

	while (noahrun == null){wait (1);} // wait here for till active...

	var timeran;
	timeran=total_secs + 3;

	turn_off_food(); // turns off all food text

	while(1)
	{
	if ((timeran < total_secs) && (key_any == 1)){break;}

	if (noahrun.z < 0){noahrun.z=500;} // if he goes under terrain accidentally...

	if(media_playing(songhandle) > 0) // the stream will be not played by handle x
	{
  		songplace += 1;  	// this is to keep track of where song position is...
		sleep(0.1); 			// update every 100 milliseconds of song
		if ((songplace > 650) && (songplace < 877)){show_bible();} // only in middle of song only
		else {scripture.visible=off;}
	}
	// Else if not playing then restart the song again...
	   else {sleep(0.1);songplace = 0;wait(1);songhandle = media_play("gamenoah.mp3",null,50);}

	screentext2= screen_size.y; // put here, in case screen res changes by user
	winner_text.pos_y = screentext2 - 27; // 27 pixels up from bottom

	screentext = screentext - 17 * time; // Decrement the text
   winner_text.pos_x = screentext;
	if (winner_text.pos_x < -377){screentext = screen_size.x;}

		// Fire off random fireworks a 120 times a second	
		// or 12 times every 100 milliseconds
		if (total_secs > fire_time)
		{ // frame rate increase... fire off only 30 fireworks a second and when Noah runs
		if (num_entities < 800){generate_fireworks();} // generate_fireworks in noahend2.wdl
		if (num_entities < 800){generate_fireworks();}
		if (num_entities < 800){generate_fireworks();}
		if (movecam > 2) // to increase framerate when running at a distance!
			{
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			if (num_entities < 800){generate_fireworks();}
			}

		temp = random(0.2); // temp is set to a number between 0.0 and 0.19  0-200 milliseconds
		fire_time = total_secs + temp; // from 0.0 to 199 milliseconds randomly
		}
	sun_angle.pan=70;
	sun_angle.tilt=30;
	wait(1);
	}

	winner_text.visible=off;
	scripture.visible=off;
	songplace=0; // important to exit routine in noahend2
	snd_stop(bible_handle);
	media_stop(songhandle);
	showmenu(); // main game menu
	turn_off_food(); // turns off all food text
	}// End of IF track == 7

}

//*** New Hannah girl stuff below! ***  7/07

string teacherhannah = "Hannah the Teacher";
string teacherhannah2 = "Hi my name is Hannah.\nYesterday I did read a\nvery interesting book\nabout Noah's Ark.\nAfter reading the book\nI had a strange dream\nabout it.\nAnd then in my dream\nI became a\nI became a\nOh nevermind.";

text htext{pos_x=4;pos_y=10;font=goldfont;string=teacherhannah;}
text htext2{pos_x=100;pos_y=50;font=standard_font;string=teacherhannah2;flags=transparent;}

action hannahmenu
{
if (d3d_shaderversion > 1119){my.material = PPSun;}

while (my != null)
	{
	if (menupage==0)
		{
		htext.visible=on;htext2.visible=on;black.visible=off;
		my.invisible=off;
		my.frame += .5 * time;
		if (my.frame > 107){my.frame=5;}
		}
	else{my.invisible=on;htext.visible=off;htext2.visible=off;}
	wait(1);
	}
}


function exitthegame // change this in the shareware 
{
exit;
}


