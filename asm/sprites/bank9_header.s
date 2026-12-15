	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank9Info
dSpriteBank9Info: @ 085191E8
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

	.global dSpriteBank9Animations
dSpriteBank9Animations: @ 08519294
	.4byte dSpriteBank9Animation0 + 0x242
	.4byte dSpriteBank9Animation1 + 0xf1
	.4byte dSpriteBank9Animation2 + 0x280
	.4byte dSpriteBank9Animation3 + 0x598
	.4byte dSpriteBank9Animation4 + 0x6b9
	.4byte dSpriteBank9Animation5 + 0x6b9
	.4byte dSpriteBank9Animation6 + 0xcfa
	.4byte dSpriteBank9Animation7 + 0x7e5
	.4byte dSpriteBank9Animation8 + 0x6cb
	.4byte dSpriteBank9Animation9 + 0x6c5
	.4byte dSpriteBank9Animation10 + 0x18
	.4byte dSpriteBank9Animation11 + 0xbd
	.4byte dSpriteBank9Animation12 + 0x19
	.4byte dSpriteBank9Animation13 + 0xf0
	.4byte dSpriteBank9Animation14 + 0x273
	.4byte dSpriteBank9Animation15 + 0x3c
	.4byte dSpriteBank9Animation16 + 0x39
	.4byte dSpriteBank9Animation17 + 0x31
	.4byte dSpriteBank9Animation18 + 0x71
	.4byte dSpriteBank9Animation19 + 0x12a
	.4byte dSpriteBank9Animation20 + 0x12a
	.4byte dSpriteBank9Animation21 + 0x12a
	.4byte dSpriteBank9Animation22 + 0x12a
	.4byte dSpriteBank9Animation23 + 0x223
	.4byte dSpriteBank9Animation24 + 0xf
	.4byte dSpriteBank9Animation25 + 0xc
	.4byte dSpriteBank9Animation26 + 0x55
	.4byte dSpriteBank9Animation27 + 0xe7
	.4byte dSpriteBank9Animation28 + 0x41b
	.4byte dSpriteBank9Animation29 + 0x457
	.4byte dSpriteBank9Animation30 + 0x94
	.4byte dSpriteBank9Animation31 + 0xad
	.4byte dSpriteBank9Animation32 + 0xc
	.4byte dSpriteBank9Animation33 + 0x12a
	.4byte dSpriteBank9Animation34 + 0x365
	.4byte dSpriteBank9Animation35 + 0x267
	.4byte dSpriteBank9Animation36 + 0x22
	.4byte dSpriteBank9Animation37 + 0x90
	.4byte dSpriteBank9Animation38 + 0x4e

dSpriteBank9Palette0: @ 08519330
	.incbin "assets/sprites/bank9/palettes/0.gbapal"
dSpriteBank9GameBoyPlayerPalette0: @ 08519490
	.incbin "assets/sprites/bank9/palettes/0_gbp.gbapal"
dSpriteBank9Palette1: @ 085195F0
	.incbin "assets/sprites/bank9/palettes/1.gbapal"
dSpriteBank9GameBoyPlayerPalette1: @ 08519610
	.incbin "assets/sprites/bank9/palettes/1_gbp.gbapal"
dSpriteBank9Palette2: @ 08519630
	.incbin "assets/sprites/bank9/palettes/2.gbapal"
dSpriteBank9GameBoyPlayerPalette2: @ 08519650
	.incbin "assets/sprites/bank9/palettes/2_gbp.gbapal"
dSpriteBank9Palette3: @ 08519670
	.incbin "assets/sprites/bank9/palettes/3.gbapal"
dSpriteBank9GameBoyPlayerPalette3: @ 08519690
	.incbin "assets/sprites/bank9/palettes/3_gbp.gbapal"
dSpriteBank9Palette4: @ 085196B0
	.incbin "assets/sprites/bank9/palettes/4.gbapal"
dSpriteBank9GameBoyPlayerPalette4: @ 085196D0
	.incbin "assets/sprites/bank9/palettes/4_gbp.gbapal"
dSpriteBank9Palette5: @ 085196F0
	.incbin "assets/sprites/bank9/palettes/5.gbapal"
dSpriteBank9GameBoyPlayerPalette5: @ 08519730
	.incbin "assets/sprites/bank9/palettes/5_gbp.gbapal"
dSpriteBank9Palette6: @ 08519770
	.incbin "assets/sprites/bank9/palettes/6.gbapal"
dSpriteBank9GameBoyPlayerPalette6: @ 085197B0
	.incbin "assets/sprites/bank9/palettes/6_gbp.gbapal"
dSpriteBank9Palette7: @ 085197F0
	.incbin "assets/sprites/bank9/palettes/7.gbapal"
