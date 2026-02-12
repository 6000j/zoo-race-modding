/*
6000j 2026
*/

// We want to track fps here
// We use a crude average over the past second, with minimal calculations
// var_nsave averageCalc;
// var_nsave averageCalcHelper = 1.0/16.0;
var_nsave utilitiesCurrFps;

// We store the time taken for the last 60 frames in here
var_nsave frameArray[60];
// This means we don't have to redo all the calculations every second
var_nsave currFrameArrayLoc;
// This is a tracker for use
var_nsave currentFrameSum;


function utilities_startup();
function initialiseFrameArray();
function updateFps();
function getMoveMode();

function utilities_startup {
    initialiseFrameArray();
    // utilitiesCurrFps = 100.0;
    wait(1);
    while (1) {
        updateFps();
        // getMoveMode();
        wait(1);
    }
    
}

// Initialises frameArray to all 0's without me writing out 60 0's.
function initialiseFrameArray{

    utilitiesCurrFps = 60.0;
    currFrameArrayLoc = 0;
    currentFrameSum = 0.0;
    // This only runs once so I'm being greedy and using a local variable, even if they're bad practice in C-Script.
    var pos = 0;
    while (pos < 60) {
        frameArray[pos] = 0.0;
        pos += 1; // Does C-Script have the += operator? We're going to find out!
    }
}

function updateFps{
    // First we do our update of the frame array
    currentFrameSum = currentFrameSum - frameArray[currFrameArrayLoc];
    currentFrameSum = currentFrameSum + TIME;
    frameArray[currFrameArrayLoc] = TIME;
    currFrameArrayLoc = (currFrameArrayLoc + 1) % 60;
    
    // We bring the averaging into the top part; 16 ticks per second means this should hopefully work in theory?
    utilitiesCurrFps = 960.0/currentFrameSum;
    // utilitiesCurrFps = 100.0;
}

// Converting moveMode into a string :)
// skill7 is the movemode
// There doesn't appear to be a way to dynamically display strings ???? soooo
function getMoveMode{
    if (player != null) {
        str_cpy(moveModeName, "UNKNOWN MODE");
        if (player.skill7 == 0) {
            str_cpy(moveModeName, "MODE_NONE");
        } 
        if (player.skill7 == 1) {
            str_cpy(moveModeName, "MODE_WALKING");
        } 
        if (player.skill7 == 3) {
            str_cpy(moveModeName, "MODE_SWIMMING");
        }
        if (player.skill7 == 5) {
            str_cpy(moveModeName, "MODE_WADING");
        }
        if (player.skill7 == 9) {
            str_cpy(moveModeName, "MODE_JUMPING");
        }
        if (player.skill7 == 15) {
            str_cpy(moveModeName, "MODE_STILL");
        }
    }

}