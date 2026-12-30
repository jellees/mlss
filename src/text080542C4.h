#ifndef TEXT080542C4_H
#define TEXT080542C4_H

#pragma interface

#include "process.h"
#include "field/field.h"

// A place where the game continues after a game over: the warp to take and its menu text.
struct GameOverWarp {
    struct Warp warp;
    char** texts; // Text of each language, with a 2-byte header
};

// Sprite renderer of the game over menu ("GODR").
class GameOverRenderer : public Process {
  public:
    GameOverRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

enum GameOverMenuStates {
    GAME_OVER_STATE_INIT = 0,
    GAME_OVER_STATE_FADE_IN,
    GAME_OVER_STATE_SELECT,
    GAME_OVER_STATE_LOAD_SAVE,
    GAME_OVER_STATE_RETRY,
};

// Game over menu ("OVER"), a child of the FieldManager: continues from the last save (selection 0,
// only if there is one) or from one of the warps of dGameOverWarps.
class GameOverMenu : public Process {
  public:
    u16 timer;
    u16* tilemapBuffer; // "BBWW"; also the unaligned start of textTiles
    u8* textTiles;      // tilemapBuffer aligned to 32 bytes
    int* bbwf;
    struct struc_15* bbwi;
    Process* renderer;
    u8 hasSave : 1;
    u8 showCurrentData : 1; // Show the current data (sprites[2-3]) instead of the save (sprites[0-1])
    u8 warpListIndex;       // Index in dGameOverWarps
    s8 selection;
    u8 firstSelection;
    u8 lastSelection;
    u8 portraits[4]; // LoadMenuItem::field_4 of each sprite
    struct SaveSlotData* save;
    struct Sprite* cursor;
    struct Sprite* sprites[4];
    struct Sprite* arrows[4];

    GameOverMenu(u8 priority, char* label, u8 warpListIndex);
    ~GameOverMenu();
    virtual void update();
};

#endif