dSpriteBank9GameBoyPlayerPalette7: @ 08519810
	.incbin "assets/sprites/bank9/palettes/7_gbp.gbapal"
dSpriteBank9Palette8: @ 08519830
	.incbin "assets/sprites/bank9/palettes/8.gbapal"
dSpriteBank9GameBoyPlayerPalette8: @ 08519850
	.incbin "assets/sprites/bank9/palettes/8_gbp.gbapal"
dSpriteBank9Palette9: @ 08519870
	.incbin "assets/sprites/bank9/palettes/9.gbapal"
dSpriteBank9GameBoyPlayerPalette9: @ 08519890
	.incbin "assets/sprites/bank9/palettes/9_gbp.gbapal"
dSpriteBank9Palette10: @ 085198B0
	.incbin "assets/sprites/bank9/palettes/10.gbapal"
dSpriteBank9GameBoyPlayerPalette10: @ 085198D0
	.incbin "assets/sprites/bank9/palettes/10_gbp.gbapal"
dSpriteBank9Palette11: @ 085198F0
	.incbin "assets/sprites/bank9/palettes/11.gbapal"
dSpriteBank9GameBoyPlayerPalette11: @ 08519910
	.incbin "assets/sprites/bank9/palettes/11_gbp.gbapal"
dSpriteBank9Palette12: @ 08519930
	.incbin "assets/sprites/bank9/palettes/12.gbapal"
dSpriteBank9GameBoyPlayerPalette12: @ 08519950
	.incbin "assets/sprites/bank9/palettes/12_gbp.gbapal"
dSpriteBank9Palette13: @ 08519970
	.incbin "assets/sprites/bank9/palettes/13.gbapal"
dSpriteBank9GameBoyPlayerPalette13: @ 08519A50
	.incbin "assets/sprites/bank9/palettes/13_gbp.gbapal"
dSpriteBank9Palette14: @ 08519B30
	.incbin "assets/sprites/bank9/palettes/14.gbapal"
dSpriteBank9GameBoyPlayerPalette14: @ 08519B50
	.incbin "assets/sprites/bank9/palettes/14_gbp.gbapal"
dSpriteBank9Palette15: @ 08519B70
	.incbin "assets/sprites/bank9/palettes/15.gbapal"
dSpriteBank9GameBoyPlayerPalette15: @ 08519B90
	.incbin "assets/sprites/bank9/palettes/15_gbp.gbapal"
dSpriteBank9Palette16: @ 08519BB0
	.incbin "assets/sprites/bank9/palettes/16.gbapal"
dSpriteBank9GameBoyPlayerPalette16: @ 08519BF0
	.incbin "assets/sprites/bank9/palettes/16_gbp.gbapal"
dSpriteBank9Palette17: @ 08519C30
	.incbin "assets/sprites/bank9/palettes/17.gbapal"
dSpriteBank9GameBoyPlayerPalette17: @ 08519C50
	.incbin "assets/sprites/bank9/palettes/17_gbp.gbapal"
dSpriteBank9Palette18: @ 08519C70
	.incbin "assets/sprites/bank9/palettes/18.gbapal"
dSpriteBank9GameBoyPlayerPalette18: @ 08519CB0
	.incbin "assets/sprites/bank9/palettes/18_gbp.gbapal"
dSpriteBank9Palette19: @ 08519CF0
	.incbin "assets/sprites/bank9/palettes/19.gbapal"
dSpriteBank9GameBoyPlayerPalette19: @ 08519D30
	.incbin "assets/sprites/bank9/palettes/19_gbp.gbapal"
dSpriteBank9Palette20: @ 08519D70
	.incbin "assets/sprites/bank9/palettes/20.gbapal"
dSpriteBank9GameBoyPlayerPalette20: @ 08519D90
	.incbin "assets/sprites/bank9/palettes/20_gbp.gbapal"
dSpriteBank9Palette21: @ 08519DB0
	.incbin "assets/sprites/bank9/palettes/21.gbapal"
dSpriteBank9GameBoyPlayerPalette21: @ 08519DD0
	.incbin "assets/sprites/bank9/palettes/21_gbp.gbapal"
dSpriteBank9Palette22: @ 08519DF0
	.incbin "assets/sprites/bank9/palettes/22.gbapal"
dSpriteBank9GameBoyPlayerPalette22: @ 08519E10
	.incbin "assets/sprites/bank9/palettes/22_gbp.gbapal"
dSpriteBank9Palette23: @ 08519E30
	.incbin "assets/sprites/bank9/palettes/23.gbapal"
dSpriteBank9GameBoyPlayerPalette23: @ 08519E50
	.incbin "assets/sprites/bank9/palettes/23_gbp.gbapal"
dSpriteBank9Palette24: @ 08519E70
	.incbin "assets/sprites/bank9/palettes/24.gbapal"
