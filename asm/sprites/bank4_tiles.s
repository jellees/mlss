	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank4Tiles
dSpriteBank4Tiles: @ 08A7358C
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles0
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles1
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles2
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles3
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles4
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles5
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles6
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles7
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles8
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles9
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles10
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles11
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles12
	sprite_tiles_offset dSpriteBank4Tiles, dSpriteBank4Tiles13
dSpriteBank4Tiles0: @ 08A735C4
	.incbin "assets/sprites/bank4/tiles/0.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles1: @ 08A737A4
	.incbin "assets/sprites/bank4/tiles/1.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles2: @ 08A743A0
	.incbin "assets/sprites/bank4/tiles/2.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles3: @ 08A746D8
	.incbin "assets/sprites/bank4/tiles/3.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles4: @ 08A74B64
	.incbin "assets/sprites/bank4/tiles/4.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles5: @ 08A7502C
	.incbin "assets/sprites/bank4/tiles/5.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles6: @ 08A78724
	.incbin "assets/sprites/bank4/tiles/6.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles7: @ 08A7A100
	.incbin "assets/sprites/bank4/tiles/7.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles8: @ 08A7BA68
	.incbin "assets/sprites/bank4/tiles/8.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles9: @ 08A7D960
	.incbin "assets/sprites/bank4/tiles/9.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles10: @ 08A7EC10
	.incbin "assets/sprites/bank4/tiles/10.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles11: @ 08A7F168
	.incbin "assets/sprites/bank4/tiles/11.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles12: @ 08A7FC44
	.incbin "assets/sprites/bank4/tiles/12.4bpp.mlz"
	.align 2, 0
dSpriteBank4Tiles13: @ 08A7FE14
	.incbin "assets/sprites/bank4/tiles/13.4bpp.mlz"
	.align 2, 0
