	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dFieldMonstersSpriteInfo
dFieldMonstersSpriteInfo: @ 083D6008
	sprite_info palette=0, tiles=0, animation=0, field_0_29=1 @ 0
	sprite_info palette=1, tiles=1, animation=1, field_0_29=1 @ 1
	sprite_info palette=2, tiles=2, animation=2, field_0_29=1 @ 2
	sprite_info palette=3, tiles=3, animation=3 @ 3
	sprite_info palette=4, tiles=4, animation=4, field_0_29=1 @ 4
	sprite_info palette=4, tiles=4, animation=5, field_0_29=1 @ 5
	sprite_info palette=5, tiles=5, animation=6, field_0_29=1 @ 6
	sprite_info palette=6, tiles=5, animation=6, field_0_29=1 @ 7
	sprite_info palette=7, tiles=6, animation=7, field_0_29=1 @ 8
	sprite_info palette=2, tiles=7, animation=8, field_0_29=1 @ 9
	sprite_info palette=0, tiles=0, animation=9 @ 10
	sprite_info palette=8, tiles=4, animation=5, field_0_29=1 @ 11
	sprite_info palette=9, tiles=8, animation=10, field_0_29=1 @ 12
	sprite_info palette=10, tiles=9, animation=11, field_0_29=1 @ 13
	sprite_info palette=11, tiles=10, animation=12, field_0_29=1 @ 14
	sprite_info palette=12, tiles=11, animation=13, field_0_29=1 @ 15
	sprite_info palette=13, tiles=12, animation=14, field_0_29=1 @ 16
	sprite_info palette=14, tiles=13, animation=15, field_0_29=1 @ 17
	sprite_info palette=15, tiles=14, animation=16, field_0_29=1 @ 18
	sprite_info palette=16, tiles=14, animation=16, field_0_29=1 @ 19
	sprite_info palette=17, tiles=14, animation=16, field_0_29=1 @ 20
	sprite_info palette=18, tiles=15, animation=17, field_0_29=1 @ 21
	sprite_info palette=19, tiles=16, animation=18, field_0_29=1 @ 22
	sprite_info palette=20, tiles=17, animation=19, field_0_29=1 @ 23
	sprite_info palette=21, tiles=18, animation=20, field_0_29=1 @ 24
	sprite_info palette=22, tiles=19, animation=21, field_0_29=1 @ 25
	sprite_info palette=23, tiles=20, animation=22, field_0_29=1 @ 26
	sprite_info palette=24, tiles=21, animation=23, field_0_29=1 @ 27
	sprite_info palette=25, tiles=22, animation=24 @ 28
	sprite_info palette=26, tiles=23, animation=25, field_0_29=1 @ 29
	sprite_info palette=27, tiles=24, animation=26, field_0_29=1 @ 30
	sprite_info palette=28, tiles=25, animation=27, field_0_29=1 @ 31
	sprite_info palette=29, tiles=26, animation=28, field_0_29=1 @ 32
	sprite_info palette=30, tiles=27, animation=29, field_0_29=1 @ 33
	sprite_info palette=31, tiles=28, animation=30, field_0_29=1 @ 34
	sprite_info palette=32, tiles=29, animation=31, field_0_29=1 @ 35
	sprite_info palette=33, tiles=18, animation=20, field_0_29=1 @ 36
	sprite_info palette=34, tiles=13, animation=15, field_0_29=1 @ 37
	sprite_info palette=35, tiles=29, animation=31, field_0_29=1 @ 38
	sprite_info palette=36, tiles=30, animation=32, field_0_29=1 @ 39
	sprite_info palette=37, tiles=31, animation=33, field_0_29=1 @ 40
	sprite_info palette=38, tiles=28, animation=30, field_0_29=1 @ 41

	.global dFieldMonstersSpriteAnimations
