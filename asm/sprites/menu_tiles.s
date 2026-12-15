	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dMenuSpriteTiles
dMenuSpriteTiles: @ 08A62CE4
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles0
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles1
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles2
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles3
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles4
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles5
	sprite_tiles_offset dMenuSpriteTiles, dMenuSpriteTiles6
dMenuSpriteTiles0: @ 08A62D00
	.incbin "assets/sprites/menu/tiles/0.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles1: @ 08A6323C
	.incbin "assets/sprites/menu/tiles/1.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles2: @ 08A6373C
	.incbin "assets/sprites/menu/tiles/2.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles3: @ 08A64930
	.incbin "assets/sprites/menu/tiles/3.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles4: @ 08A65190
	.incbin "assets/sprites/menu/tiles/4.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles5: @ 08A659A8
	.incbin "assets/sprites/menu/tiles/5.4bpp.mlz"
	.align 2, 0
dMenuSpriteTiles6: @ 08A66BB0
	.incbin "assets/sprites/menu/tiles/6.4bpp.mlz"
	.align 2, 0
