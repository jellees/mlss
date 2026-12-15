	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dMenuSpriteInfo
dMenuSpriteInfo: @ 08518D8C
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=1, tiles=1, animation=1 @ 1
	sprite_info palette=2, tiles=2, animation=2 @ 2
	sprite_info palette=2, tiles=3, animation=3 @ 3
	sprite_info palette=2, tiles=4, animation=4 @ 4
	sprite_info palette=3, tiles=5, animation=5 @ 5
	sprite_info palette=2, tiles=6, animation=6 @ 6

	.global dMenuSpriteAnimations
dMenuSpriteAnimations: @ 08518DA8
	.4byte dMenuSpriteAnimation0 + 0x16d
	.4byte dMenuSpriteAnimation1 + 0x69d
	.4byte dMenuSpriteAnimation2 + 0x29e
	.4byte dMenuSpriteAnimation3 + 0x1e4
	.4byte dMenuSpriteAnimation4 + 0x1d9
	.4byte dMenuSpriteAnimation5 + 0x73b
	.4byte dMenuSpriteAnimation6 + 0x21

dMenuSpritePalette0: @ 08518DC4
	.incbin "assets/sprites/menu/palettes/0.gbapal"
dMenuSpriteGameBoyPlayerPalette0: @ 08518EC4
	.incbin "assets/sprites/menu/palettes/0_gbp.gbapal"
dMenuSpritePalette1: @ 08518FC4
	.incbin "assets/sprites/menu/palettes/1.gbapal"
dMenuSpriteGameBoyPlayerPalette1: @ 08518FE4
	.incbin "assets/sprites/menu/palettes/1_gbp.gbapal"
dMenuSpritePalette2: @ 08519004
	.incbin "assets/sprites/menu/palettes/2.gbapal"
dMenuSpriteGameBoyPlayerPalette2: @ 08519044
	.incbin "assets/sprites/menu/palettes/2_gbp.gbapal"
dMenuSpritePalette3: @ 08519084
	.incbin "assets/sprites/menu/palettes/3.gbapal"
dMenuSpriteGameBoyPlayerPalette3: @ 08519124
	.incbin "assets/sprites/menu/palettes/3_gbp.gbapal"

	.global dMenuSpritePalettes
dMenuSpritePalettes: @ 085191C4
	.4byte dMenuSpritePalette0
	.4byte dMenuSpritePalette1
	.4byte dMenuSpritePalette2
	.4byte dMenuSpritePalette3

	.global dMenuSpriteGameBoyPlayerPalettes
dMenuSpriteGameBoyPlayerPalettes: @ 085191D4
	.4byte dMenuSpriteGameBoyPlayerPalette0
	.4byte dMenuSpriteGameBoyPlayerPalette1
	.4byte dMenuSpriteGameBoyPlayerPalette2
	.4byte dMenuSpriteGameBoyPlayerPalette3

	.global dMenuSpritePaletteCounts
dMenuSpritePaletteCounts: @ 085191E4
	.byte 8, 1, 2, 5
	.align 2, 0
