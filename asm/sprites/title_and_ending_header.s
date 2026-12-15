	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dTitleAndEndingSpriteInfo
dTitleAndEndingSpriteInfo: @ 085191E8
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=0, tiles=1, animation=1 @ 1
	sprite_info palette=0, tiles=2, animation=2 @ 2
	sprite_info palette=0, tiles=3, animation=3 @ 3
	sprite_info palette=0, tiles=4, animation=4 @ 4
	sprite_info palette=0, tiles=5, animation=5 @ 5
	sprite_info palette=0, tiles=6, animation=6 @ 6
	sprite_info palette=0, tiles=7, animation=7 @ 7
	sprite_info palette=0, tiles=8, animation=8 @ 8
	sprite_info palette=0, tiles=9, animation=9 @ 9
	sprite_info palette=0, tiles=10, animation=10 @ 10
	sprite_info palette=0, tiles=11, animation=11 @ 11
	sprite_info palette=1, tiles=12, animation=12 @ 12
	sprite_info palette=2, tiles=13, animation=13 @ 13
	sprite_info palette=3, tiles=13, animation=13 @ 14
	sprite_info palette=4, tiles=13, animation=13 @ 15
	sprite_info palette=5, tiles=14, animation=14 @ 16
	sprite_info palette=6, tiles=14, animation=14 @ 17
	sprite_info palette=7, tiles=15, animation=15 @ 18
	sprite_info palette=8, tiles=15, animation=15 @ 19
	sprite_info palette=9, tiles=16, animation=16 @ 20
	sprite_info palette=10, tiles=17, animation=17 @ 21
	sprite_info palette=11, tiles=18, animation=18 @ 22
	sprite_info palette=12, tiles=19, animation=19 @ 23
	sprite_info palette=12, tiles=20, animation=20 @ 24
	sprite_info palette=12, tiles=21, animation=21 @ 25
	sprite_info palette=12, tiles=22, animation=22 @ 26
	sprite_info palette=13, tiles=23, animation=23 @ 27
	sprite_info palette=14, tiles=24, animation=24 @ 28
	sprite_info palette=15, tiles=25, animation=25 @ 29
	sprite_info palette=16, tiles=26, animation=26 @ 30
	sprite_info palette=17, tiles=27, animation=27 @ 31
	sprite_info palette=18, tiles=28, animation=28 @ 32
	sprite_info palette=19, tiles=29, animation=29 @ 33
	sprite_info palette=20, tiles=30, animation=30 @ 34
	sprite_info palette=21, tiles=31, animation=31 @ 35
	sprite_info palette=22, tiles=32, animation=32 @ 36
	sprite_info palette=23, tiles=33, animation=33 @ 37
	sprite_info palette=24, tiles=34, animation=34 @ 38
	sprite_info palette=25, tiles=35, animation=35 @ 39
	sprite_info palette=25, tiles=36, animation=36 @ 40
	sprite_info palette=26, tiles=37, animation=37 @ 41
	sprite_info palette=27, tiles=38, animation=38 @ 42

	.global dTitleAndEndingSpriteAnimations
