	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dMiniGamesSpriteTiles
dMiniGamesSpriteTiles: @ 08A7358C
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles0
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles1
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles2
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles3
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles4
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles5
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles6
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles7
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles8
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles9
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles10
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles11
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles12
	sprite_tiles_offset dMiniGamesSpriteTiles, dMiniGamesSpriteTiles13
dMiniGamesSpriteTiles0: @ 08A735C4
	.incbin "assets/sprites/mini_games/tiles/0.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles1: @ 08A737A4
	.incbin "assets/sprites/mini_games/tiles/1.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles2: @ 08A743A0
	.incbin "assets/sprites/mini_games/tiles/2.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles3: @ 08A746D8
	.incbin "assets/sprites/mini_games/tiles/3.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles4: @ 08A74B64
	.incbin "assets/sprites/mini_games/tiles/4.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles5: @ 08A7502C
	.incbin "assets/sprites/mini_games/tiles/5.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles6: @ 08A78724
	.incbin "assets/sprites/mini_games/tiles/6.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles7: @ 08A7A100
	.incbin "assets/sprites/mini_games/tiles/7.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles8: @ 08A7BA68
	.incbin "assets/sprites/mini_games/tiles/8.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles9: @ 08A7D960
	.incbin "assets/sprites/mini_games/tiles/9.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles10: @ 08A7EC10
	.incbin "assets/sprites/mini_games/tiles/10.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles11: @ 08A7F168
	.incbin "assets/sprites/mini_games/tiles/11.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles12: @ 08A7FC44
	.incbin "assets/sprites/mini_games/tiles/12.4bpp.mlz"
	.align 2, 0
dMiniGamesSpriteTiles13: @ 08A7FE14
	.incbin "assets/sprites/mini_games/tiles/13.4bpp.mlz"
	.align 2, 0
