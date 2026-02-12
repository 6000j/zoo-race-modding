//****************************************************************************
//* THE ZOO RACE - Noah's Adventures 2  -- A Program for the GLORY of GOD!!! * 
//* //////////////////////////////////////////////////////////////////////// *
//* I pray that this Program will communicate to everyone that God wants to  *
//* be the center of their life. We CAN have fun in Him, if we only believe! *
//* God loves the world and God loves us!  Let us tell this to all! Amen...  *
//****************************************************************************


// The PATH keyword gives directories where game files can be found,
// relative to the level directory
path "C:\\Program Files\\GStudio6\\template";	// Path to WDL templates subdirectory
path "C:\\Program Files\\GStudio6\\template_6";	// Path to A6 templates directory
path "C:\\Program Files\\GStudio6\\template_6\\code";	// Path to A6 template code subdirectory
path "C:\\Program Files\\GStudio6\\template_6\\images";	// Path to A6 template image subdirectory
path "C:\\Program Files\\GStudio6\\template_6\\sounds";	// Path to A6 template sound subdirectory
path "C:\\Program Files\\GStudio6\\template_6\\models";	// Path to A6 template model subdirectory
path "C:\\Program Files\\GStudio6\\work\\skies";  // Path to skies subdirectory
//path "C:\\Program Files\\GStudio6\\template_6\\images\\Btrees";
path "C:\\Program Files\\GStudio6\\work";
path "C:\\Program Files\\GStudio6\\wads";

//**************************************************************
//*******      THIS GAME NEEDS A NEXUS OF 80 TO RUN      *******
//******* Therefore it should consume approx 80MB of RAM *******
//**************************************************************

// MODDED
// True if we want some debug tools?
define develop,on;
// END OF MODDED

// *** new below
entity* l0waters;entity* l0waters2; // for cards that do not support shaders
entity* l0waters3;entity* l0waters4; // for cards with shaders!

bmap Tex1 = "dirt3.bmp";
bmap Tex2 = "grass_001.bmp";
bmap Tex3 = "3AM_TerrainRocks1.bmp";

material PPSun{effect = "PPSun.fx";} // per pixel sun shader

material water
{
	effect = "water2.fx";
	flags = TANGENT;
	//ambient_blue = 255;			// This is the water color
	//ambient_green = 150;
	//ambient_red = 50;

	ambient_blue = 80;			// This is the water color
	ambient_green = 30;
	ambient_red = -100;
}

material MTT_TerrainDark // MTT shader for 3 textures and a dark level
{                        // USED BY PARTY TERRAIN!
	effect = "Terrain_Ha.fx";
	skin1 = Tex1;
	skin2 = Tex2;
	skin3 = Tex3;
	ambient_blue = -80;
	ambient_green = -80;
	ambient_red = -80;
}

function tree_end2(); // added by RA as tree improvement  3-6-07
function endtrees();

function mainplayer();
function l0c_player1();     // computer player one
function l0c_player2();     // computer player two
function l0c_player3();     // computer player three
function l0c_player4();     // computer player four
function l0c_player5();     // computer player five
function l0c_player6();     // computer player six
function l0c_player7();     // computer player seven
function l0c_player8();     // computer player eight

function l1c_player1();     // computer player one
function l1c_player2();     // computer player two
function l1c_player3();     // computer player three
function l1c_player4();     // computer player four
function l1c_player5();     // computer player five
function l1c_player6();     // computer player six
function l1c_player7();     // computer player seven
function l1c_player8();     // computer player eight

function l2maze();
function glass_pieces();
function gib_glass();
function l0makebarrels2();
function l0makebarrels();
function l0hurdles();
function l0tree1();
function l0tree2();
function l0maketrees();
function l0put_foods();
function fly_path_006a();
function fly_path_006b();
function fly_path_006c();
function fly_path_006d();
function fly_path_006e();
function fly_path_006f();
function fly_path_006g();
function fly_path_006h();
function fly_path_006i();
function fly_path_006j();
function l0comppass();
function l1change_clipping();
function l1dummy2();


var_nsave logoplay=0; // for logo animation

// *** This stuff below is already in level 1 *** //
var_nsave lets;   // Handle for songs
var_nsave c1_shandle;  // handle for comp player 1 sounds
var_nsave c2_shandle;  // handle for comp player 2 sounds
var_nsave c3_shandle;  // handle for comp player 3 sounds
var_nsave c4_shandle;  // handle for comp player 4 sounds
var startseq= 0; // for ark start sequence
var l1mjmp=0;// already in game for level one!
var l1mjmp2=0;  // already in game for level one!
var disable_inputs = 0; // disables or enables inputs // 6kj: no longer nsave
var levelone = 0;  // to keep track of which height of level player is on
var startlight = 0;// to start up signal lights for race
var j1=0;				// computer player 1 enable or disable jump // 6kj: no longer nsave
var j2=0; // 6kj: no longer nsave
var j3=0; // 6kj: no longer nsave
var j4=0; // 6kj: no longer nsave
var c1animate=0;// to enable animation of computer player 1 // 6kj: no longer nsave
var c2animate=0;// to enable animation of computer player 2 // 6kj: no longer nsave
var c3animate=0;// to enable animation of computer player 3 // 6kj: no longer nsave
var c4animate=0;// to enable animation of computer player 4 // 6kj: no longer nsave
var fpschecker=0;//check frame rate and adjust speeds // 6kj: no longer nsave
var_nsave walk_handle;// handle for npc walk, also in noahend2

