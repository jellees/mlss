#include "global.h"
#include "common.h"
#include "sprite.h"
#include "heap.h"
#include "event/event.h"
#include "menu/menu.h"
#include "asm_processes.h"
#include "background_task.h"
#include "decompress.h"
#include "field/field.h"
#include "menu/text08127BC8.h"

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))
#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))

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
    u8 nameIndex; // Argument of sub_81232E0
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
u8** off_83BAD98[5] = {
    (u8**)off_83BAA50[0][0], (u8**)off_83BAA50[1][0], (u8**)off_83BAA50[2][0],
    (u8**)off_83BAA50[3][0], (u8**)off_83BAA50[4][0],
};

// Texts of the load menu per language.
u8** off_83BADAC[5] = {
    (u8**)off_83BAA50[0][1], (u8**)off_83BAA50[1][1], (u8**)off_83BAA50[2][1],
    (u8**)off_83BAA50[3][1], (u8**)off_83BAA50[4][1],
};

// Texts of the save menu per language. The load menu uses them too.
u8** off_83BADC0[5] = {
    (u8**)off_83BAA50[0][2], (u8**)off_83BAA50[1][2], (u8**)off_83BAA50[2][2],
    (u8**)off_83BAA50[3][2], (u8**)off_83BAA50[4][2],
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
    this->field_151 = arg3;
    this->input = &gGameState.input;
    this->enabledKeys = gGameState.enabledKeys;
    gGameState.enabledKeys = KEYS_MASK;
    this->repeatDelay = this->input->repeatDelay;
    this->repeatInterval = this->input->repeatInterval;
    this->input->repeatDelay = 10;
    this->input->repeatInterval = 8;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;

    this->tmdr = new (0, "TMDR", 1) MenuRenderer(8, "TMDR");
    this->fade = new (0, "FADE", 1) PANM(8, "FADE", 8);
    this->field_2C = sub_801B75C(operator new(0x10, 0, "BSPL", 1));
    this->tmdr->parentProcess = this;
}

