	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank6Tiles
dSpriteBank6Tiles: @ 089F4698
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles0
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles1
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles2
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles3
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles4
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles5
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles6
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles7
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles8
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles9
	sprite_tiles_offset dSpriteBank6Tiles, dSpriteBank6Tiles10
dSpriteBank6Tiles0: @ 089F46C4
	.incbin "assets/sprites/bank6/tiles/0.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles1: @ 089F4C70
	.incbin "assets/sprites/bank6/tiles/1.4bpp"
	.align 2, 0
dSpriteBank6Tiles2: @ 089F6610
	.incbin "assets/sprites/bank6/tiles/2.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles3: @ 089F6700
	.incbin "assets/sprites/bank6/tiles/3.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles4: @ 089F6B9C
	.incbin "assets/sprites/bank6/tiles/4.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles5: @ 089F6E28
	.incbin "assets/sprites/bank6/tiles/5.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles6: @ 089F7100
	.incbin "assets/sprites/bank6/tiles/6.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles7: @ 089F738C
	.incbin "assets/sprites/bank6/tiles/7.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles8: @ 089F762C
	.incbin "assets/sprites/bank6/tiles/8.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles9: @ 089F7900
	.incbin "assets/sprites/bank6/tiles/9.4bpp.mlz"
	.align 2, 0
dSpriteBank6Tiles10: @ 089F7FDC
	.incbin "assets/sprites/bank6/tiles/10.4bpp.mlz"
	.align 2, 0