var c2poo=0; // Poop var for crow2
var c3poo=0; // Poop var for crow3
var c4poo=0; // 6kj: no longer nsave
var c5poo=0; // 6kj: no longer nsave
var c6poo=0; // 6kj: no longer nsave
var hurdlepan=0;  // to randomly change hurdles pan angle


var l1c1fall = 0; // for level one computer1 player falloff // 6kj: no longer nsave
var l1c2fall = 0; // for level one computer2 player falloff // 6kj: no longer nsave
var l1c3fall = 0; // for level one computer3 player falloff // 6kj: no longer nsave
var l1c4fall = 0; // for level one computer4 player falloff // 6kj: no longer nsave

var comp1status=0; // status of computer player on map
var comp2status=0;
var comp3status=0;
var comp4status=0;

var c1speed;  // sets RUN speed of computer player
var c1swimsp; // sets SWIM speed of computer player

var c2speed;
var c2swimsp; // sets SWIM speed of computer player

var c3speed;
var c3swimsp; // sets SWIM speed of computer player

var c4speed;
var c4swimsp; // sets SWIM speed of computer player

var playspeed;// sets RUN speed of player
var swimspeed;// sets SWIM speed of player

var_nsave god;         // handle for God's voice
var hannah;  // For God announcer
var seth;    // seth position
var pontious;// pontious position
var rahab;	// rahab position
var cain;		// cain position
var beth;   // bethany position
var gad;    // gad position
var tamar;
var noah=0; // for Noah party model

var prissy_seth_sw; // 0 = prissy /  1 = seth  2= none
var beth_rueben_sw; // 0 = rueben /  1 = beth  2= none
var cain_gad_sw;    // 0 = cain   /  1 = gad   2= none
var hannah_tamar_sw;// 0 = hannah /  1 = tamar 2= none

var playerp=4; // player position
var playertype;// player type model, hannah, seth, pontious, etc.
var l1cnt=0; // Announce counter
var endcamera; // end cam position for whoever wins race

// Modded
var_nsave screen_x;
var_nsave screen_y;

// Strings and filenames
sound shot2=<shot2.wav>;
sound shot5=<shot5.wav>;
sound fireworks3 = <fireworks3.wav>;
sound walk = <walk2.wav>;// in noahend2
sound sheep = <sheep2.wav>;
sound sheepfall = <sheep3.wav>;
sound pig = <pig.wav>;
sound pigfall = <pig3.wav>;
sound cougar = <cougar.wav>;
sound cougaryell=<cougaryell.wav>;
sound horsey3 = <horsey3.wav>;
sound horse = <horse.wav>;
sound rahabfall = <rahab.wav>;
sound rhinofall = <rhino.wav>;
sound bear = <bear.wav>;
sound bearfall=<bear3.wav>;
sound goat = <goat.wav>; // for goat
sound goatfall = <goatfall.wav>;
sound tiger = <tiger.wav>;
sound tigerfall = <tigerfall.wav>;

sound hit = <hit.wav>;
sound hurdle=<locked.wav>;
sound door_open=<door_open.wav>;
sound trump3 = <trump3.wav>;

sound godready = <ready.wav>;
sound godset = <set.wav>;
sound godgo = <go.wav>; 

sound godat = <Godat.wav>;
//sound godathalfway=<Godathalfway.wav>;
sound godfollow=<Godfollow.wav>;
sound godand = <Godand.wav>;
sound godcongrats=<Godcongrats.wav>;
sound godhannah = <Godhannah.wav>;
sound godseth = <Godseth.wav>;
sound godpontious=<Godpriscilla.wav>;
sound godcain = <Godcain.wav>;
sound godrahab= <Godreuben.wav>;
sound godbeth = <Godbethany.wav>;
sound godgad = <Godgad.wav>;
sound godtamar = <Godtamar.wav>;

entity* noahrun; // for running Noah model
var_nsave bible_handle;
string biblestring[177];
var num_valleygrass;
var fourthcreat=0; // count 4 creatures in the ark!

var endslide7=0; // ALREADY IN LEVEL ONE ! // 6kj: no longer nsave
var hurd_pos[3];

// Below entity's already in level one! 
// Sounds, so we don't want to save them
var_nsave walk_1; // npc player 1 walk
var_nsave walk_2; // npc player 2 walk
var_nsave walk_3; // npc player 3 walk
var_nsave walk_4; // npc player 4 walk

