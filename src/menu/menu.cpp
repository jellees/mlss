#pragma implementation "menu.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "sprite.h"
#include "heap.h"
#include "event/event.h"
#include "menu/menu.h"
#include "asm_processes.h"
#include "background_task.h"
#include "decompress.h"
#include "field/field.h"
#include "menu/text08121B5C.h"
#include "menu/text08127BC8.h"
#include "random.h"

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))
#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))
#define IWRAM_MOD(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(a, b))

#define NEWLINE "\xFF\0" // Control code in the texts

struct struc_83BA9F0 {
    u8* field_0; // Script
    u8* field_4; // Script
    u8 pad8[4];
    u8 field_C;
    u8 padD[3];
};

// Places on the suitcase map (RoomHeader::mapIconIndex)
struct struc_83BADD4 {
    u8 x;
    u8 y;
    u8 nameIndex; // Argument of getLocationName
    u8 field_3;
};

// Scripts that the menu can be opened with (Menu::field_151).
struct struc_83BA9F0 stru_83BA9F0[6] = {
    { byte_82994A4, byte_82994C2 },
    { byte_829956B, byte_829958B },
};

// Texts per language and menu, in Latin-1.
char* off_83BAA50[5][3][14] = {
    // English
    {
        // Suitcase menu
        {
            "Items",
            "Equipment",
            "Bros. Info",
            "Beanbean Map",
            "Sleep",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
        },
        // Load menu
        {
            "Start Game",
            "Copy File",
            "Delete",
            "Cancel",
            "Loading..." NEWLINE "DO NOT turn " NEWLINE "the power OFF " NEWLINE "or remove" NEWLINE
            "the Game Pak.",
            "Game data" NEWLINE " loaded!",
            "Where do you " NEWLINE "want to copy to?",
            "Copying..." NEWLINE "DO NOT turn " NEWLINE "the power OFF" NEWLINE "or remove the" NEWLINE
            "Game Pak.",
            "No empty " NEWLINE "file(s) .",
            "Do you REALLY " NEWLINE "want to delete " NEWLINE "the file?",
            "Are you sure?",
            "Deleting..." NEWLINE "DO NOT turn " NEWLINE "the power OFF " NEWLINE
            "or remove the" NEWLINE "Game Pak.",
            "Yes",
            "No",
        },
        // Save menu
        {
            "Save and" NEWLINE "Continue",
            "Save and" NEWLINE "Quit",
            "Continue",
            "Want to save " NEWLINE "and continue " NEWLINE "current game?",
            "Want to save " NEWLINE "and end current" NEWLINE "game?",
            "Saving..." NEWLINE "DO NOT turn " NEWLINE "the power OFF " NEWLINE "or remove the" NEWLINE
            "Game Pak.",
            "Save " NEWLINE "completed!",
            "Save failed." NEWLINE NEWLINE "Save data may" NEWLINE "be corrupted." NEWLINE
            "Please try" NEWLINE "again." NEWLINE,
            "Yes",
            "No",
            "This save data " NEWLINE "cannot be used.",
            "",
            "",
            "",
        },
    },
    // French
    {
        // Suitcase menu
        {
            "Objets",
            "Equipement",
            " Info Fr\350res",
            "Carte de V\351g\351sia",
            "Veille",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
        },
        // Load menu
        {
            "Commencer",
            "Copier le fichier",
            "Effacer",
            "Annuler",
            "Chargement..." NEWLINE "Ne pas \351teindre " NEWLINE "la console, " NEWLINE
            "ni retirer " NEWLINE "la cartouche.",
            "Donn\351es de jeu" NEWLINE "charg\351es!",
            "O\371 effectuer" NEWLINE "la sauvegarde?",
            "Copie..." NEWLINE "Ne pas \351teindre" NEWLINE "la console," NEWLINE "ni retirer" NEWLINE
            "la cartouche.",
            "Aucun fichier" NEWLINE "libre",
            "Confirmer" NEWLINE "l'effacement" NEWLINE "du fichier?",
            "Etes-vous s\373r?",
            "Effacement..." NEWLINE "Ne pas \351teindre" NEWLINE "la console, " NEWLINE
            "ni retirer" NEWLINE "la cartouche.",
            "Oui",
            "Non",
        },
        // Save menu
        {
            "Sauvegarder et " NEWLINE "continuer",
            "Sauvegarder et" NEWLINE "arr\352ter",
            "Reprendre la " NEWLINE "partie",
            "Sauvegarder" NEWLINE "et continuer" NEWLINE "la partie?",
            "Sauvegarder" NEWLINE "et arr\352ter" NEWLINE "la partie?",
            "Sauvegarde..." NEWLINE "Ne pas \351teindre" NEWLINE "la console, " NEWLINE
            "ni retirer" NEWLINE "la cartouche.",
            "Sauvegarde" NEWLINE "termin\351e!",
            "La sauvegarde a" NEWLINE "\351chou\351!" NEWLINE "Les donn\351es sont" NEWLINE
            "corrompues" NEWLINE "R\351essayez svp.",
            "Oui",
            "Non",
            "",
            "",
            "",
            "",
        },
    },
    // German
    {
        // Suitcase menu
        {
            "Items",
            "Kleidung",
            "Br\374der-Info",
            "Landkarte",
            "Pause",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
        },
        // Load menu
        {
            "Spiel beginnen",
            "Kopieren",
            "L\366schen",
            "Abbruch",
            "Ladevorgang..." NEWLINE "Nicht aus-" NEWLINE "schalten und" NEWLINE
            "Game Pak nicht" NEWLINE "entfernen!",
            "Spieldaten geladen.",
            "Wohin soll" NEWLINE "kopiert werden?",
            "Kopiervorgang..." NEWLINE "Nicht aus-" NEWLINE "schalten und" NEWLINE
            "Game Pak nicht" NEWLINE "entfernen!",
            "Kein freier" NEWLINE "Speicherplatz" NEWLINE "vorhanden.",
            "Diese Datei" NEWLINE "wirklich l\366schen?",
            "Sicher?",
            "L\366schvorgang..." NEWLINE "Nicht aus-" NEWLINE "schalten und" NEWLINE
            "Game Pak nicht" NEWLINE "entfernen!",
            "Ja",
            "Nein",
        },
        // Save menu
        {
            "Speichern" NEWLINE "und weiter",
            "Speichern" NEWLINE "und Ende",
            "Zur\374ck" NEWLINE "zum Spiel",
            ">Speichern und" NEWLINE "weiterspielen?",
            "Speichern und" NEWLINE "Spiel beenden?",
            "Speichervorgang..." NEWLINE "Nicht aus-" NEWLINE "schalten und" NEWLINE
            "Game Pak nicht" NEWLINE "entfernen!",
            "Speichervorgang" NEWLINE "beendet.",
            "Speichern" NEWLINE "fehlgeschlagen." NEWLINE "Daten" NEWLINE "eventuell" NEWLINE
            "besch\344digt." NEWLINE "Neu speichern!" NEWLINE,
            "Ja",
            "Nein",
            "Unbrauchbare Speicherdaten",
            "",
            "",
            "",
        },
    },
    // Italian
    {
        // Suitcase menu
        {
            "Strumenti",
            "Dotazione",
            "Info Fratelli",
            "Mappa Fagiolandia",
            "Riposo",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
        },
        // Load menu
        {
            "Inizio gioco",
            "Copia dati",
            "Cancella",
            "Annulla",
            "Caricamento..." NEWLINE "Non spegnere" NEWLINE "la console (OFF)" NEWLINE
            "o estrarre la" NEWLINE "cassetta" NEWLINE "di gioco.",
            "Dati di gioco" NEWLINE "caricati!",
            "Dove vuoi" NEWLINE "copiare?",
            "Copia in corso..." NEWLINE "Non spegnere" NEWLINE "la console (OFF) o" NEWLINE
            " estrarre la" NEWLINE "cassetta" NEWLINE "di gioco.",
            "Nessun file" NEWLINE "vuoto.",
            "Vuoi davvero" NEWLINE "cancellare i" NEWLINE "dati di gioco?",
            "Sei sicuro?",
            "Cancellazione..." NEWLINE "Non spegnere" NEWLINE "la console (OFF)" NEWLINE
            "o estrarre la" NEWLINE "cassetta" NEWLINE "di gioco.",
            "S\354",
            "No",
        },
        // Save menu
        {
            "Salva e" NEWLINE "prosegui",
            "Salva ed" NEWLINE "esci",
            "Prosegui",
            "Vuoi salvare" NEWLINE "e proseguire" NEWLINE "nel gioco?",
            "Vuoi salvare" NEWLINE "e uscire" NEWLINE "dal gioco?",
            "Salvataggio..." NEWLINE "Non spegnere" NEWLINE "la console (OFF)" NEWLINE
            "o estrarre la" NEWLINE "cassetta" NEWLINE "di gioco.",
            "Salvataggio" NEWLINE "completato!",
            "Impossibile" NEWLINE "salvare! I dati" NEWLINE "potrebbero" NEWLINE
            "essere corrotti." NEWLINE "Riprovare.",
            "S\354",
            "No",
            "Impossibile usare " NEWLINE "i dati di gioco.",
            "",
            "",
            "",
        },
    },
    // Spanish
    {
        // Suitcase menu
        {
            "Objetos",
            "Inventario",
            "Estado",
            "Mapa del " NEWLINE "Reino Jud\355a",
            "Salvapantallas",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
        },
        // Load menu
        {
            "Empezar",
            "Copiar",
            "Borrar",
            "Cancelar",
            "Cargando..." NEWLINE "No apagues la" NEWLINE "consola (OFF)" NEWLINE "ni saques el" NEWLINE
            "cartucho.",
            "\241Cargado!",
            "\277D\363nde" NEWLINE "quieres" NEWLINE "copiarlo?",
            "Copiando..." NEWLINE "No apagues la" NEWLINE "consola (OFF)" NEWLINE "ni saques el" NEWLINE
            "cartucho.",
            "No hay ning\372n" NEWLINE " archivo vac\355o.",
            "\277Borrar el" NEWLINE "diario anterior?",
            "\277Seguro?",
            "Borrando..." NEWLINE "No apagues la" NEWLINE "consola (OFF)" NEWLINE "ni saques el" NEWLINE
            "cartucho.",
            "S\355",
            "No",
        },
        // Save menu
        {
            "Guardar" NEWLINE "y seguir.",
            "Guardar" NEWLINE "y salir.",
            "Volver" NEWLINE "al juego.",
            "\277Guardar y" NEWLINE "seguir jugando?",
            "\277Guardar y" NEWLINE "salir del juego?",
            "Guardando..." NEWLINE "No apagues la" NEWLINE "consola (OFF)" NEWLINE
            "ni saques el" NEWLINE "cartucho.",
            "\241Guardado!",
            "No se ha" NEWLINE "podido guardar." NEWLINE "Se han podido" NEWLINE
            "da\361ar los datos." NEWLINE "Vuelve a" NEWLINE "intentarlo.",
            "S\355",
            "No",
            "No pueden  usarse estos datos." NEWLINE,
            "",
            "",
            "",
        },
    },
};

// Texts of the suitcase menu per language.
struct struc_83BAA50* off_83BAD98[5] = {
    (struct struc_83BAA50*)off_83BAA50[0][0], (struct struc_83BAA50*)off_83BAA50[1][0],
    (struct struc_83BAA50*)off_83BAA50[2][0], (struct struc_83BAA50*)off_83BAA50[3][0],
    (struct struc_83BAA50*)off_83BAA50[4][0],
};

// Texts of the load menu per language.
char** off_83BADAC[5] = {
    off_83BAA50[0][1], off_83BAA50[1][1], off_83BAA50[2][1], off_83BAA50[3][1], off_83BAA50[4][1],
};

// Texts of the save menu per language. The load menu uses them too.
char** off_83BADC0[5] = {
    off_83BAA50[0][2], off_83BAA50[1][2], off_83BAA50[2][2], off_83BAA50[3][2], off_83BAA50[4][2],
};

struct struc_83BADD4 stru_83BADD4[54] = {
    { 0, 0, 0, 0 },      { 112, 16, 58, 0 },  { 56, 40, 59, 0 },   { 48, 26, 4, 0 },
    { 96, 57, 60, 0 },   { 88, 92, 61, 0 },   { 81, 119, 62, 0 },  { 124, 53, 63, 0 },
    { 133, 124, 64, 0 }, { 156, 60, 65, 0 },  { 160, 96, 66, 0 },  { 160, 132, 67, 0 },
    { 124, 108, 68, 0 }, { 124, 83, 69, 0 },  { 64, 116, 70, 0 },  { 34, 124, 71, 0 },
    { 184, 140, 72, 0 }, { 218, 80, 73, 0 },  { 200, 106, 75, 0 }, { 96, 148, 76, 0 },
    { 150, 38, 77, 0 },  { 168, 22, 78, 0 },  { 76, 56, 79, 0 },   { 213, 44, 80, 0 },
    { 20, 32, 81, 0 },   { 168, 22, 78, 0 },  { 167, 44, 77, 0 },  { 137, 140, 64, 0 },
    { 108, 48, 63, 0 },  { 22, 142, 71, 0 },  { 216, 152, 82, 0 }, { 96, 74, 0, 0 },
    { 92, 128, 0, 0 },   { 116, 130, 0, 0 },  { 160, 127, 0, 0 },  { 88, 98, 0, 0 },
    { 171, 64, 0, 0 },   { 144, 51, 0, 0 },   { 204, 60, 74, 0 },  { 227, 78, 74, 0 },
    { 224, 120, 74, 0 }, { 210, 118, 74, 0 }, { 194, 98, 74, 0 },  { 188, 80, 74, 0 },
    { 95, 68, 60, 0 },   { 106, 53, 63, 0 },  { 142, 56, 65, 0 },  { 169, 68, 65, 0 },
    { 171, 51, 65, 0 },  { 116, 124, 64, 0 }, { 136, 132, 64, 0 }, { 91, 121, 62, 0 },
    { 22, 136, 71, 0 },  { 161, 145, 67, 0 },
};

Menu::Menu(u8 priority, char* label, int arg3, int arg4, int arg5) : Process(priority, label) {
    field_151 = arg3;
    input = &gGameState.input;
    enabledKeys = gGameState.enabledKeys;
    gGameState.enabledKeys = KEYS_MASK;
    repeatDelay = input->repeatDelay;
    repeatInterval = input->repeatInterval;
    input->repeatDelay = 10;
    input->repeatInterval = 8;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;

    tmdr = new (0, "TMDR", 1) MenuRenderer(8, "TMDR");
    fade = new (0, "FADE", 1) PANM(8, "FADE", 8);
    field_2C = sub_801B75C(operator new(0x10, 0, "BSPL", 1));
    tmdr->parentProcess = this;
}

Menu::~Menu() {
    int i;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_WININ = 0;
    BUFFER_REG_WINOUT = 0;
    BUFFER_REG_BLDCNT = 0;

    for (i = 10; i >= 0; i--) {
        if (field_1E0[i]) {
            operator delete[](field_1E0[i]);
        }
    }

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) && field_151 == 0xFF
        && field_28) {
        sub_8059E5C(field_28, 3);
    }

    if (tmev) {
        sub_80FAFD8(tmev, 3);
    }

    sprite_context_release();

    for (i = 1; i >= 0; i--) {
        if (field_258[i]) {
            operator delete[](field_258[i]);
        }
    }
    if (field_158) {
        operator delete[](field_158);
    }
    if (field_88) {
        operator delete[](field_88);
    }
    if (field_144) {
        operator delete[](field_144);
    }
    if (field_220) {
        operator delete[](field_220);
    }
    operator delete(field_2C);

    if (fade) {
        sub_81166AC(fade, 3);
    }

    if (tmdr) {
        delete tmdr;
    }
}

#define VRAM_ALIGN_800(offset)                                                                         \
    if (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(offset,    \
                                                                                            0x800)) {  \
        offset = (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))( \
                      offset, 0x800)                                                                   \
                  << 11)                                                                               \
                 + 0x800;                                                                              \
    }

