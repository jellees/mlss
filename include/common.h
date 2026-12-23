#include "global.h"

#ifdef __cplusplus
extern "C" {
#endif

enum Interrupt {
    INTERRUPT_TIMER3,
    INTERRUPT_SERIAL,
    INTERRUPT_VBLANK,
    INTERRUPT_VCOUNT,
    INTERRUPT_HBLANK,
    INTERRUPT_DMA0,
    INTERRUPT_DMA1,
    INTERRUPT_DMA2,
    INTERRUPT_DMA3,
    INTERRUPT_KEYPAD,
    INTERRUPT_GAMEPAK,
    // These are unused
    INTERRUPT_TIMER0,
    INTERRUPT_TIMER1,
    INTERRUPT_TIMER2,

    INTERRUPT_COUNT
};

// Structs
// Defined in src/process.h.
struct Process;
struct FieldManager;
struct FieldObject;
struct FieldObjectEvent;
struct FieldEventScript;
struct EVTS;
struct BEVS;
struct MapEventInfo;
struct FieldMonster;
struct struc_3000FC8;
struct ItemText;
struct struc_3000FCC;
struct struc_3000FCCEntry;

// Defined in src/random.h
struct Random;

// Button input state, updated each frame by sub_8018920. GameState has the raw keys (rawInput) and the
// keys the game sees (input: rawInput with disabled keys masked out and script-forced keys added,
// sub_8018818).
struct KeyInput {
    u16 held;            // Keys held down
    u16 pressed;         // Keys pressed this frame
    u16 released;        // Keys released this frame
    u16 repeated;        // Keys pressed this frame or auto-repeating
    u8 repeatDelay;      // Frames a key is held before it starts repeating
    u8 repeatInterval;   // Frames between repeats
    u8 repeatTimers[10]; // Per key countdown to the next repeat
};

// "VBCP", possibly VBlank Copy Process?
struct GameState_4 {
    void* src;
    void* dest;
    u32 size : 19;
    u32 fill : 1;
    u32 transfer32bits : 1;
    u32 field_A_5 : 1;
    u32 control;
};

struct GameState {
    u16 field_0;
    u16 field_2;
    struct GameState_4* field_4;
    u8 field_8;
    u8 gap8[3];
    struct Process* startProcessLink;
    struct Process* nextProcess;
    struct Process* currentProcess;
    u8 processCount;
    u32 randomSeed;
    u32 gap20;
    u32 playTime;
    struct KeyInput rawInput;
    struct KeyInput input;
    u8 pad50[0x28];
    u16 enabledKeys : 10; // Keys passed from rawInput to input
    u16 field_78_10 : 2;
    u16 field_78_12 : 1;
    u16 field_78_13 : 1;
    u16 field_78_14 : 1;
    u16 field_78_15 : 1;
    u16 field_7A; // Flags set and cleared by sub_80EAB20
    u16 field_7C; // Flags set by sub_80EAB20
    u8 pad7E[0x2];
    struct OamData oamBuffers[2][128]; // Shadow OAM, double-buffered (field_888_3 selects)

    u16* oamCursor; // Where gOamNodesCopy writes next in oamBuffers
    u32 field_884;
    u16 field_888_0 : 1;
    u16 isGameBoyPlayer : 2; // Keep an eye on this, is probably an enum.
    u32 field_888_3 : 1;
    u16 field_888_4 : 1;
    u16 field_888_5 : 1;
    u16 field_888_6 : 1;
    u16 field_888_7 : 1;
    u16 field_889_0 : 1;
    u32 field_889_1 : 4;
    u16 field_889_5 : 4;
    u16 field_88A_1 : 1;
    s32 field_88A_2 : 1;
    s32 field_88A_3 : 1;
    u32 field_88A_4 : 1;
    u32 field_88A_5 : 1;
    s32 field_88A_6 : 1;
    s32 field_88A_7 : 1;
    u32 rumbleEnabled : 1;
    u32 field_88B_1 : 7;
    u8 soundEnabled : 1;
    u8 field_88C_1 : 2;
    u16 vCount : 7;
    u8 sfxFadeActive : 1;
    u8 bgm0FadeActive : 1;
    u8 bgm1FadeActive : 1;
    u8 field_88D_5 : 1;
    u8 field_88D_6 : 1;
    u8 pad2[0x2];
    u16 sfxVol;
    u8 sfxVolFadeDuration;
    u8 sfxVolFadeElapsed;
    u16 sfxVolFadeTarget;
    s16 sfxVolFadeStep;
    u16 bgmSongId[2];
    u16 bgmVol[2]; // Q8.8
    u16 bgmSavedVol[2]; // Q8.8
    u16 field_8A4[2];
    u8 bgmVolFadeDuration[2];
    u8 bgmVolFadeElapsed[2];
    u16 bgmVolFadeTarget[2];
    s16 bgmVolFadeStep[2];
    // TODO: what sound type is this associated with?
    u8 field_8B4[2];
    u8 field_8B6[2];
    u16 field_8B8[2];
    s16 field_8BC[2];
    u8 field_8C0;
    u8 field_8C1; // Frame step (sub_803E070)
    u8 pad2_3[0x2];
    void (*vBlankFunc)();
    void (*field_8C8)();
    void (*field_8CC)();
    struct Random *random;
};

// RoomHeader::flags
enum RoomFlags {
    // BG1-3 drawing order, front to back (BG priority 1-3)
    ROOM_FLAG_LAYERS_BG1_BG2_BG3 = 0x00,
    ROOM_FLAG_LAYERS_BG1_BG3_BG2 = 0x20,
    ROOM_FLAG_LAYERS_BG3_BG1_BG2 = 0x40,
    ROOM_FLAG_LAYER_ORDER_MASK = 0x60,

    ROOM_FLAG_UNDERWATER = 0x10,
};

// Header of each room (table at 0x083A78D4, current room copied to stru_3000DD0)
struct RoomHeader {
    u8 nameIndex;
    u8 mapIconIndex;          // Brothers' icon position on the suitcase map
    u8 flags;                 // RoomFlags
    u8 imageIndex;            // Index into byte_83AAA6C (compressed graphics)
    u8 tilesetIndex;          // Index into 0x083AAC4C
    u8 paletteIndex;          // Index into 0x083AAD68
    u8 field_6;               // Index into dword_83AADD0 (collision set)
    u8 tileAnimationIndex;    // Index into 0x083B283C
    u8 paletteAnimationIndex; // Index into 0x083B79C4
    u8 blendingIndex;         // Index into 0x083B78AC
    u8 tileModsIndex;         // Index into 0x083B7108
    u8 field_B;
    u16 layerScroll; // BG scroll rates and modes
    u16 mapScriptsIndex;
    u16 objectsIndex;
    u16 layerOffsets; // BG start offsets
    u8 songId;
    u8 field_15;
    u16 itemBlocksIndex;
};

// Map files of each room (word_83AAE08)
struct struc_83AAE08 {
    u16 layers[3]; // dword_8754D74 files of layers 2-0 (0xFFFF: layer follows layer 2)
    u16 field_6;   // dword_88E08E0 file (MIDS data)
};

struct struc_83AFC5C {
    u8 field_0;
    u8 field_1;
    u8 field_2;
    u8 field_3;
    u8 pad4[3];
    u8 field_7; // Bits 4-5: field_28/field_2A rate, bits 0-1: which one is 4 instead
    u8 field_8; // High nibble: field_24 / 32, low nibble: field_26 / 16
    u8 field_9; // BG0 (high nibble) and BG1 (low nibble) priority index
    u8 padA[2];
};

struct struc_83AFE48 {
    u8 files[4]; // dword_89FC058 files
};

// Tileset table (stru_83AAC4C): dword_86FFC20 files of the two MPCL halves
struct struc_83AAC4C {
    u16 field_0;
    u16 field_2;
};
// Tile mods table (stru_83B7108): field_4 = dword_89744D0 file
struct struc_83B7108 {
    u16 field_0;
    u16 field_2;
    u16 field_4;
    u16 field_6;
};

enum SpriteBank {
    SPRITE_BANK_FIELD_BROTHERS,
    SPRITE_BANK_BATTLE_BROTHERS,
    SPRITE_BANK_FIELD_CHARACTERS,
    SPRITE_BANK_BATTLE_MONSTERS,
    SPRITE_BANK_MINI_GAMES,
    SPRITE_BANK_MENU,
    SPRITE_BANK_BATTLE_INTERFACE,
    SPRITE_BANK_OBJECTS,
    SPRITE_BANK_FIELD_MONSTERS,
    SPRITE_BANK_TITLE_AND_ENDING,
    SPRITE_BANK_10,
};

// Sprite id of a dSpriteInfo entry: bits 12-15 hold the bank + 1, bits 0-11 the index in the bank
#define SPRITE_ID(bank, index) ((((bank) + 1) << 12) | (index))
// Palette id of a dSpritePalettes entry, encoded the same way
#define PALETTE_ID(bank, index) ((((bank) + 1) << 12) | (index))

// Entries of dSpriteInfo[][]
struct SpriteInfo {
    u32 palette : 9;   // dSpritePalettes/dSpriteGameBoyPlayerPalettes, dSpritePaletteCounts
    u32 tiles : 9;     // dSpriteTiles
    u32 animation : 9; // dSpriteAnimations
    u32 field_0_27 : 1;
    u32 field_0_28 : 1;
    u32 field_0_29 : 2;
    u32 uncompressed : 1; // The tiles need no decompression
};

// Sprite banks, in asm/sprites (made by tools/split_sprites.py)
extern struct SpriteInfo dFieldBrothersSpriteInfo[];
extern u8* dFieldBrothersSpriteAnimations[];
extern u32 dFieldBrothersSpriteTiles[];
extern void* dFieldBrothersSpritePalettes[];
extern void* dFieldBrothersSpriteGameBoyPlayerPalettes[];
extern u8 dFieldBrothersSpritePaletteCounts[];
extern struct SpriteInfo dBattleBrothersSpriteInfo[];
extern u8* dBattleBrothersSpriteAnimations[];
extern u32 dBattleBrothersSpriteTiles[];
extern void* dBattleBrothersSpritePalettes[];
extern void* dBattleBrothersSpriteGameBoyPlayerPalettes[];
extern u8 dBattleBrothersSpritePaletteCounts[];
extern struct SpriteInfo dFieldCharactersSpriteInfo[];
extern u8* dFieldCharactersSpriteAnimations[];
extern u32 dFieldCharactersSpriteTiles[];
extern void* dFieldCharactersSpritePalettes[];
extern void* dFieldCharactersSpriteGameBoyPlayerPalettes[];
extern u8 dFieldCharactersSpritePaletteCounts[];
extern struct SpriteInfo dBattleMonstersSpriteInfo[];
extern u8* dBattleMonstersSpriteAnimations[];
extern u32 dBattleMonstersSpriteTiles[];
extern void* dBattleMonstersSpritePalettes[];
extern void* dBattleMonstersSpriteGameBoyPlayerPalettes[];
extern u8 dBattleMonstersSpritePaletteCounts[];
extern struct SpriteInfo dMiniGamesSpriteInfo[];
extern u8* dMiniGamesSpriteAnimations[];
extern u32 dMiniGamesSpriteTiles[];
extern void* dMiniGamesSpritePalettes[];
extern void* dMiniGamesSpriteGameBoyPlayerPalettes[];
extern u8 dMiniGamesSpritePaletteCounts[];
extern struct SpriteInfo dMenuSpriteInfo[];
extern u8* dMenuSpriteAnimations[];
extern u32 dMenuSpriteTiles[];
extern void* dMenuSpritePalettes[];
extern void* dMenuSpriteGameBoyPlayerPalettes[];
extern u8 dMenuSpritePaletteCounts[];
extern struct SpriteInfo dBattleInterfaceSpriteInfo[];
extern u8* dBattleInterfaceSpriteAnimations[];
extern u32 dBattleInterfaceSpriteTiles[];
extern void* dBattleInterfaceSpritePalettes[];
extern void* dBattleInterfaceSpriteGameBoyPlayerPalettes[];
extern u8 dBattleInterfaceSpritePaletteCounts[];
extern struct SpriteInfo dObjectsSpriteInfo[];
extern u8* dObjectsSpriteAnimations[];
extern u32 dObjectsSpriteTiles[];
extern void* dObjectsSpritePalettes[];
extern void* dObjectsSpriteGameBoyPlayerPalettes[];
extern u8 dObjectsSpritePaletteCounts[];
extern struct SpriteInfo dFieldMonstersSpriteInfo[];
extern u8* dFieldMonstersSpriteAnimations[];
extern u32 dFieldMonstersSpriteTiles[];
extern void* dFieldMonstersSpritePalettes[];
extern void* dFieldMonstersSpriteGameBoyPlayerPalettes[];
extern u8 dFieldMonstersSpritePaletteCounts[];
extern struct SpriteInfo dTitleAndEndingSpriteInfo[];
extern u8* dTitleAndEndingSpriteAnimations[];
extern u32 dTitleAndEndingSpriteTiles[];
extern void* dTitleAndEndingSpritePalettes[];
extern void* dTitleAndEndingSpriteGameBoyPlayerPalettes[];
extern u8 dTitleAndEndingSpritePaletteCounts[];
extern struct SpriteInfo dBank10SpriteInfo[];
extern u8* dBank10SpriteAnimations[];
extern u32 dBank10SpriteTiles[];
extern void* dBank10SpritePalettes[];
extern void* dBank10SpriteGameBoyPlayerPalettes[];
extern u8 dBank10SpritePaletteCounts[];

// Entries of stru_83A065C
struct struc_83A065C {
    s8 x;
    s8 y;
    u16 attr0;
    u16 attr1;
    u16 attr2;
};

// Collision map cell (get_coldef_ptr_by_xz)
struct Coldef {
    u32 primaryShape : 3;
    u32 floorType : 4;
    u32 solid : 1;
    u32 primaryHeight : 4;
    u32 gap : 4;
    u32 secondaryShape : 4;
    u32 secondaryHeight : 4;
    u32 primaryPriority : 2;
    u32 secondaryPriority : 2;
    u32 priorityOverride : 1;
    u32 tileFlags : 2;
    u32 heightScale : 1;
};

struct Sprite;

struct struc_203FFF8 {
    u32 field_0;
    u8 field_4;
    u8 field_5;
    u8 field_6 : 7;
    u8 field_6_7 : 1;
    u8 field_7_0 : 2;
    u8 field_7_2 : 1;
    u8 field_7_3 : 1;
    u8 field_7_4 : 3;
    u32 field_7_7 : 1; // TODO: either this or isGameBoyPlayer is u32
};

struct LoadMenuItem {
    u16 id;
    u8 field_2;
    u8 field_3;
    u8 field_4;
    u8 field_5_0 : 1;
    u8 field_5_1 : 1;
    u8 pad5[2];
};

struct LoadMenuEntry {
    struct LoadMenuItem items[2];
    u16 field_10;
    u16 field_12;
    u8 field_14;
    u8 field_15;
    u8 field_16;
    u8 field_17;
    u8 field_18;
    u8 pad19[3];
};

struct TmevData {
    u8 pad0[4];
    u8* field_4;
};

struct SaveSlotPlayer {
    u16 roomId;
    u8 field_2_0 : 3;
    u8 field_2_3 : 5;
    u8 pad3;
    s16 field_4;
    s16 field_6;
    s16 field_8;
    s16 field_A;
};

struct struc_3000FF4_0 {
    u8 pad0[0x4];
    u32 field_4 : 24; // Experience? (sub_811DE10 shows the table dLevelUps's value minus it)
    u8 field_7_0 : 2;
    u8 field_7_2 : 6;  // Bits 0-2 of the 9 flags of sub_80EA064
    u16 field_8_0 : 6; // Bits 3-5
    u16 field_8_6 : 6; // Bits 6-8
    u8 padA[0x4];
    u16 field_E;   // HP? (sub_80E9EE0 keeps it at 1 or more when lowering it)
    u16 baseMaxHp; // The base stats are without equipment
    u16 maxHp;
    u16 field_14; // BP? (kept at 0 or more)
    u16 baseMaxBp;
    u16 maxBp;
    u16 basePow;
    u16 pow;
    u16 field_1E; // Base value of field_20
    u16 field_20;
    u16 baseDef;
    u16 def;
    u16 field_26; // Base value of field_28
    u16 field_28;
    u8 pad2A[6];
    u8 level;
    u8 badge;       // Index in dBadges
    u8 pants;       // Index in dPants
    u8 field_33[3]; // field_33[0]: index in stru_83BEBB8 (0xFF: none)
    u8 field_36;    // dPants[pants].field_6
    u8 field_37;    // dPants[pants].field_A
    u8 field_38[4];
};

struct struc_3000FF4 {
    struct struc_3000FF4_0 field_0[2]; // One entry per brother, indexed by FieldObject::objectIndex
    struct LoadMenuItem field_78[2];
    u16 field_88; // Coins
    // Inventory (changed by EventBase::sub_80EA144)
    u8 field_8A[0x20];
    u8 field_AA[8];
    u8 field_B2[8];
    u8 field_BA[0x38]; // Number of each item of dBadges
    u8 field_F2[0x38]; // Number of each item of dPants
    u8 field_12A[0x10];
    u8 field_13A[0x38];
    u8 field_172[0x38];
    u8 field_1AA[0x10];
};

// One entry per brother and level (0x083BAEAC, levels 1-99)
struct LevelUp {
    u8 field_0[6];
    u16 field_6; // Bits 0-15 of a 24-bit value (experience for the next level?)
    u8 field_8;  // Bits 16-23
    u8 pad9[3];
};

// Equipment (0x083BD844 and 0x083BE67C, one entry per item)
struct Equipment {
    struct ItemText** texts; // One per language
    u16 field_4;
    u8 field_6; // Stat changed by field_8 (100-103, drawStat), or another effect (struc_83BF370)
    u8 pad7;
    u16 field_8;
    u8 field_A; // Stat changed by field_C, or another effect
    u8 padB;
    u16 field_C;
    u8 field_E;
    u8 field_F;
    u8 field_10;
    u8 field_11; // Bit n: brother n can wear it
    u8 pad12[2];
};

struct struc_83BF370 {
    struct ItemText** texts; // One per language
    u8 field_4;    // Sprite (drawEffectPreview, 0: none)
    u8 field_5;
    u8 pad6[2];
};

struct SaveSlotData {
    u32 field_0_0 : 1;
    u32 field_0_1 : 1;
    u32 field_0_2 : 1;
    u32 leadingBrother : 1; // enum Brother
    u32 field_0_4 : 1;
    u32 brothersTogether : 1;
    u32 field_0_6 : 3;
    u32 field_0_9 : 1;
    u32 brothersForm : 3; // BrothersForm (FieldManager::brothersForm)
    u32 field_0_13 : 5;
    u32 field_0_18 : 1;
    u32 field_0_19 : 1;
    u32 field_0_20 : 10;
    u32 field_0_30 : 2;
    struct SaveSlotPlayer field_4[2];
    struct struc_3000FF4_0 field_1C[2];
    struct LoadMenuEntry entry;
    u8 padB0[0x63C];
    u32 field_6EC;
};

struct SaveSlot {
    u8 field_0; // Slot index
    u8 field_1; // Checksum of data
    u8 field_2; // 'A'
    u8 field_3; // 'D'
    struct SaveSlotData data;
    u8 field_6F4[4];
};

struct EeprStruct1 {
    char name[6];
    u8 field_6;
    u8 field_7;
    u8 field_8_0 : 3;
    u8 field_8_3 : 1;
    u8 field_8_4 : 1;
    u8 field_8_5 : 1;
    u8 field_8_6 : 1;
    u8 pad9[6];
    u8 field_F; // Checksum of bytes 0x8-0xE
    struct SaveSlot slots[3];
};

// A running script (0xA8 bytes): position, end, return position, registers, counter stack, flags and
// parent. MapEventInfo has four (its slots); FieldObjectEvent (the script of a field object) extends
// it.
struct EventThread {
    u8* position;     // Read position in the script
    u8* endPosition;  // The script ends when position reaches it (NULL: until commandEnd/commandReturn
                      // set it)
    u8* nextPosition; // Script to run when this one ends (started by sub_80EB838)
    u8* nextEndPosition;
    u8* returnPosition;  // Set by commandCall, cleared when a script starts (setCurrentScript)
    u8* commandPosition; // Start of the current command
    u32 registers[0x10]; // Script registers 0-0xF (getRegister)
    s32 counters[0x10];  // Counter stack (field_A6 entries; sub_80EA928 pushes, sub_80EA904 pops)
    s32 compareValue;    // Compared by commandCompareJump (set by commandSetCompareValue)
    s32 waitFrames;      // Counter (sub_80EB490)
    u16 flags;           // 1: running, 4: waiting for a child script, 8: the parent waits for this one
    u16 nextFlags;
    u8 parentIndex; // The script that started this one: slot 0-3 or field object index + 4; 0xFF: none
    u8 nextParentIndex;
    u8 field_A6; // Depth of the counter stack
    u8 currentOpcode;
};

struct struc_3000D40 {
    u16 field_0_0 : 1;
    u16 field_0_1 : 1;
    u16 slot : 2;
};

// The buffer at off_839EC80.
struct struc_839EC80 {
    u8 field_0;
    u8 field_1_0 : 1;
    u8 field_1_1 : 7;
    u8 pad_2[0xE];
    u16 field_10_0 : 9;
    u16 field_10_9 : 7;
    u16 field_12_0 : 9;
    u16 field_12_9 : 7;
};

// Process at dword_3000D44 (implemented in asm, update near sub_801BC40).
struct struc_3000D44 {
    u8 pad_0[0x20];
    u16 field_20;
    s8 field_22; // field_22-field_24 are set by sub_801BBE4
    s8 field_23;
    s8 field_24;
    s8 field_25;
    u8 field_26;
    u8 field_27;
    u8 field_28_0 : 1;
    u8 field_28_1 : 1;
    u8 field_28_2 : 4;
    s8 field_29; // 1 or -1 (sub_80EAD98)
};

struct struc_3000FB8 {
    u16 field_0; // Cursor position, set by sub_80E635C from field_8/field_18 or the field_1B5 window
    u16 field_2;
    u32 field_4_0 : 1;
    u32 field_4_1 : 2;
    u32 field_4_3 : 3;
    u32 field_4_6 : 8;
    u32 field_4_14 : 2;
    u8 pad_6[0x2];
    u16 field_8[8]; // Choice cursor positions added by control code 4 (sub_80E635C)
    u16 field_18[8];
    u16 field_28; // field_28-field_2E and field_32 are set by struc_3000FCC's constructor
    u16 field_2A;
    u16 field_2C;
    u16 field_2E;
    u8 field_30; // Compared by sub_80EAE9C
    u8 field_31; // Cleared by sub_80EB09C
    u8 field_32;
};

struct Popup {
    // Made this a bitfield to match options_update.
    u8 isClosing : 1;
    s8 zoomFrame;
    u8 x;
    u8 y;
    u8 width;
    u8 height;
};

struct struc_15 {
    u32 field_0;
    // Font table: [0] is the default font, [n] (n = 1-5) the font of characters after 0xFF - n. A font
    // starts with a header word (bits 0-3: line height / 4, bits 4-7: character width / 4), followed
    // by 4-bit character widths - 1 (sub_8199624, sub_80E8944).
    u32** field_4;
    // Probably a char string but not sure.
    u8* field_8;
    u8 field_C; // x
    u8 field_D; // y
    u8 field_E;
    u8 field_F;
    u8 field_10_0 : 4; // Letter spacing
    s8 field_10_4 : 4; // Line spacing
    u8 field_11;
    u16 field_12_0 : 1;  // Double line height
    u16 field_12_1 : 1;  // Double character width
    u16 field_12_2 : 2;  // Alignment (sub_8199624)
    u16 field_12_4 : 1;  // Proportional font (widths from the font)
    u16 field_12_5 : 1;  // Clear at the start of a line (sub_8199624 moves to the next line)
    u16 field_12_6 : 4;  // Space width
    u16 field_12_10 : 6; // Width in tiles (sub_8199624)
};

struct Item {
    u8 field_0; // Type
    u8 field_1;
    u8 field_2; // Icon (tile offset in the items page)
    u8 field_3;
    u8 field_4;
    u8 field_5;
    u8 pad6[2];
    u16 field_8; // Amount added to a stat (types 4-10)
    u16 field_A;
    struct ItemText** texts; // One per language
};

// Entries of dKeyItems
struct KeyItem {
    struct ItemText** texts; // One per language
    u16 spriteId;
    u16 field_6;
    u32 animation;
};

struct Bean {
    struct ItemText** texts; // One per language
    u8 field_4;
    u8 pad5[7];
};

// Parent process of the save menu; the real type is unknown.
struct struc_16 {
    u8 pad0[0x208];
    u8 field_208_0 : 2;
    u8 leadingBrother : 1; // enum Brother
    u8 field_208_3 : 1;
    u8 brothersTogether : 1;
    u8 field_208_5 : 1;
    u8 field_208_6 : 1;
    u8 field_208_7 : 1;
};

// Function prototypes
void IntrMain(void);
u16 sub_81152FC(void*, u16);
u16 ArcTan2(s16, s16);
u16 sub_80E9594(s32, s32); // Like ArcTan2 (in the message window file)
void sub_801B5A0(void*, int, int, int, int, int, int, int, int, int);
void sub_801B390(void*, u8, int*, int*, int*);
void sub_8116654(void*, u8);
u16 sub_8116A2C(u16, u8, u8);
void sub_805C8A4(void*, int);
void sub_805C908(void*, u16);
struct Coldef* sub_803FBA4(void* map, int x, int y, int* floor, int* ceiling, int* top, bool arg6,
                           bool arg7);
void sub_8116680(void*, u8);
void sub_803FDBC(int bank, int id, int angle, u8* animation, u8* flip);
u8 sub_8114C1C(void*, u8, u16, u8, u16, u16);
void sub_8115048(void*, u8, u8);
void sub_81994EC(int*, void*);
u16* sub_80FB790(u16, u8*);
void sub_8116610(struct Process*);
void sub_80507E0__12FieldMonster(struct FieldMonster*);
u16* sub_80FB7BC(u16, u8*);
void sub_81165CC(struct Process*, int);
void sub_815085C(int);
void sub_812F5D8(void*, u8, char*);
s32 sub_8057568(void);
u8 sub_81233B4(void);
u8 sub_8124740(struct struc_203FFF8*, u8);
bool sub_8124978(int, u8);
void sub_8124C44(u8*, u16);
u16 sub_8124D84(int, int, u16);
bool sub_8124E9C(u8*);
bool sub_8125000(u8*);
void copy_callarm_fill_memory(void (*buffer)(void));
void sub_8199498(void (*buffer)(void));
void sub_81DD76C(void);
void sub_812418C(void);
u16 sub_8124270(u16, u16);
void* sub_801B75C(void*);
void sub_80FAFD8(void*, int);
void sub_81166AC(struct Process*, int);
void popup_animate(struct Popup*);
void title_screen_scroll_sky_vblank(void);
int sub_812454C(void);
struct struc_203FFF8* sub_81251DC();
struct Process* init_ybpa_process_8114B4C(void*, u8, char*, u8);
void sub_80E8DE4(void);
void sub_80E8DC0(void);
void* sub_80FB080(void*, u8, char*);
void* sub_80F92DC(void*, int, int, void*, int, void*, int, int, int, int);
void sub_80E9384(void*, int);
void sub_8125220(u8, u8*, u8);
u8 sub_81252BC(u8*, s32);
void sub_8083860(void*, u8, u16, u16, char*, u8);
void sub_8083934(void*, u8, u16, u16, int, u8, int, int);
char* getLocationName(u16 nameIndex);
char* getRoomLocationName(u16 roomId);
u8 sub_8116B48(u8*, u8, u8);
u8 sub_811795C(u8, u8*, u8);
int sub_8116E84(u8);
void sub_801B748(void*, s16*, int, int);
u8 sub_8117270(u8, u8, u8);
u8 sub_80FAEEC(void*);
void sub_80FAF28(void*);
void sub_80FAF8C(void*, u8*);
u8 sub_801B1C8(void*, int*, int*);
u8 sub_8117778(u8, u8, u8, u8);
void* sub_80E9414(void*, int);
void sub_81151E4(void*, u8, u16, u16, u16, u16, int, int);
u8 sub_8116620(void*);
u16 sub_8123DC4(u16, u16);
void sub_8123BA8(int);
u8 sub_812378C(int, u8, u8*);
void sub_819A43C(void);
struct SoundInfo;
void sub_819AFA8(struct SoundInfo* arg0);
s32 sub_819B970(s32, s32);
s32 sub_819B9B4(s32, s32);
s32 sub_819BA10(s32, s32);
s32 sub_819BABC(s32);
s32 sub_819BA00(void);
s32 sub_819B9E8(s32);
s32 sub_819B9D0(s32);
s32 sub_819BA2C(void);
s32 sub_819B984(s32);
s32 sub_819B99C(s32);
void sub_819A600(void);
void sub_819B95C(void);
void sub_819A5D2(void);
u32** sub_81980C8(int);
void sub_8199E48(void*, int, int, int, u32*, u8, int, u8);
void sub_80FC198(void);
void sub_812335C(void);
void sub_80E8E78(struct struc_3000FC8*, u8);
u8 sub_80E8EA0(struct struc_3000FC8*, u8);
void sub_80F03C8(struct BEVS*);
void sub_80E57FC();
void sub_80E5810();
void* sub_80E3FD8(void* buffer);
void sub_8199888(struct struc_15*, int);
u8* sub_80E8C28(void*, u16, u32);
u8* sub_80E8D20(void*, u16);
void sub_80E8F38(struct struc_3000FCC*, u16, u16);
void sub_80E8FB8(struct struc_3000FCC*, struct struc_3000FCCEntry*, u16 x, u16 y, u8 width, u8 height);
void sub_80E90CC(struct struc_3000FCC*, u8* tiles, s16 x, s16 y, u8 width, u8 height);
void sub_80E91B4(struct struc_3000FCC*, u8* tiles, s16 x, s16 y, u8 width, u8 height);
void sub_80EFC08(struct EVTS*);
void sub_80EFE7C(struct EVTS*);
void sub_80F0000(struct EVTS*);
u8 sub_8122E30(u8 type, u8 id, u8 amount);
// Command handlers of FieldEventScript::executeNextCommand
s8 script_cmd_80F17C4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
u32 sub_81DD77C(s32, u32); // ARM veneer; random value below the first argument?
s32 sub_8199480(s32, s32); // ArcTan2 >> 8; callers pass and get ints, though it truncates to s16/u8
s8 script_enable_flag_2(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F04F8(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F0540(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F056C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F05DC(struct FieldEventScript*, struct FieldObjectEvent*, s32*, u32*);
s8 sub_80F0618(struct FieldEventScript*, struct FieldObjectEvent*, s32*, u32*);
s8 sub_80F0678(struct FieldEventScript*, struct FieldObjectEvent*, s32*, u32*);
s8 sub_80F06EC(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0704(struct FieldEventScript*, struct FieldObjectEvent*);
s8 sub_80F0724(struct FieldEventScript*, struct FieldObjectEvent*);
s8 sub_80F0744(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0780(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0794(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0814(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F087C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F08A0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F08C0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0914(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0938(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F095C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0984(struct FieldEventScript*, struct FieldObjectEvent*);
s8 sub_80F09A8(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F09E8(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0A30(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0AE0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0B0C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0B4C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0B80(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0BA4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0BC0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0BD8(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0BF0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0C08(struct FieldEventScript*, struct FieldObject*);
s8 sub_80F0CC4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0D38(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0DA0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0E18(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0E80(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F0EEC(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F0F60(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F0FA0(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1054(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1088(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F10E0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F110C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F112C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1170(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F11D0(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1230(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F12C8(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F131C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F13A4(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F143C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1478(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1490(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F14C4(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F14D4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F155C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F15DC(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1648(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F16C0(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1738(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F17DC(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F17F4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1858(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F18C4(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1934(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1998(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1A1C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1A3C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1A7C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1AA4(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*);
s8 sub_80F1AE4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1AEC(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1B14(struct FieldEventScript*, struct FieldObjectEvent*, s32*, u32*);
s8 sub_80F1BA4(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1C0C(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1C34(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1CF8(struct FieldEventScript*, struct FieldObjectEvent*, s32*);
s8 sub_80F1C7C(struct FieldEventScript*, struct FieldObject*, struct FieldObjectEvent*, s32*, u8, u8);
void sub_805C73C(struct Process*, u32);
void sub_80F0184(struct EVTS*);
void sub_80F032C(struct EVTS*);
void get_field_object_count(u16 roomId, u8* count);
void init_fobj_with_data_80FB128(u16 roomId, u8 index, void* object);
u8 get_field_object_type(u16 roomId, u8 index);
u8 sub_80FB6D4(u16 roomId, u8* arg1, void* object);
void sub_80FB448(u8 arg0, void* owner, void* object);
// Writes a brother index (enum Brother) to brother; returns 0 without writing it.
u8 sub_80FBD44(struct FieldManager* fieldManager, u8* brother);
u8 sub_80FBB50(s16* bounds, struct FieldObject* object, struct FieldObject* other, u16 arg3, u16 arg4);
u8 sub_80FBDE0(s16* bounds, struct FieldObject* object, s16 maxZ, s16 minZ);
void sub_80FC1F8(void);
void sub_801BD30(void);
void sub_801BC40(struct struc_3000D44*, u16, u8);
void sub_801BBE4(struct struc_3000D44*, s8, s8, s8);
void sub_80E8EE0(struct struc_3000FC8*, u8); // Hides entry n's sprite and clears field_F
void sub_8054378(void*, u8, char*, u8);
void sub_8123340(void);
u8 sub_81251F0(void);
u8* sub_80FB7E0(u16);
u8* sub_80FB7F0(u16);
void sub_80F01D4(struct EVTS*, int, int);
void sub_80298B0(void);
void init_btl_process_80FC25C(void*, u8, char*, void*);
void sub_8029888(void (*)(void), int);
void sub_8029910(void);
void sub_805BFF0(struct Process*);
void sub_805BED8(struct Process*);
void sub_805C9DC(void*, u8);
struct Process* sub_8079D1C(void*, int, char*, u8, u16, u16*, int, int, void (*)(s16*));
void sub_80292A0(s16*);
void sub_801BD50(int);
void sub_81230D0(u8 brother);
u16 sub_8199624(struct struc_15*);
void sub_8199D5C(struct struc_15*, int, u8, int);
void sub_8199D78(struct struc_15*, void*, int, u8, u8, int, int, int, int, int);

// EWRAM
// These have likely their address defined by hand as they are at the end of EWRAM. We should find a
// neat place for them later. For gSpriteContext, there actually exists a pointer in IWRAM that points
// to this, which kind of explains why that pointer exists. So maybe some of these symbols have
// hardcoded addresses as macros, but I am not sure about it yet.
extern struct SpriteContext gSpriteContext;
extern struct SpriteHeapBlock gSpriteHeap;
extern struct struc_203FFF8 stru_203FFF8;
extern u16 word_203FFC4[];

// IWRAM
extern void (*gIntrTable[INTERRUPT_COUNT])(void);
extern struct EeprStruct1* dword_3000FFC;
extern u8 byte_3001004;
extern u8 byte_3001006[2];
extern struct struc_3000FF4* dword_3000FF4;
extern struct Equipment dBadges[];
extern struct Equipment dPants[];
extern struct LevelUp dLevelUps[2][99];
extern struct struc_83BF370 dEquipmentEffects[];
extern struct struc_83BF370 stru_83BEBB8[]; // Equipment of the third list, field_4: effect
extern struct LoadMenuItem* dword_3000FF8;
extern struct struc_3000FF4_0 dStartingStats[2]; // Initial stats of each brother
extern struct RoomHeader stru_3000DD0;
extern struct RoomHeader stru_3000DE8;
extern struct DecompressJob stru_3000DC0;
extern struct struc_3000D40 stru_3000D40;
extern struct FieldManager* dword_3000D7C;
extern u16* dword_3000FE4; // The two pointers to the WIN0H table of the suitcase menu
extern u16* dword_3000FE8;
extern struct struc_3000D44* dword_3000D44;
extern u16 word_2000272;
extern u8 byte_3000C24;
extern u16 word_83B8F24[]; // EVTS::sub_80EF618: two 16-color window palettes
extern u16 word_83BA4B4[]; // sub_80E9D50: height per index
// Field script command tables, indexed by engine (0 field, 1 battle, 2 menu); EVTS's constructor
// installs index 0 into CommonEvent.
extern u8* off_83B9704[];  // CommonEvent::hasResultVariable
extern u8* off_83B98C4[];  // CommonEvent::argumentCount
extern u8* off_83B9D00[];  // CommonEvent::argumentSizes
extern u8* off_83BA13C[];  // CommonEvent::argumentSigns
extern u16* off_83BA4A8[]; // CommonEvent::argumentPropertyIndex
extern u8 byte_83B950C[];  // Default last argument of script_cmd_show_reaction_bubble per bubble
extern void (*dword_3000D80[2])(void);
extern u32 dword_3000E00;
extern u32 dword_3000E04;
extern struct BGBM* dword_3000D88; // FieldManager::sub_803E070: "BGBM"
extern s16* dword_3000D8C;         // FieldManager::sub_803E070: "PBUF", transformed vertices
extern u8* dword_3000D90;          // FieldManager::sub_803E070: "SBUF", face draw order
extern s16* dword_3000D94;         // FieldManager::sub_803E070: "SZBF", face depths
extern u8 byte_3000D98;            // FieldManager::sub_803E070: rotation angles
extern u8 byte_3000D99;
extern u8 byte_3000D9A;
extern s16 word_3000D9C; // FieldManager::sub_803E070: scale
extern u8 byte_3000D9E;
void sub_801DB58(void*);
void sub_801DC00(void*, int);
void sub_801DC38(void*);
void sub_801DC4C(void*, int x0, int y0, int x1, int y1, int x2, int y2, int x3, int y3, int color,
                 bool arg10);
void sub_801DD80(void*, int x0, int y0, int x1, int y1, int x2, int y2, int color, bool arg8);
void sub_801DE8C(void*);
extern struct EVTS* dword_3000D78;
// ARM code in ROM that is copied to RAM: the script bit reader sub_8000F9C ends where sub_8001010
// starts. sub_8000DB4-sub_8000F9C and sub_8001010-sub_8001AF8 are copied by the message windows
// (sub_80E3FD8, sub_80E5810).
extern u8 sub_8000DB4[];
extern u8 sub_8000F9C[];
extern u8 sub_8001010[];
extern u8 sub_800112C[]; // Message window frame drawing routines (struc_3000FCC::sub_80E7B48)
extern u8 sub_80013E4[];
extern u8 sub_8001778[];
extern u8 sub_80018A8[];
extern u8 sub_8001A60[];
extern u8 sub_8001AF8[];
extern u8* dword_83D6C58[]; // Object list header per list index (see init_fobj_with_data_80FB128)
// Callbacks a field object's script can install in FieldObjectEvent::behavior (sub_80EE440, 0x34
// entries).
extern void (*off_83C9FC0[])(struct FieldManager* fieldManager, struct FieldObject* object);
extern u16 gBuzzerKeys; // Keys that play the buzzer (sfx 0x50) when pressed in FIELD_MODE_NORMAL; saved
extern void* dword_3000FB4;
extern struct struc_3000FB8* dword_3000FB8;
extern struct struc_3000FBC* dword_3000FBC;
extern u16 word_83B9512[]; // Sound effects of the message windows (struc_3000FCCEntry::field_41_5)
extern u8 byte_83B9530[];  // sub_80E5BCC: text y offset per window height - 4 (0-5)
extern u8 byte_83B8F64[];  // Message window frame tiles (struc_3000FCC's constructor)
extern struct struc_3000FC8* dword_3000FC8;
extern struct struc_3000FCC* dword_3000FCC;
extern struct MapEventInfo* dword_3000FD0;
extern struct BEVS* dword_3000FD4;
extern struct GameState gGameState;
extern void (*dword_3001034)(int, void*, int);
extern int (*dword_3001038)();
// IWRAM routine that fills the pixel rectangle (left, top)-(right, bottom) of 4bpp tiles (columns
// tiles wide) with color (8 pixels per word).
extern void (*dword_3000F8C)(u8* tiles, u8 columns, int left, int top, int right, int bottom,
                             u32 color);

// ROM
extern struct RoomHeader stru_83A78D4[]; // Header of each room
extern struct Warp* dword_83AF418[];     // Warp list of each room
extern char*** dLocationNameTable[100]; // [RoomHeader::nameIndex][language] points to the location name
extern u8 dword_821F808[];
extern s16 word_83A75DC[]; // Indexed by S_MP::layerFlags & 0xF
extern s16 word_83A75EC[];
extern struct struc_83AAE08 word_83AAE08[]; // Per S_MP::roomId
extern struct struc_83AFC5C stru_83AFC5C[]; // Per struc_8CDC2A8::field_1E
extern struct struc_83AFE48 byte_83AFE48[]; // Per stru_83AFC5C::field_0
extern u32 dword_89FC058[];                 // Archive (struc_8CDC2A8 "BBCM" data)
extern u8 byte_83AFFD8[];                   // Palette files per stru_83AFC5C::field_2
extern u32 dword_8A4FCCC[];                 // Archive of palettes (struc_8CDC2A8)
extern u32 dword_8A53B30[];                 // Game Boy Player version of dword_8A4FCCC
extern u8 byte_83AAA6C[];                   // 3 archive entries per room (0xFF: none) + 1 unused?
extern u32 dword_86527F4[];                 // Archive: offsets from its start
extern u32 dword_8754D74[];                 // Archive of map layer data (S_MP::sub_80582DC)
extern u32 dword_86FFC20[];                 // Archive (S_MP::sub_80587BC, tileset halves)
extern u32 dword_88E08E0[];                 // Archive (S_MP::sub_805A00C, MIDS data)
extern u32 dword_88C8730[];                 // Archive of the room palettes
extern u32 dword_88D4808[];                 // Archive of the room palettes for the Game Boy Player
extern u8 byte_83AAD68[];                   // Per RoomHeader::paletteIndex: palette archive file
extern struct Coldef stru_83A75D8;          // Collision cell outside the map
extern struct Coldef* dword_83AADD0[];      // Per RoomHeader::field_6: collision set (256 cells)
extern u32 dword_89744D0[];                 // Archive (S_MP::sub_80587BC, tile mods)
extern struct struc_83AAC4C stru_83AAC4C[]; // Per RoomHeader::tilesetIndex: dword_86FFC20 files
extern struct struc_83B7108 stru_83B7108[]; // Per RoomHeader::tileModsIndex
extern u32 dword_8A57994[];                 // Archive of menu graphics: offsets from its start
extern int loc_8198220();
extern int loc_8198220_2();
// ARM routines in ROM that sprite_routines_copy copies to IWRAM (gOamNodesSort, gOamNodesCopy,
// gOamNodesReset)
extern u8 arm_8000850[];
extern u8 arm_8000850_end[];
extern u8 arm_80008B8[];
extern u8 arm_80008B8_end[];
extern u8 arm_80008F0[];
extern u8 arm_80008F0_end[];
extern u8 arm_8000914[];
extern u8 arm_8000914_end[];
extern u8 arm_800098C[];
extern u8 arm_800098C_end[];
extern int loc_819832C(int, int);
extern int loc_8198350(int, int);
extern u8 loc_81980D8[];
extern u8 loc_8198154[];
// Scripts of the menu (Menu::update)
extern u8 byte_82994A4[];
extern u8 byte_82994C2[];
extern u8 byte_829956B[];
extern u8 byte_829958B[];
extern u8* off_839EC80;
extern u8 byte_83A05EC[];
extern u8 byte_83A061C[];
extern u8 byte_83A0636[];
extern s8 byte_83A0656[];
extern s8*
    off_83A09DC[]; // Indexed by [FieldObject::objectIndex][state] (FieldPlayerCharacter::sub_8048174)
extern u8* off_83A086C[];       // Indexed by [!FieldPlayerCharacter::field_352_7][state]
extern s8 byte_83A09E4[][8][3]; // FieldPlayerCharacter::field_372-374 per animation and direction
extern u16 word_83A0A2C[];      // FieldPlayerCharacter::findWarp: corner masks that may match
extern u8 byte_83A0A2E[];
extern u8 byte_83A0A38[]; // FieldPlayerCharacter::sub_804FC30, indexed by (angle / 32) * 4 + field_26_2
extern u8 byte_83A0A58[8]; // FieldPlayerCharacter::sub_804B360 push directions per angle / 32 for a
                           // single blocked corner
extern u8 byte_83A0A60[8];
extern u8 byte_83A0A68[8];
extern u8 byte_83A0A70[8];
extern u16 word_83A0C5A[]; // FieldPlayerShotBullet animations, indexed by type - 2
extern u16 word_83A0C60[]; // FieldPlayerShotBullet tables, indexed by type - 2
extern s8
    byte_83A0CD6[8][4]; // FieldPlayerShotBullet::sub_804EA68: sides to check per direction, ended by -1
extern s16 word_83A0C66[];
extern u8 byte_83A0C6C[];
extern s16 word_83A0C70[];
extern s16 word_83A0C76[];
extern s16 word_839F564[];          // Direction vectors
extern u8 byte_801349C[][7];        // Packed sprite boxes, indexed by Sprite::id
extern s16 word_83A0B88[][8][6];    // FieldPlayerCharacter::sub_804DBD0 probe offsets
extern s16 word_83A0A78[][2][8][4]; // FieldPlayerCharacter::sub_804D734 hammer boxes per mode, half and
                                    // direction
extern u8 byte_83A0B78[8];          // Sides hit per direction (this object)
extern u8 byte_83A0B80[8];          // Sides hit per direction (the other object)
extern u8 byte_83A0C48[];           // FieldPlayerCharacter::sub_804DBD0: 9 pairs of offset indices
extern struct struc_83A065C stru_83A065C[];
extern u8* off_83A069C[];
extern s8 byte_83A06C0[8][4];
extern s16 word_83A06E0[][2];
extern s16 word_8198504[];
extern s16 word_8198584[];
extern struct Item dItems[];
extern struct KeyItem dKeyItems[]; // ITEM_LIST_KEY_ITEMS_SIZE entries
extern struct Bean dBeans[];
extern u32 off_851F9E8[];
extern u8 sub_8198784[];
extern u8 sub_819941C[];

#ifdef __cplusplus
}
#endif
