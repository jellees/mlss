	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dMiniGamesSpriteInfo
dMiniGamesSpriteInfo: @ 0851A0EC
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=1, tiles=1, animation=1 @ 1
	sprite_info palette=2, tiles=2, animation=2 @ 2
	sprite_info palette=3, tiles=3, animation=3 @ 3
	sprite_info palette=4, tiles=4, animation=4 @ 4
	sprite_info palette=5, tiles=5, animation=5 @ 5
	sprite_info palette=6, tiles=6, animation=6 @ 6
	sprite_info palette=7, tiles=7, animation=7 @ 7
	sprite_info palette=8, tiles=8, animation=8 @ 8
	sprite_info palette=9, tiles=9, animation=9 @ 9
	sprite_info palette=8, tiles=10, animation=10 @ 10
	sprite_info palette=10, tiles=11, animation=11 @ 11
	sprite_info palette=11, tiles=12, animation=12 @ 12
	sprite_info palette=12, tiles=13, animation=13 @ 13

	.global dMiniGamesSpriteAnimations
dMiniGamesSpriteAnimations: @ 0851A124
	.4byte dMiniGamesSpriteAnimation0 + 0x5e
	.4byte dMiniGamesSpriteAnimation1 + 0x729
	.4byte dMiniGamesSpriteAnimation2 + 0x101
	.4byte dMiniGamesSpriteAnimation3 + 0x4c
	.4byte dMiniGamesSpriteAnimation4 + 0x42
	.4byte dMiniGamesSpriteAnimation5 + 0x25c
	.4byte dMiniGamesSpriteAnimation6 + 0x2eb
	.4byte dMiniGamesSpriteAnimation7 + 0x376
	.4byte dMiniGamesSpriteAnimation8 + 0x871
	.4byte dMiniGamesSpriteAnimation9 + 0x55f
	.4byte dMiniGamesSpriteAnimation10 + 0xb0
	.4byte dMiniGamesSpriteAnimation11 + 0x125
	.4byte dMiniGamesSpriteAnimation12 + 0xdd
	.4byte dMiniGamesSpriteAnimation13 + 0x91

dMiniGamesSpritePalette0: @ 0851A15C
	.incbin "assets/sprites/mini_games/palettes/0.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette0: @ 0851A17C
	.incbin "assets/sprites/mini_games/palettes/0_gbp.gbapal"
dMiniGamesSpritePalette1: @ 0851A19C
	.incbin "assets/sprites/mini_games/palettes/1.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette1: @ 0851A1DC
	.incbin "assets/sprites/mini_games/palettes/1_gbp.gbapal"
dMiniGamesSpritePalette2: @ 0851A21C
	.incbin "assets/sprites/mini_games/palettes/2.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette2: @ 0851A29C
	.incbin "assets/sprites/mini_games/palettes/2_gbp.gbapal"
dMiniGamesSpritePalette3: @ 0851A31C
	.incbin "assets/sprites/mini_games/palettes/3.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette3: @ 0851A33C
	.incbin "assets/sprites/mini_games/palettes/3_gbp.gbapal"
dMiniGamesSpritePalette4: @ 0851A35C
	.incbin "assets/sprites/mini_games/palettes/4.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette4: @ 0851A3BC
	.incbin "assets/sprites/mini_games/palettes/4_gbp.gbapal"
dMiniGamesSpritePalette5: @ 0851A41C
	.incbin "assets/sprites/mini_games/palettes/5.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette5: @ 0851A43C
	.incbin "assets/sprites/mini_games/palettes/5_gbp.gbapal"
dMiniGamesSpritePalette6: @ 0851A45C
	.incbin "assets/sprites/mini_games/palettes/6.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette6: @ 0851A59C
	.incbin "assets/sprites/mini_games/palettes/6_gbp.gbapal"
dMiniGamesSpritePalette7: @ 0851A6DC
	.incbin "assets/sprites/mini_games/palettes/7.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette7: @ 0851A7FC
	.incbin "assets/sprites/mini_games/palettes/7_gbp.gbapal"
dMiniGamesSpritePalette8: @ 0851A91C
	.incbin "assets/sprites/mini_games/palettes/8.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette8: @ 0851AABC
	.incbin "assets/sprites/mini_games/palettes/8_gbp.gbapal"
dMiniGamesSpritePalette9: @ 0851AC5C
	.incbin "assets/sprites/mini_games/palettes/9.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette9: @ 0851AD9C
	.incbin "assets/sprites/mini_games/palettes/9_gbp.gbapal"
dMiniGamesSpritePalette10: @ 0851AEDC
	.incbin "assets/sprites/mini_games/palettes/10.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette10: @ 0851AEFC
	.incbin "assets/sprites/mini_games/palettes/10_gbp.gbapal"
dMiniGamesSpritePalette11: @ 0851AF1C
	.incbin "assets/sprites/mini_games/palettes/11.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette11: @ 0851AF3C
	.incbin "assets/sprites/mini_games/palettes/11_gbp.gbapal"
dMiniGamesSpritePalette12: @ 0851AF5C
	.incbin "assets/sprites/mini_games/palettes/12.gbapal"
dMiniGamesSpriteGameBoyPlayerPalette12: @ 0851AF7C
	.incbin "assets/sprites/mini_games/palettes/12_gbp.gbapal"

	.global dMiniGamesSpritePalettes
dMiniGamesSpritePalettes: @ 0851AF9C
	.4byte dMiniGamesSpritePalette0
	.4byte dMiniGamesSpritePalette1
	.4byte dMiniGamesSpritePalette2
	.4byte dMiniGamesSpritePalette3
	.4byte dMiniGamesSpritePalette4
	.4byte dMiniGamesSpritePalette5
	.4byte dMiniGamesSpritePalette6
	.4byte dMiniGamesSpritePalette7
	.4byte dMiniGamesSpritePalette8
	.4byte dMiniGamesSpritePalette9
	.4byte dMiniGamesSpritePalette10
	.4byte dMiniGamesSpritePalette11
	.4byte dMiniGamesSpritePalette12

	.global dMiniGamesSpriteGameBoyPlayerPalettes
dMiniGamesSpriteGameBoyPlayerPalettes: @ 0851AFD0
	.4byte dMiniGamesSpriteGameBoyPlayerPalette0
	.4byte dMiniGamesSpriteGameBoyPlayerPalette1
	.4byte dMiniGamesSpriteGameBoyPlayerPalette2
	.4byte dMiniGamesSpriteGameBoyPlayerPalette3
	.4byte dMiniGamesSpriteGameBoyPlayerPalette4
	.4byte dMiniGamesSpriteGameBoyPlayerPalette5
	.4byte dMiniGamesSpriteGameBoyPlayerPalette6
	.4byte dMiniGamesSpriteGameBoyPlayerPalette7
	.4byte dMiniGamesSpriteGameBoyPlayerPalette8
	.4byte dMiniGamesSpriteGameBoyPlayerPalette9
	.4byte dMiniGamesSpriteGameBoyPlayerPalette10
	.4byte dMiniGamesSpriteGameBoyPlayerPalette11
	.4byte dMiniGamesSpriteGameBoyPlayerPalette12

	.global dMiniGamesSpritePaletteCounts
dMiniGamesSpritePaletteCounts: @ 0851B004
	.byte 1, 2, 4, 1, 3, 1, 10, 9, 13, 10, 1, 1, 1
	.align 2, 0