void Menu::update() {
    FieldManager* parent = (FieldManager*)parentProcess;

    switch (state) {
        case 0: {
            dword_3001034(0, (void*)VRAM, 0x10000);
            field_220 = new (1, "MMSB", 1) u8[0x800];
            field_144 = new (1, "MRST", 1) u16[160];
            dword_3000FE8 = dword_3000FE4 = field_144;
            for (int i = 0; i < 160; i++) {
                u16 y = i;
                int halfWidth;
                u16 window;

                if (y <= 46) {
                    y = 46 - y;
                } else {
                    y = y - 46;
                }
                halfWidth = 0;
                if (y <= 29) {
                    halfWidth = ((int (*)(int))dword_3001038)(29 * 29 - y * y);
                }
                window = 0;
                if (halfWidth < 40) {
                    window = (40 - halfWidth) << 8 | (40 + halfWidth);
                }
                dword_3000FE4[i] = window;
            }
            dword_3000FE4 = dword_3000FE8;
            field_88 = new (1, "MBGW", 1) MenuBackground[4];
            field_158 = new (1, "MEVD", 1) MenuEventData[12];
            if (field_151 == 0xFF) {
                field_14F = 0;
                selectedPage = 0;
                pageCount =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            } else {
                field_14F = stru_83BA9F0[field_151].field_C;
                switch (field_14F) {
                    case 0:
                        selectedPage = 0;
                        break;
                    case 1:
                        selectedPage = 0;
                        break;
                }
                pageCount =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            }
            field_164 = 1;
            field_167 = 0;
            field_152 = 0;
            field_153 = 0;
            field_154 = 0;
            field_155 = 0;
            itemCounts[ITEM_LIST_ITEMS] = sub_8116B48(items, 3, 0);
            itemCounts[ITEM_LIST_KEY_ITEMS] = sub_8116B48(keyItems, 1, 1);
            itemCounts[ITEM_LIST_BEANS] = sub_8116B48(beans, 1, 2);
            selectedItemList = ITEM_LIST_ITEMS;
            for (int i = 0; i < ITEM_LIST_COUNT; i++) {
                itemCursors[i] = 0;
                itemCursorRows[i] = 0;
            }
            for (int i = 0; i < ITEM_LIST_COUNT; i++) {
                if (itemCounts[i]) {
                    selectedItemList = i;
                    break;
                }
            }
            keyItemSpriteChanged = false;
            field_198 = 0;
            field_199 = 0;
            field_19A = 0;
            field_19B = 0;
            field_19E = 0;
            field_19F = 0;
            field_1A0 = 0;
            field_1A6 = 0;
            field_1A4 = 45;
            field_1A5 = 0;
            field_1A1[0] = sub_811795C(0, field_DE, 0);
            field_1A1[1] = sub_811795C(1, field_10C, 0);
            field_1A1[2] = sub_811795C(2, field_138, 0);
            field_1BC = 0;
            field_1BD = 0;
            field_156 = 0;
            field_1BE = 0;
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                && field_151 == 0xFF) {
                u32** font = sub_81980C8(1);

                field_1BF[parent->leadingBrother] = stru_83A78D4[parent->roomId].mapIconIndex;
                if (parent->brothersTogether || parent->field_2D8_0 == 0x1F) {
                    field_1BF[1 - parent->leadingBrother] = stru_83A78D4[parent->roomId].mapIconIndex;
                } else {
                    field_1BF[1 - parent->leadingBrother] =
                        stru_83A78D4[parent->followerRoomId].mapIconIndex;
                }
                if (field_1BF[parent->leadingBrother] == 0) {
                    field_1BE = 0xFF;
                } else {
                    for (int i = 0; i < 2; i++) {
                        char* text;
                        u8* tiles;

                        field_1C1[i] = 0;
                        if (i != 0) {
                            if (CommonEvent::getGlobalVariable(0x1BC8) == 0
                                || field_1BF[parent->leadingBrother]
                                       == CommonEvent::getGlobalVariable(0x1BC8)) {
                                field_258[i] = NULL;
                                break;
                            }
                            if (field_1BF[parent->leadingBrother] == 53
                                && CommonEvent::getGlobalVariable(0x1BC8) == 16) {
                                field_258[i] = NULL;
                                break;
                            }
                            if (field_1BF[parent->leadingBrother] == 2
                                && CommonEvent::getGlobalVariable(0x1BC8) == 3) {
                                field_258[i] = NULL;
                                break;
                            }
                            text = getLocationName(
                                stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                        } else {
                            text = getRoomLocationName(parent->roomId);
                        }
                        while (*text != 0) {
                            int k;
                            int c;

                            do {
                                c = *text++;
                            } while (c == 0xFF);
                            k = 0xFF - c;
                            if (k == 0xFF) {
                                break;
                            }
                            if (k > 1) {
                                k = 0;
                            } else {
                                if (font[k] == NULL) {
                                    continue;
                                }
                                c = *text++;
                            }
                            field_1C1[i] =
                                field_1C1[i] + (((font[k][(c / 8) + 1] >> ((c & 7) * 4)) & 0xF) + 1);
                        }
                        if (field_1C1[i] == 0) {
                            field_258[i] = NULL;
                        } else {
                            field_1C1[i] = ((field_1C1[i] + 7) & ~7) + 8;
                            // 16 rows of 4bpp pixels, and room to align them to 32 bytes.
                            //! Possible fake match: the cast to u16.
                            field_258[i] = new (1, "MMPP", 1) u8[(u16)(field_1C1[i] * 16) / 2 + 32];
                            tiles = (u8*)(((u32)field_258[i] + 31) & ~31);
                            if (i != 0) {
                                text = getLocationName(
                                    stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                            } else {
                                text = getRoomLocationName(parent->roomId);
                            }
                            sub_8127CDC(tiles, field_1C1[i] / 8, 0, 0, text, 2);
                        }
                    }
                    if (field_258[0]) {
                        field_1C3[0] = stru_83BADD4[field_1BF[parent->leadingBrother]].x;
                        if (field_1C3[0] + field_1C1[0] > 239) {
                            field_1C3[0] = 239 - field_1C1[0];
                        }
                        field_1C5[0] = stru_83BADD4[field_1BF[parent->leadingBrother]].y + 4;
                        if (field_1C5[0] + 16 > 159) {
                            field_1C5[0] = stru_83BADD4[field_1BF[parent->leadingBrother]].y - 4;
                        }
                    }
                    if (field_258[1]) {
                        field_1C3[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].x;
                        if (field_1C3[1] + field_1C1[1] > 239) {
                            field_1C3[1] = 239 - field_1C1[1];
                        }
                        field_1C5[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y + 4;
                        if (field_1C5[1] + 12 > 159) {
                            field_1C5[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y - 4;
                        }
                        if (field_1C5[1] - field_1C5[0] > -12 && field_1C5[1] - field_1C5[0] < 12) {
                            if (field_1C5[0] < 80) {
                                if (field_1C5[1] < field_1C5[0]) {
                                    field_1C5[0] = field_1C5[0] + 12;
                                } else {
                                    field_1C5[1] = field_1C5[1] + 12;
                                }
                            } else {
                                if (field_1C5[1] < field_1C5[0]) {
                                    field_1C5[1] = field_1C5[1] - 12;
                                } else {
                                    field_1C5[0] = field_1C5[0] - 12;
                                }
                            }
                        }
                    }
                }
            } else {
                field_258[0] = NULL;
                field_258[1] = NULL;
            }
            for (int i = 0; i < 2; i++) {
                field_4C[i] = NULL;
            }
            field_54 = NULL;
            for (int i = 0; i < 4; i++) {
                field_58[i] = NULL;
            }
            for (int i = 0; i < 7; i++) {
                field_68[i] = NULL;
            }
            field_14D = 0;
            field_14E = 4;
            field_188 = 0;
            field_168 = 0;
            field_14A = 0;
            state = 1;
            break;
        }

        case 1:
            gBackgroundTask = NULL;
            gGameState.field_884 = 0;
            field_170 = sub_8127ECC(0, 0);
            field_16C = getDecompressedSize(field_170);
            field_174 = heap_alloc(1, field_16C, "WORK");
            gDecompress(field_170, field_174);
            field_170 = sub_8127ECC(gGameState.field_8C0 + 1, 0);
            sub_8127E50(field_170, (u8*)field_174 + 0x1400, 0);
            state = 2;
            break;

        case 2:
            CpuCopy32(field_174, (void*)0x6010400, field_16C);
            heap_free(field_174);
            state = 3;
            break;

        case 3:
            sprite_context_init(field_16C + 0x400, 0, 0, 0);
            state = 4;
            break;

        case 4:
            sub_811B9E4();
            state = 5;
            break;

        case 5:
            tmev = (Tmev*)sub_80FB080(operator new(0x2C, 0, "TMEV", 0), 7, "TMEV");
            tmev->parentProcess = this;
            dword_3001034(0, (void*)(VRAM + 0x8000), 0x4000);
            field_15C =
                sub_80F92DC(tmev, 0, 0xF, (void*)(VRAM + 0x8000), 0x4B00, field_220, 0, 0x7000, 0xF, 0);
            field_152 = 3;
            sub_811EE20();
            if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                || field_151 != 0xFF) {
                state = 7;
            } else {
                state = 6;
            }
            break;

        case 6:
            field_28 = (Tmap*)sub_8059704(operator new(0x80, 0, "TMAP", 1), 8, "TMAP", 0x200, 7);
            state = 7;
            break;

        case 7:
            field_17C = 0;
            field_170 = sub_8127ECC(13, 0);
            field_178 = getDecompressedSize(field_170);
            field_174 = heap_alloc(1, field_178, "WORK");
            gDecompress(field_170, field_174);
            field_170 = sub_8127ECC(gGameState.field_8C0 + 14, 0);
            sub_8127E50(field_170, (u8*)field_174 + 0x3800, 0);
            state = 8;
            break;

        case 8:
            CpuCopy32(field_174, (void*)(VRAM + field_17C), field_178);
            heap_free(field_174);
            field_17C += field_178;
            VRAM_ALIGN_800(field_17C);
            state = 9;
            break;

        case 9: {
            u8 ids[16] = { 21, 22, 23, 24, 25, 26, 33, 34, 35, 36, 27, 28, 29, 30, 31, 32 };
            int j = 0;

            for (int i = 0; i < 3; i++) {
                field_170 = sub_8127ECC(ids[i], 0);
                field_1C8[i] = field_17C;
                dword_3001034(0, (void*)(VRAM + field_17C), 0x800);
                field_178 = sub_8127E50(field_170, (void*)(VRAM + field_17C), 0);
                field_17C += field_178;
                VRAM_ALIGN_800(field_17C);
            }
            for (int i = 0; i < 11; i++, j++) {
                field_1E0[i] = new (1, "MSCR", 1) u8[0x800];
                if (i == 10) {
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                        i = 11;
                    }
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)) {
                        i++;
                    }
                }
                field_170 = sub_8127ECC(ids[i + 3], 0);
                field_178 = sub_8127E50(field_170, field_1E0[j], 0);
            }
            state = 10;
            break;
        }

        case 10: {
            int size;

            if (gGameState.isGameBoyPlayer == false) {
                field_170 = sub_8127ECC(19, &size);
            } else {
                field_170 = sub_8127ECC(20, &size);
            }
            CpuCopy32(field_170, (void*)BUFFER_PLTT, size);
            gGameState.field_2 = 0xFFFF;
            BUFFER_REG_BG0VOFS = 224;
            BUFFER_REG_BG1HOFS = field_88[2].hofs = 0;
            BUFFER_REG_BG1VOFS = field_88[2].vofs = 0;
            BUFFER_REG_BG2HOFS = field_88[1].hofs = 0;
            BUFFER_REG_BG2VOFS = field_88[1].vofs = 0;
            BUFFER_REG_BG3HOFS = field_88[0].hofs = 0;
            BUFFER_REG_BG3VOFS = field_88[0].vofs = 96;
            BUFFER_REG_BG0CNT = BGCNT_SCREENBASE(field_1C8[2] >> 11);
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_1C8[1] >> 11) | BGCNT_PRIORITY(2);
            field_17E = 0x3D40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WIN0V = 0x90A0;
            BUFFER_REG_WININ = 0x3F;
            BUFFER_REG_WINOUT = 0x1F00;
            BUFFER_REG_BLDCNT = 0x1E41;
            BUFFER_REG_BLDALPHA = field_14E << 8 | field_14D;
            state = 11;
            break;
        }

        case 11:
            if (gDecompressJobCount == 0) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                    && field_151 == 0xFF) {
                    if (field_28->field_1C != 0) {
                        break;
                    }
                    CpuCopy32(field_28->field_78, (void*)(BUFFER_PLTT + 0xE0), 0xA0);
                    gGameState.field_2 = 0xFFFF;
                }
                gBackgroundTask = runDecompressJobs;
                state = 14;
                field_152 = 1;
                if (field_151 != 0xFF) {
                    sub_80FAF8C(tmev, stru_83BA9F0[field_151].field_0);
                    state = 19;
                }
            }
            break;

        case 14:
            if (field_38->paused) {
                play_sfx_80195B4(100, -1);
                sub_8121A20();
                field_38->paused = false;
                field_188 = 1;
            }
            state = 15;
            break;

        case 15:
            if (field_38->animationComplete) {
                sprite_hide(field_38);
                field_188 = 0;
                BUFFER_REG_WININ = 0x1B;
                BUFFER_REG_WINOUT = 0x1F;
                sub_811E7E4();
                state = 16;
            }
            break;

        case 12:
            if (field_156 != 1) {
                sub_8121A20();
            }
            state = 13;
            break;

        case 13:
            if (!sub_81219C4()) {
                state = 16;
            }
            break;

        case 16:
            switch (sub_8118FEC()) {
                case 1:
                    break;
                case 2:
                    state = 20;
                    break;
            }
            break;

        case 19:
            if (sub_80FAEEC(tmev) == 1) {
                state = 14;
                sub_80FAF8C(tmev, stru_83BA9F0[field_151].field_4);
            }
            break;

        case 20:
            sub_81219EC();
            state = 21;
            break;

        case 21:
            if (!sub_81219C4()) {
                if (field_14F == 2) {
                    runtime_install_interrupt_callback(2, NULL);
                    DmaStop(0);
                }
                *(u16*)BUFFER_PLTT = 0;
                gGameState.field_2 = 1;
                gGameState.enabledKeys = enabledKeys;
                input->repeatDelay = repeatDelay;
                input->repeatInterval = repeatInterval;
                delete this;
                parent->enable();
            }
            break;
    }
}

u8 Menu::sub_8118FEC() {
    if (field_156 != 0) {
        if (fade->field_34 - fade->field_4A == 5) {
            sub_8116610(fade);
            field_156 = 2;
        }
        if (field_156 == 2) {
            if (field_14F <= 4) {
                sub_81165CC(fade, 1);
                field_156 = 3;
            }
        } else if (field_156 == 3) {
            if (sub_8116620(fade) == 0) {
                field_156 = 0;
                if (field_14F == 1 && selectedItemList == ITEM_LIST_KEY_ITEMS) {
                    sprite_show(keyItemSprite);
                }
            }
        }
    } else {
        if (field_151 != 0xFF && sub_80FAEEC(tmev) == 0) {
            sub_80FAF28(tmev);
            return 2;
        }
        switch (field_14F) {
            case 0:
                if (sub_81191F4() == 2) {
                    return 2;
                }
                break;
            case 1:
                sub_8119C38();
                break;
            case 2:
                if (field_1A6 == 1) {
                    if (!sub_801B1C8(field_2C, &field_1A8, &field_1AC)) {
                        u8* equipmentLists[3] = { field_DE, field_10C, field_138 };

                        sprite_set_animation(field_84, 6);
                        sprite_show(field_84);
                        field_84->animationEndAction = 2;
                        sub_8117778(field_19E & 0x7F, equipmentLists[field_19E & 0x7F][field_1A4],
                                    field_19F, 0);
                        field_1A6 = 2;
                        field_152 = 1;
                        field_153 = 1;
                        play_sfx_80195B4(103, -1);
                    }
                } else if (field_1A6 == 2) {
                    if (field_84->animationComplete) {
                        field_1A6 = 0;
                    }
                } else {
                    sub_811AB8C();
                }
                break;
            case 3:
                sub_811B478();
                break;
            case 4:
                sub_811B798();
                break;
        }
    }
    return 0;
}

/**
 * Main screen of the menu: choosing a page with up and down and opening it with A.
 *
 * Returns 2 if the menu should close (B or SELECT).
 */
u8 Menu::sub_81191F4() {
    if (input->repeated & DPAD_UP) {
        if (selectedPage == 0) {
            selectedPage = pageCount - 1;
        } else {
            selectedPage--;
        }
        play_sfx_80195B4(95, -1);
        field_152 = 1;
        arrowSprite->yPosition = 70 - pageCount * 8 + selectedPage * 24;
        field_34->yPosition = 70 - pageCount * 8 + selectedPage * 24;
        // Never true, because selectedPage is always less than pageCount.
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
            && selectedPage == pageCount) {
            sprite_set_animation(field_34, selectedPage + 2, 0);
        } else {
            sprite_set_animation(field_34, selectedPage + 1, 0);
        }
    } else if (input->repeated & DPAD_DOWN) {
        if (selectedPage == pageCount - 1) {
            selectedPage = 0;
        } else {
            selectedPage++;
        }
        play_sfx_80195B4(95, -1);
        field_152 = 1;
        arrowSprite->yPosition = 70 - pageCount * 8 + selectedPage * 24;
        field_34->yPosition = 70 - pageCount * 8 + selectedPage * 24;
        // Never true, because selectedPage is always less than pageCount.
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
            && selectedPage == pageCount) {
            sprite_set_animation(field_34, selectedPage + 2, 0);
        } else {
            sprite_set_animation(field_34, selectedPage + 1, 0);
        }
    } else if (input->pressed & A_BUTTON) {
        if (selectedPage == 0
            && (itemCounts[ITEM_LIST_ITEMS] || itemCounts[ITEM_LIST_KEY_ITEMS]
                || itemCounts[ITEM_LIST_BEANS])) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 6;
            IWRAM_COPY(field_1E0[0], (void*)(VRAM + field_17C), 0x800);
            IWRAM_COPY(field_1E0[1], (void*)(VRAM + 0x800 + field_17C), 0x800);
            IWRAM_COPY(field_1E0[2], (void*)(VRAM + 0x1000 + field_17C), 0x800);
            field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x1B;
            field_154 = 1;
            field_88[0].field_C = 1;
            field_88[1].field_4 = field_17C;
            field_88[1].field_C = 1;
            field_88[1].field_6 = -136;
            field_88[1].field_A = 240;
            field_88[1].field_8 = -80;
            field_88[1].field_B = 9;
            field_88[1].field_D = 1;
            field_88[2].field_4 = field_17C + 0x1000;
            field_88[2].field_C = 1;
            field_88[2].field_6 = 0;
            field_88[2].field_A = 2;
            field_88[2].field_8 = 80;
            field_88[2].field_B = 250;
            field_88[2].field_D = 0;
            field_152 = 3;
            field_164 = 1;
            field_167 = 0;
            sprite_set_animation(field_34, selectedPage + 1, 0);
            field_34->paused = true;
            play_sfx_80195B4(96, -1);
            field_14A = field_34->yPosition;
            field_14B = (field_34->yPosition + 16) / 16;
            field_14C = 240;
        } else if (selectedPage == 1) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 8;
            IWRAM_COPY(field_1E0[7], (void*)(VRAM + field_17C), 0x800);
            IWRAM_COPY(field_1E0[8], (void*)(VRAM + 0x800 + field_17C), 0x800);
            IWRAM_COPY(field_1E0[9], (void*)(VRAM + 0x1000 + field_17C), 0x800);
            IWRAM_COPY(field_1E0[10], (void*)(VRAM + 0x1800 + field_17C), 0x800);
            field_1C8[3] = field_17C;
            field_1C8[4] = field_17C + 0x800;
            field_1C8[5] = field_17C + 0x1000;
            field_1C8[6] = field_17C + 0x1800;
            field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x1B;
            field_154 = 1;
            field_88[0].field_C = 1;
            field_88[1].field_4 = field_1C8[field_19F + 3];
            field_88[1].field_C = 1;
            field_88[1].field_6 = -136;
            field_88[1].field_A = 240;
            field_88[1].field_8 = -160;
            field_88[1].field_B = 20;
            field_88[1].field_D = 1;
            field_88[2].field_4 = field_1C8[6];
            field_88[2].field_C = 1;
            field_88[2].field_6 = 0;
            field_88[2].field_A = 2;
            field_88[2].field_8 = 80;
            field_88[2].field_B = 248;
            field_88[2].field_D = 0;
            field_152 = 3;
            field_164 = 1;
            field_167 = 0;
            sprite_set_animation(field_34, selectedPage + 1, 0);
            field_34->paused = true;
            play_sfx_80195B4(96, -1);
            field_14A = field_34->yPosition;
            field_14B = (field_34->yPosition + 16) / 16;
            field_14C = 240;
        } else if (selectedPage == 2) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 10;
            IWRAM_COPY(field_1E0[3], (void*)(VRAM + field_17C), 0x800);
            IWRAM_COPY(field_1E0[4], (void*)(VRAM + 0x800 + field_17C), 0x800);
            IWRAM_COPY(field_1E0[5], (void*)(VRAM + 0x1000 + field_17C), 0x800);
            IWRAM_COPY(field_1E0[6], (void*)(VRAM + 0x1800 + field_17C), 0x800);
            field_1C8[3] = field_17C;
            field_1C8[4] = field_17C + 0x800;
            field_1C8[5] = field_17C + 0x1000;
            field_1C8[6] = field_17C + 0x1800;
            field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x19;
            field_154 = 1;
            field_88[0].field_C = 1;
            field_88[1].field_4 = field_1C8[field_1BC * 2 + 4];
            field_88[1].field_C = 1;
            field_88[1].field_6 = -120;
            field_88[1].field_A = 241;
            field_88[1].field_8 = -160;
            field_88[1].field_B = 20;
            field_88[1].field_D = 1;
            field_88[2].field_4 = field_1C8[field_1BC * 2 + 3];
            field_88[2].field_C = 1;
            field_88[2].field_6 = 0;
            field_88[2].field_A = 8;
            field_88[2].field_8 = -160;
            field_88[2].field_B = 20;
            field_88[2].field_D = 0;
            field_152 = 3;
            field_164 = 1;
            field_167 = 0;
            sprite_set_animation(field_34, selectedPage + 1, 0);
            field_34->paused = true;
            play_sfx_80195B4(96, -1);
            field_14A = field_34->yPosition;
            field_14B = (field_34->yPosition + 16) / 16;
            field_14C = 240;
        } else if (selectedPage == pageCount - 1
                   && CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 12;
            sub_8018218(field_28->field_70, (void*)(VRAM + 0x8000), 0x6000, 32, 0);
            sub_8018218(field_28->field_68, (void*)(VRAM + 0xE000), 0x1800, 32, 0);
            if (field_258[0]) {
                CpuFastCopy((void*)(((u32)field_258[0] + 31) & ~31),
                            (void*)(OBJ_VRAM0 + 0x8000 - field_1C1[0] * 8), field_1C1[0] * 8);
            }
            if (field_258[1]) {
                CpuFastCopy((void*)(((u32)field_258[1] + 31) & ~31),
                            (void*)(OBJ_VRAM0 + 0x8000 - field_1C1[0] * 8 - field_1C1[1] * 8),
                            field_1C1[1] * 8);
            }
            field_17E = 0x3C40;
            field_154 = 1;
            field_88[0].field_C = 1;
            field_88[1].field_4 = 0xF600;
            field_88[1].field_C = 1;
            field_88[1].field_6 = -120;
            field_88[1].field_A = 241;
            field_88[1].field_8 = 160;
            field_88[1].field_B = 236;
            field_88[1].field_D = 1;
            field_88[2].field_4 = 0xE800;
            field_88[2].field_C = 1;
            field_88[2].field_6 = 0;
            field_88[2].field_A = 8;
            field_88[2].field_8 = 160;
            field_88[2].field_B = 236;
            field_88[2].field_D = 0;
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
                field_88[3].field_4 = 0xE000;
                field_88[3].field_C = 1;
                field_88[3].field_6 = 0;
                field_88[3].field_A = 8;
                field_88[3].field_8 = 160;
                field_88[3].field_B = 236;
                field_88[3].field_D = 0;
            }
            BUFFER_REG_WININ = 0x18;
            field_164 = 1;
            field_167 = 0;
            sprite_set_animation(field_34, selectedPage + 1, 0);
            field_34->paused = true;
            play_sfx_80195B4(96, -1);
            field_14A = field_34->yPosition;
            field_14B = (field_34->yPosition + 16) / 16;
            field_14C = 240;
        } else {
            play_sfx_80195B4(80, -1);
        }
    } else if (input->pressed & B_BUTTON) {
        play_sfx_80195B4(97, -1);
        return 2;
    } else if (input->held == SELECT_BUTTON && input->pressed == SELECT_BUTTON) {
        play_sfx_80195B4(97, -1);
        return 2;
    }
    return 0;
}