Menu::~Menu() {
    int i;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_WININ = 0;
    BUFFER_REG_WINOUT = 0;
    BUFFER_REG_BLDCNT = 0;

    for (i = 10; i >= 0; i--) {
        if (this->field_1E0[i]) {
            operator delete[](this->field_1E0[i]);
        }
    }

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
        && this->field_151 == 0xFF && this->field_28) {
        sub_8059E5C(this->field_28, 3);
    }

    if (this->tmev) {
        sub_80FAFD8(this->tmev, 3);
    }

    sprite_context_release();

    for (i = 1; i >= 0; i--) {
        if (this->field_258[i]) {
            operator delete[](this->field_258[i]);
        }
    }
    if (this->field_158) {
        operator delete[](this->field_158);
    }
    if (this->field_88) {
        operator delete[](this->field_88);
    }
    if (this->field_144) {
        operator delete[](this->field_144);
    }
    if (this->field_220) {
        operator delete[](this->field_220);
    }
    operator delete(this->field_2C);

    if (this->fade) {
        sub_81166AC(this->fade, 3);
    }

    if (this->tmdr) {
        delete this->tmdr;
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
    FieldManager* parent = (FieldManager*)this->parentProcess;

    switch (this->state) {
        case 0: {
            dword_3001034(0, (void*)VRAM, 0x10000);
            this->field_220 = new (1, "MMSB", 1) u8[0x800];
            this->field_144 = new (1, "MRST", 1) u16[160];
            dword_3000FE8 = dword_3000FE4 = this->field_144;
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
            this->field_88 = new (1, "MBGW", 1) MenuBackground[4];
            this->field_158 = new (1, "MEVD", 1) u8[0x300];
            if (this->field_151 == 0xFF) {
                this->field_14F = 0;
                this->selectedPage = 0;
                this->pageCount =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            } else {
                this->field_14F = stru_83BA9F0[this->field_151].field_C;
                switch (this->field_14F) {
                    case 0:
                        this->selectedPage = 0;
                        break;
                    case 1:
                        this->selectedPage = 0;
                        break;
                }
                this->pageCount =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            }
            this->field_164 = 1;
            this->field_167 = 0;
            this->field_152 = 0;
            this->field_153 = 0;
            this->field_154 = 0;
            this->field_155 = 0;
            this->itemCounts[ITEM_LIST_ITEMS] = sub_8116B48(this->items, 3, 0);
            this->itemCounts[ITEM_LIST_KEY_ITEMS] = sub_8116B48(this->keyItems, 1, 1);
            this->itemCounts[ITEM_LIST_BEANS] = sub_8116B48(this->beans, 1, 2);
            this->selectedItemList = ITEM_LIST_ITEMS;
            for (int i = 0; i < ITEM_LIST_COUNT; i++) {
                this->itemCursors[i] = 0;
                this->itemCursorRows[i] = 0;
            }
            for (int i = 0; i < ITEM_LIST_COUNT; i++) {
                if (this->itemCounts[i]) {
                    this->selectedItemList = i;
                    break;
                }
            }
            this->keyItemSpriteChanged = false;
            this->field_198 = 0;
            this->field_199 = 0;
            this->field_19A = 0;
            this->field_19B = 0;
            this->field_19E = 0;
            this->field_19F = 0;
            this->field_1A0 = 0;
            this->field_1A6 = 0;
            this->field_1A4 = 45;
            this->field_1A5 = 0;
            this->field_1A1[0] = sub_811795C(0, this->field_DE, 0);
            this->field_1A1[1] = sub_811795C(1, this->field_10C, 0);
            this->field_1A1[2] = sub_811795C(2, this->field_138, 0);
            this->field_1BC = 0;
            this->field_1BD = 0;
            this->field_156 = 0;
            this->field_1BE = 0;
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                && this->field_151 == 0xFF) {
                u32** font = sub_81980C8(1);

                this->field_1BF[parent->leadingBrother] = stru_83A78D4[parent->roomId].mapIconIndex;
                if (parent->brothersTogether || parent->field_2D8_0 == 0x1F) {
                    this->field_1BF[1 - parent->leadingBrother] =
                        stru_83A78D4[parent->roomId].mapIconIndex;
                } else {
                    this->field_1BF[1 - parent->leadingBrother] =
                        stru_83A78D4[parent->followerRoomId].mapIconIndex;
                }
                if (this->field_1BF[parent->leadingBrother] == 0) {
                    this->field_1BE = 0xFF;
                } else {
                    for (int i = 0; i < 2; i++) {
                        u8* text;
                        u8* tiles;

                        this->field_1C1[i] = 0;
                        if (i != 0) {
                            if (CommonEvent::getGlobalVariable(0x1BC8) == 0
                                || this->field_1BF[parent->leadingBrother]
                                       == CommonEvent::getGlobalVariable(0x1BC8)) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            if (this->field_1BF[parent->leadingBrother] == 53
                                && CommonEvent::getGlobalVariable(0x1BC8) == 16) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            if (this->field_1BF[parent->leadingBrother] == 2
                                && CommonEvent::getGlobalVariable(0x1BC8) == 3) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            text = sub_81232E0(
                                stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                        } else {
                            text = sub_8123308(parent->roomId);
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
                            this->field_1C1[i] =
                                this->field_1C1[i]
                                + (((font[k][(c / 8) + 1] >> ((c & 7) * 4)) & 0xF) + 1);
                        }
                        if (this->field_1C1[i] == 0) {
                            this->field_258[i] = NULL;
                        } else {
                            this->field_1C1[i] = ((this->field_1C1[i] + 7) & ~7) + 8;
                            // 16 rows of 4bpp pixels, and room to align them to 32 bytes.
                            //! Possible fake match: the cast to u16.
                            this->field_258[i] =
                                new (1, "MMPP", 1) u8[(u16)(this->field_1C1[i] * 16) / 2 + 32];
                            tiles = (u8*)(((u32)this->field_258[i] + 31) & ~31);
                            if (i != 0) {
                                text = sub_81232E0(
                                    stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                            } else {
                                text = sub_8123308(parent->roomId);
                            }
                            sub_8127CDC(tiles, this->field_1C1[i] / 8, 0, 0, text, 2);
                        }
                    }
                    if (this->field_258[0]) {
                        this->field_1C3[0] = stru_83BADD4[this->field_1BF[parent->leadingBrother]].x;
                        if (this->field_1C3[0] + this->field_1C1[0] > 239) {
                            this->field_1C3[0] = 239 - this->field_1C1[0];
                        }
                        this->field_1C5[0] =
                            stru_83BADD4[this->field_1BF[parent->leadingBrother]].y + 4;
                        if (this->field_1C5[0] + 16 > 159) {
                            this->field_1C5[0] =
                                stru_83BADD4[this->field_1BF[parent->leadingBrother]].y - 4;
                        }
                    }
                    if (this->field_258[1]) {
                        this->field_1C3[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].x;
                        if (this->field_1C3[1] + this->field_1C1[1] > 239) {
                            this->field_1C3[1] = 239 - this->field_1C1[1];
                        }
                        this->field_1C5[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y + 4;
                        if (this->field_1C5[1] + 12 > 159) {
                            this->field_1C5[1] =
                                stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y - 4;
                        }
                        if (this->field_1C5[1] - this->field_1C5[0] > -12
                            && this->field_1C5[1] - this->field_1C5[0] < 12) {
                            if (this->field_1C5[0] < 80) {
                                if (this->field_1C5[1] < this->field_1C5[0]) {
                                    this->field_1C5[0] = this->field_1C5[0] + 12;
                                } else {
                                    this->field_1C5[1] = this->field_1C5[1] + 12;
                                }
                            } else {
                                if (this->field_1C5[1] < this->field_1C5[0]) {
                                    this->field_1C5[1] = this->field_1C5[1] - 12;
                                } else {
                                    this->field_1C5[0] = this->field_1C5[0] - 12;
                                }
                            }
                        }
                    }
                }
            } else {
                this->field_258[0] = NULL;
                this->field_258[1] = NULL;
            }
            for (int i = 0; i < 2; i++) {
                this->field_4C[i] = NULL;
            }
            this->field_54 = NULL;
            for (int i = 0; i < 4; i++) {
                this->field_58[i] = NULL;
            }
            for (int i = 0; i < 7; i++) {
                this->field_68[i] = NULL;
            }
            this->field_14D = 0;
            this->field_14E = 4;
            this->field_188 = 0;
            this->field_168 = 0;
            this->field_14A = 0;
            this->state = 1;
            break;
        }

        case 1:
            gBackgroundTask = NULL;
            gGameState.field_884 = 0;
            this->field_170 = sub_8127ECC(0, 0);
            this->field_16C = getDecompressedSize(this->field_170);
            this->field_174 = heap_alloc(1, this->field_16C, "WORK");
            gDecompress(this->field_170, this->field_174);
            this->field_170 = sub_8127ECC(gGameState.field_8C0 + 1, 0);
            sub_8127E50(this->field_170, (u8*)this->field_174 + 0x1400, 0);
            this->state = 2;
            break;

        case 2:
            CpuCopy32(this->field_174, (void*)0x6010400, this->field_16C);
            heap_free(this->field_174);
            this->state = 3;
            break;

        case 3:
            sprite_context_init(this->field_16C + 0x400, 0, 0, 0);
            this->state = 4;
            break;

        case 4:
            sub_811B9E4();
            this->state = 5;
            break;

        case 5:
            this->tmev = (Tmev*)sub_80FB080(operator new(0x2C, 0, "TMEV", 0), 7, "TMEV");
            this->tmev->parentProcess = this;
            dword_3001034(0, (void*)(VRAM + 0x8000), 0x4000);
            this->field_15C = sub_80F92DC(this->tmev, 0, 0xF, (void*)(VRAM + 0x8000), 0x4B00,
                                          this->field_220, 0, 0x7000, 0xF, 0);
            this->field_152 = 3;
            sub_811EE20();
            if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                || this->field_151 != 0xFF) {
                this->state = 7;
            } else {
                this->state = 6;
            }
            break;

        case 6:
            this->field_28 = (Tmap*)sub_8059704(operator new(0x80, 0, "TMAP", 1), 8, "TMAP", 0x200, 7);
            this->state = 7;
            break;

        case 7:
            this->field_17C = 0;
            this->field_170 = sub_8127ECC(13, 0);
            this->field_178 = getDecompressedSize(this->field_170);
            this->field_174 = heap_alloc(1, this->field_178, "WORK");
            gDecompress(this->field_170, this->field_174);
            this->field_170 = sub_8127ECC(gGameState.field_8C0 + 14, 0);
            sub_8127E50(this->field_170, (u8*)this->field_174 + 0x3800, 0);
            this->state = 8;
            break;

        case 8:
            CpuCopy32(this->field_174, (void*)(VRAM + this->field_17C), this->field_178);
            heap_free(this->field_174);
            this->field_17C += this->field_178;
            VRAM_ALIGN_800(this->field_17C);
            this->state = 9;
            break;

        case 9: {
            u8 ids[16] = { 21, 22, 23, 24, 25, 26, 33, 34, 35, 36, 27, 28, 29, 30, 31, 32 };
            int j = 0;

            for (int i = 0; i < 3; i++) {
                this->field_170 = sub_8127ECC(ids[i], 0);
                this->field_1C8[i] = this->field_17C;
                dword_3001034(0, (void*)(VRAM + this->field_17C), 0x800);
                this->field_178 = sub_8127E50(this->field_170, (void*)(VRAM + this->field_17C), 0);
                this->field_17C += this->field_178;
                VRAM_ALIGN_800(this->field_17C);
            }
            for (int i = 0; i < 11; i++, j++) {
                this->field_1E0[i] = new (1, "MSCR", 1) u8[0x800];
                if (i == 10) {
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                        i = 11;
                    }
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)) {
                        i++;
                    }
                }
                this->field_170 = sub_8127ECC(ids[i + 3], 0);
                this->field_178 = sub_8127E50(this->field_170, this->field_1E0[j], 0);
            }
            this->state = 10;
            break;
        }

        case 10: {
            int size;

            if (gGameState.isGameBoyPlayer == false) {
                this->field_170 = sub_8127ECC(19, &size);
            } else {
                this->field_170 = sub_8127ECC(20, &size);
            }
            CpuCopy32(this->field_170, (void*)BUFFER_PLTT, size);
            gGameState.field_2 = 0xFFFF;
            BUFFER_REG_BG0VOFS = 224;
            BUFFER_REG_BG1HOFS = this->field_88[2].hofs = 0;
            BUFFER_REG_BG1VOFS = this->field_88[2].vofs = 0;
            BUFFER_REG_BG2HOFS = this->field_88[1].hofs = 0;
            BUFFER_REG_BG2VOFS = this->field_88[1].vofs = 0;
            BUFFER_REG_BG3HOFS = this->field_88[0].hofs = 0;
            BUFFER_REG_BG3VOFS = this->field_88[0].vofs = 96;
            BUFFER_REG_BG0CNT = BGCNT_SCREENBASE(this->field_1C8[2] >> 11);
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(this->field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_1C8[1] >> 11) | BGCNT_PRIORITY(2);
            this->field_17E = 0x3D40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WIN0V = 0x90A0;
            BUFFER_REG_WININ = 0x3F;
            BUFFER_REG_WINOUT = 0x1F00;
            BUFFER_REG_BLDCNT = 0x1E41;
            BUFFER_REG_BLDALPHA = this->field_14E << 8 | this->field_14D;
            this->state = 11;
            break;
        }

        case 11:
            if (gDecompressJobCount == 0) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                    && this->field_151 == 0xFF) {
                    if (this->field_28->field_1C != 0) {
                        break;
                    }
                    CpuCopy32(this->field_28->field_78, (void*)(BUFFER_PLTT + 0xE0), 0xA0);
                    gGameState.field_2 = 0xFFFF;
                }
                gBackgroundTask = runDecompressJobs;
                this->state = 14;
                this->field_152 = 1;
                if (this->field_151 != 0xFF) {
                    sub_80FAF8C(this->tmev, stru_83BA9F0[this->field_151].field_0);
                    this->state = 19;
                }
            }
            break;

        case 14:
            if (this->field_38->paused) {
                play_sfx_80195B4(100, -1);
                sub_8121A20();
                this->field_38->paused = false;
                this->field_188 = 1;
            }
            this->state = 15;
            break;

        case 15:
            if (this->field_38->animationComplete) {
                sprite_hide(this->field_38);
                this->field_188 = 0;
                BUFFER_REG_WININ = 0x1B;
                BUFFER_REG_WINOUT = 0x1F;
                sub_811E7E4();
                this->state = 16;
            }
            break;

        case 12:
            if (this->field_156 != 1) {
                sub_8121A20();
            }
            this->state = 13;
            break;

        case 13:
            if (!sub_81219C4()) {
                this->state = 16;
            }
            break;

        case 16:
            switch (sub_8118FEC()) {
                case 1:
                    break;
                case 2:
                    this->state = 20;
                    break;
            }
            break;

        case 19:
            if (sub_80FAEEC(this->tmev) == 1) {
                this->state = 14;
                sub_80FAF8C(this->tmev, stru_83BA9F0[this->field_151].field_4);
            }
            break;

        case 20:
            sub_81219EC();
            this->state = 21;
            break;

        case 21:
            if (!sub_81219C4()) {
                if (this->field_14F == 2) {
                    runtime_install_interrupt_callback(2, NULL);
                    DmaStop(0);
                }
                *(u16*)BUFFER_PLTT = 0;
                gGameState.field_2 = 1;
                gGameState.enabledKeys = this->enabledKeys;
                this->input->repeatDelay = this->repeatDelay;
                this->input->repeatInterval = this->repeatInterval;
                delete this;
                parent->enable();
            }
            break;
    }
}

