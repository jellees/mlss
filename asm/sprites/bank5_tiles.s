	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank5Tiles
dSpriteBank5Tiles: @ 08A62CE4
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles0
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles1
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles2
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles3
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles4
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles5
	sprite_tiles_offset dSpriteBank5Tiles, dSpriteBank5Tiles6
dSpriteBank5Tiles0: @ 08A62D00
	.incbin "assets/sprites/bank5/tiles/0.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles1: @ 08A6323C
	.incbin "assets/sprites/bank5/tiles/1.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles2: @ 08A6373C
	.incbin "assets/sprites/bank5/tiles/2.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles3: @ 08A64930
	.incbin "assets/sprites/bank5/tiles/3.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles4: @ 08A65190
	.incbin "assets/sprites/bank5/tiles/4.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles5: @ 08A659A8
	.incbin "assets/sprites/bank5/tiles/5.4bpp.mlz"
	.align 2, 0
dSpriteBank5Tiles6: @ 08A66BB0
	.incbin "assets/sprites/bank5/tiles/6.4bpp.mlz"
	.align 2, 0