/**
 * Items page: items, key items and beans (selectedItemList), switched with L and R, with a cursor per
 * list.
 *
 * Only items can be used, not key items or beans: A picks the item, then left and right choose
 * the brother (itemTarget) and A uses it. Items of type 10 raise one of six stats, picked by a
 * roulette that changes every 6 frames (field_199); stats that are already 999 are skipped.
 *
 * Returns 2 when B closes the page.
 */
u8 Menu::sub_8119C38() {
    FieldManager* parent = (FieldManager*)parentProcess;
    int xs[2] = { 172, 62 };

    if (field_198 == 0) {
        if (++field_19B % 6 == 0) {
            field_19A = field_199;
            field_199 = genrand_int32() % 6;
            if (field_199 == field_19A && ++field_199 > 5) {
                field_199 = 0;
            }
        }
    } else if (field_198 == 2) {
        if (++field_19B > 60) {
            u8 count = itemCounts[selectedItemList];

            sub_8117270(items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX], itemTarget,
                        field_199);
            itemTarget = 0;
            itemCounts[selectedItemList] = sub_8116B48(items, 3, 0);
            if (itemCounts[selectedItemList] == 0) {
                itemCursors[selectedItemList] &= ITEM_CURSOR_INDEX;
                sprite_hide(arrowSprite);
            } else if (count == 7 && itemCounts[selectedItemList] == 6) {
                itemCursors[selectedItemList] = 0;
                itemCursorRows[selectedItemList] = 0;
            } else {
                itemCursors[selectedItemList] &= ITEM_CURSOR_INDEX;
                if (itemCounts[selectedItemList] - 1 < itemCursors[selectedItemList]) {
                    itemCursors[selectedItemList] = itemCounts[selectedItemList] - 1;
                    if (itemCounts[selectedItemList] - 1 <= 5
                        && itemCursors[selectedItemList] < itemCursorRows[selectedItemList]) {
                        itemCursorRows[selectedItemList] = itemCursors[selectedItemList];
                    }
                }
            }
            sprite_set_animation(arrowSprite, 0, 0);
            if (itemCounts[selectedItemList]) {
                sprite_show(arrowSprite);
            }
            arrowSprite->xPosition = ITEM_LIST_ARROW_X;
            arrowSprite->yPosition =
                itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
            play_sfx_80195B4(103, -1);
            field_152 = 1;
            field_153 = 1;
            field_198 = 1;
            field_19B = 0;
        }
        return 0;
    }

    if (keyItemSpriteChanged && field_152 == 0) {
        sprite_change(keyItemSprite, 7, dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId);
        sprite_set_animation(keyItemSprite,
                             dKeyItems[keyItems[itemCursors[selectedItemList]]].animation);
        sprite_show(keyItemSprite);
        keyItemSpriteChanged = false;
        return 0;
    }

    if (itemCursors[selectedItemList] & ITEM_CURSOR_PICKED) {
        if ((input->pressed & DPAD_LEFT) && itemTarget != ITEM_TARGET_BOTH) {
            if (itemTarget == 1) {
                return 0;
            }
            itemTarget = 1;
            play_sfx_80195B4(95, -1);
            arrowSprite->xPosition = xs[itemTarget];
            arrowSprite->yPosition = 93;
            return 0;
        }

        if ((input->pressed & DPAD_RIGHT) && itemTarget != ITEM_TARGET_BOTH) {
            if (itemTarget == 0) {
                return 0;
            }
            itemTarget = 0;
            play_sfx_80195B4(95, -1);
            arrowSprite->xPosition = xs[itemTarget];
            arrowSprite->yPosition = 93;
            return 0;
        }

        if (input->pressed & A_BUTTON) {
            u16 stats[6] = {
                dword_3000FF4->field_0[itemTarget].baseMaxHp,
                dword_3000FF4->field_0[itemTarget].field_1E,
                dword_3000FF4->field_0[itemTarget].field_26,
                dword_3000FF4->field_0[itemTarget].baseMaxBp,
                dword_3000FF4->field_0[itemTarget].basePow,
                dword_3000FF4->field_0[itemTarget].baseDef,
            };
            bool found = false;

            if (dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 == 10) {
                if (!parent->brothersTogether && parent->leadingBrother == itemTarget) {
                    field_199 = 0xFF;
                } else {
                    int i;

                    for (i = 0; i < 6; i++) {
                        if (stats[field_199] <= 998) {
                            field_198 = 1;
                            break;
                        }
                        if (++field_199 == 6) {
                            field_199 = 0;
                        }
                    }
                    if (i == 6) {
                        field_199 = 0xFF;
                    }
                }

                if (field_199 != 0xFF) {
                    play_sfx_80195B4(103, -1);
                    sprite_hide(arrowSprite);
                    field_198 = 2;
                    field_19B = 0;
                } else {
                    play_sfx_80195B4(80, -1);
                }
            } else {
                field_199 = 0xFF;
                if (!parent->brothersTogether) {
                    if (parent->leadingBrother == itemTarget
                        && sub_8117270(items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX],
                                       itemTarget, field_199)
                               == 1) {
                        found = true;
                    }
                } else if (items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX] >= 4
                           && items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX] <= 7) {
                    if (sub_8117270(items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX],
                                    itemTarget, field_199)
                        == 1) {
                        found = true;
                    }
                } else {
                    if (sub_8117270(items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX],
                                    itemTarget, field_199)
                        == 1) {
                        found = true;
                    }
                }

                if (found) {
                    u8 count = itemCounts[selectedItemList];

                    itemTarget = 0;
                    itemCounts[selectedItemList] = sub_8116B48(items, 3, 0);
                    if (itemCounts[selectedItemList] == 0) {
                        itemCursors[selectedItemList] &= ITEM_CURSOR_INDEX;
                        sprite_hide(arrowSprite);
                    } else if (count == 7 && itemCounts[selectedItemList] == 6) {
                        itemCursors[selectedItemList] = 0;
                        itemCursorRows[selectedItemList] = 0;
                    } else {
                        itemCursors[selectedItemList] &= ITEM_CURSOR_INDEX;
                        if (itemCounts[selectedItemList] - 1 < itemCursors[selectedItemList]) {
                            itemCursors[selectedItemList] = itemCounts[selectedItemList] - 1;
                            if (itemCounts[selectedItemList] - 1 <= 5
                                && itemCursors[selectedItemList] < itemCursorRows[selectedItemList]) {
                                itemCursorRows[selectedItemList] = itemCursors[selectedItemList];
                            }
                        }
                    }

                    sprite_set_animation(arrowSprite, 0, 0);
                    arrowSprite->xPosition = ITEM_LIST_ARROW_X;
                    arrowSprite->yPosition =
                        itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
                    play_sfx_80195B4(103, -1);
                    field_152 = 1;
                    field_153 = 1;
                } else {
                    play_sfx_80195B4(80, -1);
                }
            }
        } else if (input->pressed & B_BUTTON) {
            itemCursors[selectedItemList] &= ITEM_CURSOR_INDEX;
            itemTarget = 0;
            play_sfx_80195B4(97, -1);
            sprite_set_animation(arrowSprite, 0, 0);
            arrowSprite->xPosition = ITEM_LIST_ARROW_X;
            arrowSprite->yPosition =
                itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
            field_152 = 1;
            field_153 = 1;
        }
        return 0;
    }

    if ((input->repeated & DPAD_UP) && itemCounts[selectedItemList]) {
        u16 keyItemSpriteId;

        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            keyItemSpriteId = dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId;
        }

        if (itemCursors[selectedItemList] == 0) {
            itemCursors[selectedItemList] = itemCounts[selectedItemList] - 1;
        } else {
            itemCursors[selectedItemList]--;
        }

        if (itemCounts[selectedItemList] <= 6
            && itemCursors[selectedItemList] == itemCounts[selectedItemList] - 1) {
            itemCursorRows[selectedItemList] = itemCursors[selectedItemList];
        } else if (itemCursorRows[selectedItemList] != 0) {
            itemCursorRows[selectedItemList]--;
        }

        if (itemCounts[selectedItemList] != 1) {
            play_sfx_80195B4(95, -1);
        }

        arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        arrowSprite->yPosition =
            itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;

        if (selectedItemList == ITEM_LIST_ITEMS) {
            if (dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
                && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
                BUFFER_REG_BG2CNT =
                    BGCNT_SCREENBASE((field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            } else {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_17C / 0x800) | BGCNT_PRIORITY(2);
            }
        } else if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            if (keyItemSpriteId != dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId) {
                keyItemSpriteChanged = true;
            } else {
                sprite_set_animation(keyItemSprite,
                                     dKeyItems[keyItems[itemCursors[selectedItemList]]].animation);
                sprite_show(keyItemSprite);
            }
        }

        field_152 = 1;
        field_153 = 1;
        field_198 = 0;
    } else if ((input->repeated & DPAD_DOWN) && itemCounts[selectedItemList]) {
        u16 keyItemSpriteId;

        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            keyItemSpriteId = dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId;
        }

        if (itemCursors[selectedItemList] == itemCounts[selectedItemList] - 1) {
            itemCursors[selectedItemList] = 0;
        } else {
            itemCursors[selectedItemList]++;
        }

        if (itemCounts[selectedItemList] <= 6 && itemCursors[selectedItemList] == 0) {
            itemCursorRows[selectedItemList] = 0;
        } else if (itemCursorRows[selectedItemList] != 5) {
            itemCursorRows[selectedItemList]++;
        }

        if (itemCounts[selectedItemList] != 1) {
            play_sfx_80195B4(95, -1);
        }

        arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        arrowSprite->yPosition =
            itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;

        if (selectedItemList == ITEM_LIST_ITEMS) {
            if (dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
                && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
                BUFFER_REG_BG2CNT =
                    BGCNT_SCREENBASE((field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            } else {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_17C / 0x800) | BGCNT_PRIORITY(2);
            }
        } else if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            if (keyItemSpriteId != dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId) {
                keyItemSpriteChanged = true;
            } else {
                sprite_set_animation(keyItemSprite,
                                     dKeyItems[keyItems[itemCursors[selectedItemList]]].animation);
                sprite_show(keyItemSprite);
            }
        }

        field_152 = 1;
        field_153 = 1;
        field_198 = 0;
    } else if ((input->pressed & A_BUTTON) && selectedItemList == ITEM_LIST_ITEMS) {
        u16 hp = 0;

        if (!parent->brothersTogether) {
            hp = dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E;
            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = 0;
        }

        itemTarget = sub_8116E84(items[itemCursors[selectedItemList]]);

        if ((dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_4 & 1) == 0) {
            itemTarget |= ITEM_TARGET_NONE;
        }

        if (dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E == 0) {
            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = hp;
        }

        if (itemTarget == ITEM_TARGET_NONE) {
            play_sfx_80195B4(80, -1);
            return 0;
        }

        if (itemTarget == ITEM_TARGET_BOTH) {
            if (!parent->brothersTogether) {
                itemTarget = parent->leadingBrother;
                arrowSprite->xPosition = xs[itemTarget];
                arrowSprite->yPosition = 93;
            } else {
                arrowSprite->xPosition = 102;
                arrowSprite->yPosition = 53;
                sprite_set_animation(arrowSprite, 5, 0);
            }

            itemCursors[selectedItemList] |= ITEM_CURSOR_PICKED;
            play_sfx_80195B4(96, -1);
            field_152 = 1;
            field_153 = 1;

            return 0;
        }

        itemCursors[selectedItemList] |= ITEM_CURSOR_PICKED;
        play_sfx_80195B4(96, -1);
        field_152 = 1;
        field_153 = 1;
        field_198 = 0;
        arrowSprite->xPosition = xs[itemTarget];
        arrowSprite->yPosition = 93;
    } else if (input->pressed & B_BUTTON) {
        sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
        field_156 = 1;

        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(keyItemSprite);
        }

        field_14F = 6;
        field_17E = 0x3E40;
        field_154 = 1;
        play_sfx_80195B4(97, -1);
        field_88[0].field_C = 3;
        field_88[1].field_4 = field_1C8[1];
        field_88[1].field_C = 1;
        field_88[1].field_8 = -128;
        field_88[1].field_B = 16;
        field_88[1].field_6 = -80;
        field_88[1].field_A = 248;
        field_88[1].field_D = 1;
        field_88[2].field_4 = 0;
        field_88[2].field_C = 1;
        field_88[2].field_6 = 80;
        field_88[2].field_A = 6;
        field_88[2].field_8 = 0;
        field_88[2].field_B = 0;
        field_88[2].field_D = 1;
        field_152 = 2;
        field_164 = 1;
        field_167 = 0;
        field_198 = 0;

        return 2;
    } else if (input->pressed & L_BUTTON) {
        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(keyItemSprite);
        }

        if (selectedItemList == ITEM_LIST_ITEMS) {
            selectedItemList = ITEM_LIST_BEANS;
        } else {
            selectedItemList--;
        }

        if (itemCounts[selectedItemList] == 0) {
            sprite_hide(arrowSprite);
        } else {
            sprite_show(arrowSprite);
        }

        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_show(keyItemSprite);
        } else if (selectedItemList == ITEM_LIST_ITEMS
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE((field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
        } else {
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_17C / 0x800) | BGCNT_PRIORITY(2);
        }

        play_sfx_80195B4(95, -1);
        arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        arrowSprite->yPosition =
            itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
        field_152 = 1;
        field_153 = 1;
        field_198 = 0;
    } else if (input->pressed & R_BUTTON) {
        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(keyItemSprite);
        }

        if (selectedItemList == ITEM_LIST_BEANS) {
            selectedItemList = ITEM_LIST_ITEMS;
        } else {
            selectedItemList++;
        }

        if (itemCounts[selectedItemList] == 0) {
            sprite_hide(arrowSprite);
        } else {
            sprite_show(arrowSprite);
        }

        if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_show(keyItemSprite);
        } else if (selectedItemList == ITEM_LIST_ITEMS
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE((field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
        } else {
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_17C / 0x800) | BGCNT_PRIORITY(2);
        }

        play_sfx_80195B4(95, -1);
        arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        arrowSprite->yPosition =
            itemCursorRows[selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
        field_152 = 1;
        field_153 = 1;
        field_198 = 0;
    }

    return 0;
}

/**
 * Equipment page.
 */
u8 Menu::sub_811AB8C() {
    FieldManager* parent = (FieldManager*)parentProcess;

    if (field_1A0 != 0) {
        if (field_1A0 == 2) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 8;
            field_17E = 0x3E40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WININ = 0x19;
            BUFFER_REG_WINOUT = 0x1F;
            field_154 = 1;
            play_sfx_80195B4(97, -1);
            field_88[0].field_C = 3;
            field_88[1].field_4 = field_1C8[1];
            field_88[1].field_C = 1;
            field_88[1].field_8 = -136;
            field_88[1].field_B = 16;
            field_88[1].field_6 = -160;
            field_88[1].field_A = 236;
            field_88[1].field_D = 1;
            field_88[2].field_4 = 0;
            field_88[2].field_C = 1;
            field_88[2].field_6 = 80;
            field_88[2].field_A = 8;
            field_88[2].field_8 = 0;
            field_88[2].field_B = 0;
            field_88[2].field_D = 1;
            field_152 = 2;
            runtime_install_interrupt_callback(2, NULL);
            DmaStop(0);
            field_164 = 1;
            field_167 = 0;
            field_1A0 = 0;
        } else if (field_3C->animationComplete || (field_3C->frame == 0 && field_3C->speed < 0)) {
            field_1A0 = 0;
            field_19F ^= 1;
            sprite_set_animation(field_3C, field_19F + 1);
            sprite_show(field_3C);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_1C8[field_19F + 3] >> 11) | BGCNT_PRIORITY(2);
            field_152 = 1;
            field_153 = 1;
        }

        return 0;
    }

    if (field_19E & 0x80) {
        if (input->pressed & A_BUTTON) {
            u8* equipmentLists[3] = { field_DE, field_10C, field_138 };

            if (!parent->brothersTogether && parent->leadingBrother != field_19F) {
                play_sfx_80195B4(80, -1);
            } else if (sub_8117778(field_19E & 0x7F, equipmentLists[field_19E & 0x7F][field_1A4],
                                   field_19F, 1)) {
                field_1A6 = 1;
                field_1B0[0] = 100;
                field_1B0[1] = field_1A5 * 11 + 24;
                field_1B0[4] = 100;
                field_1B0[5] = 8;
                field_1B0[2] = 80;
                field_1B0[3] = IWRAM_DIV(field_1B0[1] + field_1B0[5], 2);
                sub_801B748(field_2C, field_1B0, 3, 0x1000);
                field_1A8 = 100 << 8;
                field_1AC = (field_1A5 * 11 + 24) << 8;
                play_sfx_80195B4(96, -1);
            } else {
                play_sfx_80195B4(80, -1);
            }
        } else if (input->pressed & B_BUTTON) {
            field_19E &= 0x7F;
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_1C8[6] >> 11) | BGCNT_PRIORITY(2);
            arrowSprite->yPosition =
                44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                + field_19E
                      * (32
                         - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8);
            field_152 = 1;
            field_153 = 1;
            play_sfx_80195B4(97, -1);
        } else if (input->repeated & DPAD_UP) {
            if (field_1A4 == field_1A1[field_19E & 0x7F] - 1) {
                field_1A4 = 0;
            } else {
                field_1A4++;
            }

            if (field_1A1[field_19E & 0x7F] <= 6 && field_1A4 == 0) {
                field_1A5 = field_1A1[field_19E & 0x7F] - 1;
            } else if (field_1A5 != 0) {
                field_1A5--;
            }

            play_sfx_80195B4(95, -1);
            arrowSprite->yPosition = field_1A5 * 11 + 28;
            field_152 = 1;
            field_153 = 1;
        } else if (input->repeated & DPAD_DOWN) {
            if (field_1A4 == 0) {
                field_1A4 = field_1A1[field_19E & 0x7F] - 1;
            } else {
                field_1A4--;
            }

            if (field_1A1[field_19E & 0x7F] <= 6 && field_1A4 == field_1A1[field_19E & 0x7F] - 1) {
                field_1A5 = 0;
            } else if (field_1A5 != 5) {
                field_1A5++;
            }

            play_sfx_80195B4(95, -1);
            arrowSprite->yPosition = field_1A5 * 11 + 28;
            field_152 = 1;
            field_153 = 1;
        }
    } else {
        if (input->pressed & A_BUTTON) {
            field_1A4 = field_1A1[field_19E] - 1;
            field_1A5 = 0;
            field_19E |= 0x80;
            arrowSprite->yPosition = field_1A5 * 11 + 28;
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_1C8[5] >> 11) | BGCNT_PRIORITY(2);
            field_152 = 1;
            field_153 = 1;
            play_sfx_80195B4(95, -1);
        } else if (input->pressed & B_BUTTON) {
            field_1A0 = 2;
            sprite_hide(field_3C);
        } else if (input->repeated & DPAD_UP) {
            u8 old = field_19E;

            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                    && field_19E == 0) {
                    field_19E = 2;
                } else if (field_19E == 0) {
                    field_19E = 1;
                } else {
                    field_19E--;
                }
            }

            if (old != field_19E) {
                play_sfx_80195B4(95, -1);
                field_152 = 1;
                field_153 = 1;
                arrowSprite->yPosition =
                    44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                    - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                    + field_19E
                          * (32
                             - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                   * 8);
            }
        } else if (input->repeated & DPAD_DOWN) {
            u8 old = field_19E;

            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                    && field_19E == 2) {
                    field_19E = 0;
                    field_152 = 1;
                    field_153 = 1;
                } else if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                           && field_19E == 1) {
                    field_19E = 0;
                    field_152 = 1;
                    field_153 = 1;
                } else {
                    field_19E++;
                    field_152 = 1;
                    field_153 = 1;
                }
            }

            if (old != field_19E) {
                play_sfx_80195B4(95, -1);
                field_152 = 1;
                field_153 = 1;
                arrowSprite->yPosition =
                    44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                    - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                    + field_19E
                          * (32
                             - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                   * 8);
            }
        }
    }

    if ((input->pressed & (L_BUTTON | R_BUTTON)) && field_19F == 1) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(6, -1);
            } else {
                play_sfx_80195B4(21, -1);
            }
        } else {
            play_sfx_80195B4(6, -1);
        }

        field_1A0 = 1;
        sprite_set_animation(field_3C, 0, 5);
        sprite_show(field_3C);
        field_3C->speed = -16;
        field_3C->animationEndAction = 1;
    }

    if ((input->pressed & (L_BUTTON | R_BUTTON)) && field_19F == 0) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(3, -1);
            } else {
                play_sfx_80195B4(25, -1);
            }
        } else {
            play_sfx_80195B4(25, -1);
        }
        field_1A0 = 1;
        sprite_set_animation(field_3C, 0, 0);
        sprite_show(field_3C);
        field_3C->speed = 16;
        field_3C->animationEndAction = 1;
    }

    return 0;
}

