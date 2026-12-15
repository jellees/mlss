	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dBank10SpriteInfo
dBank10SpriteInfo: @ 084F5314
	sprite_info palette=0, tiles=0, animation=0, uncompressed=1 @ 0

	.global dBank10SpriteAnimations
dBank10SpriteAnimations: @ 084F5318
	.4byte dBank10SpriteAnimation0 + 0x81

dBank10SpritePalette0: @ 084F531C
	.incbin "assets/sprites/bank10/palettes/0.gbapal"
dBank10SpriteGameBoyPlayerPalette0: @ 084F533C
	.incbin "assets/sprites/bank10/palettes/0_gbp.gbapal"

	.global dBank10SpritePalettes
dBank10SpritePalettes: @ 084F535C
	.4byte dBank10SpritePalette0

	.global dBank10SpriteGameBoyPlayerPalettes
dBank10SpriteGameBoyPlayerPalettes: @ 084F5360
	.4byte dBank10SpriteGameBoyPlayerPalette0

	.global dBank10SpritePaletteCounts
dBank10SpritePaletteCounts: @ 084F5364
	.byte 1
	.align 2, 0
