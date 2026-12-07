#ifndef MENU_H
#define MENU_H

#include "process.h"

class PANM;
class Tmev;
class Tmap;

#pragma interface

enum ItemList {
    ITEM_LIST_ITEMS,
    ITEM_LIST_KEY_ITEMS,
    ITEM_LIST_BEANS,

    ITEM_LIST_COUNT
};

#define ITEM_LIST_ITEMS_SIZE     26
#define ITEM_LIST_KEY_ITEMS_SIZE 52
#define ITEM_LIST_BEANS_SIZE     4

// Position of the arrow on the items page: x, y of the first row and the height of a row.
#define ITEM_LIST_ARROW_X    78
#define ITEM_LIST_ARROW_Y    12
#define ITEM_LIST_ROW_HEIGHT 11

// Menu::itemTarget: who the picked item is used on; 0 and 1 are a brother (leadingBrother values).
enum ItemTarget {
    ITEM_TARGET_BOTH = 253,
    ITEM_TARGET_NONE = 255,
};

// Menu::itemCursors: index of the cursor, with a flag set while the item at the cursor is picked.
enum ItemCursor {
    ITEM_CURSOR_INDEX = 0x7F,
    ITEM_CURSOR_PICKED = 0x80,
};

// Scrolling of one background in the menu ("MBGW").
struct MenuBackground {
    u16 hofs;
    s16 vofs;
    u16 field_4; // Tilemap (offset in VRAM)
    s16 field_6;
    s16 field_8;
    s8 field_A;
    s8 field_B;
    u8 field_C;
    u8 field_D;
};

// Renderer process of the menu ("TMDR").
// "MEVD", 12 entries at Menu::field_158. Positions are 24.8 fixed point.
struct MenuEventData {
    struct Sprite* field_0;
    // Copy of the sprite's state (sub_81210D4)
    u16 field_4;
    u16 field_6;
    u16 field_8; // SPRITE_ID
    u16 field_A;
    u8 field_C;
    u8 field_D;
    u8 field_E;
    u8 field_F;
    u8 field_10_0 : 1;
    u8 field_10_1 : 1;
    u8 field_10_2 : 1;
    u8 field_10_3 : 2;
    u8 field_10_5 : 2;
    u16 field_10_7 : 2; // u16: crosses the byte
    u8 field_10_9 : 2;
    u16 field_12;
    s32 field_14;
    s32 field_18;
    s32 field_1C;
    s32 field_20;
    s32 field_24;
    s32 field_28;
    s16 field_2C;
    s16 field_2E;
    u16 field_30;
    u16 field_32;
    u8 field_34; // Angle
    u8 pad35;
    s16 field_36;
    s16 field_38;
    u16 field_3A;
    u8 field_3C_0 : 1;
    u8 field_3C_1 : 2;
    u8 field_3D;
    u8 pad3E[2];
};

