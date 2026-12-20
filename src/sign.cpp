#pragma implementation "sign.h"

#include "global.h"
#include "common.h"
#include "decompress.h"
#include "sprite.h"
#include "heap.h"
#include "process.h"
#include "sign.h"
#include "text080575C8.h"
#include "music_player.h"

// Rooms with a sign and the map it shows, ended by room 0xFFFF
struct SignMapEntry dSignMaps[] = {
    { 0x92, 0x201, 260, 176 },  { 0x95, 0x201, 224, 136 },  { 0x9A, 0x201, 204, 168 },
    { 0x8D, 0x201, 274, 240 },  { 0xDB, 0x202, 304, 194 },  { 0xE0, 0x202, 280, 244 },
    { 0xE2, 0x202, 260, 208 },  { 0xE3, 0x202, 248, 192 },  { 0x1EA, 0x202, 240, 232 },
    { 0x114, 0x202, 200, 104 }, { 0xCA, 0x203, 136, 168 },  { 0xCB, 0x203, 100, 160 },
    { 0xC4, 0x203, 68, 162 },   { 0xCC, 0x203, 68, 162 },   { 0xCD, 0x203, 88, 112 },
    { 0xC7, 0x203, 112, 216 },  { 0xCE, 0x203, 180, 192 },  { 0x11E, 0x204, 240, 230 },
    { 0x12A, 0x204, 282, 144 }, { 0x127, 0x204, 304, 184 }, { 0x126, 0x204, 264, 152 },
    { 0x120, 0x204, 320, 216 }, { 0xF9, 0x205, 168, 116 },  { 0xFA, 0x205, 220, 124 },
    { 0x101, 0x205, 200, 180 }, { 0x104, 0x205, 288, 206 }, { 0x107, 0x205, 264, 164 },
    { 0x108, 0x205, 296, 112 }, { 0x109, 0x205, 272, 188 }, { 0x154, 0x206, 230, 294 },
    { 0x15C, 0x206, 184, 282 }, { 0x1F0, 0x206, 168, 242 }, { 0x169, 0x206, 264, 220 },
    { 0x162, 0x206, 232, 228 }, { 0x16C, 0x206, 230, 196 }, { 0x173, 0x206, 232, 132 },
    { 0x171, 0x206, 236, 164 }, { 0x18F, 0x206, 260, 108 }, { 0xFFFF, 0, 0, 0 },
};

// Position (x, y) of each scroll arrow
u16 dSignArrowPositions[4 * 2] = {
    120, 16,  // Up
    224, 88,  // Right
    120, 160, // Down
    16,  88,  // Left
};

// Scroll step (x, y) per D-pad state (held >> 4). Opposite directions together don't scroll.
s8 dSignScrollSteps[16 * 2] = {
    0,  0,  // None
    2,  0,  // Right
    -2, 0,  // Left
    0,  0,  // Right + left
    0,  -2, // Up
    2,  -2, // Up + right
    -2, -2, // Up + left
    0,  0,  // Up + left + right
    0,  2,  // Down
    2,  2,  // Down + right
    -2, 2,  // Down + left
    0,  0,  // Down + left + right
    0,  0,  // Down + up
    0,  0,  // Down + up + right
    0,  0,  // Down + up + left
    0,  0,  // All
};

Sign::Sign(u8 priority, char* label, u16 roomId) : Process(priority, label) {
    struct SignMapEntry* entry;
    Process* process;

    BUFFER_REG_DISPCNT = 0;
    gGameState.field_884 = 0;
    this->roomId = roomId;
    mapRoomId = 0x200;
    scrollX = 0;
    scrollY = 0;
    width = 0;
    height = 0;
    mapPositionX = 120;
    mapPositionY = 80;

    for (entry = dSignMaps; entry->roomId != 0xFFFF; entry++) {
        if (entry->roomId == roomId) {
            mapRoomId = entry->mapRoomId;
            mapPositionX = entry->mapPositionX;
            mapPositionY = entry->mapPositionY;
            break;
        }
    }

    renderer = new (0, "SBDR", 1) SignRenderer(8, "SBDR");
    renderer->parentProcess = this;
    renderer->disable();

    // This could possibly be an inline helper of some sort. We should keep an eye on this.
    process = init_ybpa_process_8114B4C(operator new(0x5C, 0, "PANM", 0), 8, "PANM", 8);
    panm = process;
    process->parentProcess = this;
    process->disable();

    map = new (0, "S_MP", 0) S_MP(8, "S_MP", mapRoomId, scrollX, scrollY, panm);
    map->parentProcess = this;

    sprite_context_init(0x15C0, 0, 1, 0x80);
}