dFieldMonstersSpriteAnimations: @ 083D60B0
	.4byte dFieldMonstersSpriteAnimation0 + 0xf7
	.4byte dFieldMonstersSpriteAnimation1 + 0x141
	.4byte dFieldMonstersSpriteAnimation2 + 0x193
	.4byte dFieldMonstersSpriteAnimation3 + 0x21a
	.4byte dFieldMonstersSpriteAnimation4 + 0x34
	.4byte dFieldMonstersSpriteAnimation5 + 0x9a
	.4byte dFieldMonstersSpriteAnimation6 + 0x155
	.4byte dFieldMonstersSpriteAnimation7 + 0x118
	.4byte dFieldMonstersSpriteAnimation8 + 0x133
	.4byte dFieldMonstersSpriteAnimation9 + 0x161
	.4byte dFieldMonstersSpriteAnimation10 + 0x14f
	.4byte dFieldMonstersSpriteAnimation11 + 0x11f
	.4byte dFieldMonstersSpriteAnimation12 + 0x1d5
	.4byte dFieldMonstersSpriteAnimation13 + 0x1cf
	.4byte dFieldMonstersSpriteAnimation14 + 0x9d
	.4byte dFieldMonstersSpriteAnimation15 + 0x185
	.4byte dFieldMonstersSpriteAnimation16 + 0x181
	.4byte dFieldMonstersSpriteAnimation17 + 0x24e
	.4byte dFieldMonstersSpriteAnimation18 + 0x61
	.4byte dFieldMonstersSpriteAnimation19 + 0xd3
	.4byte dFieldMonstersSpriteAnimation20 + 0x172
	.4byte dFieldMonstersSpriteAnimation21 + 0xd6
	.4byte dFieldMonstersSpriteAnimation22 + 0x2b5
	.4byte dFieldMonstersSpriteAnimation23 + 0x22d
	.4byte dFieldMonstersSpriteAnimation24 + 0x185
	.4byte dFieldMonstersSpriteAnimation25 + 0x175
	.4byte dFieldMonstersSpriteAnimation26 + 0x127
	.4byte dFieldMonstersSpriteAnimation27 + 0x121
	.4byte dFieldMonstersSpriteAnimation28 + 0x20b
	.4byte dFieldMonstersSpriteAnimation29 + 0x235
	.4byte dFieldMonstersSpriteAnimation30 + 0x14f
	.4byte dFieldMonstersSpriteAnimation31 + 0x153
	.4byte dFieldMonstersSpriteAnimation32 + 0x141
	.4byte dFieldMonstersSpriteAnimation33 + 0x1d2

dFieldMonstersSpritePalette0: @ 083D6138
	.incbin "assets/sprites/field_monsters/palettes/0.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette0: @ 083D6158
	.incbin "assets/sprites/field_monsters/palettes/0_gbp.gbapal"
dFieldMonstersSpritePalette1: @ 083D6178
	.incbin "assets/sprites/field_monsters/palettes/1.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette1: @ 083D6198
	.incbin "assets/sprites/field_monsters/palettes/1_gbp.gbapal"
dFieldMonstersSpritePalette2: @ 083D61B8
	.incbin "assets/sprites/field_monsters/palettes/2.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette2: @ 083D61D8
	.incbin "assets/sprites/field_monsters/palettes/2_gbp.gbapal"
dFieldMonstersSpritePalette3: @ 083D61F8
	.incbin "assets/sprites/field_monsters/palettes/3.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette3: @ 083D6218
	.incbin "assets/sprites/field_monsters/palettes/3_gbp.gbapal"
dFieldMonstersSpritePalette4: @ 083D6238
	.incbin "assets/sprites/field_monsters/palettes/4.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette4: @ 083D6258
	.incbin "assets/sprites/field_monsters/palettes/4_gbp.gbapal"
dFieldMonstersSpritePalette5: @ 083D6278
	.incbin "assets/sprites/field_monsters/palettes/5.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette5: @ 083D6298
	.incbin "assets/sprites/field_monsters/palettes/5_gbp.gbapal"
dFieldMonstersSpritePalette6: @ 083D62B8
	.incbin "assets/sprites/field_monsters/palettes/6.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette6: @ 083D62D8
	.incbin "assets/sprites/field_monsters/palettes/6_gbp.gbapal"
dFieldMonstersSpritePalette7: @ 083D62F8
	.incbin "assets/sprites/field_monsters/palettes/7.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette7: @ 083D6318
	.incbin "assets/sprites/field_monsters/palettes/7_gbp.gbapal"
dFieldMonstersSpritePalette8: @ 083D6338
	.incbin "assets/sprites/field_monsters/palettes/8.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette8: @ 083D6358
	.incbin "assets/sprites/field_monsters/palettes/8_gbp.gbapal"
dFieldMonstersSpritePalette9: @ 083D6378
	.incbin "assets/sprites/field_monsters/palettes/9.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette9: @ 083D6398
	.incbin "assets/sprites/field_monsters/palettes/9_gbp.gbapal"
dFieldMonstersSpritePalette10: @ 083D63B8
	.incbin "assets/sprites/field_monsters/palettes/10.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette10: @ 083D63D8
	.incbin "assets/sprites/field_monsters/palettes/10_gbp.gbapal"
dFieldMonstersSpritePalette11: @ 083D63F8
	.incbin "assets/sprites/field_monsters/palettes/11.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette11: @ 083D6418
	.incbin "assets/sprites/field_monsters/palettes/11_gbp.gbapal"
dFieldMonstersSpritePalette12: @ 083D6438
	.incbin "assets/sprites/field_monsters/palettes/12.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette12: @ 083D6458
	.incbin "assets/sprites/field_monsters/palettes/12_gbp.gbapal"