/**
 * Page 3: bro info.
 */
u8 Menu::sub_811B478() {
    FieldManager* parent = (FieldManager*)parentProcess;

    if (field_1BD != 0) {
        if (field_1BD == 2) {
            sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            field_156 = 1;
            field_14F = 10;
            field_17E = 0x3E40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WININ = 0x19;
            BUFFER_REG_WINOUT = 0x1F;
            field_154 = 1;
            play_sfx_80195B4(97, -1);
            field_88[0].field_C = 3;
            field_88[1].field_4 = field_1C8[1];
            field_88[1].field_C = 1;
            field_88[1].field_8 = -120;
            field_88[1].field_B = 15;
            field_88[1].field_6 = -160;
            field_88[1].field_A = 240;
            field_88[1].field_D = 1;
            field_88[2].field_4 = 0;
            field_88[2].field_C = 1;
            field_88[2].field_6 = -160;
            field_88[2].field_A = 240;
            field_88[2].field_8 = 0;
            field_88[2].field_B = 0;
            field_88[2].field_D = 1;
            field_152 = 2;
            runtime_install_interrupt_callback(2, NULL);
            DmaStop(0);
            field_164 = 1;
            field_167 = 0;
            field_1BD = 0;
        } else if (field_3C->animationComplete || (field_3C->frame == 0 && field_3C->speed < 0)) {
            field_1BD = 0;
            field_1BC ^= 1;
            sprite_set_animation(field_3C, field_1BC + 1);
            sprite_show(field_3C);
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE(field_1C8[field_1BC * 2 + 4] / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            BUFFER_REG_BG1CNT =
                BGCNT_SCREENBASE(field_1C8[field_1BC * 2 + 3] / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            field_152 = 1;
        }
        return 0;
    }

    if (input->pressed & B_BUTTON) {
        field_1BD = 2;
        sprite_hide(field_3C);
    }
    if ((input->pressed & (L_BUTTON | R_BUTTON)) && field_1BC == 0) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(3, -1);
            } else {
                play_sfx_80195B4(25, -1);
            }
        } else {
            play_sfx_80195B4(25, -1);
        }
        field_1BD = 1;
        sprite_set_animation(field_3C, 0, 0);
        sprite_show(field_3C);
        field_3C->speed = 16;
        field_3C->animationEndAction = 1;
    }
    if ((input->pressed & (L_BUTTON | R_BUTTON)) && field_1BC == 1) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(6, -1);
            } else {
                play_sfx_80195B4(21, -1);
            }
        } else {
            play_sfx_80195B4(6, -1);
        }
        field_1BD = 1;
        sprite_set_animation(field_3C, 0, 5);
        sprite_show(field_3C);
        field_3C->speed = -16;
        field_3C->animationEndAction = 1;
    }
    return 0;
}

/**
 * Page 4, the map
 */
u8 Menu::sub_811B798() {
    if (input->pressed & B_BUTTON) {
        for (int i = 0; i < 2; i++) {
            if (field_4C[i]) {
                sprite_hide(field_4C[i]);
            }
        }
        if (field_54) {
            sprite_hide(field_54);
        }
        for (int i = 0; i < 4; i++) {
            if (field_58[i]) {
                sprite_hide(field_58[i]);
            }
        }
        for (int i = 0; i < 7; i++) {
            if (field_68[i]) {
                sprite_hide(field_68[i]);
            }
        }
        sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
        field_156 = 1;
        field_14F = 12;
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
            field_17E = 0x3F40;
        } else {
            field_17E = 0x3E40;
        }
        field_154 = 1;
        play_sfx_80195B4(97, -1);
        field_88[0].field_C = 3;
        field_88[1].field_4 = field_1C8[1];
        field_88[1].field_C = 1;
        field_88[1].field_8 = -120;
        field_88[1].field_B = 15;
        field_88[1].field_6 = 160;
        field_88[1].field_A = 20;
        field_88[1].field_D = 1;
        field_88[2].field_4 = 0;
        field_88[2].field_C = 1;
        field_88[2].field_6 = 160;
        field_88[2].field_A = 20;
        field_88[2].field_8 = 0;
        field_88[2].field_B = 0;
        field_88[2].field_D = 1;
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
            field_88[3].field_4 = 0;
            field_88[3].field_C = 1;
            field_88[3].field_6 = 160;
            field_88[3].field_A = 20;
            field_88[3].field_8 = 0;
            field_88[3].field_B = 0;
            field_88[3].field_D = 1;
        }
        field_164 = 1;
        field_167 = 0;
    } else if (input->pressed & A_BUTTON) {
        if (field_1BE != 0xFF) {
            play_sfx_80195B4(95, -1);
            field_1BE ^= 1;
            sprite_set_animation(arrowSprite, field_1BE);
            sprite_show(arrowSprite);
        }
    }
}

/**
 * Creates the sprites of the menu (state 4 of the update):
 * - arrowSprite and field_34: positioned from selectedPage and pageCount, unless the menu was opened
 *   from a script (field_151)
 * - field_84
 * - with flag 0x225 (and not opened from a script, field_1BE != 0xFF), the map markers:
 *   field_4C (one per brother, at stru_83BADD4[field_1BF[i]]), field_58 (bits 0-3 of global
 *   variable 0x1B9A, only when bit 7 is set), otherwise field_54 (at global variable 0x1BC8), and
 *   field_68 (bits 0-6 of global variable 0x1B9E, only when bit 7 is set); a set bit hides the
 *   marker
 * - field_3C: Mario and Luigi, or only the brother who is alone
 * - keyItemSprite: the sprite of the key item at the cursor (dKeyItems), only when there are key
 *   items
 * - field_44: one sprite per brother from dword_3000FF8, or a placeholder when it is empty or the
 *   brother is away
 * - field_38
 *
 * Then updates, draws and sorts the sprites once.
 */
void Menu::sub_811B9E4() {
    FieldManager* parent = (FieldManager*)parentProcess;

    sub_8021574(SPRITE_BANK_MENU, PALETTE_ID(SPRITE_BANK_MENU, 0), 0, 0, 0, field_148, -1);
    arrowSprite = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 0));
    sprite_set_animation(arrowSprite, 0);
    sprite_show(arrowSprite);
    if (field_151 != 0xFF) {
        if (field_14F == 0) {
            arrowSprite->xPosition = 24;
            arrowSprite->yPosition = 70 - pageCount * 8 + selectedPage * 24;
            arrowSprite->priority0 = 1;
            arrowSprite->priority1 = 1;
            arrowSprite->priority2 = 1;
            arrowSprite->priority3 = 1;
        }
    } else {
        arrowSprite->xPosition = 24;
        arrowSprite->yPosition = 70 - pageCount * 8 + selectedPage * 24;
        arrowSprite->priority0 = 1;
        arrowSprite->priority1 = 1;
        arrowSprite->priority2 = 1;
        arrowSprite->priority3 = 1;
    }
    arrowSprite->field_E = 0xEFFF;
    arrowSprite->field_10_1 = 0;
    arrowSprite->callbackEveryFrame = false;
    arrowSprite->field_28_13 = 0;

    field_34 = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 0));
    if (field_151 != 0xFF && field_14F != 0) {
        sprite_set_animation(field_34, field_14F + 1);
    } else {
        sprite_set_animation(field_34, 1);
    }
    sprite_show(field_34);
    field_34->xPosition = 24;
    if (field_151 != 0xFF && field_14F != 0) {
        field_34->yPosition = 16;
        field_34->paused = true;
    } else {
        field_34->yPosition = 70 - pageCount * 8 + selectedPage * 24;
    }
    field_34->field_E = 0xEFFF;
    field_34->priority0 = 1;
    field_34->priority1 = 1;
    field_34->priority2 = 1;
    field_34->priority3 = 1;
    field_34->field_10_1 = 0;
    field_34->callbackEveryFrame = false;
    field_34->field_28_13 = 0;

    field_84 = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 0));
    sprite_set_animation(field_84, 6);
    field_84->xPosition = 108;
    field_84->yPosition = 16;
    field_84->field_E = 0xEFFF;
    field_84->priority0 = 0;
    field_84->priority1 = 0;
    field_84->priority2 = 0;
    field_84->priority3 = 0;
    field_84->field_10_1 = 0;
    field_84->callbackEveryFrame = false;
    field_84->field_28_13 = 0;
    field_84->animationEndAction = 2;

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) && field_151 == 0xFF
        && field_1BE != 0xFF) {
        sub_8021574(SPRITE_BANK_OBJECTS, PALETTE_ID(SPRITE_BANK_OBJECTS, 178), 0, 0, 0, field_148, -1);
        for (int i = 0; i < 2; i++) {
            field_4C[i] = sprite_create(SPRITE_BANK_OBJECTS, SPRITE_ID(SPRITE_BANK_OBJECTS, 216));
            if ((CommonEvent::getGlobalVariable(0x1BC8) == 22
                 || CommonEvent::getGlobalVariable(0x1BC8) == 25)
                && i == 0) {
                sprite_set_animation(field_4C[0], 2);
            } else {
                sprite_set_animation(field_4C[i], i);
            }
            if (CommonEvent::getGlobalVariable(0x1BC8) == 22 && i == 0) {
                field_4C[0]->xPosition = stru_83BADD4[21].x;
                field_4C[0]->yPosition = stru_83BADD4[21].y;
            } else if (CommonEvent::getGlobalVariable(0x1BC8) == 25 && i == 0) {
                field_4C[0]->xPosition = stru_83BADD4[25].x;
                field_4C[0]->yPosition = stru_83BADD4[25].y;
            } else {
                if (field_1BF[0] == field_1BF[1]) {
                    field_4C[i]->xPosition = stru_83BADD4[field_1BF[i]].x + (i != 0 ? -5 : 6);
                } else {
                    field_4C[i]->xPosition = stru_83BADD4[field_1BF[i]].x;
                }
                field_4C[i]->yPosition = stru_83BADD4[field_1BF[i]].y;
            }
            if (i == parent->leadingBrother) {
                field_4C[i]->field_E = 0xDFFF;
            } else {
                field_4C[i]->field_E = 0xEFFF;
            }
            field_4C[i]->priority0 = 0;
            field_4C[i]->priority1 = 0;
            field_4C[i]->priority2 = 0;
            field_4C[i]->priority3 = 0;
            field_4C[i]->field_10_1 = 0;
            field_4C[i]->callbackEveryFrame = false;
            field_4C[i]->field_28_13 = 0;
        }

        sub_8021574(SPRITE_BANK_OBJECTS, PALETTE_ID(SPRITE_BANK_OBJECTS, 180), 0, 0, 0, field_148, -1);
        if (CommonEvent::getGlobalVariable(0x1B9A) & 0x80) {
            u8 mask = 1;
            for (int i = 0; i < 4; i++, mask <<= 1) {
                int index = i + 26;
                if ((CommonEvent::getGlobalVariable(0x1B9A) & mask) == 0) {
                    field_58[i] =
                        sprite_create(SPRITE_BANK_OBJECTS, SPRITE_ID(SPRITE_BANK_OBJECTS, 218));
                    sprite_set_animation(field_58[i], i);
                    if (i == 0 && (CommonEvent::getGlobalVariable(0x1B9A) & 0x40)) {
                        field_58[0]->xPosition = stru_83BADD4[index + 4].x;
                        field_58[0]->yPosition = stru_83BADD4[index + 4].y;
                    } else {
                        field_58[i]->xPosition = stru_83BADD4[index].x;
                        field_58[i]->yPosition = stru_83BADD4[index].y;
                    }
                    field_58[i]->priority0 = 1;
                    field_58[i]->priority1 = 1;
                    field_58[i]->priority2 = 1;
                    field_58[i]->priority3 = 1;
                    field_58[i]->field_E = 0xEFFF;
                    field_58[i]->field_10_1 = 0;
                    field_58[i]->callbackEveryFrame = false;
                    field_58[i]->field_28_13 = 0;
                }
            }
        } else if (CommonEvent::getGlobalVariable(0x1BC8) != 0
                   && CommonEvent::getGlobalVariable(0x1BC8) != 25) {
            field_54 = sprite_create(SPRITE_BANK_OBJECTS, SPRITE_ID(SPRITE_BANK_OBJECTS, 219));
            sprite_set_animation(field_54, 0);
            field_54->xPosition = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].x;
            field_54->yPosition = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y;
            field_54->priority0 = 1;
            field_54->priority1 = 1;
            field_54->priority2 = 1;
            field_54->priority3 = 1;
            field_54->field_E = 0xEFFF;
            field_54->field_10_1 = 0;
            field_54->callbackEveryFrame = false;
            field_54->field_28_13 = 0;
        }

        if (CommonEvent::getGlobalVariable(0x1B9E) & 0x80) {
            u8 mask = 1;
            sub_8021574(SPRITE_BANK_OBJECTS, PALETTE_ID(SPRITE_BANK_OBJECTS, 179), 0, 0, 0, field_148,
                        -1);
            for (int i = 0; i < 7; i++, mask <<= 1) {
                int index = i + 31;
                if ((CommonEvent::getGlobalVariable(0x1B9E) & mask) == 0) {
                    field_68[i] =
                        sprite_create(SPRITE_BANK_OBJECTS, SPRITE_ID(SPRITE_BANK_OBJECTS, 217));
                    sprite_set_animation(field_68[i], i);
                    field_68[i]->xPosition = stru_83BADD4[index].x;
                    field_68[i]->yPosition = stru_83BADD4[index].y;
                    field_68[i]->priority0 = 1;
                    field_68[i]->priority1 = 1;
                    field_68[i]->priority2 = 1;
                    field_68[i]->priority3 = 1;
                    field_68[i]->field_E = 0xEFFF;
                    field_68[i]->field_10_1 = 0;
                    field_68[i]->callbackEveryFrame = false;
                    field_68[i]->field_28_13 = 0;
                }
            }
        }
    }

    sub_8021574(SPRITE_BANK_MENU, PALETTE_ID(SPRITE_BANK_MENU, 2), 0, 0, 0, field_148, -1);
    if (!parent->brothersTogether && !parent->field_208_6) {
        if (!parent->leadingBrother) {
            field_3C = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 3));
        } else {
            field_3C = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 4));
        }
    } else {
        field_3C = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 2));
    }
    sprite_set_animation(field_3C, 1);
    field_3C->xPosition = 40;
    field_3C->yPosition = 46;
    field_3C->field_E = 0xEFFF;
    field_3C->priority0 = 1;
    field_3C->priority1 = 1;
    field_3C->priority2 = 1;
    field_3C->priority3 = 1;
    field_3C->field_10_1 = 0;
    field_3C->callbackEveryFrame = false;
    field_3C->field_28_13 = 0;

    if (itemCounts[ITEM_LIST_KEY_ITEMS] != 0) {
        keyItemSprite = sprite_create(SPRITE_BANK_OBJECTS,
                                      dKeyItems[keyItems[itemCursors[selectedItemList]]].spriteId);
        sprite_set_animation(keyItemSprite,
                             dKeyItems[keyItems[itemCursors[selectedItemList]]].animation);
        keyItemSprite->xPosition = 200;
        keyItemSprite->yPosition = 52;
        keyItemSprite->field_E = 0xEFFF;
        keyItemSprite->priority0 = 1;
        keyItemSprite->priority1 = 1;
        keyItemSprite->priority2 = 1;
        keyItemSprite->priority3 = 1;
        keyItemSprite->field_10_1 = 0;
        keyItemSprite->callbackEveryFrame = false;
        keyItemSprite->field_28_13 = 0;
    }

    for (int i = 0; i < 2; i++) {
        if (dword_3000FF8[i].id == 0
            || (!parent->brothersTogether && !parent->field_208_6 && parent->leadingBrother != i)) {
            sub_8021574(SPRITE_BANK_MENU, PALETTE_ID(SPRITE_BANK_MENU, 2), 0, 0, 0, field_148, -1);
            field_44[i] = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 6));
            sprite_set_animation(field_44[i], i);
            sprite_show(field_44[i]);
            field_44[i]->xPosition = 204 - i * 96;
            field_44[i]->yPosition = 80;
            field_44[i]->field_E = 0xEFFF;
            field_44[i]->priority0 = 3;
            field_44[i]->priority1 = 3;
            field_44[i]->priority2 = 3;
            field_44[i]->priority3 = 3;
            field_44[i]->field_10_1 = 0;
            field_44[i]->callbackEveryFrame = false;
            field_44[i]->field_28_13 = 0;
        } else {
            sub_8021574(SPRITE_BANK_FIELD_BROTHERS,
                        sprite_get_info(SPRITE_BANK_FIELD_BROTHERS, dword_3000FF8[i].id)->palette, 0, 0,
                        0, field_148, -1);
            field_44[i] = sprite_create(SPRITE_BANK_FIELD_BROTHERS, dword_3000FF8[i].id);
            sprite_set_animation(field_44[i], dword_3000FF8[i].field_2);
            sprite_set_animation(field_44[i], dword_3000FF8[i].field_2, dword_3000FF8[i].field_3);
            sprite_show(field_44[i]);
            field_44[i]->xPosition = 204 - i * 96;
            field_44[i]->yPosition = 80;
            field_44[i]->field_E = 0xEFFF;
            field_44[i]->priority0 = 3;
            field_44[i]->priority1 = 3;
            field_44[i]->priority2 = 3;
            field_44[i]->priority3 = 3;
            field_44[i]->field_10_1 = 0;
            field_44[i]->callbackEveryFrame = false;
            field_44[i]->field_28_13 = 0;
            field_44[i]->paused = true;
            field_44[i]->animationEndAction = 1;
        }
    }

    field_38 = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 1));
    sprite_set_animation(field_38, 0);
    sprite_show(field_38);
    field_38->xPosition = 120;
    field_38->yPosition = 32;
    field_38->field_E = 0xEFFF;
    field_38->priority0 = 0;
    field_38->priority1 = 0;
    field_38->priority2 = 0;
    field_38->priority3 = 0;
    field_38->field_10_1 = 0;
    field_38->callbackEveryFrame = false;
    field_38->field_28_13 = 0;
    field_38->animationEndAction = 1;
    field_38->paused = true;

    sprites_update();
    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
}