dTitleAndEndingSpriteAnimations: @ 08519294
	.4byte dTitleAndEndingSpriteAnimation0 + 0x242
	.4byte dTitleAndEndingSpriteAnimation1 + 0xf1
	.4byte dTitleAndEndingSpriteAnimation2 + 0x280
	.4byte dTitleAndEndingSpriteAnimation3 + 0x598
	.4byte dTitleAndEndingSpriteAnimation4 + 0x6b9
	.4byte dTitleAndEndingSpriteAnimation5 + 0x6b9
	.4byte dTitleAndEndingSpriteAnimation6 + 0xcfa
	.4byte dTitleAndEndingSpriteAnimation7 + 0x7e5
	.4byte dTitleAndEndingSpriteAnimation8 + 0x6cb
	.4byte dTitleAndEndingSpriteAnimation9 + 0x6c5
	.4byte dTitleAndEndingSpriteAnimation10 + 0x18
	.4byte dTitleAndEndingSpriteAnimation11 + 0xbd
	.4byte dTitleAndEndingSpriteAnimation12 + 0x19
	.4byte dTitleAndEndingSpriteAnimation13 + 0xf0
	.4byte dTitleAndEndingSpriteAnimation14 + 0x273
	.4byte dTitleAndEndingSpriteAnimation15 + 0x3c
	.4byte dTitleAndEndingSpriteAnimation16 + 0x39
	.4byte dTitleAndEndingSpriteAnimation17 + 0x31
	.4byte dTitleAndEndingSpriteAnimation18 + 0x71
	.4byte dTitleAndEndingSpriteAnimation19 + 0x12a
	.4byte dTitleAndEndingSpriteAnimation20 + 0x12a
	.4byte dTitleAndEndingSpriteAnimation21 + 0x12a
	.4byte dTitleAndEndingSpriteAnimation22 + 0x12a
	.4byte dTitleAndEndingSpriteAnimation23 + 0x223
	.4byte dTitleAndEndingSpriteAnimation24 + 0xf
	.4byte dTitleAndEndingSpriteAnimation25 + 0xc
	.4byte dTitleAndEndingSpriteAnimation26 + 0x55
	.4byte dTitleAndEndingSpriteAnimation27 + 0xe7
	.4byte dTitleAndEndingSpriteAnimation28 + 0x41b
	.4byte dTitleAndEndingSpriteAnimation29 + 0x457
	.4byte dTitleAndEndingSpriteAnimation30 + 0x94
	.4byte dTitleAndEndingSpriteAnimation31 + 0xad
	.4byte dTitleAndEndingSpriteAnimation32 + 0xc
	.4byte dTitleAndEndingSpriteAnimation33 + 0x12a
	.4byte dTitleAndEndingSpriteAnimation34 + 0x365
	.4byte dTitleAndEndingSpriteAnimation35 + 0x267
	.4byte dTitleAndEndingSpriteAnimation36 + 0x22
	.4byte dTitleAndEndingSpriteAnimation37 + 0x90
	.4byte dTitleAndEndingSpriteAnimation38 + 0x4e

dTitleAndEndingSpritePalette0: @ 08519330
	.incbin "assets/sprites/title_and_ending/palettes/0.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette0: @ 08519490
	.incbin "assets/sprites/title_and_ending/palettes/0_gbp.gbapal"
dTitleAndEndingSpritePalette1: @ 085195F0
	.incbin "assets/sprites/title_and_ending/palettes/1.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette1: @ 08519610
	.incbin "assets/sprites/title_and_ending/palettes/1_gbp.gbapal"
dTitleAndEndingSpritePalette2: @ 08519630
	.incbin "assets/sprites/title_and_ending/palettes/2.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette2: @ 08519650
	.incbin "assets/sprites/title_and_ending/palettes/2_gbp.gbapal"
dTitleAndEndingSpritePalette3: @ 08519670
	.incbin "assets/sprites/title_and_ending/palettes/3.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette3: @ 08519690
	.incbin "assets/sprites/title_and_ending/palettes/3_gbp.gbapal"
dTitleAndEndingSpritePalette4: @ 085196B0
	.incbin "assets/sprites/title_and_ending/palettes/4.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette4: @ 085196D0
	.incbin "assets/sprites/title_and_ending/palettes/4_gbp.gbapal"
dTitleAndEndingSpritePalette5: @ 085196F0
	.incbin "assets/sprites/title_and_ending/palettes/5.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette5: @ 08519730
	.incbin "assets/sprites/title_and_ending/palettes/5_gbp.gbapal"
dTitleAndEndingSpritePalette6: @ 08519770
	.incbin "assets/sprites/title_and_ending/palettes/6.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette6: @ 085197B0
	.incbin "assets/sprites/title_and_ending/palettes/6_gbp.gbapal"