dFieldMonstersSpritePalette13: @ 083D6478
	.incbin "assets/sprites/field_monsters/palettes/13.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette13: @ 083D6498
	.incbin "assets/sprites/field_monsters/palettes/13_gbp.gbapal"
dFieldMonstersSpritePalette14: @ 083D64B8
	.incbin "assets/sprites/field_monsters/palettes/14.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette14: @ 083D64D8
	.incbin "assets/sprites/field_monsters/palettes/14_gbp.gbapal"
dFieldMonstersSpritePalette15: @ 083D64F8
	.incbin "assets/sprites/field_monsters/palettes/15.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette15: @ 083D6518
	.incbin "assets/sprites/field_monsters/palettes/15_gbp.gbapal"
dFieldMonstersSpritePalette16: @ 083D6538
	.incbin "assets/sprites/field_monsters/palettes/16.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette16: @ 083D6558
	.incbin "assets/sprites/field_monsters/palettes/16_gbp.gbapal"
dFieldMonstersSpritePalette17: @ 083D6578
	.incbin "assets/sprites/field_monsters/palettes/17.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette17: @ 083D6598
	.incbin "assets/sprites/field_monsters/palettes/17_gbp.gbapal"
dFieldMonstersSpritePalette18: @ 083D65B8
	.incbin "assets/sprites/field_monsters/palettes/18.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette18: @ 083D65D8
	.incbin "assets/sprites/field_monsters/palettes/18_gbp.gbapal"
dFieldMonstersSpritePalette19: @ 083D65F8
	.incbin "assets/sprites/field_monsters/palettes/19.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette19: @ 083D6618
	.incbin "assets/sprites/field_monsters/palettes/19_gbp.gbapal"
dFieldMonstersSpritePalette20: @ 083D6638
	.incbin "assets/sprites/field_monsters/palettes/20.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette20: @ 083D6658
	.incbin "assets/sprites/field_monsters/palettes/20_gbp.gbapal"
dFieldMonstersSpritePalette21: @ 083D6678
	.incbin "assets/sprites/field_monsters/palettes/21.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette21: @ 083D6698
	.incbin "assets/sprites/field_monsters/palettes/21_gbp.gbapal"
dFieldMonstersSpritePalette22: @ 083D66B8
	.incbin "assets/sprites/field_monsters/palettes/22.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette22: @ 083D66D8
	.incbin "assets/sprites/field_monsters/palettes/22_gbp.gbapal"
dFieldMonstersSpritePalette23: @ 083D66F8
	.incbin "assets/sprites/field_monsters/palettes/23.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette23: @ 083D6718
	.incbin "assets/sprites/field_monsters/palettes/23_gbp.gbapal"
dFieldMonstersSpritePalette24: @ 083D6738
	.incbin "assets/sprites/field_monsters/palettes/24.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette24: @ 083D6758
	.incbin "assets/sprites/field_monsters/palettes/24_gbp.gbapal"
dFieldMonstersSpritePalette25: @ 083D6778
	.incbin "assets/sprites/field_monsters/palettes/25.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette25: @ 083D6798
	.incbin "assets/sprites/field_monsters/palettes/25_gbp.gbapal"
dFieldMonstersSpritePalette26: @ 083D67B8
	.incbin "assets/sprites/field_monsters/palettes/26.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette26: @ 083D67D8
	.incbin "assets/sprites/field_monsters/palettes/26_gbp.gbapal"
dFieldMonstersSpritePalette27: @ 083D67F8
	.incbin "assets/sprites/field_monsters/palettes/27.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette27: @ 083D6818
	.incbin "assets/sprites/field_monsters/palettes/27_gbp.gbapal"
dFieldMonstersSpritePalette28: @ 083D6838
	.incbin "assets/sprites/field_monsters/palettes/28.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette28: @ 083D6858
	.incbin "assets/sprites/field_monsters/palettes/28_gbp.gbapal"
dFieldMonstersSpritePalette29: @ 083D6878
	.incbin "assets/sprites/field_monsters/palettes/29.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette29: @ 083D6898
	.incbin "assets/sprites/field_monsters/palettes/29_gbp.gbapal"
dFieldMonstersSpritePalette30: @ 083D68B8
	.incbin "assets/sprites/field_monsters/palettes/30.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette30: @ 083D68D8
	.incbin "assets/sprites/field_monsters/palettes/30_gbp.gbapal"
dFieldMonstersSpritePalette31: @ 083D68F8
	.incbin "assets/sprites/field_monsters/palettes/31.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette31: @ 083D6918
	.incbin "assets/sprites/field_monsters/palettes/31_gbp.gbapal"