/**
 * Draws the OAM of the status bar shown with the pages (field_14F 0):
 * - the levels of both brothers (sub_8121ABC), only when field_188 is set
 * - the coins and the play time (99:59 when it is past 99:59:00)
 * - the frames around them
 * - the page tabs, from the bottom: an icon for every page but the selected one (the tiles skip
 *   one icon without flag 0x225) and a tab background for every page
 * - per brother: HP, max HP, BP and max BP, the portrait (dword_3000FF8[i].field_4 picks the tiles
 *   and palette) and the HP and BP labels
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811C71C(u16* oam) {
    u16 tiles[2] = {
        dword_3000FF8[0].field_4 ? 0x270 : 0x110,
        dword_3000FF8[1].field_4 ? 0x270 : 0x110,
    };
    u8 palettes[2] = {
        dword_3000FF8[0].field_4 ? 7 : 6,
        dword_3000FF8[1].field_4 ? 7 : 6,
    };

    if (field_188) {
        oam = sub_8121ABC(oam);
    }
    oam = MenuGraphics::drawNumber(16, dword_3000FF4->field_88, oam, 108, 8, 4, -1, 7);
    if (gGameState.playTime > (99 * 60 + 59) * 60 * 60) {
        oam = MenuGraphics::drawNumber(2, 99, oam, 158, 8, 2, -1, 6);
        oam = MenuGraphics::drawNumber(2, 59, oam, 172, 8, 2, -1, 6);
    } else {
        int time = IWRAM_DIV(gGameState.playTime, 60);

        for (int i = 0; i < 2; i++) {
            int value;
            u16 x = 172;

            time /= 60;
            value = IWRAM_MOD(time, i ? 99 : 60);
            if (IWRAM_DIV(value, 10) == 0) {
                oam = MenuGraphics::drawNumber(2, 0, oam, 172 - i * 14, 8, 1, -1, -1);
                x = 178;
            }
            oam = MenuGraphics::drawNumber(2, value, oam, x - i * 14, 8, 2, -1, 6);
        }
    }
    oam = MenuGraphics::drawSprite(oam, 169, 8, 0, 2, 0, 74, 2, 1, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 96, 0, 0, 1, 3, 256, 2, 1, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 160, 0, 0, 0, 2, 288, 2, 1, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 32, 0, 0, 1, 3, 352, 2, 4, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 192, 0, 0, 0, 2, 388, 2, 4, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 176, 16, 0, 0, 1, 384, 2, 4, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 114, 103, 0, 0, 2, 404, 2, 4, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 114, 135, 0, 1, 1, 420, 2, 4, 0, 0);

    int n = 0;
    for (int i = 0; i < pageCount; i++, n++) {
        if (i == 0 && !CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)) {
            n++;
        }
        if (selectedPage != pageCount - 1 - i) {
            oam = MenuGraphics::drawSprite(oam, 8, pageCount * 16 + 32 - i * 24, 0, 0, 2, 176 - n * 16,
                                           2, 3, 0, 0);
        }
        oam = MenuGraphics::drawSprite(oam, 16, pageCount * 16 + 48 - i * 24, 0, 0, 1, 104, 2, 5, 0, 0);
    }

    for (int i = 0; i < 2; i++) {
        oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[i].field_E, oam, 160 - i * 96, 80, 3,
                                       -1, -1);
        oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[i].maxHp, oam, 192 - i * 96, 84, 3, -1,
                                       -1);
        oam = MenuGraphics::drawSprite(oam, 185 - i * 96, 88, 0, 0, 0, 73, 1, 0, 0, 0);
        oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[i].field_14, oam, 160 - i * 96, 104, 3,
                                       -1, -1);
        oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[i].maxBp, oam, 192 - i * 96, 108, 3,
                                       -1, -1);
        oam = MenuGraphics::drawSprite(oam, 185 - i * 96, 112, 0, 0, 0, 73, 1, 0, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 188 - i * 96, 44, 0, 0, 2, tiles[i] + 32, 3, palettes[i], 0,
                                       0);
        oam = MenuGraphics::drawSprite(oam, 188 - i * 96, 76, 0, 1, 1, tiles[i] + 48, 3, palettes[i], 0,
                                       0);
        oam = MenuGraphics::drawSprite(oam, 128 - i * 96, 80, 0, 1, 2, 192, 2, 2, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 128 - i * 96, 104, 0, 1, 2, 200, 2, 2, 0, 0);
    }
    return oam;
}

/**
 * Draws the OAM of the items page (field_14F 1):
 * - scroll arrows when the selected list has more than 6 entries
 * - the icons of the 6 visible rows (items: dItems[item].field_2, beans: by bean index),
 *   starting at the row of the cursor; not for key items
 * - the title of the selected list and the tabs of the other two lists
 * - per brother: with an item of type 4-9 at the cursor, the stat it raises (field_0 - 4 in the
 *   stats below), and the value after using it (stat + field_8, capped at 999); with type 10 the
 *   stat field_199 and stat + field_8; otherwise HP and BP. Then the portrait.
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811CCD0(u16* oam) {
    u16 tiles[2] = {
        dword_3000FF8[0].field_4 ? 0x270 : 0x110,
        dword_3000FF8[1].field_4 ? 0x270 : 0x110,
    };
    u8 palettes[2] = {
        dword_3000FF8[0].field_4 ? 7 : 6,
        dword_3000FF8[1].field_4 ? 7 : 6,
    };

    if (itemCounts[selectedItemList] > 6) {
        for (int i = 0; i < 2; i++) {
            oam = MenuGraphics::drawSprite(oam, 124, i * 73, 0, 0, 0, 103, 0, 2, 0, i);
        }
    }
    if (selectedItemList != ITEM_LIST_KEY_ITEMS) {
        int index =
            (itemCursors[selectedItemList] & ITEM_CURSOR_INDEX) - itemCursorRows[selectedItemList];

        if (index < 0) {
            index = itemCounts[selectedItemList] + (itemCursors[selectedItemList] & ITEM_CURSOR_INDEX)
                    - itemCursorRows[selectedItemList];
        }
        for (int i = 0; i < (itemCounts[selectedItemList] > 5 ? 6 : itemCounts[selectedItemList]);
             i++) {
            u16 tile;
            u8 item = selectedItemList ? beans[index] : items[index];

            if (selectedItemList) {
                tile = item + 437;
            } else {
                tile = dItems[item].field_2 + 428;
            }
            oam = MenuGraphics::drawSprite(oam, 70, i * 11 + 9, 0, 0, 0, tile + 32, 2, 2, 0, 0);
            index++;
            if (index >= itemCounts[selectedItemList]) {
                index = 0;
            }
        }
    }
    oam = MenuGraphics::drawSprite(oam, 32, 4, 0, 0, 2, selectedItemList * 16 + 544, 1, 2, 0, 0);

    for (int i = 0; i < 2; i++) {
        u8 list = selectedItemList + i + 1;

        if (list > 2) {
            list -= 3;
        }
        oam = MenuGraphics::drawSprite(oam, 32 - i * 24, 48, 0, 0, 1, list * 4 + 592, 1, 2, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 32 - i * 24, 64, 0, 0, 1, 338 - i * 4, 1, 0, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 24 - i * 24, 40, 0, 0, 2, 112, 1, 0, 0, 0);
    }

    for (int i = 0; i < 2; i++) {
        struct Item* item = &dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]];
        u16 stats[6] = {
            dword_3000FF4->field_0[i].baseMaxHp, dword_3000FF4->field_0[i].field_20,
            dword_3000FF4->field_0[i].field_28,  dword_3000FF4->field_0[i].baseMaxBp,
            dword_3000FF4->field_0[i].pow,       dword_3000FF4->field_0[i].def,
        };
        u16 limits[6] = { 999, 999, 999, 999, 999, 999 };

        if (selectedItemList == ITEM_LIST_ITEMS
            && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
            && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
            u8 stat = item->field_0 - 4;

            oam = MenuGraphics::drawNumber(17, stats[stat], oam, 168 - i * 112, 108, 3, -1, -1);
            if (stats[stat] <= limits[stat]) {
                if (stats[stat] + item->field_8 >= limits[stat]) {
                    oam = MenuGraphics::drawNumber(0, limits[stat], oam, 200 - i * 112, 108, 3, -1, -1);
                } else {
                    oam = MenuGraphics::drawNumber(0, stats[stat] + item->field_8, oam, 200 - i * 112,
                                                   108, 3, -1, -1);
                }
                oam = MenuGraphics::drawSprite(oam, 194 - i * 112, 116, 0, 0, 0, 76, 1, 0, 0, 0);
            }
        } else if (selectedItemList == ITEM_LIST_ITEMS
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 == 10) {
            oam = MenuGraphics::drawNumber(17, stats[field_199], oam, 168 - i * 112, 108, 3, -1, -1);
            if (stats[field_199] != limits[field_199]) {
                oam = MenuGraphics::drawNumber(0, stats[field_199] + item->field_8, oam, 200 - i * 112,
                                               108, 3, -1, -1);
                oam = MenuGraphics::drawSprite(oam, 194 - i * 112, 116, 0, 0, 0, 76, 1, 0, 0, 0);
            }
        } else {
            oam = MenuGraphics::drawNumber(16, dword_3000FF4->field_0[i].field_E, oam, 168 - i * 112,
                                           100, 3, -1, -1);
            oam = MenuGraphics::drawNumber(1, dword_3000FF4->field_0[i].maxHp, oam, 200 - i * 112, 100,
                                           3, -1, -1);
            oam = MenuGraphics::drawSprite(oam, 194 - i * 112, 108, 0, 0, 0, 73, 1, 0, 0, 0);
            oam = MenuGraphics::drawNumber(16, dword_3000FF4->field_0[i].field_14, oam, 168 - i * 112,
                                           116, 3, -1, -1);
            oam = MenuGraphics::drawNumber(1, dword_3000FF4->field_0[i].maxBp, oam, 200 - i * 112, 116,
                                           3, -1, -1);
            oam = MenuGraphics::drawSprite(oam, 194 - i * 112, 124, 0, 0, 0, 73, 1, 0, 0, 0);
        }
        oam = MenuGraphics::drawSprite(oam, 120 - i * 112, 88, 0, 0, 2, tiles[i] + 32, 3, palettes[i],
                                       0, 0);
        oam = MenuGraphics::drawSprite(oam, 120 - i * 112, 120, 0, 1, 1, tiles[i] + 48, 3, palettes[i],
                                       0, 0);
    }
    return oam;
}

/**
 * Draws the stat labels of the items page next to the numbers of sub_811CCD0, per brother: the
 * label of the stat raised by the item at the cursor (types 4-9 and 10, see sub_811CCD0), or the
 * HP and BP labels.
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811D37C(u16* oam) {
    for (int i = 0; i < 2; i++) {
        u16 tiles[6] = { 160, 192, 200, 168, 176, 184 };

        if (selectedItemList == ITEM_LIST_ITEMS
            && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 >= 4
            && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 <= 9) {
            oam = MenuGraphics::drawSprite(
                oam, 136 - i * 112, 108, 0, 1, 2,
                tiles[dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 - 4]
                    + 32,
                2, 2, 0, 0);
        } else if (selectedItemList == ITEM_LIST_ITEMS
                   && dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]].field_0 == 10) {
            oam = MenuGraphics::drawSprite(oam, 136 - i * 112, 108, 0, 1, 2, tiles[field_199] + 32, 2,
                                           2, 0, 0);
        } else {
            oam = MenuGraphics::drawSprite(oam, 136 - i * 112, 100, 0, 1, 2, 192, 2, 2, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 136 - i * 112, 116, 0, 1, 2, 200, 2, 2, 0, 0);
        }
    }
    return oam;
}

/**
 * Draws the OAM of the equipment page (field_14F 2), for brother field_19F:
 * - while field_1A6 is 1, the icon of the picked item at (field_1A8, field_1AC) >> 8
 * - the tab of the selected list when one is open (bit 7 of field_19E), otherwise the tabs of the
 *   lists (fewer without flags 0x220 and 0x222)
 * - with a list open: scroll arrows when it has more than 6 entries, the icons of the 6 visible
 *   rows with a marker for who wears each item (wornBy: 1 brother 0, 2 brother 1, 3 both), the
 *   current stats and the preview of the item at the cursor (drawPantsPreview, drawBadgePreview, or
 *   drawEffectPreview for the third list)
 * - with no list open: the base stats of the list at the cursor (lists 0 and 1) and the stats
 *   (100-103) changed by the brother's current equipment of that list
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811D4F8(u16* oam) {
    u8 equipped[3] = {
        dword_3000FF4->field_0[field_19F].pants,
        dword_3000FF4->field_0[field_19F].badge,
        dword_3000FF4->field_0[field_19F].field_33[0],
    };
    u8* equipmentLists[3] = { field_DE, field_10C, field_138 };
    u8 stat1;
    u8 stat2;

    if (field_1A6 == 1) {
        u16 tile;

        if ((field_19E & 0x7F) == 0) {
            tile = dPants[field_DE[field_1A4]].field_11 + 474;
        } else if ((field_19E & 0x7F) == 1) {
            tile = 474;
        } else if ((field_19E & 0x7F) == 2) {
            tile = 478;
        }
        oam = MenuGraphics::drawSprite(oam, field_1A8 >> 8, field_1AC >> 8, 0, 0, 0, tile, 2, 2, 0, 0);
    }

    switch (field_19E & 0x7F) {
        case 0:
            if (dword_3000FF4->field_0[field_19F].pants == 0xFF) {
                stat1 = 0xFF;
                stat2 = 0xFF;
            } else {
                stat1 = dPants[dword_3000FF4->field_0[field_19F].pants].field_6;
                stat2 = dPants[dword_3000FF4->field_0[field_19F].pants].field_A;
            }
            break;
        case 1:
            if (dword_3000FF4->field_0[field_19F].badge == 0xFF) {
                stat1 = 0xFF;
                stat2 = 0xFF;
            } else {
                stat1 = dBadges[dword_3000FF4->field_0[field_19F].badge].field_6;
                stat2 = dBadges[dword_3000FF4->field_0[field_19F].badge].field_A;
            }
            break;
        case 2:
            stat1 = 0xFF;
            if (dword_3000FF4->field_0[field_19F].field_33[0] == 0xFF) {
                stat2 = 0xFF;
            } else {
                stat2 = stru_83BEBB8[dword_3000FF4->field_0[field_19F].field_33[0]].field_4;
            }
            break;
    }

    if (field_19E & 0x80) {
        oam = MenuGraphics::drawSprite(oam, 96, 0, 0, 2, 2, (field_19E & 0x7F) * 8 + 608, 2, 2, 0, 0);
    } else {
        oam = MenuGraphics::drawSprite(
            oam, 96,
            32 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8,
            0, 2, 2, 608, 2, 2, 0, 0);
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
            oam = MenuGraphics::drawSprite(
                oam, 96,
                48 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 16, 0, 2,
                2, 616, 2, 2, 0, 0);
        }
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)) {
            oam = MenuGraphics::drawSprite(oam, 96, 56, 0, 2, 2, 624, 2, 2, 0, 0);
        }
    }

    if (field_19E & 0x80) {
        int index;

        if (field_1A4 + field_1A5 < field_1A1[field_19E & 0x7F]) {
            index = field_1A4 + field_1A5;
        } else {
            index = field_1A5 - (field_1A1[field_19E & 0x7F] - field_1A4);
        }
        if (field_1A1[field_19E & 0x7F] > 6) {
            for (int i = 0; i < 2; i++) {
                oam = MenuGraphics::drawSprite(oam, 152, i * 74 + 15, 0, 0, 0, 103, 0, 2, 0, i);
            }
        }
        for (int i = 0; i < (field_1A1[field_19E & 0x7F] > 5 ? 6 : field_1A1[field_19E & 0x7F]); i++) {
            int wornBy = 0;
            u16 tile;
            s16 y;

            if ((field_19E & 0x7F) == 0) {
                tile = dPants[field_DE[index]].field_11 + 474;
                if (field_DE[index] == dword_3000FF4->field_0[0].pants
                    && field_DE[index] == dword_3000FF4->field_0[1].pants) {
                    wornBy = 3;
                } else if (field_DE[index] == dword_3000FF4->field_0[0].pants) {
                    wornBy = 1;
                } else if (field_DE[index] == dword_3000FF4->field_0[1].pants) {
                    wornBy = 2;
                }
            } else if ((field_19E & 0x7F) == 1) {
                tile = 474;
                if (field_10C[index] == dword_3000FF4->field_0[0].badge
                    && field_10C[index] == dword_3000FF4->field_0[1].badge) {
                    wornBy = 3;
                } else if (field_10C[index] == dword_3000FF4->field_0[0].badge) {
                    wornBy = 1;
                } else if (field_10C[index] == dword_3000FF4->field_0[1].badge) {
                    wornBy = 2;
                }
            } else if ((field_19E & 0x7F) == 2) {
                tile = 478;
                if (field_138[index] == dword_3000FF4->field_0[0].field_33[0]
                    && field_138[index] == dword_3000FF4->field_0[1].field_33[0]) {
                    wornBy = 3;
                } else if (field_138[index] == dword_3000FF4->field_0[0].field_33[0]) {
                    wornBy = 1;
                } else if (field_138[index] == dword_3000FF4->field_0[1].field_33[0]) {
                    wornBy = 2;
                }
            }
            y = i * 11 + 24;
            oam = MenuGraphics::drawSprite(oam, 100, y, 0, 0, 0, tile, 2, 2, 0, 0);
            if (wornBy == 3) {
                for (int j = 0; j < 2; j++) {
                    oam = MenuGraphics::drawSprite(oam, 86 + j * 6, y, 0, 0, 0, 240 + j, 2, 2, 0, 0);
                }
            } else if (wornBy != 0) {
                oam = MenuGraphics::drawSprite(oam, 92, y, 0, 0, 0, wornBy + 239, 2, 2, 0, 0);
            }
            index--;
            if (index < 0) {
                index = field_1A1[field_19E & 0x7F] - 1;
            }
        }

        if ((field_19E & 0x7F) == 0) {
            oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 192, 2, 2, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 216, 2, 2, 0, 0);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].maxHp, oam, 40, 100, 3,
                                           -1, -1);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].def, oam, 144, 100, 3,
                                           -1, -1);
            oam = MenuGraphics::drawPantsPreview(oam, field_19F, equipped[field_19E & 0x7F],
                                                 equipmentLists[field_19E & 0x7F][field_1A4], 0);
        } else if ((field_19E & 0x7F) == 1) {
            oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 200, 2, 2, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 208, 2, 2, 0, 0);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].maxBp, oam, 40, 100, 3,
                                           -1, -1);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].pow, oam, 144, 100, 3,
                                           -1, -1);
            oam = MenuGraphics::drawBadgePreview(oam, field_19F, equipped[field_19E & 0x7F],
                                                 equipmentLists[field_19E & 0x7F][field_1A4], 0);
        } else if (equipped[field_19E & 0x7F] != 0xFF) {
            oam = MenuGraphics::drawEffectPreview(
                oam, stru_83BEBB8[equipped[field_19E & 0x7F]].field_4,
                stru_83BEBB8[equipmentLists[field_19E & 0x7F][field_1A4]].field_4);
        }
    } else {
        if (field_19E == 0) {
            oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 192, 2, 2, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 216, 2, 2, 0, 0);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].baseMaxHp, oam, 40, 100,
                                           3, -1, -1);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].baseDef, oam, 144, 100,
                                           3, -1, -1);
        } else if (field_19E == 1) {
            oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 200, 2, 2, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 208, 2, 2, 0, 0);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].baseMaxBp, oam, 40, 100,
                                           3, -1, -1);
            oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_19F].basePow, oam, 144, 100,
                                           3, -1, -1);
        }
        if (stat1 > 99 && stat1 != 0xFF) {
            oam = MenuGraphics::drawStat(oam, field_19F, stat1);
        }
        if (stat2 > 99 && stat2 != 0xFF) {
            oam = MenuGraphics::drawStat(oam, field_19F, stat2);
        }
    }
    return oam;
}

/**
 * Draws the OAM of a brother's status (brother field_1BC):
 * - the sprites at the bottom left: the first always, the second with flag 0x203 (its palette is
 *   5 plus flags 0x204 and 0x205), the third (tile per brother) with flag 0x208 + brother
 * - level, field_E / maxHp, field_14 / maxBp, pow, def, field_20 and field_28 with their labels
 * - field_4 (24 bits), and the table dLevelUps's value for the current level minus field_4, or
 *   sprite 77 at level 99
 * - the icons of the equipped pants, badge and field_33[0] (0xFF: none); the y of the first two
 *   depends on flags 0x220 and 0x222
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811DE10(u16* oam) {
    oam = MenuGraphics::drawSprite(oam, 16, 128, 0, 0, 2, 480, 2, 5, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 24, 141, 0, 0, 1, 104, 2, 5, 0, 0);
    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x203)) {
        u8 palette = 5 + CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x204)
                     + CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x205);

        oam = MenuGraphics::drawSprite(oam, 48, 128, 0, 0, 2, 496, 2, palette, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 56, 141, 0, 0, 1, 104, 2, 5, 0, 0);
    }
    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x208 + field_1BC)) {
        oam = MenuGraphics::drawSprite(oam, 80, 128, 0, 0, 2, field_1BC * 16 + 512, 2, 5, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 88, 141, 0, 0, 1, 104, 2, 5, 0, 0);
    }
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].level, oam, 144, 24, 2, -1, -1);
    oam =
        MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].field_E, oam, 104, 40, 3, -1, -1);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].maxHp, oam, 136, 44, 3, -1, -1);
    oam = MenuGraphics::drawSprite(oam, 128, 50, 0, 0, 0, 73, 1, 0, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 72, 40, 0, 1, 2, 192, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].field_14, oam, 104, 64, 3, -1,
                                   -1);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].maxBp, oam, 136, 68, 3, -1, -1);
    oam = MenuGraphics::drawSprite(oam, 128, 74, 0, 0, 0, 73, 1, 0, 0, 0);
    oam = MenuGraphics::drawSprite(oam, 72, 64, 0, 1, 2, 200, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].pow, oam, 200, 24, 3, -1, -1);
    oam = MenuGraphics::drawSprite(oam, 168, 24, 0, 1, 2, 208, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].def, oam, 200, 40, 3, -1, -1);
    oam = MenuGraphics::drawSprite(oam, 168, 40, 0, 1, 2, 216, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].field_20, oam, 200, 56, 3, -1,
                                   -1);
    oam = MenuGraphics::drawSprite(oam, 168, 56, 0, 1, 2, 224, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[field_1BC].field_28, oam, 200, 72, 3, -1,
                                   -1);
    oam = MenuGraphics::drawSprite(oam, 168, 72, 0, 1, 2, 232, 2, 2, 0, 0);
    oam = MenuGraphics::drawNumber(16, dword_3000FF4->field_0[field_1BC].field_4, oam, 176, 104, 6, -1,
                                   -1);
    if (dword_3000FF4->field_0[field_1BC].level == 99) {
        oam = MenuGraphics::drawSprite(oam, 216, 138, 0, 0, 0, 77, 2, 0, 0, 0);
    } else {
        u16 low = dLevelUps[field_1BC][dword_3000FF4->field_0[field_1BC].level - 1].field_6;
        u8 high = dLevelUps[field_1BC][dword_3000FF4->field_0[field_1BC].level - 1].field_8;
        oam =
            MenuGraphics::drawNumber(16, (high << 16 | low) - dword_3000FF4->field_0[field_1BC].field_4,
                                     oam, 176, 128, 6, -1, -1);
    }
    if (dword_3000FF4->field_0[field_1BC].pants != 0xFF) {
        oam = MenuGraphics::drawSprite(
            oam, 13,
            108 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 5
                - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 6,
            0, 0, 0, dPants[dword_3000FF4->field_0[field_1BC].pants].field_11 + 474, 2, 2, 0, 0);
    }
    if (dword_3000FF4->field_0[field_1BC].badge != 0xFF) {
        oam = MenuGraphics::drawSprite(
            oam, 13, 114 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 6,
            0, 0, 0, 474, 2, 2, 0, 0);
    }
    if (dword_3000FF4->field_0[field_1BC].field_33[0] != 0xFF) {
        oam = MenuGraphics::drawSprite(oam, 13, 119, 0, 0, 0, 478, 2, 2, 0, 0);
    }
    return oam;
}

/**
 * Draws the OAM of the map's text labels (field_1C1-field_1C5, 0: the current room, 1: global
 * variable 0x1BC8), unless field_1BE is 0 or 0xFF. Each label is 2 rows of 8x8 sprites, field_1C1
 * / 8 wide, at (field_1C3, field_1C5), with tiles counted down from tile 1024 (label 0 first). A
 * label is skipped when its width is 0 and it has no tiles (field_258).
 *
 * Returns the next free OAM entry.
 */
