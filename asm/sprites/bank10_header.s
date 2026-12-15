	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank10Info
dSpriteBank10Info: @ 084F5314
	sprite_info palette=0, tiles=0, animation=0, uncompressed=1 @ 0

	.global dSpriteBank10Animations
dSpriteBank10Animations: @ 084F5318
	.4byte dSpriteBank10Animation0 + 0x81

dSpriteBank10Palette0: @ 084F531C
	.incbin "assets/sprites/bank10/palettes/0.gbapal"
dSpriteBank10GameBoyPlayerPalette0: @ 084F533C
	.incbin "assets/sprites/bank10/palettes/0_gbp.gbapal"

	.global dSpriteBank10Palettes
dSpriteBank10Palettes: @ 084F535C
	.4byte dSpriteBank10Palette0

	.global dSpriteBank10GameBoyPlayerPalettes
dSpriteBank10GameBoyPlayerPalettes: @ 084F5360
	.4byte dSpriteBank10GameBoyPlayerPalette0

	.global dSpriteBank10PaletteCounts
dSpriteBank10PaletteCounts: @ 084F5364
	.byte 1
	.align 2, 0