dTitleAndEndingSpritePalette7: @ 085197F0
	.incbin "assets/sprites/title_and_ending/palettes/7.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette7: @ 08519810
	.incbin "assets/sprites/title_and_ending/palettes/7_gbp.gbapal"
dTitleAndEndingSpritePalette8: @ 08519830
	.incbin "assets/sprites/title_and_ending/palettes/8.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette8: @ 08519850
	.incbin "assets/sprites/title_and_ending/palettes/8_gbp.gbapal"
dTitleAndEndingSpritePalette9: @ 08519870
	.incbin "assets/sprites/title_and_ending/palettes/9.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette9: @ 08519890
	.incbin "assets/sprites/title_and_ending/palettes/9_gbp.gbapal"
dTitleAndEndingSpritePalette10: @ 085198B0
	.incbin "assets/sprites/title_and_ending/palettes/10.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette10: @ 085198D0
	.incbin "assets/sprites/title_and_ending/palettes/10_gbp.gbapal"
dTitleAndEndingSpritePalette11: @ 085198F0
	.incbin "assets/sprites/title_and_ending/palettes/11.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette11: @ 08519910
	.incbin "assets/sprites/title_and_ending/palettes/11_gbp.gbapal"
dTitleAndEndingSpritePalette12: @ 08519930
	.incbin "assets/sprites/title_and_ending/palettes/12.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette12: @ 08519950
	.incbin "assets/sprites/title_and_ending/palettes/12_gbp.gbapal"
dTitleAndEndingSpritePalette13: @ 08519970
	.incbin "assets/sprites/title_and_ending/palettes/13.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette13: @ 08519A50
	.incbin "assets/sprites/title_and_ending/palettes/13_gbp.gbapal"
dTitleAndEndingSpritePalette14: @ 08519B30
	.incbin "assets/sprites/title_and_ending/palettes/14.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette14: @ 08519B50
	.incbin "assets/sprites/title_and_ending/palettes/14_gbp.gbapal"
dTitleAndEndingSpritePalette15: @ 08519B70
	.incbin "assets/sprites/title_and_ending/palettes/15.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette15: @ 08519B90
	.incbin "assets/sprites/title_and_ending/palettes/15_gbp.gbapal"
dTitleAndEndingSpritePalette16: @ 08519BB0
	.incbin "assets/sprites/title_and_ending/palettes/16.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette16: @ 08519BF0
	.incbin "assets/sprites/title_and_ending/palettes/16_gbp.gbapal"
dTitleAndEndingSpritePalette17: @ 08519C30
	.incbin "assets/sprites/title_and_ending/palettes/17.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette17: @ 08519C50
	.incbin "assets/sprites/title_and_ending/palettes/17_gbp.gbapal"
dTitleAndEndingSpritePalette18: @ 08519C70
	.incbin "assets/sprites/title_and_ending/palettes/18.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette18: @ 08519CB0
	.incbin "assets/sprites/title_and_ending/palettes/18_gbp.gbapal"
dTitleAndEndingSpritePalette19: @ 08519CF0
	.incbin "assets/sprites/title_and_ending/palettes/19.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette19: @ 08519D30
	.incbin "assets/sprites/title_and_ending/palettes/19_gbp.gbapal"
dTitleAndEndingSpritePalette20: @ 08519D70
	.incbin "assets/sprites/title_and_ending/palettes/20.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette20: @ 08519D90
	.incbin "assets/sprites/title_and_ending/palettes/20_gbp.gbapal"
dTitleAndEndingSpritePalette21: @ 08519DB0
	.incbin "assets/sprites/title_and_ending/palettes/21.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette21: @ 08519DD0
	.incbin "assets/sprites/title_and_ending/palettes/21_gbp.gbapal"
dTitleAndEndingSpritePalette22: @ 08519DF0
	.incbin "assets/sprites/title_and_ending/palettes/22.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette22: @ 08519E10
	.incbin "assets/sprites/title_and_ending/palettes/22_gbp.gbapal"
