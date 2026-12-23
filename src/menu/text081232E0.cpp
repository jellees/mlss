#include "global.h"
#include "common.h"
#include "heap.h"
#include "menu/text081233B4.h"

char* getLocationName(u16 nameIndex) {
    return *dLocationNameTable[nameIndex][gGameState.field_8C0];
}

char* getRoomLocationName(u16 roomId) {
    return *dLocationNameTable[stru_83A78D4[roomId].nameIndex][gGameState.field_8C0];
}

void sub_8123340(void) {
    if (dword_3000FF4 != NULL) {
        operator delete[](dword_3000FF4);
    }
    dword_3000FF4 = NULL;
}

void sub_812335C(void) {
    struct EeprStruct1* save = dword_3000FFC;

    dword_3000FF4 = new (1, "DBPD", 0) struc_3000FF4;
    CpuCopy16(save->slots[stru_3000D40.slot].data.field_1C, dword_3000FF4, sizeof(struc_3000FF4));
    dword_3000FF8 = dword_3000FF4->field_78;
}
