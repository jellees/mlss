#ifndef TEXT08121B5C_H
#define TEXT08121B5C_H

#pragma interface

/**
 * Graphics functions that the menus share, mostly for drawing sprites.
 *
 * The functions with an oam argument write to an OAM buffer and return the position after the last
 * written sprite.
 */
class MenuGraphics {
  public:
    /**
     * Writes a sprite with all of its attributes.
     */
    static u16* writeSprite(u16* oam, u16 y, u8 affineMode, u8 objMode, u8 mosaic, u8 bpp, u8 shape,
                            u16 x, u8 matrixNum, u8 size, u16 tile, u8 priority, u8 palette);

    /**
     * Writes a 4bpp sprite without affine mode, or nothing if y is negative.
     */
    static u16* drawSprite(u16* oam, s16 x, s16 y, u8 objMode, u8 shape, u8 size, u16 tile, u8 priority,
                           u8 palette, u8 hFlip, u8 vFlip);

    /**
     * Draws a number with 8x16 sprites.
     *
     * flags:
     * - bits 0-1: digit tiles (0-2)
     * - bits 1-2: palette if palette is -1 (bit 2: palette 4, otherwise bit 1: palette 1)
     * - bits 3-4: alignment in width digits (0: left, 1: center, 2: right)
     *
     * spacing is the distance between the digits in pixels (-1: 8).
     */
    static u16* drawNumber(u8 flags, int value, u16* oam, u16 x, u16 y, u16 width, int palette,
                           int spacing);

    /**
     * Unused variant of drawNumber with only 2 kinds of digits and a fixed spacing.
     *
     * Returns the number of digits.
     */
    static u8 drawNumberUnused(u8 flags, int value, struct OamData* oam, u16 x, u16 y, u16 width);

    /**
     * Draws the coins and the play time (at most 99:59) of a save slot.
     */
    static u16* drawCoinsAndPlayTime(u16* oam, u8 hours, u8 minutes, u16 coins);

    /**
     * Draws a background picture per brother, with other tiles and another palette if his argument
     * is set.
     */
    static u16* drawPortraitBackgrounds(u16* oam, u8 arg1, u8 arg2);

    /**
     * Draws the level of each brother, or only the first one.
     */
    static u16* drawLevels(u16* oam, u8 arg1, u8 arg2, u8 onlyFirst);

    /**
     * Draws the value of a brother's stat (100: max HP, 101: max BP, 102: POW, 103: DEF).
     */
    static u16* drawStat(u16* oam, u8 brother, u8 stat);

    /**
     * Draws a brother's max HP and DEF as they would be with other pants (dPants), with a sprite that
     * shows if they go up, go down or stay the same, and the effects of the old and new pants.
     *
     * Draws nothing if the brother can't wear the pants, or if the other brother wears the only one
     * (unless arg4 is set).
     */
    static u16* drawPantsPreview(u16* oam, u8 brother, u8 oldItem, u8 newItem, u8 arg4);

    /**
     * Same as drawPantsPreview for max BP and POW and the badges (dBadges, oldItem 0xFF: none).
     * Doesn't check which brother can wear the badge.
     */
    static u16* drawBadgePreview(u16* oam, u8 brother, u8 oldItem, u8 newItem, u8 arg4);

    /**
     * Draws the sprites of the effects of the old and new item (dEquipmentEffects; 100 and up: none).
     * All effects have sprite 0 (none), so only the fixed sprite for a changed effect is ever drawn.
     */
    static u16* drawEffectPreview(u16* oam, u8 oldEffect, u8 newEffect);

    /**
     * Decompresses the tiles of the current language, such as the level label, to tiles + 0x840.
     */
    static void loadLanguageTiles(void* tiles);
};

#endif