u8 Menu::sub_8118FEC() {
    if (this->field_156 != 0) {
        if (this->fade->field_34 - this->fade->field_4A == 5) {
            sub_8116610(this->fade);
            this->field_156 = 2;
        }
        if (this->field_156 == 2) {
            if (this->field_14F <= 4) {
                sub_81165CC(this->fade, 1);
                this->field_156 = 3;
            }
        } else if (this->field_156 == 3) {
            if (sub_8116620(this->fade) == 0) {
                this->field_156 = 0;
                if (this->field_14F == 1 && this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
                    sprite_show(this->keyItemSprite);
                }
            }
        }
    } else {
        if (this->field_151 != 0xFF && sub_80FAEEC(this->tmev) == 0) {
            sub_80FAF28(this->tmev);
            return 2;
        }
        switch (this->field_14F) {
            case 0:
                if (sub_81191F4() == 2) {
                    return 2;
                }
                break;
            case 1:
                sub_8119C38();
                break;
            case 2:
                if (this->field_1A6 == 1) {
                    if (!sub_801B1C8(this->field_2C, &this->field_1A8, &this->field_1AC)) {
                        u8* items[3] = { this->field_DE, this->field_10C, this->field_138 };

                        sprite_set_animation(this->field_84, 6);
                        sprite_show(this->field_84);
                        this->field_84->animationEndAction = 2;
                        sub_8117778(this->field_19E & 0x7F,
                                    items[this->field_19E & 0x7F][this->field_1A4], this->field_19F, 0);
                        this->field_1A6 = 2;
                        this->field_152 = 1;
                        this->field_153 = 1;
                        play_sfx_80195B4(103, -1);
                    }
                } else if (this->field_1A6 == 2) {
                    if (this->field_84->animationComplete) {
                        this->field_1A6 = 0;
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
    if (this->input->repeated & DPAD_UP) {
        if (this->selectedPage == 0) {
            this->selectedPage = this->pageCount - 1;
        } else {
            this->selectedPage--;
        }
        play_sfx_80195B4(95, -1);
        this->field_152 = 1;
        this->arrowSprite->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
        this->field_34->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
        // Never true, because selectedPage is always less than pageCount.
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
            && this->selectedPage == this->pageCount) {
            sprite_set_animation(this->field_34, this->selectedPage + 2, 0);
        } else {
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
        }
    } else if (this->input->repeated & DPAD_DOWN) {
        if (this->selectedPage == this->pageCount - 1) {
            this->selectedPage = 0;
        } else {
            this->selectedPage++;
        }
        play_sfx_80195B4(95, -1);
        this->field_152 = 1;
        this->arrowSprite->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
        this->field_34->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
        // Never true, because selectedPage is always less than pageCount.
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
            && this->selectedPage == this->pageCount) {
            sprite_set_animation(this->field_34, this->selectedPage + 2, 0);
        } else {
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
        }
    } else if (this->input->pressed & A_BUTTON) {
        if (this->selectedPage == 0
            && (this->itemCounts[ITEM_LIST_ITEMS] || this->itemCounts[ITEM_LIST_KEY_ITEMS]
                || this->itemCounts[ITEM_LIST_BEANS])) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 6;
            IWRAM_COPY(this->field_1E0[0], (void*)(VRAM + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[1], (void*)(VRAM + 0x800 + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[2], (void*)(VRAM + 0x1000 + this->field_17C), 0x800);
            this->field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x1B;
            this->field_154 = 1;
            this->field_88[0].field_C = 1;
            this->field_88[1].field_4 = this->field_17C;
            this->field_88[1].field_C = 1;
            this->field_88[1].field_6 = -136;
            this->field_88[1].field_A = 240;
            this->field_88[1].field_8 = -80;
            this->field_88[1].field_B = 9;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = this->field_17C + 0x1000;
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = 0;
            this->field_88[2].field_A = 2;
            this->field_88[2].field_8 = 80;
            this->field_88[2].field_B = 250;
            this->field_88[2].field_D = 0;
            this->field_152 = 3;
            this->field_164 = 1;
            this->field_167 = 0;
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
            this->field_34->paused = true;
            play_sfx_80195B4(96, -1);
            this->field_14A = this->field_34->yPosition;
            this->field_14B = (this->field_34->yPosition + 16) / 16;
            this->field_14C = 240;
        } else if (this->selectedPage == 1) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 8;
            IWRAM_COPY(this->field_1E0[7], (void*)(VRAM + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[8], (void*)(VRAM + 0x800 + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[9], (void*)(VRAM + 0x1000 + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[10], (void*)(VRAM + 0x1800 + this->field_17C), 0x800);
            this->field_1C8[3] = this->field_17C;
            this->field_1C8[4] = this->field_17C + 0x800;
            this->field_1C8[5] = this->field_17C + 0x1000;
            this->field_1C8[6] = this->field_17C + 0x1800;
            this->field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x1B;
            this->field_154 = 1;
            this->field_88[0].field_C = 1;
            this->field_88[1].field_4 = this->field_1C8[this->field_19F + 3];
            this->field_88[1].field_C = 1;
            this->field_88[1].field_6 = -136;
            this->field_88[1].field_A = 240;
            this->field_88[1].field_8 = -160;
            this->field_88[1].field_B = 20;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = this->field_1C8[6];
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = 0;
            this->field_88[2].field_A = 2;
            this->field_88[2].field_8 = 80;
            this->field_88[2].field_B = 248;
            this->field_88[2].field_D = 0;
            this->field_152 = 3;
            this->field_164 = 1;
            this->field_167 = 0;
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
            this->field_34->paused = true;
            play_sfx_80195B4(96, -1);
            this->field_14A = this->field_34->yPosition;
            this->field_14B = (this->field_34->yPosition + 16) / 16;
            this->field_14C = 240;
        } else if (this->selectedPage == 2) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 10;
            IWRAM_COPY(this->field_1E0[3], (void*)(VRAM + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[4], (void*)(VRAM + 0x800 + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[5], (void*)(VRAM + 0x1000 + this->field_17C), 0x800);
            IWRAM_COPY(this->field_1E0[6], (void*)(VRAM + 0x1800 + this->field_17C), 0x800);
            this->field_1C8[3] = this->field_17C;
            this->field_1C8[4] = this->field_17C + 0x800;
            this->field_1C8[5] = this->field_17C + 0x1000;
            this->field_1C8[6] = this->field_17C + 0x1800;
            this->field_17E = 0x3C40;
            BUFFER_REG_WININ = 0x19;
            this->field_154 = 1;
            this->field_88[0].field_C = 1;
            this->field_88[1].field_4 = this->field_1C8[this->field_1BC * 2 + 4];
            this->field_88[1].field_C = 1;
            this->field_88[1].field_6 = -120;
            this->field_88[1].field_A = 241;
            this->field_88[1].field_8 = -160;
            this->field_88[1].field_B = 20;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = this->field_1C8[this->field_1BC * 2 + 3];
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = 0;
            this->field_88[2].field_A = 8;
            this->field_88[2].field_8 = -160;
            this->field_88[2].field_B = 20;
            this->field_88[2].field_D = 0;
            this->field_152 = 3;
            this->field_164 = 1;
            this->field_167 = 0;
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
            this->field_34->paused = true;
            play_sfx_80195B4(96, -1);
            this->field_14A = this->field_34->yPosition;
            this->field_14B = (this->field_34->yPosition + 16) / 16;
            this->field_14C = 240;
        } else if (this->selectedPage == this->pageCount - 1
                   && CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 12;
            sub_8018218(this->field_28->field_70, (void*)(VRAM + 0x8000), 0x6000, 32, 0);
            sub_8018218(this->field_28->field_68, (void*)(VRAM + 0xE000), 0x1800, 32, 0);
            if (this->field_258[0]) {
                CpuFastCopy((void*)(((u32)this->field_258[0] + 31) & ~31),
                            (void*)(OBJ_VRAM0 + 0x8000 - this->field_1C1[0] * 8),
                            this->field_1C1[0] * 8);
            }
            if (this->field_258[1]) {
                CpuFastCopy(
                    (void*)(((u32)this->field_258[1] + 31) & ~31),
                    (void*)(OBJ_VRAM0 + 0x8000 - this->field_1C1[0] * 8 - this->field_1C1[1] * 8),
                    this->field_1C1[1] * 8);
            }
            this->field_17E = 0x3C40;
            this->field_154 = 1;
            this->field_88[0].field_C = 1;
            this->field_88[1].field_4 = 0xF600;
            this->field_88[1].field_C = 1;
            this->field_88[1].field_6 = -120;
            this->field_88[1].field_A = 241;
            this->field_88[1].field_8 = 160;
            this->field_88[1].field_B = 236;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = 0xE800;
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = 0;
            this->field_88[2].field_A = 8;
            this->field_88[2].field_8 = 160;
            this->field_88[2].field_B = 236;
            this->field_88[2].field_D = 0;
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
                this->field_88[3].field_4 = 0xE000;
                this->field_88[3].field_C = 1;
                this->field_88[3].field_6 = 0;
                this->field_88[3].field_A = 8;
                this->field_88[3].field_8 = 160;
                this->field_88[3].field_B = 236;
                this->field_88[3].field_D = 0;
            }
            BUFFER_REG_WININ = 0x18;
            this->field_164 = 1;
            this->field_167 = 0;
            sprite_set_animation(this->field_34, this->selectedPage + 1, 0);
            this->field_34->paused = true;
            play_sfx_80195B4(96, -1);
            this->field_14A = this->field_34->yPosition;
            this->field_14B = (this->field_34->yPosition + 16) / 16;
            this->field_14C = 240;
        } else {
            play_sfx_80195B4(80, -1);
        }
    } else if (this->input->pressed & B_BUTTON) {
        play_sfx_80195B4(97, -1);
        return 2;
    } else if (this->input->held == SELECT_BUTTON && this->input->pressed == SELECT_BUTTON) {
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
    FieldManager* parent = (FieldManager*)this->parentProcess;
    int xs[2] = { 172, 62 };

    if (this->field_198 == 0) {
        if (++this->field_19B % 6 == 0) {
            this->field_19A = this->field_199;
            this->field_199 = sub_8199F30() % 6;
            if (this->field_199 == this->field_19A && ++this->field_199 > 5) {
                this->field_199 = 0;
            }
        }
    } else if (this->field_198 == 2) {
        if (++this->field_19B > 60) {
            u8 count = this->itemCounts[this->selectedItemList];

            sub_8117270(this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX],
                        this->itemTarget, this->field_199);
            this->itemTarget = 0;
            this->itemCounts[this->selectedItemList] = sub_8116B48(this->items, 3, 0);
            if (this->itemCounts[this->selectedItemList] == 0) {
                this->itemCursors[this->selectedItemList] &= ITEM_CURSOR_INDEX;
                sprite_hide(this->arrowSprite);
            } else if (count == 7 && this->itemCounts[this->selectedItemList] == 6) {
                this->itemCursors[this->selectedItemList] = 0;
                this->itemCursorRows[this->selectedItemList] = 0;
            } else {
                this->itemCursors[this->selectedItemList] &= ITEM_CURSOR_INDEX;
                if (this->itemCounts[this->selectedItemList] - 1
                    < this->itemCursors[this->selectedItemList]) {
                    this->itemCursors[this->selectedItemList] =
                        this->itemCounts[this->selectedItemList] - 1;
                    if (this->itemCounts[this->selectedItemList] - 1 <= 5
                        && this->itemCursors[this->selectedItemList]
                               < this->itemCursorRows[this->selectedItemList]) {
                        this->itemCursorRows[this->selectedItemList] =
                            this->itemCursors[this->selectedItemList];
                    }
                }
            }
            sprite_set_animation(this->arrowSprite, 0, 0);
            if (this->itemCounts[this->selectedItemList]) {
                sprite_show(this->arrowSprite);
            }
            this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
            this->arrowSprite->yPosition =
                this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
            play_sfx_80195B4(103, -1);
            this->field_152 = 1;
            this->field_153 = 1;
            this->field_198 = 1;
            this->field_19B = 0;
        }
        return 0;
    }

    if (this->keyItemSpriteChanged && this->field_152 == 0) {
        sprite_change(this->keyItemSprite, 7,
                      stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId);
        sprite_set_animation(
            this->keyItemSprite,
            stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].animation);
        sprite_show(this->keyItemSprite);
        this->keyItemSpriteChanged = false;
        return 0;
    }

    if (this->itemCursors[this->selectedItemList] & ITEM_CURSOR_PICKED) {
        if ((this->input->pressed & DPAD_LEFT) && this->itemTarget != ITEM_TARGET_BOTH) {
            if (this->itemTarget == 1) {
                return 0;
            }
            this->itemTarget = 1;
            play_sfx_80195B4(95, -1);
            this->arrowSprite->xPosition = xs[this->itemTarget];
            this->arrowSprite->yPosition = 93;
            return 0;
        }

        if ((this->input->pressed & DPAD_RIGHT) && this->itemTarget != ITEM_TARGET_BOTH) {
            if (this->itemTarget == 0) {
                return 0;
            }
            this->itemTarget = 0;
            play_sfx_80195B4(95, -1);
            this->arrowSprite->xPosition = xs[this->itemTarget];
            this->arrowSprite->yPosition = 93;
            return 0;
        }

        if (this->input->pressed & A_BUTTON) {
            u16 stats[6] = {
                dword_3000FF4->field_0[this->itemTarget].baseMaxHp,
                dword_3000FF4->field_0[this->itemTarget].field_1E,
                dword_3000FF4->field_0[this->itemTarget].field_26,
                dword_3000FF4->field_0[this->itemTarget].baseMaxBp,
                dword_3000FF4->field_0[this->itemTarget].basePow,
                dword_3000FF4->field_0[this->itemTarget].baseDef,
            };
            bool found = false;

            if (stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]]
                    .field_0
                == 10) {
                if (!parent->brothersTogether && parent->leadingBrother == this->itemTarget) {
                    this->field_199 = 0xFF;
                } else {
                    int i;

                    for (i = 0; i < 6; i++) {
                        if (stats[this->field_199] <= 998) {
                            this->field_198 = 1;
                            break;
                        }
                        if (++this->field_199 == 6) {
                            this->field_199 = 0;
                        }
                    }
                    if (i == 6) {
                        this->field_199 = 0xFF;
                    }
                }
                if (this->field_199 != 0xFF) {
                    play_sfx_80195B4(103, -1);
                    sprite_hide(this->arrowSprite);
                    this->field_198 = 2;
                    this->field_19B = 0;
                } else {
                    play_sfx_80195B4(80, -1);
                }
            } else {
                this->field_199 = 0xFF;
                if (!parent->brothersTogether) {
                    if (parent->leadingBrother == this->itemTarget
                        && sub_8117270(this->items[this->itemCursors[this->selectedItemList]
                                                   & ITEM_CURSOR_INDEX],
                                       this->itemTarget, this->field_199)
                               == 1) {
                        found = true;
                    }
                } else if (this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]
                               >= 4
                           && this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]
                                  <= 7) {
                    if (sub_8117270(
                            this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX],
                            this->itemTarget, this->field_199)
                        == 1) {
                        found = true;
                    }
                } else {
                    if (sub_8117270(
                            this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX],
                            this->itemTarget, this->field_199)
                        == 1) {
                        found = true;
                    }
                }
                if (found) {
                    u8 count = this->itemCounts[this->selectedItemList];

                    this->itemTarget = 0;
                    this->itemCounts[this->selectedItemList] = sub_8116B48(this->items, 3, 0);
                    if (this->itemCounts[this->selectedItemList] == 0) {
                        this->itemCursors[this->selectedItemList] &= ITEM_CURSOR_INDEX;
                        sprite_hide(this->arrowSprite);
                    } else if (count == 7 && this->itemCounts[this->selectedItemList] == 6) {
                        this->itemCursors[this->selectedItemList] = 0;
                        this->itemCursorRows[this->selectedItemList] = 0;
                    } else {
                        this->itemCursors[this->selectedItemList] &= ITEM_CURSOR_INDEX;
                        if (this->itemCounts[this->selectedItemList] - 1
                            < this->itemCursors[this->selectedItemList]) {
                            this->itemCursors[this->selectedItemList] =
                                this->itemCounts[this->selectedItemList] - 1;
                            if (this->itemCounts[this->selectedItemList] - 1 <= 5
                                && this->itemCursors[this->selectedItemList]
                                       < this->itemCursorRows[this->selectedItemList]) {
                                this->itemCursorRows[this->selectedItemList] =
                                    this->itemCursors[this->selectedItemList];
                            }
                        }
                    }
                    sprite_set_animation(this->arrowSprite, 0, 0);
                    this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
                    this->arrowSprite->yPosition =
                        this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT
                        + ITEM_LIST_ARROW_Y;
                    play_sfx_80195B4(103, -1);
                    this->field_152 = 1;
                    this->field_153 = 1;
                } else {
                    play_sfx_80195B4(80, -1);
                }
            }
        } else if (this->input->pressed & B_BUTTON) {
            this->itemCursors[this->selectedItemList] &= ITEM_CURSOR_INDEX;
            this->itemTarget = 0;
            play_sfx_80195B4(97, -1);
            sprite_set_animation(this->arrowSprite, 0, 0);
            this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
            this->arrowSprite->yPosition =
                this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
            this->field_152 = 1;
            this->field_153 = 1;
        }
        return 0;
    }

    if ((this->input->repeated & DPAD_UP) && this->itemCounts[this->selectedItemList]) {
        u16 keyItemSpriteId;

        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            keyItemSpriteId =
                stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId;
        }

        if (this->itemCursors[this->selectedItemList] == 0) {
            this->itemCursors[this->selectedItemList] = this->itemCounts[this->selectedItemList] - 1;
        } else {
            this->itemCursors[this->selectedItemList]--;
        }

        if (this->itemCounts[this->selectedItemList] <= 6
            && this->itemCursors[this->selectedItemList]
                   == this->itemCounts[this->selectedItemList] - 1) {
            this->itemCursorRows[this->selectedItemList] = this->itemCursors[this->selectedItemList];
        } else if (this->itemCursorRows[this->selectedItemList] != 0) {
            this->itemCursorRows[this->selectedItemList]--;
        }

        if (this->itemCounts[this->selectedItemList] != 1) {
            play_sfx_80195B4(95, -1);
        }

        this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        this->arrowSprite->yPosition =
            this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;

        if (this->selectedItemList == ITEM_LIST_ITEMS) {
            if (stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]]
                        .field_0
                    >= 4
                && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                            & ITEM_CURSOR_INDEX]]
                           .field_0
                       <= 9) {
                BUFFER_REG_BG2CNT =
                    BGCNT_SCREENBASE((this->field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            } else {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_17C / 0x800) | BGCNT_PRIORITY(2);
            }
        } else if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            if (keyItemSpriteId
                != stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId) {
                this->keyItemSpriteChanged = true;
            } else {
                sprite_set_animation(
                    this->keyItemSprite,
                    stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].animation);
                sprite_show(this->keyItemSprite);
            }
        }

        this->field_152 = 1;
        this->field_153 = 1;
        this->field_198 = 0;
    } else if ((this->input->repeated & DPAD_DOWN) && this->itemCounts[this->selectedItemList]) {
        u16 keyItemSpriteId;

        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            keyItemSpriteId =
                stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId;
        }

        if (this->itemCursors[this->selectedItemList] == this->itemCounts[this->selectedItemList] - 1) {
            this->itemCursors[this->selectedItemList] = 0;
        } else {
            this->itemCursors[this->selectedItemList]++;
        }

        if (this->itemCounts[this->selectedItemList] <= 6
            && this->itemCursors[this->selectedItemList] == 0) {
            this->itemCursorRows[this->selectedItemList] = 0;
        } else if (this->itemCursorRows[this->selectedItemList] != 5) {
            this->itemCursorRows[this->selectedItemList]++;
        }

        if (this->itemCounts[this->selectedItemList] != 1) {
            play_sfx_80195B4(95, -1);
        }

        this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        this->arrowSprite->yPosition =
            this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;

        if (this->selectedItemList == ITEM_LIST_ITEMS) {
            if (stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]]
                        .field_0
                    >= 4
                && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                            & ITEM_CURSOR_INDEX]]
                           .field_0
                       <= 9) {
                BUFFER_REG_BG2CNT =
                    BGCNT_SCREENBASE((this->field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
            } else {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_17C / 0x800) | BGCNT_PRIORITY(2);
            }
        } else if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            if (keyItemSpriteId
                != stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId) {
                this->keyItemSpriteChanged = true;
            } else {
                sprite_set_animation(
                    this->keyItemSprite,
                    stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].animation);
                sprite_show(this->keyItemSprite);
            }
        }

        this->field_152 = 1;
        this->field_153 = 1;
        this->field_198 = 0;
    } else if ((this->input->pressed & A_BUTTON) && this->selectedItemList == ITEM_LIST_ITEMS) {
        u16 hp = 0;

        if (!parent->brothersTogether) {
            hp = dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E;
            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = 0;
        }

        this->itemTarget = sub_8116E84(this->items[this->itemCursors[this->selectedItemList]]);

        if ((stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList] & ITEM_CURSOR_INDEX]]
                 .field_4
             & 1)
            == 0) {
            this->itemTarget |= ITEM_TARGET_NONE;
        }

        if (dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E == 0) {
            dword_3000FF4->field_0[parent->leadingBrother ^ 1].field_E = hp;
        }

        if (this->itemTarget == ITEM_TARGET_NONE) {
            play_sfx_80195B4(80, -1);
            return 0;
        }

        if (this->itemTarget == ITEM_TARGET_BOTH) {
            if (!parent->brothersTogether) {
                this->itemTarget = parent->leadingBrother;
                this->arrowSprite->xPosition = xs[this->itemTarget];
                this->arrowSprite->yPosition = 93;
            } else {
                this->arrowSprite->xPosition = 102;
                this->arrowSprite->yPosition = 53;
                sprite_set_animation(this->arrowSprite, 5, 0);
            }
            this->itemCursors[this->selectedItemList] |= ITEM_CURSOR_PICKED;
            play_sfx_80195B4(96, -1);
            this->field_152 = 1;
            this->field_153 = 1;
            return 0;
        }

        this->itemCursors[this->selectedItemList] |= ITEM_CURSOR_PICKED;
        play_sfx_80195B4(96, -1);
        this->field_152 = 1;
        this->field_153 = 1;
        this->field_198 = 0;
        this->arrowSprite->xPosition = xs[this->itemTarget];
        this->arrowSprite->yPosition = 93;
    } else if (this->input->pressed & B_BUTTON) {
        sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
        this->field_156 = 1;
        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(this->keyItemSprite);
        }
        this->field_14F = 6;
        this->field_17E = 0x3E40;
        this->field_154 = 1;
        play_sfx_80195B4(97, -1);
        this->field_88[0].field_C = 3;
        this->field_88[1].field_4 = this->field_1C8[1];
        this->field_88[1].field_C = 1;
        this->field_88[1].field_8 = -128;
        this->field_88[1].field_B = 16;
        this->field_88[1].field_6 = -80;
        this->field_88[1].field_A = 248;
        this->field_88[1].field_D = 1;
        this->field_88[2].field_4 = 0;
        this->field_88[2].field_C = 1;
        this->field_88[2].field_6 = 80;
        this->field_88[2].field_A = 6;
        this->field_88[2].field_8 = 0;
        this->field_88[2].field_B = 0;
        this->field_88[2].field_D = 1;
        this->field_152 = 2;
        this->field_164 = 1;
        this->field_167 = 0;
        this->field_198 = 0;
        return 2;
    } else if (this->input->pressed & L_BUTTON) {
        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(this->keyItemSprite);
        }

        if (this->selectedItemList == ITEM_LIST_ITEMS) {
            this->selectedItemList = ITEM_LIST_BEANS;
        } else {
            this->selectedItemList--;
        }

        if (this->itemCounts[this->selectedItemList] == 0) {
            sprite_hide(this->arrowSprite);
        } else {
            sprite_show(this->arrowSprite);
        }

        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_show(this->keyItemSprite);
        } else if (this->selectedItemList == ITEM_LIST_ITEMS
                   && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                               & ITEM_CURSOR_INDEX]]
                              .field_0
                          >= 4
                   && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                               & ITEM_CURSOR_INDEX]]
                              .field_0
                          <= 9) {
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE((this->field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
        } else {
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_17C / 0x800) | BGCNT_PRIORITY(2);
        }

        play_sfx_80195B4(95, -1);
        this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        this->arrowSprite->yPosition =
            this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
        this->field_152 = 1;
        this->field_153 = 1;
        this->field_198 = 0;
    } else if (this->input->pressed & R_BUTTON) {
        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_hide(this->keyItemSprite);
        }

        if (this->selectedItemList == ITEM_LIST_BEANS) {
            this->selectedItemList = ITEM_LIST_ITEMS;
        } else {
            this->selectedItemList++;
        }

        if (this->itemCounts[this->selectedItemList] == 0) {
            sprite_hide(this->arrowSprite);
        } else {
            sprite_show(this->arrowSprite);
        }

        if (this->selectedItemList == ITEM_LIST_KEY_ITEMS) {
            sprite_show(this->keyItemSprite);
        } else if (this->selectedItemList == ITEM_LIST_ITEMS
                   && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                               & ITEM_CURSOR_INDEX]]
                              .field_0
                          >= 4
                   && stru_83BBDD0[this->items[this->itemCursors[this->selectedItemList]
                                               & ITEM_CURSOR_INDEX]]
                              .field_0
                          <= 9) {
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE((this->field_17C + 0x800) / 0x800 & 0x1F) | BGCNT_PRIORITY(2);
        } else {
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_17C / 0x800) | BGCNT_PRIORITY(2);
        }

        play_sfx_80195B4(95, -1);
        this->arrowSprite->xPosition = ITEM_LIST_ARROW_X;
        this->arrowSprite->yPosition =
            this->itemCursorRows[this->selectedItemList] * ITEM_LIST_ROW_HEIGHT + ITEM_LIST_ARROW_Y;
        this->field_152 = 1;
        this->field_153 = 1;
        this->field_198 = 0;
    }

    return 0;
}

