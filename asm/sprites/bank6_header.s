	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank6Info
dSpriteBank6Info: @ 084FB5E0
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=0, tiles=1, animation=1, uncompressed=1 @ 1
	sprite_info palette=1, tiles=2, animation=2 @ 2
	sprite_info palette=1, tiles=3, animation=3 @ 3
	sprite_info palette=1, tiles=4, animation=4 @ 4
	sprite_info palette=1, tiles=5, animation=4 @ 5
	sprite_info palette=1, tiles=6, animation=4 @ 6
	sprite_info palette=1, tiles=7, animation=4 @ 7
	sprite_info palette=1, tiles=8, animation=4 @ 8
	sprite_info palette=0, tiles=9, animation=5 @ 9
	sprite_info palette=0, tiles=10, animation=6 @ 10
	sprite_info palette=0, tiles=10, animation=7 @ 11
	sprite_info palette=0, tiles=10, animation=8 @ 12
	sprite_info palette=0, tiles=10, animation=9 @ 13
	sprite_info palette=0, tiles=10, animation=10 @ 14
	sprite_info palette=0, tiles=10, animation=11 @ 15
	sprite_info palette=0, tiles=10, animation=12 @ 16
	sprite_info palette=0, tiles=10, animation=13 @ 17
	sprite_info palette=0, tiles=10, animation=14 @ 18
	sprite_info palette=0, tiles=10, animation=15 @ 19
	sprite_info palette=0, tiles=10, animation=16 @ 20
	sprite_info palette=0, tiles=10, animation=17 @ 21

	.global dSpriteBank6Animations
dSpriteBank6Animations: @ 084FB638
	.4byte dSpriteBank6Animation0 + 0xf8
	.4byte dSpriteBank6Animation1 + 0x931
	.4byte dSpriteBank6Animation2 + 0xe
	.4byte dSpriteBank6Animation3 + 0x4ac
	.4byte dSpriteBank6Animation4 + 0x1a9
	.4byte dSpriteBank6Animation5 + 0x569
	.4byte dSpriteBank6Animation6 + 0x11
	.4byte dSpriteBank6Animation7 + 0x11
	.4byte dSpriteBank6Animation8 + 0x11
	.4byte dSpriteBank6Animation9 + 0x11
	.4byte dSpriteBank6Animation10 + 0x18
	.4byte dSpriteBank6Animation11 + 0x18
	.4byte dSpriteBank6Animation12 + 0x18
	.4byte dSpriteBank6Animation13 + 0x18
	.4byte dSpriteBank6Animation14 + 0x6
	.4byte dSpriteBank6Animation15 + 0x6
	.4byte dSpriteBank6Animation16 + 0x6
	.4byte dSpriteBank6Animation17 + 0x6

dSpriteBank6Palette0: @ 084FB680
	.incbin "assets/sprites/bank6/palettes/0.gbapal"
dSpriteBank6GameBoyPlayerPalette0: @ 084FB700
	.incbin "assets/sprites/bank6/palettes/0_gbp.gbapal"
dSpriteBank6Palette1: @ 084FB780
	.incbin "assets/sprites/bank6/palettes/1.gbapal"
dSpriteBank6GameBoyPlayerPalette1: @ 084FB7C0
	.incbin "assets/sprites/bank6/palettes/1_gbp.gbapal"

	.global dSpriteBank6Palettes
dSpriteBank6Palettes: @ 084FB800
	.4byte dSpriteBank6Palette0
	.4byte dSpriteBank6Palette1

	.global dSpriteBank6GameBoyPlayerPalettes
dSpriteBank6GameBoyPlayerPalettes: @ 084FB808
	.4byte dSpriteBank6GameBoyPlayerPalette0
	.4byte dSpriteBank6GameBoyPlayerPalette1

	.global dSpriteBank6PaletteCounts
dSpriteBank6PaletteCounts: @ 084FB810
	.byte 4, 2
	.align 2, 0
