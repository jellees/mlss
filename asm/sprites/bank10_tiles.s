	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dBank10SpriteTiles
dBank10SpriteTiles: @ 089C3638
	sprite_tiles_offset dBank10SpriteTiles, dBank10SpriteTiles0
dBank10SpriteTiles0: @ 089C363C
	.incbin "assets/sprites/bank10/tiles/0.4bpp"
	.align 2, 0
