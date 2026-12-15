	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank10Tiles
dSpriteBank10Tiles: @ 089C3638
	sprite_tiles_offset dSpriteBank10Tiles, dSpriteBank10Tiles0
dSpriteBank10Tiles0: @ 089C363C
	.incbin "assets/sprites/bank10/tiles/0.4bpp"
	.align 2, 0
