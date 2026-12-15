	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank5Info
dSpriteBank5Info: @ 08518D8C
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=1, tiles=1, animation=1 @ 1
	sprite_info palette=2, tiles=2, animation=2 @ 2
	sprite_info palette=2, tiles=3, animation=3 @ 3
	sprite_info palette=2, tiles=4, animation=4 @ 4
	sprite_info palette=3, tiles=5, animation=5 @ 5
	sprite_info palette=2, tiles=6, animation=6 @ 6

	.global dSpriteBank5Animations
dSpriteBank5Animations: @ 08518DA8
	.4byte dSpriteBank5Animation0 + 0x16d
	.4byte dSpriteBank5Animation1 + 0x69d
	.4byte dSpriteBank5Animation2 + 0x29e
	.4byte dSpriteBank5Animation3 + 0x1e4
	.4byte dSpriteBank5Animation4 + 0x1d9
	.4byte dSpriteBank5Animation5 + 0x73b
	.4byte dSpriteBank5Animation6 + 0x21

dSpriteBank5Palette0: @ 08518DC4
	.incbin "assets/sprites/bank5/palettes/0.gbapal"
dSpriteBank5GameBoyPlayerPalette0: @ 08518EC4
	.incbin "assets/sprites/bank5/palettes/0_gbp.gbapal"
dSpriteBank5Palette1: @ 08518FC4
	.incbin "assets/sprites/bank5/palettes/1.gbapal"
dSpriteBank5GameBoyPlayerPalette1: @ 08518FE4
	.incbin "assets/sprites/bank5/palettes/1_gbp.gbapal"
dSpriteBank5Palette2: @ 08519004
	.incbin "assets/sprites/bank5/palettes/2.gbapal"
dSpriteBank5GameBoyPlayerPalette2: @ 08519044
	.incbin "assets/sprites/bank5/palettes/2_gbp.gbapal"
dSpriteBank5Palette3: @ 08519084
	.incbin "assets/sprites/bank5/palettes/3.gbapal"
dSpriteBank5GameBoyPlayerPalette3: @ 08519124
	.incbin "assets/sprites/bank5/palettes/3_gbp.gbapal"

	.global dSpriteBank5Palettes
dSpriteBank5Palettes: @ 085191C4
	.4byte dSpriteBank5Palette0
	.4byte dSpriteBank5Palette1
	.4byte dSpriteBank5Palette2
	.4byte dSpriteBank5Palette3

	.global dSpriteBank5GameBoyPlayerPalettes
dSpriteBank5GameBoyPlayerPalettes: @ 085191D4
	.4byte dSpriteBank5GameBoyPlayerPalette0
	.4byte dSpriteBank5GameBoyPlayerPalette1
	.4byte dSpriteBank5GameBoyPlayerPalette2
	.4byte dSpriteBank5GameBoyPlayerPalette3

	.global dSpriteBank5PaletteCounts
dSpriteBank5PaletteCounts: @ 085191E4
	.byte 8, 1, 2, 5
	.align 2, 0