u16* Menu::sub_811E414(u16* oam) {
    int i;
    int y;
    int x;
    u16 tile;

    if (field_1BE != 0 && field_1BE != 0xFF) {
        for (i = 0; i < 2; i++) {
            if (field_1C1[i] != 0 || field_258[i] != NULL) {
                tile = i != 0 ? 1024 - (field_1C1[0] / 8) * 2 - (field_1C1[1] / 8) * 2
                              : 1024 - (field_1C1[0] / 8) * 2;
                for (y = 0; y < 2; y++) {
                    for (x = 0; x < field_1C1[i] / 8; x++) {
                        oam = MenuGraphics::drawSprite(oam, x * 8 + field_1C3[i], field_1C5[i] + y * 8,
                                                       0, 0, 0, tile + (field_1C1[i] / 8) * y + x, 0, 0,
                                                       0, 0);
                    }
                }
            }
        }
    }
    return oam;
}

/**
 * Scrolls the background field_88[0] vertically for its state field_C:
 * - 1: up to vofs 0, then state 2 (returns 1)
 * - 3: down to vofs 96, then state 0 (returns 2)
 * The speed field_164 grows by 1 a frame while field_167 is 0, stays at 8 while field_167 counts
 * up from 1 to 6 (one per frame), then shrinks by 1 a frame (never below 1). When the scroll ends
 * the speed is reset to 128.
 *
 * Returns 0 while scrolling or with no scroll (state 0 or 2).
 */
int Menu::sub_811E55C() {
    int result = 0;

    if (field_88->field_C == 0) {
        return 0;
    }
    switch (field_88->field_C) {
        case 1:
            if (field_88->vofs > 0) {
                if (field_88->vofs - field_164 < 0) {
                    field_88->vofs = 0;
                } else {
                    field_88->vofs -= field_164;
                }
                if (field_167 == 0) {
                    field_164++;
                } else if (field_167 == 6) {
                    field_164--;
                }
                if (field_164 <= 0) {
                    field_164 = 1;
                } else if (field_164 == 8 && ++field_167 == 6) {
                    field_164 = 7;
                }
            } else {
                field_164 = 128;
                field_88->field_C = 2;
                result = 1;
            }
            break;
        case 3:
            if (field_88->vofs < 96) {
                field_88->vofs += field_164;
                if (field_88->vofs > 96) {
                    field_88->vofs = 96;
                }
                if (field_167 == 0) {
                    field_164++;
                } else if (field_167 == 6) {
                    field_164--;
                }
                if (field_164 <= 0) {
                    field_164 = 1;
                } else if (field_164 == 8 && ++field_167 == 6) {
                    field_164 = 7;
                }
            } else {
                field_164 = 128;
                field_88->field_C = 0;
                result = 2;
            }
            break;
    }
    return result;
}

/**
 * Updates the vertical scroll of a menu background (BG index) for its state field_C:
 * - 1: scrolls by field_A a frame towards vofs field_6, then state 2 (with field_6 0: counts vofs
 *   up until it passes field_A)
 * - 2: sets vofs to field_8 and state 3. The first time (field_D 0) it turns the BG on in field_17E
 *   (DISPCNT) and sets field_D; afterwards, with vofs 0, it turns the BG off and goes to state 0
 *   (returns 1). Otherwise it sets the BG's BGCNT from the tilemap field_4 (priority 2, char base
 *   2 when the tilemap is above 0x8000)
 * - 3: scrolls by field_B a frame towards vofs 0, then state 0 (returns 1)
 *
 * Returns 1 when the background went to state 0, otherwise 0.
 */
u8 Menu::sub_811E684(MenuBackground* background, u8 index) {
    u8 result = 0;

    switch (background->field_C) {
        case 1:
            if (background->field_6 == 0) {
                if (++background->vofs > background->field_A) {
                    background->field_C = 2;
                }
            } else if ((background->field_6 < 0 && background->vofs > background->field_6)
                       || (background->field_6 > 0 && background->vofs < background->field_6)) {
                background->vofs += background->field_A;
                if ((background->field_6 < 0 && background->vofs < background->field_6)
                    || (background->field_6 > 0 && background->vofs > background->field_6)) {
                    background->vofs = background->field_6;
                }
            } else {
                background->field_C = 2;
            }
            break;
        case 2: {
            u16 charBase = background->field_4 > 0x8000 ? 0x8000 : 0;

            background->field_C = 3;
            background->vofs = background->field_8;
            if (background->field_D != 0) {
                if (background->vofs == 0 && (field_17E & (DISPCNT_BG0_ON << index))) {
                    field_17E -= DISPCNT_BG0_ON << index;
                    background->field_C = 0;
                    result = 1;
                    break;
                }
            } else {
                field_17E |= DISPCNT_BG0_ON << index;
                background->field_D = 1;
            }
            (&BUFFER_REG_BG0CNT)[index] = BGCNT_SCREENBASE(background->field_4 / 0x800)
                                          | BGCNT_PRIORITY(2) | BGCNT_CHARBASE(charBase / 0x4000);
            break;
        }
        case 3:
            if ((background->field_8 > 0 && background->vofs > 0)
                || (background->field_8 < 0 && background->vofs < 0)) {
                background->vofs += background->field_B;
                if ((background->field_8 > 0 && background->vofs <= 0)
                    || (background->field_8 < 0 && background->vofs >= 0)) {
                    background->vofs = 0;
                }
            } else {
                background->field_C = 0;
                result = 1;
            }
            break;
    }
    return result;
}

/**
 * Updates the menu backgrounds for the background state field_14F:
 * - 0-4: sets the scroll of the backgrounds field_88[0-2], the BGCNTs and field_17E (DISPCNT) for
 *   that state (4: also BG0 with flag 0x226), then clears field_154
 * - 6, 8, 10, 12: one step of a transition: counts field_155, scrolls field_88[0] (sub_811E55C) and
 *   field_88[1-2] (and field_88[3] with flag 0x226 in 12) (sub_811E684), and sets window 0's height
 *   from field_88[1]'s vofs. When sub_811E55C reports the end, it goes to state 1, 2, 3 or 4
 *   (8 and 10 also set up the windows and the V-Blank callback sub_8121B14), or back to state 0
 *   (12 also clears VRAM 0x06008000-0x0600F7FF and sets field_152)
 * Then copies the scroll of field_88 (field_88[3] only with flag 0x226) and field_17E to the
 * buffered registers.
 */
void Menu::sub_811E7E4() {
    int result;
    u16 height;
    s16 vofs;

    switch (field_14F) {
        case 0:
            field_88[2].hofs = 0;
            field_88[2].vofs = 0;
            field_88[1].hofs = 0;
            field_88[1].vofs = 0;
            field_88[0].hofs = 0;
            field_88[0].vofs = 96;
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_1C8[1] >> 11) | BGCNT_PRIORITY(2);
            BUFFER_REG_BG0CNT = 0x1A08;
            field_17E = 0x1D40;
            field_154 = 0;
            break;
        case 6:
            field_155++;
            result = sub_811E55C();
            sub_811E684(&field_88[1], 2);
            sub_811E684(&field_88[2], 1);
            vofs = field_88[1].vofs;
            height = vofs < 0 ? -vofs : vofs;
            if (vofs <= 0) {
                BUFFER_REG_WIN0V = height;
            } else {
                BUFFER_REG_WIN0V = (160 - height) << 8 | 160;
            }
            switch (result) {
                case 1:
                    field_14F = 1;
                    field_17E = 0x1F40;
                    break;
                case 2:
                    field_14F = 0;
                    field_17E = 0x1D40;
                    break;
            }
            break;
        case 1:
            field_88[2].hofs = 0;
            field_88[2].vofs = 0;
            field_88[1].hofs = 0;
            field_88[1].vofs = 0;
            field_88[0].hofs = 0;
            field_88[0].vofs = 0;
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_88[1].field_4 >> 11) | BGCNT_PRIORITY(2);
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_88[2].field_4 >> 11) | BGCNT_PRIORITY(2);
            field_17E = 0x1F40;
            field_154 = 0;
            break;
        case 8:
            field_155++;
            result = sub_811E55C();
            sub_811E684(&field_88[1], 2);
            sub_811E684(&field_88[2], 1);
            vofs = field_88[1].vofs;
            height = vofs < 0 ? -vofs : vofs;
            if (vofs <= 0) {
                BUFFER_REG_WIN0V = height;
            } else {
                BUFFER_REG_WIN0V = (160 - height) << 8 | 160;
            }
            switch (result) {
                case 1:
                    field_14F = 2;
                    BUFFER_REG_WIN0H = 0x849;
                    BUFFER_REG_WIN0V = 0x1051;
                    BUFFER_REG_WIN1H = 80;
                    BUFFER_REG_WIN1V = 89;
                    BUFFER_REG_WININ = 0xF19;
                    BUFFER_REG_WINOUT = 0x1F1F;
                    field_17E = 0x7F40;
                    runtime_install_interrupt_callback(2, sub_8121B14);
                    REG_IME = 0;
                    BUFFER_REG_DISPSTAT |= DISPSTAT_VBLANK_INTR;
                    REG_IE |= INTR_FLAG_VBLANK;
                    REG_IF |= INTR_FLAG_VBLANK;
                    REG_IME = 1;
                    break;
                case 2:
                    field_14F = 0;
                    field_17E = 0x1D40;
                    break;
            }
            break;
        case 10:
            field_155++;
            result = sub_811E55C();
            sub_811E684(&field_88[1], 2);
            sub_811E684(&field_88[2], 1);
            vofs = field_88[1].vofs;
            height = vofs < 0 ? -vofs : vofs;
            if (vofs <= 0) {
                BUFFER_REG_WIN0V = height;
            } else {
                BUFFER_REG_WIN0V = (160 - height) << 8 | 160;
            }
            switch (result) {
                case 1:
                    field_14F = 3;
                    BUFFER_REG_WIN0H = 0x849;
                    BUFFER_REG_WIN0V = 0x1051;
                    BUFFER_REG_WIN1H = 80;
                    BUFFER_REG_WIN1V = 89;
                    BUFFER_REG_WININ = 0xF19;
                    BUFFER_REG_WINOUT = 0x1F1F;
                    field_17E = 0x7F40;
                    runtime_install_interrupt_callback(2, sub_8121B14);
                    REG_IME = 0;
                    BUFFER_REG_DISPSTAT |= DISPSTAT_VBLANK_INTR;
                    REG_IE |= INTR_FLAG_VBLANK;
                    REG_IF |= INTR_FLAG_VBLANK;
                    REG_IME = 1;
                    break;
                case 2:
                    field_14F = 0;
                    field_17E = 0x1D40;
                    break;
            }
            break;
        case 2:
        case 3:
            field_88[2].hofs = 0;
            field_88[2].vofs = 0;
            field_88[1].hofs = 0;
            field_88[1].vofs = 0;
            field_88[0].hofs = 0;
            field_88[0].vofs = 0;
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_88[1].field_4 >> 11) | BGCNT_PRIORITY(2);
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_88[2].field_4 >> 11) | BGCNT_PRIORITY(2);
            field_17E = 0x7F40;
            field_154 = 0;
            break;
        case 12:
            field_155++;
            result = sub_811E55C();
            sub_811E684(&field_88[1], 2);
            sub_811E684(&field_88[2], 1);
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
                sub_811E684(&field_88[3], 0);
            }
            vofs = field_88[1].vofs;
            height = vofs < 0 ? -vofs : vofs;
            if (vofs <= 0) {
                BUFFER_REG_WIN0V = height;
            } else {
                BUFFER_REG_WIN0V = (160 - height) << 8 | 160;
            }
            switch (result) {
                case 1:
                    field_14F = 4;
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
                        field_17E = 0x1F40;
                    } else {
                        field_17E = 0x1E40;
                    }
                    break;
                case 2:
                    field_14F = 0;
                    dword_3001034(0, (void*)(VRAM + 0x8000), 0x7800);
                    field_152 = 1;
                    field_17E = 0x1D40;
                    break;
            }
            break;
        case 4:
            field_88[2].hofs = 0;
            field_88[2].vofs = 0;
            field_88[1].hofs = 0;
            field_88[1].vofs = 0;
            field_88[0].hofs = 0;
            field_88[0].vofs = 0;
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_88[1].field_4 / 0x800 & 0x1F) | BGCNT_PRIORITY(2)
                                | BGCNT_CHARBASE(2);
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_88[2].field_4 / 0x800 & 0x1F) | BGCNT_PRIORITY(2)
                                | BGCNT_CHARBASE(2);
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
                BUFFER_REG_BG0CNT = BGCNT_SCREENBASE(field_88[3].field_4 / 0x800 & 0x1F)
                                    | BGCNT_PRIORITY(2) | BGCNT_CHARBASE(2);
                field_17E = 0x1F40;
            } else {
                field_17E = 0x1E40;
            }
            field_154 = 0;
            break;
    }
    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
        BUFFER_REG_BG0HOFS = (u8)field_88[3].hofs;
        BUFFER_REG_BG0VOFS = (u8)field_88[3].vofs;
    }
    BUFFER_REG_BG1HOFS = (u8)field_88[2].hofs;
    BUFFER_REG_BG1VOFS = (u8)field_88[2].vofs;
    BUFFER_REG_BG2HOFS = (u8)field_88[1].hofs;
    BUFFER_REG_BG2VOFS = (u8)field_88[1].vofs;
    BUFFER_REG_BG3HOFS = (u8)field_88[0].hofs;
    BUFFER_REG_BG3VOFS = (u8)field_88[0].vofs;
    BUFFER_REG_DISPCNT = field_17E;
}