dTitleAndEndingSpritePalette23: @ 08519E30
	.incbin "assets/sprites/title_and_ending/palettes/23.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette23: @ 08519E50
	.incbin "assets/sprites/title_and_ending/palettes/23_gbp.gbapal"
dTitleAndEndingSpritePalette24: @ 08519E70
	.incbin "assets/sprites/title_and_ending/palettes/24.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette24: @ 08519ED0
	.incbin "assets/sprites/title_and_ending/palettes/24_gbp.gbapal"
dTitleAndEndingSpritePalette25: @ 08519F30
	.incbin "assets/sprites/title_and_ending/palettes/25.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette25: @ 08519F50
	.incbin "assets/sprites/title_and_ending/palettes/25_gbp.gbapal"
dTitleAndEndingSpritePalette26: @ 08519F70
	.incbin "assets/sprites/title_and_ending/palettes/26.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette26: @ 08519F90
	.incbin "assets/sprites/title_and_ending/palettes/26_gbp.gbapal"
dTitleAndEndingSpritePalette27: @ 08519FB0
	.incbin "assets/sprites/title_and_ending/palettes/27.gbapal"
dTitleAndEndingSpriteGameBoyPlayerPalette27: @ 08519FD0
	.incbin "assets/sprites/title_and_ending/palettes/27_gbp.gbapal"

	.global dTitleAndEndingSpritePalettes
dTitleAndEndingSpritePalettes: @ 08519FF0
	.4byte dTitleAndEndingSpritePalette0
	.4byte dTitleAndEndingSpritePalette1
	.4byte dTitleAndEndingSpritePalette2
	.4byte dTitleAndEndingSpritePalette3
	.4byte dTitleAndEndingSpritePalette4
	.4byte dTitleAndEndingSpritePalette5
	.4byte dTitleAndEndingSpritePalette6
	.4byte dTitleAndEndingSpritePalette7
	.4byte dTitleAndEndingSpritePalette8
	.4byte dTitleAndEndingSpritePalette9
	.4byte dTitleAndEndingSpritePalette10
	.4byte dTitleAndEndingSpritePalette11
	.4byte dTitleAndEndingSpritePalette12
	.4byte dTitleAndEndingSpritePalette13
	.4byte dTitleAndEndingSpritePalette14
	.4byte dTitleAndEndingSpritePalette15
	.4byte dTitleAndEndingSpritePalette16
	.4byte dTitleAndEndingSpritePalette17
	.4byte dTitleAndEndingSpritePalette18
	.4byte dTitleAndEndingSpritePalette19
	.4byte dTitleAndEndingSpritePalette20
	.4byte dTitleAndEndingSpritePalette21
	.4byte dTitleAndEndingSpritePalette22
	.4byte dTitleAndEndingSpritePalette23
	.4byte dTitleAndEndingSpritePalette24
	.4byte dTitleAndEndingSpritePalette25
	.4byte dTitleAndEndingSpritePalette26
	.4byte dTitleAndEndingSpritePalette27

	.global dTitleAndEndingSpriteGameBoyPlayerPalettes
dTitleAndEndingSpriteGameBoyPlayerPalettes: @ 0851A060
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette0
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette1
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette2
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette3
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette4
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette5
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette6
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette7
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette8
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette9
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette10
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette11
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette12
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette13
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette14
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette15
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette16
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette17
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette18
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette19
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette20
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette21
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette22
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette23
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette24
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette25
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette26
	.4byte dTitleAndEndingSpriteGameBoyPlayerPalette27

	.global dTitleAndEndingSpritePaletteCounts
dTitleAndEndingSpritePaletteCounts: @ 0851A0D0
	.byte 11, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 7, 1, 1
	.byte 2, 1, 2, 2, 1, 1, 1, 1, 3, 1, 1, 1
	.align 2, 0