entity* 4creature; // the fourth creature for camera <player>
entity* arkdoor;
entity* japeth;entity* shem;
entity* c_player1; // computer player one   - Cain the Cougar
entity* c_player2; // computer player two   - Rueben the Rhino
entity* c_player3; // computer player three - Prissy the Pig
entity* c_player4; // computer player four  - Hannah the Horse
entity* c_player5; // computer player five  - Seth the Sheep
entity* c_player6; // computer player six   - Bethany the Bear
entity* c_player7; // computer player seven - Gad the Goat
entity* c_player8; // computer player eight - Tamar the Tiger

var c1_eat=0;var c2_eat=0;var c3_eat=0;var c4_eat=0;
var_nsave c1restart=0;var_nsave c2restart=0;var_nsave c3restart=0;var_nsave c4restart=0;
var movecam = 0; // tells when to move the camera -- NOAHEND FIREWORKS CAMERA

entity* jumper1;entity* jumper2;entity* jumper3;entity* jumper4;
entity* jumper5;entity* jumper6;entity* jumper7;entity* jumper8;
entity* jumper9;entity* jumper10;entity* jumper11;entity* jumper12;
entity* jumper13;entity* jumper14;entity* jumper15;entity* jumper16;
entity* jumper17;entity* jumper18;entity* jumper19;entity* jumper20;
entity* jumper21;entity* jumper22;entity* jumper23;entity* jumper24;
entity* jumper25;entity* jumper26;entity* jumper27;entity* jumper28;
entity* jumper29;entity* jumper30;entity* jumper31;entity* jumper32;
entity* jumper33;entity* jumper34;entity* jumper35;entity* jumper36;
entity* jumper37;entity* jumper38;entity* jumper39;entity* jumper40;
entity* jumper41;entity* jumper42;entity* jumper43;entity* jumper44;
entity* jumper45;entity* jumper46;entity* jumper47;entity* jumper48;
entity* jumper49;entity* jumper50;entity* jumper51;entity* jumper52;
entity* jumper53;entity* jumper54;entity* jumper55;entity* jumper56;
entity* jumper57;entity* jumper58;entity* jumper59;entity* jumper60;
entity* jumper61;entity* jumper62;entity* jumper63;entity* jumper64;
entity* jumper65;entity* jumper66;entity* jumper67;entity* jumper68;
entity* jumper69;entity* jumper70;entity* jumper71;entity* jumper72;
entity* jumper73;entity* jumper74;entity* jumper75;entity* jumper76;
entity* jumper77;entity* jumper78;entity* jumper79;entity* jumper80;
var_nsave fall_handle; // ALREADY IN LEVEL ONE!
var playerbar= 0; // for status of player hitting barrels - ALREADY IN LEVEL ONE!
var onetime=0;// for glass breaking
var onetime1=0;// for level 2
var onetime2=0;// for entering cave
var onetime3=0;// for barrels
var onetime4=0;// for village exit
var onetime5=0;// for tree's
var onetime6=0;// for tree's
var onetime7=0;// for maze
var onetime8=0;// for maze

var onetime9=0;// for hurdles
var onetime10=0;var onetime10a=0;var onetime10b=0;
var onetime11=0;var onetime11a=0;var onetime11b=0;
var onetime12=0;var onetime12a=0;var onetime12b=0;
var onetime13=0;var onetime13a=0;var onetime13b=0;
var onetime14=0;var onetime14a=0;var onetime14b=0;
var onetime15=0;var onetime15a=0;var onetime15b=0;
var onetime16 = 0;
var onetime17 = 0;
var onetime18=0;var onetime18a=0;var onetime18b=0;
var onetime19=0;var onetime19a=0;var onetime19b=0;
var onetime20=0;var onetime20a=0;var onetime20b=0;
var onetime21=0;var onetime21a=0;var onetime21b=0;
var onetime22=0;var onetime22a=0;var onetime22b=0;
var onetime23 = 0;var onetime24=0;var onetime25=0;
var onetime24=0;// for added robustness to maze glass breaks
var onetime25=0;// for added robustness to maze glass breaks
var onetime26=0;// for added robustness to maze glass breaks
var onetime27=0;// To report WINNER!
var onetime28=0;
var onetime29=0;
var onetime30=0;// for speed adjustments
var onetime31=0;// for speed adjustments
var onetime32=0;// for speed adjustments
var onetime33=0;// for speed adjustments
var onetime34=0;// for speed adjustments
var onetime35=0;// for speed adjustments
var onetime36=0;// for speed adjustments
var onetime37=0;// for speed adjustments
var onetime38=0;// for speed adjustments
var onetime39=0;// for speed adjustments
var onetime40=0;// for speed adjustments
var onetime41=0;// for speed adjustments
var onetime42=0;// for speed adjustments
var onetime43=0;// for end placement reporting
var onetime44=0;// for end speed adjusting
var onetime45=0;// for speed adjustments
var onetime46=0;// for speed adjustments
var onetime47=0;// for speed adjustments
var onetime48=0;// for speed adjustments
var onetime49=0;// for speed adjustments
var onetime50=0;
var onetime51=0;
var onetime52=0;
var onetime53=0;
var onetime54=0;
var onetime55=0;
var onetime56=0;
var onetime57=0;
var onetime58=0;
var onetime59=0;
var onetime60=0;
var onetime61=0;
var onetime62=0;
var onetime63=0;
var onetime64=0;
var onetime65=0;
var onetime66=0;
var onetime67=0;
var onetime68=0;
var onetime69=0;
var onetime70=0;
var onetime71=0;
var onetime72=0;
var onetime73=0;
var onetime74=0;
var onetime75=0;
var onetime76=0;
var onetime77=0;
var onetime78=0;
var onetime79=0;
var onetime80=0;