dFieldMonstersSpritePalette32: @ 083D6938
	.incbin "assets/sprites/field_monsters/palettes/32.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette32: @ 083D6958
	.incbin "assets/sprites/field_monsters/palettes/32_gbp.gbapal"
dFieldMonstersSpritePalette33: @ 083D6978
	.incbin "assets/sprites/field_monsters/palettes/33.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette33: @ 083D6998
	.incbin "assets/sprites/field_monsters/palettes/33_gbp.gbapal"
dFieldMonstersSpritePalette34: @ 083D69B8
	.incbin "assets/sprites/field_monsters/palettes/34.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette34: @ 083D69D8
	.incbin "assets/sprites/field_monsters/palettes/34_gbp.gbapal"
dFieldMonstersSpritePalette35: @ 083D69F8
	.incbin "assets/sprites/field_monsters/palettes/35.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette35: @ 083D6A18
	.incbin "assets/sprites/field_monsters/palettes/35_gbp.gbapal"
dFieldMonstersSpritePalette36: @ 083D6A38
	.incbin "assets/sprites/field_monsters/palettes/36.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette36: @ 083D6A58
	.incbin "assets/sprites/field_monsters/palettes/36_gbp.gbapal"
dFieldMonstersSpritePalette37: @ 083D6A78
	.incbin "assets/sprites/field_monsters/palettes/37.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette37: @ 083D6A98
	.incbin "assets/sprites/field_monsters/palettes/37_gbp.gbapal"
dFieldMonstersSpritePalette38: @ 083D6AB8
	.incbin "assets/sprites/field_monsters/palettes/38.gbapal"
dFieldMonstersSpriteGameBoyPlayerPalette38: @ 083D6AD8
	.incbin "assets/sprites/field_monsters/palettes/38_gbp.gbapal"

	.global dFieldMonstersSpritePalettes
dFieldMonstersSpritePalettes: @ 083D6AF8
	.4byte dFieldMonstersSpritePalette0
	.4byte dFieldMonstersSpritePalette1
	.4byte dFieldMonstersSpritePalette2
	.4byte dFieldMonstersSpritePalette3
	.4byte dFieldMonstersSpritePalette4
	.4byte dFieldMonstersSpritePalette5
	.4byte dFieldMonstersSpritePalette6
	.4byte dFieldMonstersSpritePalette7
	.4byte dFieldMonstersSpritePalette8
	.4byte dFieldMonstersSpritePalette9
	.4byte dFieldMonstersSpritePalette10
	.4byte dFieldMonstersSpritePalette11
	.4byte dFieldMonstersSpritePalette12
	.4byte dFieldMonstersSpritePalette13
	.4byte dFieldMonstersSpritePalette14
	.4byte dFieldMonstersSpritePalette15
	.4byte dFieldMonstersSpritePalette16
	.4byte dFieldMonstersSpritePalette17
	.4byte dFieldMonstersSpritePalette18
	.4byte dFieldMonstersSpritePalette19
	.4byte dFieldMonstersSpritePalette20
	.4byte dFieldMonstersSpritePalette21
	.4byte dFieldMonstersSpritePalette22
	.4byte dFieldMonstersSpritePalette23
	.4byte dFieldMonstersSpritePalette24
	.4byte dFieldMonstersSpritePalette25
	.4byte dFieldMonstersSpritePalette26
	.4byte dFieldMonstersSpritePalette27
	.4byte dFieldMonstersSpritePalette28
	.4byte dFieldMonstersSpritePalette29
	.4byte dFieldMonstersSpritePalette30
	.4byte dFieldMonstersSpritePalette31
	.4byte dFieldMonstersSpritePalette32
	.4byte dFieldMonstersSpritePalette33
	.4byte dFieldMonstersSpritePalette34
	.4byte dFieldMonstersSpritePalette35
	.4byte dFieldMonstersSpritePalette36
	.4byte dFieldMonstersSpritePalette37
	.4byte dFieldMonstersSpritePalette38

	.global dFieldMonstersSpriteGameBoyPlayerPalettes
dFieldMonstersSpriteGameBoyPlayerPalettes: @ 083D6B94
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette0
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette1
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette2
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette3
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette4
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette5
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette6
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette7
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette8
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette9
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette10
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette11
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette12
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette13
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette14
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette15
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette16
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette17
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette18
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette19
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette20
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette21
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette22
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette23
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette24
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette25
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette26
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette27
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette28
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette29
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette30
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette31
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette32
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette33
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette34
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette35
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette36
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette37
	.4byte dFieldMonstersSpriteGameBoyPlayerPalette38

	.global dFieldMonstersSpritePaletteCounts
dFieldMonstersSpritePaletteCounts: @ 083D6C30
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1
	.align 2, 0
