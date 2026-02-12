# Reverse Engineering tidbits:

The game comes with the scripts included, so at one point I decided to see what changing one would do. This makes it throw an error, so I used Ghidra to locate where that error was thrown and attempted to disable the control flow path that throws it. Identifying the function throwing it was simple, as a string search sufficed.

This caused a different error during startup, that was much harder to locate as a string search found the error string but not the use. I had to instead locate the function that threw errors of that kind (distinguishing it from other error-throwing functions), and then go through each use of it to identify if that was the relevant function, and so on. I ended up being able to identify it by the error code in the title of the window of the error box (`E356`), which was passed to the error function in a call in code Ghidra did not recognise as a function (but thankfully still decompiled). From there I found the usage of the function, and studied the control flow until I determined how to correctly disable the check without impacting any other behaviour.

The error thrown when the checksum fails is thrown at `0x42cc26`

Changed `00413651` from `8c` to `8f` (THIS IS THE IMPORTANT CHANGE). This disables the checksum check from interrupting the program early.

Changed `0041fd24` from `0x02` to `0x03` (THIS IS THE SCRIPT LOADING HACK).

# Modding

## Useful Documentation Links

Remember that we are using C-Script in GameStudio A6, so features added after then will not work (and not all pages make it immediately clear which features were added afterwards).

http://www.conitec.net/beta/cscript_intro.htm

https://web.archive.org/web/20250420072226/http://manual.3dgamestudio.net/

https://web.archive.org/web/20231122013420fw_/http://www.conitec.net/beta/apanel.htm

https://web.archive.org/web/20231123110532fw_/http://www.conitec.net/beta/apanel-digits.htm

https://web.archive.org/web/20231124082808fw_/http://www.conitec.net/beta/aentities-intro.htm

https://web.archive.org/web/20230331121743fw_/http://www.conitec.net/beta/player.htm

https://web.archive.org/web/20231128030115fw_/http://www.conitec.net/beta/aentity-skill.htm

https://web.archive.org/web/20231123203917fw_/http://www.conitec.net/beta/asave.htm

## Notes on creating the positions panel:

It turns out that "velocity" doesn't actually exist, so we need to find a way to store it on the player object if we want to show that. To do that, we need to use Skill slots, but we don't actually know which ones of those are free yet. This means that we have to identify the used skill slots in the program. This kinda sucks. 

Per docs, 1-20 are used in WED, 21-40 are used in template scripts in A6 (our version!), 41-50 are shaders, 61-70 are in template scripts, 71-80 are in templates, 81-100 are reserved but unused. This means we have 40-60 skills that are possible to use. We need 3 of them for a vector, which sucks.

But we might already be tracking this!
```
DEFINE _FORCE_X,SKILL17;
DEFINE _FORCE_Y,SKILL18;
DEFINE _FORCE_Z,SKILL19;
```

Turns out, we aren't. That sucks. How about this batch?
```
DEFINE _SPEED_X,SKILL11;
DEFINE _SPEED_Y,SKILL12;
DEFINE _POWER,SKILL12;		// engine power for aircraft models
DEFINE _SPEED_Z,SKILL13;
```

This works! Kinda. it turns out that `SKILL11` is our forwards speed, and `SKILL13` is our up/down speed. That's fine, that's basically what we wanted tbh. So we adjust the code a bit and have a nice debug menu!

## FPS Counter:

I wanted an FPS counter to determine if my changes were making meaningful FPS drops on modern computers. Gamestudio does have an inbuilt FPS function, but it only works in development mode, not in published executeables. I tried briefly to enable development mode in janky ways in scripting but I couldn't, so I had to manually measure FPS instead. Maybe there's an easy binary edit to enable development mode.