view cavecam{layer=0;arc=45;aspect=1;offset_x=0;offset_y=0;}
view l0endcamera{layer = 1;}
view l1endcamera{layer = 1;}
view customcamera{layer=0;pos_x=10500;pos_y=19000;arc=45;aspect=1;offset_x=0;offset_y=0;}

// LEVEL ZERO STUFF BELOW!               // for fish pond entrance
var l0fishc1=0;var l0fishc2=0;var l0fishc3=0;var l0fishc4=0;

var l0hurdcnt=0; // hurdle entity index
var treemax_x= 5000; // In WED
var treemax_y= -12000;
var treemin_x;
var treemin_y;
var alltrees;
var tree_index = 0;
var l0hurd_index = 0;

var levelzero=0;
var mazecnt=0;
var l2mazetype; // Random maze variable for level two  0-8

sound breakglass_snd = <breakglass.wav>;

entity* playdum; // dummy player model for entering cave
entity* caincenter; // cain mountain entrance sprite

entity* l2maze1;entity* l2maze2;entity* l2maze3;entity* l2maze4;
entity* l2maze5;entity* l2maze6;entity* l2maze7;entity* l2maze8;
entity* l2maze9;entity* l2maze10;entity* l2maze11;entity* l2maze12;
entity* l2maze13;entity* l2maze14;entity* l2maze15;entity* l2maze16;
entity* l2maze17;entity* l2maze18;entity* l2maze19;entity* l2maze20;
entity* l2maze21;entity* l2maze22;entity* l2maze23;entity* l2maze24;
entity* l2maze25;entity* l2maze26;entity* l2maze27;entity* l2maze28;
entity* l2maze29;entity* l2maze30;
entity* l2maze31;entity* l2maze32;entity* l2maze33;entity* l2maze34;
entity* l2maze35;entity* l2maze36;entity* l2maze37;entity* l2maze38;
entity* l2maze39;entity* l2maze40;
entity* l2maze41;entity* l2maze42;entity* l2maze43;entity* l2maze44;
entity* l2maze45;entity* l2maze46;entity* l2maze47;entity* l2maze48;
entity* l2maze49;entity* l2maze50;
entity* l2maze51;entity* l2maze52;entity* l2maze53;entity* l2maze54;
entity* l2maze55;entity* l2maze56;entity* l2maze57;entity* l2maze58;
entity* l2maze59;entity* l2maze60;
entity* l2maze61;entity* l2maze62;entity* l2maze63;entity* l2maze64;
entity* l2maze65;entity* l2maze66;entity* l2maze67;entity* l2maze68;
entity* l2maze69;entity* l2maze70;entity* l2maze71;entity* l2maze72;
entity* l2maze73;entity* l2maze74;entity* l2maze75;entity* l2maze76;
entity* l2maze77;entity* l2maze78;entity* l2maze79;entity* l2maze80;
entity* l2maze81;entity* l2maze82;entity* l2maze83;entity* l2maze84;
entity* l2maze85;entity* l2maze86;entity* l2maze87;entity* l2maze88;
entity* l2maze89;entity* l2maze90;entity* l2maze91;entity* l2maze92;
entity* l2maze93;entity* l2maze94;entity* l2maze95;entity* l2maze96;
entity* l2maze97;entity* l2maze98;entity* l2maze99;entity* l2maze100;
entity* l2maze101;entity* l2maze102;entity* l2maze103;entity* l2maze104;
entity* l2maze105;entity* l2maze106;entity* l2maze107;entity* l2maze108;
entity* l2maze109;entity* l2maze110;entity* l2maze111;entity* l2maze112;
entity* l2maze113;entity* l2maze114;entity* l2maze115;entity* l2maze116;
entity* l2maze117;entity* l2maze118;entity* l2maze119;entity* l2maze120;
entity* l2maze121;entity* l2maze122;entity* l2maze123;entity* l2maze124;
entity* l2maze125;entity* l2maze126;entity* l2maze127;entity* l2maze128;
entity* l2maze129;entity* l2maze130;entity* l2maze131;entity* l2maze132;
entity* l2maze133;entity* l2maze134;entity* l2maze135;entity* l2maze136;
entity* l2maze137;entity* l2maze138;entity* l2maze139;entity* l2maze140;
entity* l2maze141;entity* l2maze142;entity* l2maze143;entity* l2maze144;
entity* l2maze145;entity* l2maze146;entity* l2maze147;entity* l2maze148;
entity* l2maze149;entity* l2maze150;entity* l2maze151;entity* l2maze152;
entity* l2maze153;entity* l2maze154;entity* l2maze155;entity* l2maze156;
entity* l2maze157;entity* l2maze158;