/**
 * Equipment page.
 */
u8 Menu::sub_811AB8C() {
    FieldManager* parent = (FieldManager*)this->parentProcess;

    if (this->field_1A0 != 0) {
        if (this->field_1A0 == 2) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 8;
            this->field_17E = 0x3E40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WININ = 0x19;
            BUFFER_REG_WINOUT = 0x1F;
            this->field_154 = 1;
            play_sfx_80195B4(97, -1);
            this->field_88[0].field_C = 3;
            this->field_88[1].field_4 = this->field_1C8[1];
            this->field_88[1].field_C = 1;
            this->field_88[1].field_8 = -136;
            this->field_88[1].field_B = 16;
            this->field_88[1].field_6 = -160;
            this->field_88[1].field_A = 236;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = 0;
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = 80;
            this->field_88[2].field_A = 8;
            this->field_88[2].field_8 = 0;
            this->field_88[2].field_B = 0;
            this->field_88[2].field_D = 1;
            this->field_152 = 2;
            runtime_install_interrupt_callback(2, NULL);
            DmaStop(0);
            this->field_164 = 1;
            this->field_167 = 0;
            this->field_1A0 = 0;
        } else if (this->field_3C->animationComplete
                   || (this->field_3C->frame == 0 && this->field_3C->speed < 0)) {
            this->field_1A0 = 0;
            this->field_19F ^= 1;
            sprite_set_animation(this->field_3C, this->field_19F + 1);
            sprite_show(this->field_3C);
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE(this->field_1C8[this->field_19F + 3] >> 11) | BGCNT_PRIORITY(2);
            this->field_152 = 1;
            this->field_153 = 1;
        }
        return 0;
    }

    if (this->field_19E & 0x80) {
        if (this->input->pressed & A_BUTTON) {
            u8* items[3] = { this->field_DE, this->field_10C, this->field_138 };

            if (!parent->brothersTogether && parent->leadingBrother != this->field_19F) {
                play_sfx_80195B4(80, -1);
            } else if (sub_8117778(this->field_19E & 0x7F,
                                   items[this->field_19E & 0x7F][this->field_1A4], this->field_19F,
                                   1)) {
                this->field_1A6 = 1;
                this->field_1B0[0] = 100;
                this->field_1B0[1] = this->field_1A5 * 11 + 24;
                this->field_1B0[4] = 100;
                this->field_1B0[5] = 8;
                this->field_1B0[2] = 80;
                this->field_1B0[3] = IWRAM_DIV(this->field_1B0[1] + this->field_1B0[5], 2);
                sub_801B748(this->field_2C, this->field_1B0, 3, 0x1000);
                this->field_1A8 = 100 << 8;
                this->field_1AC = (this->field_1A5 * 11 + 24) << 8;
                play_sfx_80195B4(96, -1);
            } else {
                play_sfx_80195B4(80, -1);
            }
        } else if (this->input->pressed & B_BUTTON) {
            this->field_19E &= 0x7F;
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(this->field_1C8[6] >> 11) | BGCNT_PRIORITY(2);
            this->arrowSprite->yPosition =
                44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                + this->field_19E
                      * (32
                         - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8);
            this->field_152 = 1;
            this->field_153 = 1;
            play_sfx_80195B4(97, -1);
        } else if (this->input->repeated & DPAD_UP) {
            if (this->field_1A4 == this->field_1A1[this->field_19E & 0x7F] - 1) {
                this->field_1A4 = 0;
            } else {
                this->field_1A4++;
            }
            if (this->field_1A1[this->field_19E & 0x7F] <= 6 && this->field_1A4 == 0) {
                this->field_1A5 = this->field_1A1[this->field_19E & 0x7F] - 1;
            } else if (this->field_1A5 != 0) {
                this->field_1A5--;
            }
            play_sfx_80195B4(95, -1);
            this->arrowSprite->yPosition = this->field_1A5 * 11 + 28;
            this->field_152 = 1;
            this->field_153 = 1;
        } else if (this->input->repeated & DPAD_DOWN) {
            if (this->field_1A4 == 0) {
                this->field_1A4 = this->field_1A1[this->field_19E & 0x7F] - 1;
            } else {
                this->field_1A4--;
            }
            if (this->field_1A1[this->field_19E & 0x7F] <= 6
                && this->field_1A4 == this->field_1A1[this->field_19E & 0x7F] - 1) {
                this->field_1A5 = 0;
            } else if (this->field_1A5 != 5) {
                this->field_1A5++;
            }
            play_sfx_80195B4(95, -1);
            this->arrowSprite->yPosition = this->field_1A5 * 11 + 28;
            this->field_152 = 1;
            this->field_153 = 1;
        }
    } else {
        if (this->input->pressed & A_BUTTON) {
            this->field_1A4 = this->field_1A1[this->field_19E] - 1;
            this->field_1A5 = 0;
            this->field_19E |= 0x80;
            this->arrowSprite->yPosition = this->field_1A5 * 11 + 28;
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(this->field_1C8[5] >> 11) | BGCNT_PRIORITY(2);
            this->field_152 = 1;
            this->field_153 = 1;
            play_sfx_80195B4(95, -1);
        } else if (this->input->pressed & B_BUTTON) {
            this->field_1A0 = 2;
            sprite_hide(this->field_3C);
        } else if (this->input->repeated & DPAD_UP) {
            u8 old = this->field_19E;

            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                    && this->field_19E == 0) {
                    this->field_19E = 2;
                } else if (this->field_19E == 0) {
                    this->field_19E = 1;
                } else {
                    this->field_19E--;
                }
            }
            if (old != this->field_19E) {
                play_sfx_80195B4(95, -1);
                this->field_152 = 1;
                this->field_153 = 1;
                this->arrowSprite->yPosition =
                    44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                    - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                    + this->field_19E
                          * (32
                             - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                   * 8);
            }
        } else if (this->input->repeated & DPAD_DOWN) {
            u8 old = this->field_19E;

            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                    && this->field_19E == 2) {
                    this->field_19E = 0;
                    this->field_152 = 1;
                    this->field_153 = 1;
                } else if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                           && this->field_19E == 1) {
                    this->field_19E = 0;
                    this->field_152 = 1;
                    this->field_153 = 1;
                } else {
                    this->field_19E++;
                    this->field_152 = 1;
                    this->field_153 = 1;
                }
            }
            if (old != this->field_19E) {
                play_sfx_80195B4(95, -1);
                this->field_152 = 1;
                this->field_153 = 1;
                this->arrowSprite->yPosition =
                    44 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220) * 16
                    - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222) * 8
                    + this->field_19E
                          * (32
                             - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)
                                   * 8);
            }
        }
    }

    if ((this->input->pressed & (L_BUTTON | R_BUTTON)) && this->field_19F == 1) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(6, -1);
            } else {
                play_sfx_80195B4(21, -1);
            }
        } else {
            play_sfx_80195B4(6, -1);
        }
        this->field_1A0 = 1;
        sprite_set_animation(this->field_3C, 0, 5);
        sprite_show(this->field_3C);
        this->field_3C->speed = -16;
        this->field_3C->animationEndAction = 1;
    }
    if ((this->input->pressed & (L_BUTTON | R_BUTTON)) && this->field_19F == 0) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(3, -1);
            } else {
                play_sfx_80195B4(25, -1);
            }
        } else {
            play_sfx_80195B4(25, -1);
        }
        this->field_1A0 = 1;
        sprite_set_animation(this->field_3C, 0, 0);
        sprite_show(this->field_3C);
        this->field_3C->speed = 16;
        this->field_3C->animationEndAction = 1;
    }
    return 0;
}

