#ifndef TEXT08127BC8_H
#define TEXT08127BC8_H

struct LoadMenuEntry;

extern "C" {
/**
 * Fills a load/save menu entry with the data of a save slot.
 */
void sub_8127BC8(struct LoadMenuEntry* entry, u8 slot);

/**
 * Draws a string with font 1 on 4bpp tiles, until the string ends or the row of tiles is full.
 */
void sub_8127CDC(void* tiles, u8 columns, u16 x, u16 y, char* text, u8 color);

/**
 * Fills a rectangle of a 32x32 tilemap with consecutive tiles, or clears it.
 *
 * x and y are in pixels, width and height in tiles.
 */
void sub_8127DB4(void* tilemap, int x, int y, int width, int height, u16 tile, u8 fill);

/**
 * Returns the tile number on BG0 of an offset in VRAM.
 */
u16 sub_8127E38(u32 offset);

/**
 * Decompresses a graphic to dest, or to a newly allocated buffer if allocate is set (the caller doesn't
 * get its address).
 *
 * Returns the decompressed size.
 */
int sub_8127E50(void* src, void* dest, int allocate);

/**
 * Returns the compressed graphic with this index and stores its size in size if it isn't NULL.
 */
void* sub_8127ECC(int index, int* size);
}

#endif