entity* stmaze1;entity* stmaze2;entity* stmaze3;entity* stmaze4; // 40 of these
entity* stmaze5;entity* stmaze6;entity* stmaze7;entity* stmaze8;
entity* stmaze9;entity* stmaze10;entity* stmaze11;entity* stmaze12;
entity* stmaze13;entity* stmaze14;entity* stmaze15;entity* stmaze16;
entity* stmaze17;entity* stmaze18;entity* stmaze19;entity* stmaze20;
entity* stmaze21;entity* stmaze22;entity* stmaze23;entity* stmaze24;
entity* stmaze25;entity* stmaze26;entity* stmaze27;entity* stmaze28;
entity* stmaze29;entity* stmaze30;entity* stmaze31;entity* stmaze32;
entity* stmaze33;entity* stmaze34;entity* stmaze35;entity* stmaze36;
entity* stmaze37;entity* stmaze38;entity* stmaze39;entity* stmaze40;
entity* stmaze41;entity* stmaze42;entity* stmaze43;entity* stmaze44;
entity* stmaze45;entity* stmaze46;entity* stmaze47;entity* stmaze48;
entity* stmaze49;entity* stmaze50;entity* stmaze51;entity* stmaze52;
entity* stmaze53;entity* stmaze54;entity* stmaze55;entity* stmaze56;
entity* stmaze57;entity* stmaze58;entity* stmaze59;entity* stmaze60;
entity* stmaze61;entity* stmaze62;entity* stmaze63;entity* stmaze64;
entity* stmaze65;entity* stmaze66;entity* stmaze67;entity* stmaze68;
entity* stmaze69;entity* stmaze70;entity* stmaze71;entity* stmaze72;
entity* stmaze73;entity* stmaze74;entity* stmaze75;entity* stmaze76;
entity* stmaze77;entity* stmaze78;entity* stmaze79;

// Level zero Fish stuff below
var myspeeda; // for Fishy
var myspeedb; // for Fishy
var myspeedc; // for Fishy
var myspeedd; // for Fishy
var myspeede; // for Fishy
var myspeedf; // for Fishy
var myspeedg; // for Fishy
var myspeedh; // for Fishy
var myspeedi; // for Fishy
var myspeedj; // for Fishy
var track;  // to select track level to load

entity* l0pir1;entity* l0pir2;entity* l0pir3;entity* l0pir4;
entity* l0pir5;entity* l0pir6;entity* l0pir7;entity* l0pir8;
entity* l0pir9;entity* l0pir10;entity* l0pir11;
var_nsave l0pir;var_nsave l0pira;var_nsave l0pirb;var_nsave l0pirc;
var_nsave l0pird;var_nsave l0pire;var_nsave l0pirf;var_nsave l0pirg;
var_nsave l0pirh;var_nsave l0piri;var_nsave l0pirj;


var_nsave songhandle; // handle for music

FONT Garamond_36, <Garamo36.pcx>, 33, 54;//  big yellow font...
FONT GENUINE_48, <GENUIN48.pcx>, 40, 76;// great big purple font...
FONT redfont,<redfont.pcx>,11,24;    // big red font
FONT greenfont,<msgfont3.pcx>,12,16; // Green font
FONT bluefont,<msgfont7.pcx,12,16;    // blue font

FONT goldfont,<ventfont.pcx>,8,10;   // Small gold font

string press_space ="Press SPACE to continue";
//string press_space ="";  // for movie only
text finish9
	{
	layer = 1;pos_x = 1000;pos_y = 700;font = Garamond_36;
	alpha=100;string = press_space;flags = narrow;
	} 


// *** Sky descriptions below ***
// light green with white mountains
//type=<12alpha+6.tga>;// red mountains
//type=<12balpha+6.tga>; // brown mountains
//type = <003SkyCube256+6.tga>; //pleas correct file name insert	

//type=<001SkyCube512+6.tga>;
//type=<13alpha+6.tga>;    // light green with white mountains
//type=<13balpha+6.tga>; // light green and white mountains with WATER
//type=<14alpha+6.tga>;  // dark green with brown mountains
//type=<14balpha+6.tga>;  // brown wasteland

////////////////////////////////////////////////////////////////////////////
// The following script controls the sky

// Semi-Transparent   // improves clouds appearance
sky l0clouds{type=<clouds.tga>;layer=2;alpha=70;scale_x=1;speed_u=8;speed_v=16;material=mat_sky;flags=dome,transparent;}

// dark green with brown mountains
sky cube3{type=<14alpha+6.tga>;flags=cube;material=mat_sky;layer=1;} // For Rueben

sky cube2{type=<13alpha+6.tga>;flags=cube;material=mat_sky;layer=1;} // For Hannah

 //sky for end sequence