inline Sign::~Sign() {
    sprite_context_release();
    if (map) {
        delete map;
    }
    if (renderer) {
        delete renderer;
    }
    if (panm) {
        sub_81166AC(panm, 3);
    }
}

void Sign::update() {
    int i;

    switch (state) {
        case 0:
            if (*(s16*)((u8*)map + 0x1C) != 0) {
                break;
            }

            for (i = 0; i < 4; i++) {
                arrows[i] =
                    sprite_create(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_OBJECTS, 254));
                sprite_set_animation(arrows[i], i);
                arrows[i]->xPosition = dSignArrowPositions[i * 2];
                arrows[i]->yPosition = dSignArrowPositions[i * 2 + 1];
            }

            youAreHere = sprite_create(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_OBJECTS, 253));
            sprite_set_animation(youAreHere, 0);
            youAreHere->priority0 = 2;
            renderer->enable();
            map->sub_805A0EC(2, &width, &height);
            state = 1;
            break;

        case 1:
            if (gDecompressJobCount != 0) {
                break;
            }

            panm->enable();
            sprite_show(youAreHere);
            scrollX = mapPositionX - 120;
            scrollY = mapPositionY - 88;
            sub_8051ACC();
            sub_8051A00();
            state = 2;
            break;

        case 2:
            if (youAreHere->field_13_0 != 0) {
                break;
            }

            gGameState.field_884 = 0xFFFFFFFF;
            sub_81151E4(panm, 0, 0, 16, 0xFFFF, 0xFFFF, 0, 0);
            BUFFER_REG_DISPCNT =
                DISPCNT_OBJ_1D_MAP | DISPCNT_BG1_ON | DISPCNT_BG2_ON | DISPCNT_BG3_ON | DISPCNT_OBJ_ON;
            state = 3;
            break;

        case 3:
            if (sub_8116620(panm) == 0) {
                state = 4;
            }
            break;

        case 4:
            if (gGameState.rawInput.pressed & B_BUTTON) {
                sub_81151E4(panm, 4, 0, 16, 0xFFFF, 0xFFFF, 0, 0);
                MusicPlayerPlaySfx(0x61, -1);
                state = 5;
            } else {
                int direction = (gGameState.rawInput.held & DPAD_ANY) >> 4;
                scrollX += dSignScrollSteps[direction * 2];
                scrollY += dSignScrollSteps[direction * 2 + 1];
            }
            sub_8051ACC();
            sub_8051A00();
            break;

        case 5:
            if (sub_8116620(panm) == 0) {
                parentProcess->enable();
                delete this;
            }
            break;
    }

    if (state >= 3 && state <= 5) {
        sprites_update();
    }
}

void Sign::sub_8051A00() {
    youAreHere->xPosition = mapPositionX - scrollX;
    youAreHere->yPosition = mapPositionY - scrollY;

    if (scrollY == 0) {
        sprite_hide(arrows[0]);
    } else {
        sprite_show(arrows[0]);
    }

    if (scrollX == width - 240) {
        sprite_hide(arrows[1]);
    } else {
        sprite_show(arrows[1]);
    }

    if (scrollY == height - 160) {
        sprite_hide(arrows[2]);
    } else {
        sprite_show(arrows[2]);
    }

    if (scrollX == 0) {
        sprite_hide(arrows[3]);
    } else {
        sprite_show(arrows[3]);
    }
}

void SignRenderer::update() {
    u16* oam = gGameState.oamCursor;

    sprites_draw();

    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);

    gGameState.oamCursor = oam;
}

void Sign::sub_8051ACC() {
    if (scrollX < 0) {
        scrollX = 0;
    } else if (scrollX > width - 240) {
        scrollX = width - 240;
    }

    if (scrollY < 0) {
        scrollY = 0;
    } else if (scrollY > height - 160) {
        scrollY = height - 160;
    }

    map->sub_8057C9C(scrollX, scrollY);
}