#define TMEV_BASE (*(u32*)(tmev->field_28->field_4 + 0x194))

// Inlined in sub_811EE20 (badge name y on the equipment page).
static inline int sub_81208CC(u8 b) {
    return b * 6 - 6;
}

/**
 * Updates the text windows of the current suitcase page.
 *
 * The page is field_14F. field_152 is the request:
 *  - 1: draws the texts (description, list, equipment...) into the window buffers field_24C,
 *       field_250 and field_254, and copies them to their tiles. Pages with a list draw it in two
 *       steps, counted by field_153.
 *  - 2: clears the buffers, frees their tiles (sub_80E9384) and clears or resets the tilemap.
 *  - 3: allocates the tiles of each window (sub_80E9414), clears it and fills its tilemap rectangle.
 *
 * Then copies the tilemap field_220 to VRAM (0x600D000).
 */
void Menu::sub_811EE20() {
    FieldManager* parent = (FieldManager*)parentProcess;

    switch (field_14F) {
        case 0:
            if (field_152 == 1) {
                struct struc_83BAA50* texts = off_83BAD98[gGameState.field_8C0];

                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                    && selectedPage == pageCount) {
                    sub_8083860(field_24C, 27, 0, 6, texts->texts[selectedPage + 1], 1);
                } else {
                    sub_8083860(field_24C, 27, 0, 6, texts->texts[selectedPage], 1);
                }
                sub_8018218(field_24C, field_24C - TMEV_BASE, 27 * 3 * TILE_SIZE_4BPP, 32, 0);
            } else if (field_152 == 2) {
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_24C - TMEV_BASE);
                dword_3001034(0, field_220, 0x800);
            } else if (field_152 == 3) {
                field_24C = (u8*)sub_80E9414(field_15C, 27 * 3 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_24C - TMEV_BASE), 27 * 3 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 136, 27, 3, sub_8127E38((u32)field_24C - TMEV_BASE) | 0xE000,
                            1);
            }
            field_152 = 0;
            break;
        case 6:
            if (field_152 == 2) {
                dword_3001034(0, field_250, 18 * 9 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                sub_8127DB4(field_220, 48, 8, 18, 9, 0, 0);
            } else if (field_152 == 3) {
                field_250 = (u8*)sub_80E9414(field_15C, 18 * 9 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 18 * 9 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 18 * 9 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 48, 8, 18, 9, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
            }
            field_152 = 1;
            field_153 = 1;
            break;
        case 1:
            if (field_152 == 1) {
                int index = (itemCursors[selectedItemList] & ITEM_CURSOR_INDEX)
                            - itemCursorRows[selectedItemList];
                int i;
                u16 y;

                if (index < 0) {
                    index = itemCounts[selectedItemList]
                            + (itemCursors[selectedItemList] & ITEM_CURSOR_INDEX)
                            - itemCursorRows[selectedItemList];
                }
                y = 6;
                if (field_153 == 1) {
                    dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                    if (selectedItemList == ITEM_LIST_ITEMS && itemCounts[ITEM_LIST_ITEMS] != 0) {
                        sub_8083860(field_24C, 27, 0, y,
                                    dItems[items[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]]
                                        .texts[gGameState.field_8C0]
                                        ->description,
                                    1);
                    } else if (selectedItemList == ITEM_LIST_KEY_ITEMS
                               && itemCounts[ITEM_LIST_KEY_ITEMS] != 0) {
                        sub_8083860(
                            field_24C, 27, 0, y,
                            dKeyItems[keyItems[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]]
                                .texts[gGameState.field_8C0]
                                ->description,
                            1);
                    } else if (selectedItemList == ITEM_LIST_BEANS
                               && itemCounts[ITEM_LIST_BEANS] != 0) {
                        sub_8083860(field_24C, 27, 0, y,
                                    dBeans[beans[itemCursors[selectedItemList] & ITEM_CURSOR_INDEX]]
                                        .texts[gGameState.field_8C0]
                                        ->description,
                                    1);
                    }
                    sub_8018218(field_24C, field_24C - TMEV_BASE, 27 * 3 * TILE_SIZE_4BPP, 32, 0);
                }
                if (field_153 == 1) {
                    dword_3001034(0, field_250, 18 * 9 * TILE_SIZE_4BPP);
                }
                for (i = 0; i < (itemCounts[selectedItemList] > 5 ? 6 : itemCounts[selectedItemList]);
                     i++) {
                    u16 hp = 0;
                    int color = 1;
                    u8 ids[3] = { items[index], keyItems[index], beans[index] };

                    if (selectedItemList == ITEM_LIST_ITEMS) {
                        if ((itemCursors[selectedItemList] & ITEM_CURSOR_PICKED)
                            && itemCursorRows[selectedItemList] != i) {
                            color = 3;
                        }
                        if (!parent->brothersTogether) {
                            hp = dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E;
                            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = 0;
                        }
                        if (sub_8116E84(ids[selectedItemList]) == 0xFF) {
                            color = 3;
                        }
                        if (dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E == 0) {
                            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = hp;
                        }
                        if ((dItems[ids[selectedItemList]].field_4 & 1) == 0) {
                            color = 3;
                        }
                    }
                    if (selectedItemList == ITEM_LIST_ITEMS) {
                        if (field_153 == 1) {
                            sub_8083934(field_250, 18, 144, i * 11,
                                        dword_3000FF4->field_8A[ids[selectedItemList]], color, 1, 0);
                        }
                        if (field_153 == 2) {
                            sub_8083860(field_250, 18, 32, i * 11,
                                        dItems[ids[selectedItemList]].texts[gGameState.field_8C0]->name,
                                        color);
                        }
                    } else if (selectedItemList == ITEM_LIST_KEY_ITEMS) {
                        if (field_153 == 2) {
                            sub_8083860(
                                field_250, 18, 32, i * 11,
                                dKeyItems[ids[selectedItemList]].texts[gGameState.field_8C0]->name,
                                color);
                        }
                    } else if (selectedItemList == ITEM_LIST_BEANS) {
                        if (field_153 == 1) {
                            sub_8083934(field_250, 18, 144, i * 11,
                                        dword_3000FF4->field_AA[ids[selectedItemList]], color, 1, 0);
                        }
                        if (field_153 == 2) {
                            sub_8083860(field_250, 18, 32, i * 11,
                                        dBeans[ids[selectedItemList]].texts[gGameState.field_8C0]->name,
                                        color);
                        }
                    }
                    index++;
                    if (index >= itemCounts[selectedItemList]) {
                        index = 0;
                    }
                }
                if (field_153 == 2) {
                    sub_8018218(field_250, field_250 - TMEV_BASE, 18 * 9 * TILE_SIZE_4BPP, 32, 0);
                }
            } else if (field_152 == 2) {
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_24C - TMEV_BASE);
                dword_3001034(0, field_250, 18 * 9 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                dword_3001034(0, field_220, 0x800);
            } else if (field_152 == 3) {
                field_24C = (u8*)sub_80E9414(field_15C, 27 * 3 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_24C - TMEV_BASE), 27 * 3 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 136, 27, 3, sub_8127E38((u32)field_24C - TMEV_BASE) | 0xE000,
                            1);
                field_250 = (u8*)sub_80E9414(field_15C, 18 * 9 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 18 * 9 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 18 * 9 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 48, 8, 18, 9, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
            }
            if (field_153 == 0 || field_153 == 2) {
                field_152 = 0;
                field_153 = 0;
            } else {
                field_153++;
            }
            break;
        case 8:
            if (field_152 == 2) {
                dword_3001034(0, field_250, 17 * 12 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                sub_8127DB4(field_220, 88, 0, 17, 12, 0, 0);
                dword_3001034(0, field_254, 26 * 2 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_254 - TMEV_BASE);
                sub_8127DB4(field_220, 16, 120, 26, 2, 0, 0);
            } else if (field_152 == 3) {
                field_250 = (u8*)sub_80E9414(field_15C, 17 * 12 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 17 * 12 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 17 * 12 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 88, 0, 17, 12, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
                field_254 = (u8*)sub_80E9414(field_15C, 26 * 2 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_254, 26 * 2 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_254 - TMEV_BASE), 26 * 2 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 120, 26, 2, sub_8127E38((u32)field_254 - TMEV_BASE) | 0xE000,
                            1);
            }
            field_152 = 1;
            field_153 = 1;
            break;
        case 2:
            if (field_152 == 1) {
                u8 equipped[3] = {
                    dword_3000FF4->field_0[field_19F].pants,
                    dword_3000FF4->field_0[field_19F].badge,
                    dword_3000FF4->field_0[field_19F].field_33[0],
                };
                u8 otherEquipped[3] = {
                    dword_3000FF4->field_0[field_19F ^ 1].pants,
                    dword_3000FF4->field_0[field_19F ^ 1].badge,
                    dword_3000FF4->field_0[field_19F ^ 1].field_33[0],
                };
                u8* counts[3] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA,
                                  dword_3000FF4->field_12A };
                u8 effects[3] = {
                    dPants[dword_3000FF4->field_0[field_19F].pants].field_A,
                    dBadges[dword_3000FF4->field_0[field_19F].badge].field_A,
                    stru_83BEBB8[dword_3000FF4->field_0[field_19F].field_33[0]].field_4,
                };
                char* names[3] = {
                    dPants[dword_3000FF4->field_0[field_19F].pants].texts[gGameState.field_8C0]->name,
                    dBadges[dword_3000FF4->field_0[field_19F].badge].texts[gGameState.field_8C0]->name,
                    stru_83BEBB8[dword_3000FF4->field_0[field_19F].field_33[0]]
                        .texts[gGameState.field_8C0]
                        ->name,
                };
                char* descriptions[3] = {
                    dPants[dword_3000FF4->field_0[field_19F].pants]
                        .texts[gGameState.field_8C0]
                        ->description,
                    dBadges[dword_3000FF4->field_0[field_19F].badge]
                        .texts[gGameState.field_8C0]
                        ->description,
                    stru_83BEBB8[dword_3000FF4->field_0[field_19F].field_33[0]]
                        .texts[gGameState.field_8C0]
                        ->description,
                };
                u8* equipmentLists[3] = { field_DE, field_10C, field_138 };

                if (field_153 == 2) {
                    dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                    if (field_19E & 0x80) {
                        if ((field_19E & 0x7F) == 0) {
                            if ((dPants[equipmentLists[field_19E & 0x7F][field_1A4]].field_11
                                 >> field_19F)
                                & 1) {
                                sub_8083860(field_24C, 27, 0, 6,
                                            dPants[equipmentLists[field_19E & 0x7F][field_1A4]]
                                                .texts[gGameState.field_8C0]
                                                ->description,
                                            1);
                            }
                        } else if ((field_19E & 0x7F) == 1) {
                            sub_8083860(field_24C, 27, 0, 6,
                                        dBadges[equipmentLists[field_19E & 0x7F][field_1A4]]
                                            .texts[gGameState.field_8C0]
                                            ->description,
                                        1);
                        } else if ((field_19E & 0x7F) == 2) {
                            sub_8083860(field_24C, 27, 0, 6,
                                        stru_83BEBB8[equipmentLists[field_19E & 0x7F][field_1A4]]
                                            .texts[gGameState.field_8C0]
                                            ->description,
                                        1);
                        }
                    } else if (!(equipped[field_19E] & 0x80)) {
                        sub_8083860(field_24C, 27, 0, 6, descriptions[field_19E], 1);
                    }
                    sub_8018218(field_24C, field_24C - TMEV_BASE, 27 * 3 * TILE_SIZE_4BPP, 32, 0);
                }
                if (field_153 == 1) {
                    dword_3001034(0, field_250, 17 * 12 * TILE_SIZE_4BPP);
                    if (field_19E & 0x80) {
                        int index;
                        int i;

                        if (field_1A4 + field_1A5 < field_1A1[field_19E & 0x7F]) {
                            index = field_1A4 + field_1A5;
                        } else {
                            index = field_1A5 - (field_1A1[field_19E & 0x7F] - field_1A4);
                        }
                        if (!(equipped[field_19E & 0x7F] & 0x80)) {
                            sub_8083860(field_250, 17, 32, 7, names[field_19E & 0x7F], 5);
                        }
                        for (i = 0;
                             i < (field_1A1[field_19E & 0x7F] > 5 ? 6 : field_1A1[field_19E & 0x7F]);
                             i++) {
                            int color = 1;
                            u8 item;

                            if ((field_19E & 0x7F) == 0) {
                                item = field_DE[index];
                            } else if ((field_19E & 0x7F) == 1) {
                                item = field_10C[index];
                            } else if ((field_19E & 0x7F) == 2) {
                                item = field_138[index];
                            }
                            if (!parent->brothersTogether && parent->leadingBrother != field_19F) {
                                color = 3;
                            }
                            if (counts[field_19E & 0x7F][item] == 1
                                && otherEquipped[field_19E & 0x7F] == item) {
                                color = 3;
                            }
                            if ((field_19E & 0x7F) == 0) {
                                if (((dPants[item].field_11 >> field_19F) & 1) == 0) {
                                    color = 3;
                                }
                                sub_8083934(field_250, 17, 128, i * 11 + 24,
                                            dword_3000FF4->field_F2[item], color, 1, 0);
                                sub_8083860(field_250, 17, 24, i * 11 + 24,
                                            dPants[item].texts[gGameState.field_8C0]->name, color);
                            } else if ((field_19E & 0x7F) == 1) {
                                sub_8083934(field_250, 17, 128, i * 11 + 24,
                                            dword_3000FF4->field_BA[item], color, 1, 0);
                                sub_8083860(field_250, 17, 24, i * 11 + 24,
                                            dBadges[item].texts[gGameState.field_8C0]->name, color);
                            } else if ((field_19E & 0x7F) == 2) {
                                sub_8083860(field_250, 17, 24, i * 11 + 24,
                                            stru_83BEBB8[item].texts[gGameState.field_8C0]->name,
                                            color);
                            }
                            index--;
                            if (index < 0) {
                                index = field_1A1[field_19E & 0x7F] - 1;
                            }
                        }
                    } else {
                        if (!(dword_3000FF4->field_0[field_19F].pants & 0x80)) {
                            sub_8083860(field_250, 17, 32,
                                        39
                                            - CommonEvent::getFlag(
                                                  CommonEvent::instance->fieldEngineFlags, 0, 0x220)
                                                  * 16
                                            - CommonEvent::getFlag(
                                                  CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                                  * 8,
                                        dPants[dword_3000FF4->field_0[field_19F].pants]
                                            .texts[gGameState.field_8C0]
                                            ->name,
                                        5);
                        }
                        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)
                            && !(dword_3000FF4->field_0[field_19F].badge & 0x80)) {
                            sub_8083860(field_250, 17, 32,
                                        55
                                            - CommonEvent::getFlag(
                                                  CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                                  * 16,
                                        dBadges[dword_3000FF4->field_0[field_19F].badge]
                                            .texts[gGameState.field_8C0]
                                            ->name,
                                        5);
                        }
                        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                            && !(dword_3000FF4->field_0[field_19F].field_33[0] & 0x80)) {
                            sub_8083860(field_250, 17, 32, 63,
                                        stru_83BEBB8[dword_3000FF4->field_0[field_19F].field_33[0]]
                                            .texts[gGameState.field_8C0]
                                            ->name,
                                        5);
                        }
                    }
                    sub_8018218(field_250, field_250 - TMEV_BASE, 17 * 12 * TILE_SIZE_4BPP, 32, 0);
                }
                if (field_153 == 2) {
                    dword_3001034(0, field_254, 26 * 2 * TILE_SIZE_4BPP);
                    if (field_19E & 0x80) {
                        u8 effect = 0xFF;

                        if ((field_19E & 0x7F) == 0) {
                            if ((dPants[equipmentLists[field_19E & 0x7F][field_1A4]].field_11
                                 >> field_19F)
                                & 1) {
                                effect = dPants[equipmentLists[field_19E & 0x7F][field_1A4]].field_A;
                            }
                        } else if ((field_19E & 0x7F) == 1) {
                            effect = dBadges[equipmentLists[field_19E & 0x7F][field_1A4]].field_A;
                        } else if ((field_19E & 0x7F) == 2) {
                            effect = stru_83BEBB8[equipmentLists[field_19E & 0x7F][field_1A4]].field_4;
                        }
                        if (effect <= 99) {
                            u16 x = dEquipmentEffects[effect].field_4 != 0 ? 128 : 107;

                            if (effect != effects[field_19E & 0x7F]) {
                                sub_8083860(field_254, 26, x, 2,
                                            dEquipmentEffects[effect].texts[gGameState.field_8C0]->name,
                                            5);
                            }
                        }
                    }
                    if (equipped[field_19E & 0x7F] != 0xFF && effects[field_19E & 0x7F] <= 99) {
                        u16 x = dEquipmentEffects[effects[field_19E & 0x7F]].field_4 != 0 ? 24 : 3;

                        sub_8083860(field_254, 26, x, 2,
                                    dEquipmentEffects[effects[field_19E & 0x7F]]
                                        .texts[gGameState.field_8C0]
                                        ->name,
                                    5);
                    }
                    sub_8018218(field_254, field_254 - TMEV_BASE, 26 * 2 * TILE_SIZE_4BPP, 32, 0);
                }
            } else if (field_152 == 2) {
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_24C - TMEV_BASE);
                dword_3001034(0, field_250, 17 * 12 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                dword_3001034(0, field_254, 26 * 2 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_254 - TMEV_BASE);
                dword_3001034(0, field_220, 0x800);
            } else if (field_152 == 3) {
                field_24C = (u8*)sub_80E9414(field_15C, 27 * 3 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_24C - TMEV_BASE), 27 * 3 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 136, 27, 3, sub_8127E38((u32)field_24C - TMEV_BASE) | 0xE000,
                            1);
                field_250 = (u8*)sub_80E9414(field_15C, 17 * 12 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 17 * 12 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 17 * 12 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 88, 0, 17, 12, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
                field_254 = (u8*)sub_80E9414(field_15C, 26 * 2 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_254, 26 * 2 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_254 - TMEV_BASE), 26 * 2 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 120, 26, 2, sub_8127E38((u32)field_254 - TMEV_BASE) | 0xE000,
                            1);
            }
            if (field_153 == 0 || field_153 == 2) {
                field_152 = 0;
                field_153 = 0;
            } else {
                field_153++;
            }
            break;
        case 10:
            if (field_152 == 2) {
                dword_3001034(0, field_250, 15 * 6 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                sub_8127DB4(field_220, 8, 88, 15, 6, 0, 0);
            } else if (field_152 == 3) {
                field_250 = (u8*)sub_80E9414(field_15C, 15 * 6 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 15 * 6 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 15 * 6 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 8, 88, 15, 6, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
            }
            field_152 = 1;
            break;
        case 3:
            if (field_152 == 1) {
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                sub_8018218(field_24C, field_24C - TMEV_BASE, 27 * 3 * TILE_SIZE_4BPP, 32, 0);
                dword_3001034(0, field_250, 15 * 6 * TILE_SIZE_4BPP);
                if (dword_3000FF4->field_0[field_1BC].pants != 0xFF) {
                    sub_8083860(
                        field_250, 15, 16,
                        18 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 5
                            - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                  * 6,
                        dPants[dword_3000FF4->field_0[field_1BC].pants]
                            .texts[gGameState.field_8C0]
                            ->name,
                        5);
                }
                if (dword_3000FF4->field_0[field_1BC].badge != 0xFF) {
                    sub_8083860(field_250, 15, 16,
                                18
                                    - sub_81208CC(CommonEvent::getFlag(
                                        CommonEvent::instance->fieldEngineFlags, 0, 0x222)),
                                dBadges[dword_3000FF4->field_0[field_1BC].badge]
                                    .texts[gGameState.field_8C0]
                                    ->name,
                                5);
                }
                if (dword_3000FF4->field_0[field_1BC].field_33[0] != 0xFF) {
                    sub_8083860(field_250, 15, 16, 29,
                                stru_83BEBB8[dword_3000FF4->field_0[field_1BC].field_33[0]]
                                    .texts[gGameState.field_8C0]
                                    ->name,
                                5);
                }
                sub_8018218(field_250, field_250 - TMEV_BASE, 15 * 6 * TILE_SIZE_4BPP, 32, 0);
            } else if (field_152 == 2) {
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_24C - TMEV_BASE);
                dword_3001034(0, field_250, 15 * 6 * TILE_SIZE_4BPP);
                sub_80E9384(field_15C, (int)field_250 - TMEV_BASE);
                dword_3001034(0, field_220, 0x800);
            } else if (field_152 == 3) {
                field_24C = (u8*)sub_80E9414(field_15C, 27 * 3 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_24C, 27 * 3 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_24C - TMEV_BASE), 27 * 3 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 16, 136, 27, 3, sub_8127E38((u32)field_24C - TMEV_BASE) | 0xE000,
                            1);
                field_250 = (u8*)sub_80E9414(field_15C, 15 * 6 * TILE_SIZE_4BPP) + TMEV_BASE;
                dword_3001034(0, field_250, 15 * 6 * TILE_SIZE_4BPP);
                dword_3001034(0, (void*)(field_250 - TMEV_BASE), 15 * 6 * TILE_SIZE_4BPP);
                sub_8127DB4(field_220, 8, 88, 15, 6, sub_8127E38((u32)field_250 - TMEV_BASE) | 0xE000,
                            1);
            }
            field_152 = 0;
            break;
    }
    sub_8018218(field_220, (void*)0x600D000, 0x800, 32, 2);
}