sky cube{type=<night2+6.tga>;flags=cube;material=mat_sky;layer=1;} // For fireworks and party

// Horizon //medium brown
sky l0hor {type = <05horiz+5.tga>;flags = cube;layer = 1;z = -27;} // For Cain

sky l7hor {type = <08horiz+5.tga>;flags = cube;layer = 2;z = -27;}


// *** Line below for Rueben's level stampede!
TEXT l5stampede{layer=7;pos_x=512;pos_y=50;font=greenfont;flags=center_x;}

string race_summary ="RACE RESULTS";
text finish0
	{
	layer = 13;pos_x = 100;pos_y = 10;font = redfont;
	alpha=100;string = race_summary;//flags = visible;
	} 

string onefinish ="1  =";
text finish1
	{
	layer = 13;pos_x = 7;pos_y = 50;font = redfont;
	alpha=100;string = onefinish;//flags = visible;
	} 

string twofinish ="2  =";
text finish2
	{
	layer = 13;pos_x = 7;pos_y = 80;font = redfont;
	alpha=100;string = twofinish;//flags = visible;
	} 

string threefinish ="3  =";
text finish3
	{
	layer = 13;pos_x = 7;pos_y = 110;font = redfont;
	alpha=100;string = threefinish;//flags = visible;
	} 

string fourfinish ="4  =";
text finish4
	{
	layer = 13;pos_x = 7;pos_y = 140;font = redfont;
	alpha=100;string = fourfinish;//flags = visible;
	} 

// now below are text strings that must be copied into first
//*******  This below is for race ending text ************
string winnerstr1[25]; // 1st place
string winnerstr2[25]; // 2nd place
string winnerstr3[25]; // 3rd place
string winnerstr4[25]; // 4th place

text finish5
	{
	layer = 13;pos_x = 80;pos_y = 50;font = redfont;
	alpha=100;string = winnerstr1;//flags = visible;
	} 
text finish6
	{
	layer = 13;pos_x = 80;pos_y = 80;font = redfont;
	alpha=100;string = winnerstr2;//flags = visible;
	} 
text finish7
	{
	layer = 13;pos_x = 80;pos_y = 110;font = redfont;
	alpha=100;string = winnerstr3;//flags = visible;
	} 
text finish8
	{
	layer = 13;pos_x = 80;pos_y = 140;font = redfont;
	alpha=100;string = winnerstr4;//flags = visible;
	} 

view cavecam{layer=0;arc=45;aspect=1;offset_x=0;offset_y=0;}
view l0endcamera{layer = 1;}
view l1endcamera{layer = 1;}
view customcamera{layer=0;pos_x=10500;pos_y=19000;arc=45;aspect=1;offset_x=0;offset_y=0;}

//*************************************************
//*** NOTE: Up to 40 include files can be used! ***
//*************************************************
////////////////////////////////////////////////////////////////////////////
// The INCLUDE keyword can be used to include further WDL files,
// like those in the TEMPLATE subdirectory, with prefabricated actions
include <movement.wdl>;
include <messages.wdl>;

include <menu.wdl>; // REMOVE THIS LATER!  JUST USE THE CONSOLE!!!

include <actors.wdl>;   // remove when you need no actors
include <newcam.wdl>;
include <fullmaze.wdl>; // breakable random glass maze code
include <doors.wdl>;
include <waves.wdl>;    // georges AUM wave code
include <lflare.wdl>;   // remove when you need no lens flares
include <fullelev.wdl>; // level zero elevator code
include <fullfood.wdl>;     // Food for the creatures!

//***** REPLACE STRING BELOW WITH EMPTY STRING FOR SCREENSHOTS *****
string press_esc = "Press ESC to exit"; // for race, fireworks and party levels
//string press_esc = "";

TEXT pressesc{font=standard_font;pos_X=910;pos_y=750;string=press_esc;}

include <story.wdl>;    // THE STORY menu page
include <fullmenu.wdl>;// menu code
include <noahend2.wdl>;// fireworks dance show
include <logo.wdl>;  // shows logo only at startup
include <fullparty.wdl>; // creature dance party level code


////////////////////////////////////////////////////////////////////////////
// The engine starts in the resolution given by the following vars.
var video_mode = 8;	 // screen size 1024x768
var video_depth = 16; // 16 bit color D3D mode
var video_screen = 1; // startsettings for Fullscreen;

/////////////////////////////////////////////////////////////////
// Strings and filenames
// change this string to your own starting mission message.
//string mission_str = "Fight your way through the level. Press [F1] for help";
//string level_str = <level.WMB>; // give file names in angular brackets

/////////////////////////////////////////////////////////////////
// define a splash screen with the required A4/A5 logo
bmap splashmap = <logodark.pcx>; // the default logo in templates
panel splashscreen {
	bmap = splashmap;
	flags = refresh,d3d,overlay;
	layer=7;
}

// MODDED


include <mod_utilities.wdl>;