/**
 * Page 3: bro info.
 */
u8 Menu::sub_811B478() {
    FieldManager* parent = (FieldManager*)this->parentProcess;

    if (this->field_1BD != 0) {
        if (this->field_1BD == 2) {
            sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
            this->field_156 = 1;
            this->field_14F = 10;
            this->field_17E = 0x3E40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WININ = 0x19;
            BUFFER_REG_WINOUT = 0x1F;
            this->field_154 = 1;
            play_sfx_80195B4(97, -1);
            this->field_88[0].field_C = 3;
            this->field_88[1].field_4 = this->field_1C8[1];
            this->field_88[1].field_C = 1;
            this->field_88[1].field_8 = -120;
            this->field_88[1].field_B = 15;
            this->field_88[1].field_6 = -160;
            this->field_88[1].field_A = 240;
            this->field_88[1].field_D = 1;
            this->field_88[2].field_4 = 0;
            this->field_88[2].field_C = 1;
            this->field_88[2].field_6 = -160;
            this->field_88[2].field_A = 240;
            this->field_88[2].field_8 = 0;
            this->field_88[2].field_B = 0;
            this->field_88[2].field_D = 1;
            this->field_152 = 2;
            runtime_install_interrupt_callback(2, NULL);
            DmaStop(0);
            this->field_164 = 1;
            this->field_167 = 0;
            this->field_1BD = 0;
        } else if (this->field_3C->animationComplete
                   || (this->field_3C->frame == 0 && this->field_3C->speed < 0)) {
            this->field_1BD = 0;
            this->field_1BC ^= 1;
            sprite_set_animation(this->field_3C, this->field_1BC + 1);
            sprite_show(this->field_3C);
            BUFFER_REG_BG2CNT =
                BGCNT_SCREENBASE(this->field_1C8[this->field_1BC * 2 + 4] / 0x800 & 0x1F)
                | BGCNT_PRIORITY(2);
            BUFFER_REG_BG1CNT =
                BGCNT_SCREENBASE(this->field_1C8[this->field_1BC * 2 + 3] / 0x800 & 0x1F)
                | BGCNT_PRIORITY(2);
            this->field_152 = 1;
        }
        return 0;
    }

    if (this->input->pressed & B_BUTTON) {
        this->field_1BD = 2;
        sprite_hide(this->field_3C);
    }
    if ((this->input->pressed & (L_BUTTON | R_BUTTON)) && this->field_1BC == 0) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(3, -1);
            } else {
                play_sfx_80195B4(25, -1);
            }
        } else {
            play_sfx_80195B4(25, -1);
        }
        this->field_1BD = 1;
        sprite_set_animation(this->field_3C, 0, 0);
        sprite_show(this->field_3C);
        this->field_3C->speed = 16;
        this->field_3C->animationEndAction = 1;
    }
    if ((this->input->pressed & (L_BUTTON | R_BUTTON)) && this->field_1BC == 1) {
        if (!parent->brothersTogether && !parent->field_208_6) {
            if (!parent->leadingBrother) {
                play_sfx_80195B4(6, -1);
            } else {
                play_sfx_80195B4(21, -1);
            }
        } else {
            play_sfx_80195B4(6, -1);
        }
        this->field_1BD = 1;
        sprite_set_animation(this->field_3C, 0, 5);
        sprite_show(this->field_3C);
        this->field_3C->speed = -16;
        this->field_3C->animationEndAction = 1;
    }
    return 0;
}