class MenuRenderer : public Process {
  public:
    MenuRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

/**
 * The menu in the suitcase, opened with SELECT: items, equipment, bros. info and map ("MENU").
 */
class Menu : public Process {
  public:
    Process* tmdr; // Renderer
    PANM* fade;
    Tmev* tmev;
    Tmap* field_28; // Made by sub_8059704, only if flag 0x225 is set
    void* field_2C; // "BSPL", made by sub_801B75C
    struct Sprite* arrowSprite;
    struct Sprite* field_34;
    struct Sprite* field_38;
    struct Sprite* field_3C;
    struct Sprite* keyItemSprite;
    struct Sprite* field_44[2];
    struct Sprite* field_4C[2];
    struct Sprite* field_54;
    struct Sprite* field_58[4];
    struct Sprite* field_68[7];
    struct Sprite* field_84;
    MenuBackground* field_88;       // "MBGW": BG3, BG2, BG1 and the fourth one only with flag 0x226
    u8 items[ITEM_LIST_ITEMS_SIZE]; // Item list of the items page
    u8 keyItems[ITEM_LIST_KEY_ITEMS_SIZE]; // Key item list of the items page
    u8 beans[ITEM_LIST_BEANS_SIZE];        // Bean list of the items page
    u8 field_DE[0x2E];
    u8 field_10C[0x2C];
    u8 field_138[0xC];
    u16* field_144;  // "MRST", WIN0H of each line
    u8 field_148[2]; // Palette mask (sub_8021574)
    u8 field_14A;
    u8 field_14B;
    u8 field_14C;
    u8 field_14D; // EVA of BLDALPHA
    u8 field_14E; // EVB of BLDALPHA
    u8 field_14F;
    u8 pad150;
    u8 field_151; // arg3 of the constructor, index in stru_83BA9F0 (0xFF: none)
    u8 field_152;
    u8 field_153;
    u8 field_154;
    u8 field_155;
    u8 field_156; // 1: fading, 2: fade paused near its end, 3: fading back (0: no fade)
    u8 pad157;
    struct MenuEventData* field_158; // "MEVD"
    void* field_15C;
    u8 pad160[4];
    s16 field_164;
    u8 pad166;
    u8 field_167;
    u8 field_168;
    u8 pad169[3];
    int field_16C;
    void* field_170;
    void* field_174;
    int field_178;
    u16 field_17C;
    u16 field_17E;
    struct KeyInput* input;
    u16 enabledKeys;   // Saved gGameState.enabledKeys
    u8 repeatDelay;    // Saved input->repeatDelay
    u8 repeatInterval; // Saved input->repeatInterval
    u8 field_188;
    u8 selectedPage;
    u8 pageCount;
    u8 itemCursors[ITEM_LIST_COUNT];    // Cursor in each list of the items page (enum ItemCursor)
    u8 itemCursorRows[ITEM_LIST_COUNT]; // Row of the cursor on screen (0-5)
    u8 itemCounts[ITEM_LIST_COUNT];     // Number of items in each list
    u8 selectedItemList;                // List shown on the items page (enum ItemList)
    u8 pad195;
    u8 itemTarget;             // enum ItemTarget
    bool keyItemSpriteChanged; // keyItemSprite gets a different sprite on the next update
    u8 field_198;
    u8 field_199;
    u8 field_19A;
    u8 field_19B;
    u8 pad19C[2];
    u8 field_19E;
    u8 field_19F;
    u8 field_1A0;
    u8 field_1A1[3];
    u8 field_1A4;
    u8 field_1A5;
    u8 field_1A6;
    u8 pad1A7;
    int field_1A8; // Position on the spline field_2C
    int field_1AC;
    s16 field_1B0[6]; // Points of the spline field_2C
    u8 field_1BC;
    u8 field_1BD;
    u8 field_1BE;
    u8 field_1BF[2]; // RoomHeader::mapIconIndex of each brother's room
    // Text labels on the map (0: current room, 1: global variable 0x1BC8)
    u8 field_1C1[2]; // Width
    u8 field_1C3[2]; // x
    u8 field_1C5[2]; // y
    u8 pad1C7;
    u16 field_1C8[7]; // Tilemaps (offsets in VRAM)
    u8 pad1D6[0xA];
    void* field_1E0[11]; // "MSCR", tilemaps
    u8 pad20C[0x14];
    void* field_220; // "MMSB"
    u8 pad224[0x28];
    u8* field_24C;
    u8* field_250;
    u8* field_254;
    void* field_258[2]; // "MMPP", label tiles

    Menu(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Menu();
    virtual void update();
    u8 sub_8118FEC();
    u8 sub_81191F4();
    u8 sub_8119C38();
    u8 sub_811AB8C();
    u8 sub_811B478();
    u8 sub_811B798();
    void sub_811B9E4();
    u16* sub_811C71C(u16* oam);
    u16* sub_811CCD0(u16* oam);
    u16* sub_811D37C(u16* oam);
    u16* sub_811D4F8(u16* oam);
    u16* sub_811DE10(u16* oam);
    u16* sub_811E414(u16* oam);
    int sub_811E55C();
    u8 sub_811E684(MenuBackground* background, u8 index);
    void sub_811E7E4();
    void sub_811EE20();
    int sub_8120B80();
    void sub_8120C54(u8 index, int mode, int relative, int x, int y, u16 speed);
    u8 sub_8120E90(u8 index);
    void sub_81210D4();
    void sub_812182C(u16* tilemap, int x, int y, int width, int height, u16 tile, u8 increment);
    u16 sub_81218B0(void* tiles);
    void sub_81218C8();
    void sub_81218D4();
    int sub_81218E0();
    void sub_81218E4(u8 index, int animation, int frame);
    void sub_8121910(u8 index, int spriteId);
    u8 sub_8121970();
    void sub_812198C(u8 index, int spriteId);
    u8 sub_81219C4();
    void sub_81219EC();
    void sub_8121A20();
    void sub_8121A74(s16 vofs, u8 window);
    static void sub_8121B14();
    u16* sub_8121ABC(u16* oam);
};

// Texts per language (menu.cpp)
struct struc_83BAA50 {
    char* texts[14];
};
extern struct struc_83BAA50* off_83BAD98[]; // Suitcase menu
extern char** off_83BADAC[];                // Load menu
extern char** off_83BADC0[];                // Save menu, also used by the load menu

#endif