panel engine_info_panel_data {
	layer=7;
	pos_x= 800; // Top middle of the screen :(
	pos_y= 0;
	digits = 10, 10, "fps: %.0f", standard_font, 1, utilitiesCurrFps; // No fps decimal places needed
	// digits = 10, 50, "Nexus: %.0f", standard_font, 1,nexus;
	digits = 10, 70, "Entities: %.0f", standard_font, 1,num_entities;

	// // FROM movement.wdl
	// // DEFINE _FORCE_X,SKILL17;
	// // DEFINE _FORCE_Y,SKILL18;
	// // DEFINE _FORCE_Z,SKILL19;

	// digits = 10, 100, "Forwards Speed: %.3f", standard_font, 1,player.skill11;
	// // digits = 10, 120, "Y Velocity: %.3f", standard_font, 1,player.skill12;
	// digits = 10, 120, "Z Speed: %.3f", standard_font, 1,player.skill13;
	// digits = 10, 160, "entforce: %.3f", standard_font, 1,player._entforce;
	flags = overlay,refresh,d3d;
}
// END OF MODDED

/*
bmap finishblack = <finishblack.pcx>; // the default logo in templates
panel finishpic {
	pos_X = 0; pos_y = 0;
	alpha=77;
	bmap = finishblack;
	layer=0;
	flags = refresh,d3d,transparent;//,visible;
}
*/


/*
var framerates; // IN LEVEL ONE ALSO!
panel fps
{
pos_X = 0; pos_y = 100;

//digits = 0, 0, 5, standard_font, 1,c_player1.x;


//digits = 0, 0, 5, standard_font, 1,fog_color;
digits = 0, 0, 5, standard_font, 1,playerp;
//digits = 0, 0, 5, standard_font, 1,framerates;

//digits = 0, 0, 5, standard_font, 16,time_fac;
//digits = 0, 0, 5, standard_font, 1,d3d_shaderversion;
flags = REFRESH,VISIBLE;
}
*/


//TEXT tester{layer=77;pos_x=10;pos_y=100;font=redfont;string=text1;flags=visible;}



/////////////////////////////////////////////////////////////////
// The main() function is started at game start
function main()
{
fps_max=77;  // Maximum frames per second rate
randomize();

midi_vol=100; // Initialize
user_mus_vol=100;

sound_vol=100;// Initialize
user_snd_vol=100;

	// MODDED
	// This is to deal with weird stuff regarding calculations of panel positions etc.
	screen_x = screen_size.x;
	screen_y = screen_size.y;
	// END OF MODDED

// set some common flags and variables
//	warn_level = 2;	// announce bad texture sizes and bad wdl code
	tex_share = on;	// map entities share their textures

 	//center the splash screen for non-640x480 resolutions, and display it
	splashscreen.pos_x = (screen_size.x - bmap_width(splashmap))/2;
	splashscreen.pos_y = (screen_size.y - bmap_height(splashmap))/2;
	splashscreen.visible = on;
// wait 3 frames (for triple buffering) until it is flipped to the foreground
	wait(3);
// wait the required second, then switch the splashscreen off.
	sleep(1);
  	splashscreen.visible = off;
	bmap_purge(splashmap);	// remove splashscreen from video memory

	animate_logo();
	while ((lets) && (logoplay == 0)){wait(1);}// wait till logo done or user interrupts
	wait(3);




	engine_info_panel_data.visible = on;
	utilities_startup(); // Works
	//display main menu below
	showmenu(); // main game menu


}
//*** END OF MAIN ***//

include <levelzero.wdl>; // Cain's Caverns!

include <crows.wdl>; // to make crows do their duty in Hannah's level
include <level1full.wdl>;// Hannah's Heights!
include <sethfull.wdl>;   // Rueben's Roads!
include <level7full.wdl>; // Prissy's Place!
include <trainfull.wdl>;  // Seth's Safari!
include <galaxyfull.wdl>; // Gad's Galaxy!
include <blasterfull.wdl>;// Bethany's Blaster!
include <turffull.wdl>; // Tamar's Turf!


function pjumpspeed  // to control player jump speed...
{
	if (player != null)
	{
		if ((playertype==0) || (playertype==7)) //Hannah and tamar jump speed here - // if we are still 'jumping'
			{
			while(PLAYER._MOVEMODE == _MODE_JUMPING){player._entforce = 1.5;wait (1);}
			player._entforce = playspeed;
			}
		if ((playertype==1) || (playertype==2)) //Rahab and Pontious jump speed here
			{
			while(PLAYER._MOVEMODE == _MODE_JUMPING){player._entforce = 1.0;wait (1);}
			player._entforce = playspeed;
			}
		if (playertype==3) //Cain jump speed here - // if we are still 'jumping'
			{
			while(PLAYER._MOVEMODE == _MODE_JUMPING){player._entforce = 1.3;wait (1);}
			player._entforce = playspeed;
			}
		if ((playertype==4) || (playertype==5) || (playertype==6)) //Seth and Bethany jump speed here -
			{
			while(PLAYER._MOVEMODE == _MODE_JUMPING){player._entforce = 1.0;wait (1);}
			player._entforce = playspeed;
			}
	}
}