/**
 * Page 4, the map
 */
u8 Menu::sub_811B798() {
    if (this->input->pressed & B_BUTTON) {
        for (int i = 0; i < 2; i++) {
            if (this->field_4C[i]) {
                sprite_hide(this->field_4C[i]);
            }
        }
        if (this->field_54) {
            sprite_hide(this->field_54);
        }
        for (int i = 0; i < 4; i++) {
            if (this->field_58[i]) {
                sprite_hide(this->field_58[i]);
            }
        }
        for (int i = 0; i < 7; i++) {
            if (this->field_68[i]) {
                sprite_hide(this->field_68[i]);
            }
        }
        sub_81151E4(this->fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
        this->field_156 = 1;
        this->field_14F = 12;
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
            this->field_17E = 0x3F40;
        } else {
            this->field_17E = 0x3E40;
        }
        this->field_154 = 1;
        play_sfx_80195B4(97, -1);
        this->field_88[0].field_C = 3;
        this->field_88[1].field_4 = this->field_1C8[1];
        this->field_88[1].field_C = 1;
        this->field_88[1].field_8 = -120;
        this->field_88[1].field_B = 15;
        this->field_88[1].field_6 = 160;
        this->field_88[1].field_A = 20;
        this->field_88[1].field_D = 1;
        this->field_88[2].field_4 = 0;
        this->field_88[2].field_C = 1;
        this->field_88[2].field_6 = 160;
        this->field_88[2].field_A = 20;
        this->field_88[2].field_8 = 0;
        this->field_88[2].field_B = 0;
        this->field_88[2].field_D = 1;
        if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x226)) {
            this->field_88[3].field_4 = 0;
            this->field_88[3].field_C = 1;
            this->field_88[3].field_6 = 160;
            this->field_88[3].field_A = 20;
            this->field_88[3].field_8 = 0;
            this->field_88[3].field_B = 0;
            this->field_88[3].field_D = 1;
        }
        this->field_164 = 1;
        this->field_167 = 0;
    } else if (this->input->pressed & A_BUTTON) {
        if (this->field_1BE != 0xFF) {
            play_sfx_80195B4(95, -1);
            this->field_1BE ^= 1;
            sprite_set_animation(this->arrowSprite, this->field_1BE);
            sprite_show(this->arrowSprite);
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
 * - keyItemSprite: the sprite of the key item at the cursor (stru_83BCA64), only when there are key
 *   items
 * - field_44: one sprite per brother from dword_3000FF8, or a placeholder when it is empty or the
 *   brother is away
 * - field_38
 *
 * Then updates, draws and sorts the sprites once.
 */
void Menu::sub_811B9E4() {
    FieldManager* parent = (FieldManager*)this->parentProcess;

    sub_8021574(5, PALETTE_ID(5, 0), 0, 0, 0, this->field_148, -1);
    this->arrowSprite = sprite_create(5, SPRITE_ID(5, 0));
    sprite_set_animation(this->arrowSprite, 0);
    sprite_show(this->arrowSprite);
    if (this->field_151 != 0xFF) {
        if (this->field_14F == 0) {
            this->arrowSprite->xPosition = 24;
            this->arrowSprite->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
            this->arrowSprite->priority0 = 1;
            this->arrowSprite->priority1 = 1;
            this->arrowSprite->priority2 = 1;
            this->arrowSprite->priority3 = 1;
        }
    } else {
        this->arrowSprite->xPosition = 24;
        this->arrowSprite->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
        this->arrowSprite->priority0 = 1;
        this->arrowSprite->priority1 = 1;
        this->arrowSprite->priority2 = 1;
        this->arrowSprite->priority3 = 1;
    }
    this->arrowSprite->field_E = 0xEFFF;
    this->arrowSprite->field_10_1 = 0;
    this->arrowSprite->callbackEveryFrame = false;
    this->arrowSprite->field_28_13 = 0;

    this->field_34 = sprite_create(5, SPRITE_ID(5, 0));
    if (this->field_151 != 0xFF && this->field_14F != 0) {
        sprite_set_animation(this->field_34, this->field_14F + 1);
    } else {
        sprite_set_animation(this->field_34, 1);
    }
    sprite_show(this->field_34);
    this->field_34->xPosition = 24;
    if (this->field_151 != 0xFF && this->field_14F != 0) {
        this->field_34->yPosition = 16;
        this->field_34->paused = true;
    } else {
        this->field_34->yPosition = 70 - this->pageCount * 8 + this->selectedPage * 24;
    }
    this->field_34->field_E = 0xEFFF;
    this->field_34->priority0 = 1;
    this->field_34->priority1 = 1;
    this->field_34->priority2 = 1;
    this->field_34->priority3 = 1;
    this->field_34->field_10_1 = 0;
    this->field_34->callbackEveryFrame = false;
    this->field_34->field_28_13 = 0;

    this->field_84 = sprite_create(5, SPRITE_ID(5, 0));
    sprite_set_animation(this->field_84, 6);
    this->field_84->xPosition = 108;
    this->field_84->yPosition = 16;
    this->field_84->field_E = 0xEFFF;
    this->field_84->priority0 = 0;
    this->field_84->priority1 = 0;
    this->field_84->priority2 = 0;
    this->field_84->priority3 = 0;
    this->field_84->field_10_1 = 0;
    this->field_84->callbackEveryFrame = false;
    this->field_84->field_28_13 = 0;
    this->field_84->animationEndAction = 2;

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
        && this->field_151 == 0xFF && this->field_1BE != 0xFF) {
        sub_8021574(7, PALETTE_ID(7, 178), 0, 0, 0, this->field_148, -1);
        for (int i = 0; i < 2; i++) {
            this->field_4C[i] = sprite_create(7, SPRITE_ID(7, 216));
            if ((CommonEvent::getGlobalVariable(0x1BC8) == 22
                 || CommonEvent::getGlobalVariable(0x1BC8) == 25)
                && i == 0) {
                sprite_set_animation(this->field_4C[0], 2);
            } else {
                sprite_set_animation(this->field_4C[i], i);
            }
            if (CommonEvent::getGlobalVariable(0x1BC8) == 22 && i == 0) {
                this->field_4C[0]->xPosition = stru_83BADD4[21].x;
                this->field_4C[0]->yPosition = stru_83BADD4[21].y;
            } else if (CommonEvent::getGlobalVariable(0x1BC8) == 25 && i == 0) {
                this->field_4C[0]->xPosition = stru_83BADD4[25].x;
                this->field_4C[0]->yPosition = stru_83BADD4[25].y;
            } else {
                if (this->field_1BF[0] == this->field_1BF[1]) {
                    this->field_4C[i]->xPosition =
                        stru_83BADD4[this->field_1BF[i]].x + (i != 0 ? -5 : 6);
                } else {
                    this->field_4C[i]->xPosition = stru_83BADD4[this->field_1BF[i]].x;
                }
                this->field_4C[i]->yPosition = stru_83BADD4[this->field_1BF[i]].y;
            }
            if (i == parent->leadingBrother) {
                this->field_4C[i]->field_E = 0xDFFF;
            } else {
                this->field_4C[i]->field_E = 0xEFFF;
            }
            this->field_4C[i]->priority0 = 0;
            this->field_4C[i]->priority1 = 0;
            this->field_4C[i]->priority2 = 0;
            this->field_4C[i]->priority3 = 0;
            this->field_4C[i]->field_10_1 = 0;
            this->field_4C[i]->callbackEveryFrame = false;
            this->field_4C[i]->field_28_13 = 0;
        }

        sub_8021574(7, PALETTE_ID(7, 180), 0, 0, 0, this->field_148, -1);
        if (CommonEvent::getGlobalVariable(0x1B9A) & 0x80) {
            u8 mask = 1;
            for (int i = 0; i < 4; i++, mask <<= 1) {
                int index = i + 26;
                if ((CommonEvent::getGlobalVariable(0x1B9A) & mask) == 0) {
                    this->field_58[i] = sprite_create(7, SPRITE_ID(7, 218));
                    sprite_set_animation(this->field_58[i], i);
                    if (i == 0 && (CommonEvent::getGlobalVariable(0x1B9A) & 0x40)) {
                        this->field_58[0]->xPosition = stru_83BADD4[index + 4].x;
                        this->field_58[0]->yPosition = stru_83BADD4[index + 4].y;
                    } else {
                        this->field_58[i]->xPosition = stru_83BADD4[index].x;
                        this->field_58[i]->yPosition = stru_83BADD4[index].y;
                    }
                    this->field_58[i]->priority0 = 1;
                    this->field_58[i]->priority1 = 1;
                    this->field_58[i]->priority2 = 1;
                    this->field_58[i]->priority3 = 1;
                    this->field_58[i]->field_E = 0xEFFF;
                    this->field_58[i]->field_10_1 = 0;
                    this->field_58[i]->callbackEveryFrame = false;
                    this->field_58[i]->field_28_13 = 0;
                }
            }
        } else if (CommonEvent::getGlobalVariable(0x1BC8) != 0
                   && CommonEvent::getGlobalVariable(0x1BC8) != 25) {
            this->field_54 = sprite_create(7, SPRITE_ID(7, 219));
            sprite_set_animation(this->field_54, 0);
            this->field_54->xPosition = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].x;
            this->field_54->yPosition = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y;
            this->field_54->priority0 = 1;
            this->field_54->priority1 = 1;
            this->field_54->priority2 = 1;
            this->field_54->priority3 = 1;
            this->field_54->field_E = 0xEFFF;
            this->field_54->field_10_1 = 0;
            this->field_54->callbackEveryFrame = false;
            this->field_54->field_28_13 = 0;
        }

        if (CommonEvent::getGlobalVariable(0x1B9E) & 0x80) {
            u8 mask = 1;
            sub_8021574(7, PALETTE_ID(7, 179), 0, 0, 0, this->field_148, -1);
            for (int i = 0; i < 7; i++, mask <<= 1) {
                int index = i + 31;
                if ((CommonEvent::getGlobalVariable(0x1B9E) & mask) == 0) {
                    this->field_68[i] = sprite_create(7, SPRITE_ID(7, 217));
                    sprite_set_animation(this->field_68[i], i);
                    this->field_68[i]->xPosition = stru_83BADD4[index].x;
                    this->field_68[i]->yPosition = stru_83BADD4[index].y;
                    this->field_68[i]->priority0 = 1;
                    this->field_68[i]->priority1 = 1;
                    this->field_68[i]->priority2 = 1;
                    this->field_68[i]->priority3 = 1;
                    this->field_68[i]->field_E = 0xEFFF;
                    this->field_68[i]->field_10_1 = 0;
                    this->field_68[i]->callbackEveryFrame = false;
                    this->field_68[i]->field_28_13 = 0;
                }
            }
        }
    }

    sub_8021574(5, PALETTE_ID(5, 2), 0, 0, 0, this->field_148, -1);
    if (!parent->brothersTogether && !parent->field_208_6) {
        if (!parent->leadingBrother) {
            this->field_3C = sprite_create(5, SPRITE_ID(5, 3));
        } else {
            this->field_3C = sprite_create(5, SPRITE_ID(5, 4));
        }
    } else {
        this->field_3C = sprite_create(5, SPRITE_ID(5, 2));
    }
    sprite_set_animation(this->field_3C, 1);
    this->field_3C->xPosition = 40;
    this->field_3C->yPosition = 46;
    this->field_3C->field_E = 0xEFFF;
    this->field_3C->priority0 = 1;
    this->field_3C->priority1 = 1;
    this->field_3C->priority2 = 1;
    this->field_3C->priority3 = 1;
    this->field_3C->field_10_1 = 0;
    this->field_3C->callbackEveryFrame = false;
    this->field_3C->field_28_13 = 0;

    if (this->itemCounts[ITEM_LIST_KEY_ITEMS] != 0) {
        this->keyItemSprite = sprite_create(
            7, stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].spriteId);
        sprite_set_animation(
            this->keyItemSprite,
            stru_83BCA64[this->keyItems[this->itemCursors[this->selectedItemList]]].animation);
        this->keyItemSprite->xPosition = 200;
        this->keyItemSprite->yPosition = 52;
        this->keyItemSprite->field_E = 0xEFFF;
        this->keyItemSprite->priority0 = 1;
        this->keyItemSprite->priority1 = 1;
        this->keyItemSprite->priority2 = 1;
        this->keyItemSprite->priority3 = 1;
        this->keyItemSprite->field_10_1 = 0;
        this->keyItemSprite->callbackEveryFrame = false;
        this->keyItemSprite->field_28_13 = 0;
    }

    for (int i = 0; i < 2; i++) {
        if (dword_3000FF8[i].id == 0
            || (!parent->brothersTogether && !parent->field_208_6 && parent->leadingBrother != i)) {
            sub_8021574(5, PALETTE_ID(5, 2), 0, 0, 0, this->field_148, -1);
            this->field_44[i] = sprite_create(5, SPRITE_ID(5, 6));
            sprite_set_animation(this->field_44[i], i);
            sprite_show(this->field_44[i]);
            this->field_44[i]->xPosition = 204 - i * 96;
            this->field_44[i]->yPosition = 80;
            this->field_44[i]->field_E = 0xEFFF;
            this->field_44[i]->priority0 = 3;
            this->field_44[i]->priority1 = 3;
            this->field_44[i]->priority2 = 3;
            this->field_44[i]->priority3 = 3;
            this->field_44[i]->field_10_1 = 0;
            this->field_44[i]->callbackEveryFrame = false;
            this->field_44[i]->field_28_13 = 0;
        } else {
            sub_8021574(0, sprite_get_info(0, dword_3000FF8[i].id)->palette, 0, 0, 0, this->field_148,
                        -1);
            this->field_44[i] = sprite_create(0, dword_3000FF8[i].id);
            sprite_set_animation(this->field_44[i], dword_3000FF8[i].field_2);
            sprite_set_animation(this->field_44[i], dword_3000FF8[i].field_2, dword_3000FF8[i].field_3);
            sprite_show(this->field_44[i]);
            this->field_44[i]->xPosition = 204 - i * 96;
            this->field_44[i]->yPosition = 80;
            this->field_44[i]->field_E = 0xEFFF;
            this->field_44[i]->priority0 = 3;
            this->field_44[i]->priority1 = 3;
            this->field_44[i]->priority2 = 3;
            this->field_44[i]->priority3 = 3;
            this->field_44[i]->field_10_1 = 0;
            this->field_44[i]->callbackEveryFrame = false;
            this->field_44[i]->field_28_13 = 0;
            this->field_44[i]->paused = true;
            this->field_44[i]->animationEndAction = 1;
        }
    }

    this->field_38 = sprite_create(5, SPRITE_ID(5, 1));
    sprite_set_animation(this->field_38, 0);
    sprite_show(this->field_38);
    this->field_38->xPosition = 120;
    this->field_38->yPosition = 32;
    this->field_38->field_E = 0xEFFF;
    this->field_38->priority0 = 0;
    this->field_38->priority1 = 0;
    this->field_38->priority2 = 0;
    this->field_38->priority3 = 0;
    this->field_38->field_10_1 = 0;
    this->field_38->callbackEveryFrame = false;
    this->field_38->field_28_13 = 0;
    this->field_38->animationEndAction = 1;
    this->field_38->paused = true;

    sprites_update();
    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
}