Either way, what we do have are the `time_step` and `time_frame` values, which measure how long the last frame cycle took. Unfortunately for us, they are measured in "ticks", which in this context is apparently sixteenths of a second. The value only goes down to a minimum of `0.1`, which should be enough for our purposes (because we don't want to run the game at above 160fps anyways). My implementation is a simple "store the last 60 frames, and keep a running average" process, which is fast and requires very few operations per frame.

I coded this and then ran into an issue: How do I actually run it? I have a loop that needs to run forever, so it probably wants its own thread. But I can't figure out how to actually get it into a thread! The documentation talks about naming functions with `_startup` after them, but that does not appear to work. I ended up reading about the `wait()` function, which continues control flow in specifically the calling function (which breaks if things are nested), and resolved some scoping bugs.

Aside: While testing this, I managed to find a new speedrun-relevant bug that would not have been found if I hadn't had the speed display on, so that's already paid off.

## Notes on Save States (Presented as written)

02/02/2026:

Today's goal is to work towards implementing save states, at least to some extent. A "save state" is the concept of taking the state of a program at a point in time and saving it, so it can be quickly reloaded to that exact state later. I don't really want to implement this in full, so instead the baseline goal is going to be to be able to save and load a player position, for practising specific sections of tracks over and over again. 

Things that I will need to do:

- Performing an action on specific key press, so that there can be a save keybind and a load keybind.
- Identify a list of all the data I need to save and save it. This requires identifying all used values of the player entity, creating an object to store those values, and making sure this object exists at the right times when needed. Thankfully, this should be in the documentation!
- Restoring the state of the player object. This might be easy (maybe we can just set the player to be the savestate object), or it might be difficult (what do we do with the old player object? What if changing it mid-race is Hard. Maybe we just have to directly set all the values of the player object to the saved values. That actually might be doable, tbh.)
- Preferably, I have all this logic in an extra external script rather than at the bottom of one of the pre-existing scripts. This might required additional binary editing to make work though, because there won't be data for the script checksum saved which should in theory cause an error.


So, ideas time: 
1. Brute Force: We know everything an object has. Just copy that over somehow. 
2. The docs mention a [game_save](https://web.archive.org/web/20231123203917fw_/http://www.conitec.net/beta/asave.htm) function that might work!
3. Find a way to clone an entity as is.

First things first though: I want to see what happens if I add a new script. I created the script `modded_script_test.wdl` with the entire file contents of 

```
var testvar;
```

and then put `include <modded_script_test.wdl>;` at the bottom of `fullzoo.wdl`. The game launched!

I tried a quick save and load script:

```
// The idea here is that we just save everything to a file 
// and then try to load it again and see how much this breaks
function quick_save {
    if (player != null) {
        game_save("quicksave", 0, SV_ALL);
    }
}


function quick_load {
    if (player != null) {
        game_load("quicksave", 0);
    }
}
```

This worked. Kinda. I tested in Hannah's Heights, and outside of taking a bit to load it seemed fine! And then I saved before the big waterfall in the level (for those of you who haven't played the game, there's a big waterfall in the level) and tried to load the save after it and the game crashed. 

I went down a rabbit hole here, thinking I'd have to do things I didn't have to do because I misread the documentation. After that though, I had no remaining good explanation for the crash!

Commenting out the line `levelone = 1` stops the crash from happening, but when I commented out all the things I could find that were based on that it still crashed, so I actually have no clue what's going on. 

It turned out that I'd missed some stuff, in `crows.wdl`! The code for the crow poop is stored in there, and commenting out everything *and* that made the game not crash. It did cause some other undesirable behaviour with stuff not loading later on, because various parts of the code check to make sure there entity count is under a certain limit when spawning objects.

I tried again after making those new entities spawn in, and that broke it. Unfortunate. This idea might be one I have to give up on, which would really suck. The upshot of all this is that the FPS counter shows that I'm not running into fps issues. I think the reason for this is that the game spawns barrels, and saves them as pre-defined "entity* jumper\[number\]" tags in `fullzoo.wdl`. Remember that we're not allowed to remove `entity*` tags, so this is a problem for us. This is indicative of the kind of problem that comes with trying to implement systems like this, unfortunately. One alternate option is to attempt to pre-define all these generic entity* tags such that they always have filled values. There are quite a lot of these.

While doing this, I also probably have to fix some memory leaks that have come up because I've disabled some spawns of objects. 


Idea: There are only finite "zone transitions" in the game. What if we save an extra file alongside our quicksave, detailing which zone-state the save is in the context of, and then reload the stages in a custom accelerated process that performs the requisite calls to enter that zone-state, and then loads the save. This solves our entity position issues because they will be in the correct positions the first time the game is saved, and hence every time after that the game is loaded they will be returned to the correct positions.

Let's first test this idea by seeing if we can even meaningfully quickload Hannah's Heights. This will need two steps:

1. We need to create a condensed version of the initial loading function for the level that loads everything initially loaded.
2. We then need to implement a condensed version of the functions for each intermediate step.

This runs into the spawning barrels issue however, so that would still need to be refactored. Note that these issues are all from trying to get saving/loading to work on a single level out of the 8 in the game, and it is more apparent why correctly getting the functionality to work is a major task.