function growl
{
if (levelzero!=10)
	{
	//If player is ?
	if (playertype==0){if (player != null){ent_playsound (player, horse, 333);}}
	if (playertype==1){if (player != null){ent_playsound (player, rahabfall, 333);}}
	if (playertype==2){if (player != null){ent_playsound (player, pig, 333);}}
	if (playertype==3){if (player != null){ent_playsound (player, cougar, 333);}}
	if (playertype==4){if (player != null){ent_playsound (player, sheep, 333);}}
	if (playertype==5){if (player != null){ent_playsound (player, bear, 333);}}
	if (playertype==6){if (player != null){ent_playsound (player, goat, 333);}}
	if (playertype==7){if (player != null){ent_playsound (player, tiger, 333);}}
	}
// end text below
if (levelzero==10){if (playerp < 4){levelzero=11;}}
if ((levelzero == 10) && (l1cnt >= 3)){levelzero=11;} // player came in last place


//if (levelzero==10){if (playerp < 4){levelzero=11;}}


if ((levelone == 10) && (l1cnt >= 3)){levelone = 11;}

}

// another animation check, in case player decides to go backwards and out of water.

function l0a_ck{if (you==player){player._entforce=playspeed;player.min_x = -3;player.max_x = 3;}}
action l0anim_ck{my.invisible=on;my.passable=on;my.trigger_range=300;my.enable_trigger = ON;my.EVENT = l0a_ck;}




// Toggles view from 3rd person / 1st person
ON_F1	= cycle_person_view2; // Located in camera.wdl
on_joy3 = cycle_person_view2;
on_mouse_middle = cycle_person_view2;

on_space = growl;
on_joy2 = growl;
on_joy4 = growl;

on_ctrl = pjumpspeed;// controls player JUMP speed
on_mouse_right = pjumpspeed;// controls player JUMP speed
on_joy1 = pjumpspeed;// controls player JUMP speed

on_esc = null; // This needed to disable engines EXIT feature

/*
function exitnow  // Exiting from main menu now...
{
exit;
}

on_z=exitnow;
*/



//*** Now at the very end, then NULL out keys not to be used below.
//sound whatelse=<whatelse.wav>;
//function what
//{
//snd_play (whatelse, 77,0);
//wait(1);

//}


//on_k = what;




on_q = null;

on_f2 = null;
on_f3 = null;
on_f4 = null;
on_f5 = null;

on_f6 = null;// for screenshots
on_f7 = null;// for camera re-position...
on_tab = null;// PUT THIS BACK IN!

on_f8 = null;
on_f9 = null;
on_f10 = null;
on_f11 = null; // for framerate
on_f12 = null;
on_bksp= null;

on_enter=null;
on_pause= null;
on_ins= null;
on_del= null;
on_home= null;
on_end= null;
on_grave= null;
on_1= null;
on_2= null;
on_3= null;
on_4= null;
on_5= null;
on_6= null;
on_7= null;
on_8= null;
on_9= null;
on_0= null;
on_minusc= null;
on_sz= null;
on_equals= null;
on_apo= null;
on_w= null;
on_e= null;
on_t= null;

on_z = null;
on_u= null;
on_i= null;
on_o= null;
on_p= null;
on_brackl= null;
on_ue= null;
on_brackr= null;
on_plus= null;
on_bksl= null;
on_a= null;
on_s= null;
on_d= null;
on_f= null;
on_g= null;
on_j= null;
on_k= null;
on_l= null;
on_semic= null;
on_oe= null;
on_apos= null;
on_ae= null;
on_y = null;
on_x= null;
on_c= null;
on_v= null;
on_b= null;
on_n= null;
on_m= null;
on_comma= null;
on_period= null;
on_slash = null;
on_minus= null;

on_joy5= null;
on_joy6= null;
on_joy7= null;
on_joy8= null;
on_joy9= null;
on_joy10= null;
on_joy2_1= null;
on_joy2_2= null;
on_joy2_3= null;
on_joy2_4= null;
on_joy2_5= null;
on_joy2_6= null;
on_joy2_7= null;
on_joy2_8= null;
on_joy2_9= null;
on_joy2_10= null;






//*** Debug stuff below ***
//on_v = l0open_door;
//ON_A = l0arkwalk;
//on_m = playmus;
//on_z = cainjump; // jumps into cave
//on_x = testmaze; // makes the maze


// *** MODDED STUFF BELOW ***
include <mod_utilities.wdl>;

function toggle_position_panel {
	if (debug_panel_data.visible) {
		debug_panel_data.visible = off;
	} else {
		debug_panel_data.visible = on;
	}
}

function toggle_engine_panel {
	if (engine_info_panel_data.visible) {
		engine_info_panel_data.visible = off;
	} else {
		engine_info_panel_data.visible = on;
	}
}

on_f10 = toggle_position_panel;
on_f11 = toggle_engine_panel;