/**
 * Animates the suitcase opening while field_188 is set (called from update):
 *  - WIN0V top follows the frame of the opening sprite field_38 (windowTops).
 *  - Every 5th frame raises the EVB of BLDALPHA (field_14E) by 1, up to 8.
 *  - Once the counter field_168 passes 16, BG0 scrolls by (field_168 - 16)^2 from 224. Once it
 *    passes 26, it stops: field_156 = 0, BG0 gets its final BG0CNT, scroll 0, blending off.
 *
 * Declared int but returns nothing (the original pops the return address into r1).
 */
int Menu::sub_8120B80() {
    u8 windowTops[20] = { 104, 100, 96, 92, 92, 92, 90, 84, 80, 70, 60, 52, 36, 16 };
    int vofs = 224;
    u16 range = windowTops[field_38->frame] << 8 | 160;
    BUFFER_REG_WIN0V = range;
    if (field_38->frame % 5 == 0) {
        if (++field_14E > 8) {
            field_14E = 8;
        }
        BUFFER_REG_BLDALPHA = field_14E << 8 | field_14D;
    }
    if (++field_168 > 16) {
        vofs = (field_168 - 16) * (field_168 - 16) + 224;
        if (vofs > 96 && field_168 > 26) {
            field_156 = 0;
            BUFFER_REG_BG0CNT = 0x1A08;
            vofs = 0;
            BUFFER_REG_BLDCNT = 0;
            BUFFER_REG_BLDALPHA = 0;
        }
    }
    BUFFER_REG_BG0VOFS = vofs;
}

void Menu::sub_8120C54(u8 index, int mode, int relative, int x, int y, u16 speed) {
    x <<= 8;
    y <<= 8;
    if (relative == 1) {
        x += field_158[index].field_14;
        y += field_158[index].field_18;
    }
    field_158[index].field_1C = field_158[index].field_14;
    field_158[index].field_20 = field_158[index].field_18;
    field_158[index].field_24 = x;
    field_158[index].field_28 = y;
    int dx = field_158[index].field_24 - field_158[index].field_1C;
    int dy = field_158[index].field_20 - field_158[index].field_28;
    int dxPixels = dx / 256;
    int dyPixels = dy / 256;
    if ((u32)(dx + 0x1000) > 0x2000 || dy < -0x1000 || dy > 0x1000) {
        dx = dxPixels;
        dy = dyPixels;
    }
    int angle = ArcTan2(dy, dx);
    field_158[index].field_34 = angle / 256 + ((angle / 128) & 1);
    if (mode == 1) {
        //! Possible fake match: the s16 copy of speed makes the test truncate it again.
        s16 signedSpeed = speed;
        u16 value = signedSpeed ? signedSpeed : field_158[index].field_3A;
        int velocity = (s16)value;
        int sine = word_8198504[field_158[index].field_34] * velocity;
        field_158[index].field_2C = sine / 0x4000 + ((sine / 0x2000) & 1);
        int cosine = word_8198584[field_158[index].field_34] * velocity;
        field_158[index].field_2E = -(cosine / 0x4000 + ((cosine / 0x2000) & 1));
        field_158[index].field_36 = field_158[index].field_2C;
        field_158[index].field_38 = field_158[index].field_2E;
    } else {
        field_158[index].field_32 = speed;
        int velocity =
            (s16)((((int (*)(int))dword_3001038)(dxPixels * dxPixels + dyPixels * dyPixels) << 8)
                  / field_158[index].field_32);
        field_158[index].field_36 = word_8198504[field_158[index].field_34] * velocity / 0x4000;
        field_158[index].field_38 = -(word_8198584[field_158[index].field_34] * velocity / 0x4000);
    }
    field_158[index].field_30 = 0;
    field_158[index].field_3C_1 = mode;
}

u8 Menu::sub_8120E90(u8 index) {
    if (field_158[index].field_3C_0 && field_158[index].field_3C_1) {
        field_158[index].field_30++;
        if (field_158[index].field_3C_1 == 2) {
            field_158[index].field_14 =
                field_158[index].field_1C
                + IWRAM_DIV((field_158[index].field_24 - field_158[index].field_1C)
                                * field_158[index].field_30,
                            field_158[index].field_32);
            field_158[index].field_18 =
                field_158[index].field_20
                + IWRAM_DIV((field_158[index].field_28 - field_158[index].field_20)
                                * field_158[index].field_30,
                            field_158[index].field_32);
            field_158[index].field_0->xPosition = field_158[index].field_14 / 256;
            field_158[index].field_0->yPosition = field_158[index].field_18 / 256;
            if (field_158[index].field_30 >= field_158[index].field_32) {
                field_158[index].field_32 = 0;
                field_158[index].field_36 = 0;
                field_158[index].field_38 = 0;
                field_158[index].field_3C_1 = 0;
                return 1;
            }
        } else {
            field_158[index].field_14 += field_158[index].field_2C;
            field_158[index].field_18 += field_158[index].field_2E;
            field_158[index].field_0->xPosition = field_158[index].field_14 / 256;
            field_158[index].field_0->yPosition = field_158[index].field_18 / 256;
            int arrived = 0;
            if ((field_158[index].field_24 >= field_158[index].field_1C
                 && field_158[index].field_24 - 0x100 <= field_158[index].field_14)
                || (field_158[index].field_24 <= field_158[index].field_1C
                    && field_158[index].field_24 + 0x100 >= field_158[index].field_14)) {
                field_158[index].field_14 = field_158[index].field_24;
                field_158[index].field_0->xPosition = field_158[index].field_14 / 256;
                arrived = 1;
            }
            if ((field_158[index].field_28 >= field_158[index].field_20
                 && field_158[index].field_28 - 0x100 <= field_158[index].field_18)
                || (field_158[index].field_28 <= field_158[index].field_20
                    && field_158[index].field_28 + 0x100 >= field_158[index].field_18)) {
                field_158[index].field_18 = field_158[index].field_28;
                field_158[index].field_0->yPosition = field_158[index].field_18 / 256;
                arrived |= 2;
            }
            if (arrived == 3) {
                field_158[index].field_32 = 0;
                field_158[index].field_36 = 0;
                field_158[index].field_38 = 0;
                field_158[index].field_3C_1 = 0;
                return 1;
            }
        }
    }
    return field_158[index].field_3C_1 == 0 ? 0xFF : 0;
}

void Menu::sub_81210D4() {
    for (int i = 0; i < 12; i++) {
        if (field_158[i].field_3D != 0) {
            field_158[i].field_4 = field_158[i].field_0->xPosition;
            field_158[i].field_6 = field_158[i].field_0->yPosition;
            field_158[i].field_8 = SPRITE_ID(field_158[i].field_0->bank, field_158[i].field_0->id);
            field_158[i].field_A = field_158[i].field_3A;
            field_158[i].field_C = field_158[i].field_0->field_24;
            field_158[i].field_D = field_158[i].field_0->field_25;
            field_158[i].field_E = field_158[i].field_3D;
            field_158[i].field_F = field_158[i].field_0->speed;
            field_158[i].field_10_0 = field_158[i].field_3C_0;
            field_158[i].field_10_1 = field_158[i].field_0->paused;
            field_158[i].field_10_2 = field_158[i].field_0->hFlip;
            field_158[i].field_10_3 = field_158[i].field_0->priority0;
            field_158[i].field_10_5 = field_158[i].field_0->priority1;
            field_158[i].field_10_7 = field_158[i].field_0->priority2;
            field_158[i].field_10_9 = field_158[i].field_0->priority3;
            field_158[i].field_12 = field_158[i].field_0->field_E;
        }
    }
}

inline void Menu::sub_8121B14() {
    vu32* dma = (vu32*)REG_ADDR_DMA0;
    REG_DMA0CNT_H = 0;
    dma[0] = (u32)dword_3000FE4;
    dma[1] = REG_ADDR_WIN0H;
    dma[2] = ((DMA_ENABLE | DMA_START_HBLANK | DMA_REPEAT | DMA_DEST_FIXED | DMA_16BIT) << 16) | 1;
}

/**
 * Draws the levels of both brothers.
 */
inline u16* Menu::sub_8121ABC(u16* oam) {
    for (int i = 0; i < 2; i++) {
        oam = MenuGraphics::drawNumber(8, dword_3000FF4->field_0[i].level, oam, 168 - i * 96, 56, 2, -1,
                                       -1);
    }
    return oam;
}

void MenuRenderer::update() {
    u16 unused[5] = { SPRITE_ID(SPRITE_BANK_OBJECTS, 243), SPRITE_ID(SPRITE_BANK_OBJECTS, 310),
                      SPRITE_ID(SPRITE_BANK_OBJECTS, 311), SPRITE_ID(SPRITE_BANK_OBJECTS, 312),
                      SPRITE_ID(SPRITE_BANK_OBJECTS, 313) };
    Menu* menu = (Menu*)parentProcess;
    u16* oam = gGameState.oamCursor;
    if (menu->state <= 4) {
        return;
    }
    if (menu->field_154) {
        menu->sub_811E7E4();
    }
    if (menu->field_152) {
        menu->sub_811EE20();
    }
    if (!gGameState.field_888_4) {
        if (menu->field_88->field_C == 1) {
            if (!menu->arrowSprite->hidden) {
                sprite_hide(menu->arrowSprite);
            }
            sprite_hide(menu->field_44[0]);
            sprite_hide(menu->field_44[1]);
            menu->field_34->yPosition -= menu->field_14B;
            if ((s8)menu->field_14C > menu->field_34->yPosition) {
                menu->field_34->yPosition = (s8)menu->field_14C;
            }
        } else if (menu->field_88->field_C == 3) {
            sprite_hide(menu->arrowSprite);
            sprite_hide(menu->field_44[0]);
            sprite_hide(menu->field_44[1]);
            menu->field_34->yPosition += menu->field_14B;
            if (menu->field_14A < menu->field_34->yPosition) {
                menu->field_34->yPosition = menu->field_14A;
            }
        }
        if (menu->field_154) {
            switch (menu->field_14F) {
                case 1:
                    menu->arrowSprite->xPosition = 78;
                    menu->arrowSprite->yPosition =
                        menu->itemCursorRows[menu->selectedItemList] * 11 + 12;
                    if (menu->itemCounts[menu->selectedItemList] != 0) {
                        sprite_show(menu->arrowSprite);
                    }
                    menu->field_44[0]->xPosition = 132;
                    menu->field_44[1]->xPosition = 20;
                    menu->field_44[0]->yPosition = 124;
                    menu->field_44[1]->yPosition = 124;
                    sprite_show(menu->field_44[0]);
                    sprite_show(menu->field_44[1]);
                    break;
                case 2:
                    sprite_set_animation(menu->field_3C, menu->field_19F + 1, 0, 0, 0);
                    sprite_show(menu->field_3C);
                    menu->arrowSprite->xPosition = 104;
                    menu->arrowSprite->yPosition =
                        44
                        - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                        - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                        + menu->field_19E
                              * (32
                                 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0,
                                                        0x222)
                                       * 8);
                    sprite_show(menu->arrowSprite);
                    break;
                case 3:
                    sprite_set_animation(menu->field_3C, menu->field_1BC + 1, 0, 0, 0);
                    sprite_show(menu->field_3C);
                    break;
                case 4:
                    for (int i = 0; i < 2; i++) {
                        if (menu->field_4C[i]) {
                            sprite_show(menu->field_4C[i]);
                        }
                    }
                    if (menu->field_54) {
                        sprite_show(menu->field_54);
                    }
                    for (int i = 0; i < 4; i++) {
                        if (menu->field_58[i]) {
                            sprite_show(menu->field_58[i]);
                        }
                    }
                    for (int i = 0; i < 7; i++) {
                        if (menu->field_68[i]) {
                            sprite_show(menu->field_68[i]);
                        }
                    }
                    if (menu->field_1BE != 0xFF) {
                        sprite_change(menu->arrowSprite, 7, SPRITE_ID(SPRITE_BANK_OBJECTS, 243), 1, -1,
                                      -1, -1, -1);
                        sprite_set_animation(menu->arrowSprite, menu->field_1BE, -1, 0, 0);
                        sprite_show(menu->arrowSprite);
                        menu->arrowSprite->xPosition = 218;
                        menu->arrowSprite->yPosition = 10;
                    }
                    break;
                case 0:
                    if (menu->arrowSprite->id == 243 && menu->field_1BE != 0xFF) {
                        sprite_change(menu->arrowSprite, 5, SPRITE_ID(SPRITE_BANK_MENU, 0), 1, -1, -1,
                                      -1, -1);
                    }
                    sprite_set_animation(menu->arrowSprite, 0, -1, 0, 0);
                    menu->arrowSprite->xPosition = 24;
                    menu->arrowSprite->yPosition = 70 - menu->pageCount * 8 + menu->selectedPage * 24;
                    sprite_show(menu->arrowSprite);
                    menu->arrowSprite->paused = false;
                    menu->arrowSprite->animationEndAction = 0;
                    menu->field_44[0]->xPosition = 204;
                    menu->field_44[1]->xPosition = 108;
                    menu->field_44[0]->yPosition = 80;
                    menu->field_44[1]->yPosition = 80;
                    sprite_show(menu->field_44[0]);
                    sprite_show(menu->field_44[1]);
                    menu->field_34->paused = false;
                    break;
            }
        }
        if (menu->field_14F == 0 && (menu->field_88->field_C % 2) == 0 && !menu->field_188) {
            oam = menu->sub_8121ABC(oam);
        }
        if (menu->field_14F == 1 && (menu->field_88->field_C % 2) == 0) {
            oam = menu->sub_811D37C(oam);
        }
        if (menu->field_14F == 4 && (menu->field_88->field_C % 2) == 0) {
            oam = menu->sub_811E414(oam);
        }
        if (menu->field_151 != 0xFF) {
            for (int i = 0; i < 12; i++) {
                if (menu->field_158[i].field_0) {
                    if (menu->field_158[i].field_3C_0) {
                        sprite_show(menu->field_158[i].field_0);
                    } else {
                        sprite_hide(menu->field_158[i].field_0);
                    }
                }
            }
        }
        sprites_update();
        sprites_draw();
        gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
        oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
        if ((menu->field_88->field_C % 2) == 0) {
            switch (menu->field_14F) {
                case 0:
                    oam = menu->sub_811C71C(oam);
                    break;
                case 1:
                    oam = menu->sub_811CCD0(oam);
                    break;
                case 2:
                    oam = menu->sub_811D4F8(oam);
                    break;
                case 3:
                    oam = menu->sub_811DE10(oam);
                    break;
            }
        }
        gGameState.oamCursor = oam;
    }
    if (menu->field_188) {
        menu->sub_8120B80();
    }
}

void Menu::sub_812182C(u16* tilemap, int x, int y, int width, int height, u16 tile, u8 increment) {
    x >>= 3;
    y >>= 3;
    width += x;
    height += y;
    for (u16 row = y; row < height; row++) {
        for (u16 column = x; column < width; column++) {
            if (increment == 0) {
                *(tilemap + row * 32 + column) = increment;
            } else {
                *(tilemap + row * 32 + column) = tile++;
            }
        }
    }
}

u16 Menu::sub_81218B0(void* tiles) {
    return (((u32)tiles - ((BUFFER_REG_BG0CNT & 0xC) << 12)) & 0x7FFF) >> 5;
}

void Menu::sub_81218C8() {
    sprite_hide(arrowSprite);
}

void Menu::sub_81218D4() {
    sprite_show(arrowSprite);
}

int Menu::sub_81218E0() {
    return 0;
}

void Menu::sub_81218E4(u8 index, int animation, int frame) {
    sprite_set_animation(field_158[index].field_0, animation, frame, NULL, 0);
}

void Menu::sub_8121910(u8 index, int spriteId) {
    struct MenuEventData* entry = &field_158[index];
    if (entry->field_0 == NULL) {
        entry->field_0 = sprite_create((spriteId >> 12) - 1, spriteId);
        sprite_set_animation(entry->field_0, 0);
    } else {
        sprite_change(entry->field_0, (spriteId >> 12) - 1, spriteId);
    }
}

u8 Menu::sub_8121970() {
    if (gDecompressJobCount == 0) {
        return 1;
    }
    return 0;
}

void Menu::sub_812198C(u8 index, int spriteId) {
    field_158[index].field_0 = sprite_create((spriteId >> 12) - 1, spriteId);
}

u8 Menu::sub_81219C4() {
    if (!sub_8116620(fade)) {
        field_156 = 0;
        return 0;
    }
    return 1;
}

void Menu::sub_81219EC() {
    sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
    field_156 = 1;
}

void Menu::sub_8121A20() {
    gGameState.field_884 = 0xFFFFFFFF;
    sub_81151E4(fade, 0, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
    BUFFER_REG_DISPCNT = field_17E;
    field_156 = 1;
}

void Menu::sub_8121A74(s16 vofs, u8 window) {
    u16 height = vofs < 0 ? -vofs : vofs;
    if (vofs <= 0) {
        (&BUFFER_REG_WIN0V)[window] = height;
    } else {
        (&BUFFER_REG_WIN0V)[window] = (160 - height) << 8 | 160;
    }
}