dSpriteBank9GameBoyPlayerPalette24: @ 08519ED0
	.incbin "assets/sprites/bank9/palettes/24_gbp.gbapal"
dSpriteBank9Palette25: @ 08519F30
	.incbin "assets/sprites/bank9/palettes/25.gbapal"
dSpriteBank9GameBoyPlayerPalette25: @ 08519F50
	.incbin "assets/sprites/bank9/palettes/25_gbp.gbapal"
dSpriteBank9Palette26: @ 08519F70
	.incbin "assets/sprites/bank9/palettes/26.gbapal"
dSpriteBank9GameBoyPlayerPalette26: @ 08519F90
	.incbin "assets/sprites/bank9/palettes/26_gbp.gbapal"
dSpriteBank9Palette27: @ 08519FB0
	.incbin "assets/sprites/bank9/palettes/27.gbapal"
dSpriteBank9GameBoyPlayerPalette27: @ 08519FD0
	.incbin "assets/sprites/bank9/palettes/27_gbp.gbapal"

	.global dSpriteBank9Palettes
dSpriteBank9Palettes: @ 08519FF0
	.4byte dSpriteBank9Palette0
	.4byte dSpriteBank9Palette1
	.4byte dSpriteBank9Palette2
	.4byte dSpriteBank9Palette3
	.4byte dSpriteBank9Palette4
	.4byte dSpriteBank9Palette5
	.4byte dSpriteBank9Palette6
	.4byte dSpriteBank9Palette7
	.4byte dSpriteBank9Palette8
	.4byte dSpriteBank9Palette9
	.4byte dSpriteBank9Palette10
	.4byte dSpriteBank9Palette11
	.4byte dSpriteBank9Palette12
	.4byte dSpriteBank9Palette13
	.4byte dSpriteBank9Palette14
	.4byte dSpriteBank9Palette15
	.4byte dSpriteBank9Palette16
	.4byte dSpriteBank9Palette17
	.4byte dSpriteBank9Palette18
	.4byte dSpriteBank9Palette19
	.4byte dSpriteBank9Palette20
	.4byte dSpriteBank9Palette21
	.4byte dSpriteBank9Palette22
	.4byte dSpriteBank9Palette23
	.4byte dSpriteBank9Palette24
	.4byte dSpriteBank9Palette25
	.4byte dSpriteBank9Palette26
	.4byte dSpriteBank9Palette27

	.global dSpriteBank9GameBoyPlayerPalettes
dSpriteBank9GameBoyPlayerPalettes: @ 0851A060
	.4byte dSpriteBank9GameBoyPlayerPalette0
	.4byte dSpriteBank9GameBoyPlayerPalette1
	.4byte dSpriteBank9GameBoyPlayerPalette2
	.4byte dSpriteBank9GameBoyPlayerPalette3
	.4byte dSpriteBank9GameBoyPlayerPalette4
	.4byte dSpriteBank9GameBoyPlayerPalette5
	.4byte dSpriteBank9GameBoyPlayerPalette6
	.4byte dSpriteBank9GameBoyPlayerPalette7
	.4byte dSpriteBank9GameBoyPlayerPalette8
	.4byte dSpriteBank9GameBoyPlayerPalette9
	.4byte dSpriteBank9GameBoyPlayerPalette10
	.4byte dSpriteBank9GameBoyPlayerPalette11
	.4byte dSpriteBank9GameBoyPlayerPalette12
	.4byte dSpriteBank9GameBoyPlayerPalette13
	.4byte dSpriteBank9GameBoyPlayerPalette14
	.4byte dSpriteBank9GameBoyPlayerPalette15
	.4byte dSpriteBank9GameBoyPlayerPalette16
	.4byte dSpriteBank9GameBoyPlayerPalette17
	.4byte dSpriteBank9GameBoyPlayerPalette18
	.4byte dSpriteBank9GameBoyPlayerPalette19
	.4byte dSpriteBank9GameBoyPlayerPalette20
	.4byte dSpriteBank9GameBoyPlayerPalette21
	.4byte dSpriteBank9GameBoyPlayerPalette22
	.4byte dSpriteBank9GameBoyPlayerPalette23
	.4byte dSpriteBank9GameBoyPlayerPalette24
	.4byte dSpriteBank9GameBoyPlayerPalette25
	.4byte dSpriteBank9GameBoyPlayerPalette26
	.4byte dSpriteBank9GameBoyPlayerPalette27

	.global dSpriteBank9PaletteCounts
dSpriteBank9PaletteCounts: @ 0851A0D0
	.byte 11, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 7, 1, 1
	.byte 2, 1, 2, 2, 1, 1, 1, 1, 3, 1, 1, 1
	.align 2, 0
