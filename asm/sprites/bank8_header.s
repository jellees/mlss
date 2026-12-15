	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank8Info
dSpriteBank8Info: @ 083D6008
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

	.global dSpriteBank8Animations
dSpriteBank8Animations: @ 083D60B0
	.4byte dSpriteBank8Animation0 + 0xf7
	.4byte dSpriteBank8Animation1 + 0x141
	.4byte dSpriteBank8Animation2 + 0x193
	.4byte dSpriteBank8Animation3 + 0x21a
	.4byte dSpriteBank8Animation4 + 0x34
	.4byte dSpriteBank8Animation5 + 0x9a
	.4byte dSpriteBank8Animation6 + 0x155
	.4byte dSpriteBank8Animation7 + 0x118
	.4byte dSpriteBank8Animation8 + 0x133
	.4byte dSpriteBank8Animation9 + 0x161
	.4byte dSpriteBank8Animation10 + 0x14f
	.4byte dSpriteBank8Animation11 + 0x11f
	.4byte dSpriteBank8Animation12 + 0x1d5
	.4byte dSpriteBank8Animation13 + 0x1cf
	.4byte dSpriteBank8Animation14 + 0x9d
	.4byte dSpriteBank8Animation15 + 0x185
	.4byte dSpriteBank8Animation16 + 0x181
	.4byte dSpriteBank8Animation17 + 0x24e
	.4byte dSpriteBank8Animation18 + 0x61
	.4byte dSpriteBank8Animation19 + 0xd3
	.4byte dSpriteBank8Animation20 + 0x172
	.4byte dSpriteBank8Animation21 + 0xd6
	.4byte dSpriteBank8Animation22 + 0x2b5
	.4byte dSpriteBank8Animation23 + 0x22d
	.4byte dSpriteBank8Animation24 + 0x185
	.4byte dSpriteBank8Animation25 + 0x175
	.4byte dSpriteBank8Animation26 + 0x127
	.4byte dSpriteBank8Animation27 + 0x121
	.4byte dSpriteBank8Animation28 + 0x20b
	.4byte dSpriteBank8Animation29 + 0x235
	.4byte dSpriteBank8Animation30 + 0x14f
	.4byte dSpriteBank8Animation31 + 0x153
	.4byte dSpriteBank8Animation32 + 0x141
	.4byte dSpriteBank8Animation33 + 0x1d2

dSpriteBank8Palette0: @ 083D6138
	.incbin "assets/sprites/bank8/palettes/0.gbapal"
dSpriteBank8GameBoyPlayerPalette0: @ 083D6158
	.incbin "assets/sprites/bank8/palettes/0_gbp.gbapal"
dSpriteBank8Palette1: @ 083D6178
	.incbin "assets/sprites/bank8/palettes/1.gbapal"
dSpriteBank8GameBoyPlayerPalette1: @ 083D6198
	.incbin "assets/sprites/bank8/palettes/1_gbp.gbapal"
dSpriteBank8Palette2: @ 083D61B8
	.incbin "assets/sprites/bank8/palettes/2.gbapal"
dSpriteBank8GameBoyPlayerPalette2: @ 083D61D8
	.incbin "assets/sprites/bank8/palettes/2_gbp.gbapal"
dSpriteBank8Palette3: @ 083D61F8
	.incbin "assets/sprites/bank8/palettes/3.gbapal"
dSpriteBank8GameBoyPlayerPalette3: @ 083D6218
	.incbin "assets/sprites/bank8/palettes/3_gbp.gbapal"
dSpriteBank8Palette4: @ 083D6238
	.incbin "assets/sprites/bank8/palettes/4.gbapal"
dSpriteBank8GameBoyPlayerPalette4: @ 083D6258
	.incbin "assets/sprites/bank8/palettes/4_gbp.gbapal"
dSpriteBank8Palette5: @ 083D6278
	.incbin "assets/sprites/bank8/palettes/5.gbapal"
dSpriteBank8GameBoyPlayerPalette5: @ 083D6298
	.incbin "assets/sprites/bank8/palettes/5_gbp.gbapal"
dSpriteBank8Palette6: @ 083D62B8
	.incbin "assets/sprites/bank8/palettes/6.gbapal"
dSpriteBank8GameBoyPlayerPalette6: @ 083D62D8
	.incbin "assets/sprites/bank8/palettes/6_gbp.gbapal"
dSpriteBank8Palette7: @ 083D62F8
	.incbin "assets/sprites/bank8/palettes/7.gbapal"
dSpriteBank8GameBoyPlayerPalette7: @ 083D6318
	.incbin "assets/sprites/bank8/palettes/7_gbp.gbapal"
dSpriteBank8Palette8: @ 083D6338
	.incbin "assets/sprites/bank8/palettes/8.gbapal"
dSpriteBank8GameBoyPlayerPalette8: @ 083D6358
	.incbin "assets/sprites/bank8/palettes/8_gbp.gbapal"
dSpriteBank8Palette9: @ 083D6378
	.incbin "assets/sprites/bank8/palettes/9.gbapal"
dSpriteBank8GameBoyPlayerPalette9: @ 083D6398
	.incbin "assets/sprites/bank8/palettes/9_gbp.gbapal"
dSpriteBank8Palette10: @ 083D63B8
	.incbin "assets/sprites/bank8/palettes/10.gbapal"
dSpriteBank8GameBoyPlayerPalette10: @ 083D63D8
	.incbin "assets/sprites/bank8/palettes/10_gbp.gbapal"
dSpriteBank8Palette11: @ 083D63F8
	.incbin "assets/sprites/bank8/palettes/11.gbapal"
dSpriteBank8GameBoyPlayerPalette11: @ 083D6418
	.incbin "assets/sprites/bank8/palettes/11_gbp.gbapal"
dSpriteBank8Palette12: @ 083D6438
	.incbin "assets/sprites/bank8/palettes/12.gbapal"
dSpriteBank8GameBoyPlayerPalette12: @ 083D6458
	.incbin "assets/sprites/bank8/palettes/12_gbp.gbapal"
dSpriteBank8Palette13: @ 083D6478
	.incbin "assets/sprites/bank8/palettes/13.gbapal"
dSpriteBank8GameBoyPlayerPalette13: @ 083D6498
	.incbin "assets/sprites/bank8/palettes/13_gbp.gbapal"
dSpriteBank8Palette14: @ 083D64B8
	.incbin "assets/sprites/bank8/palettes/14.gbapal"
dSpriteBank8GameBoyPlayerPalette14: @ 083D64D8
	.incbin "assets/sprites/bank8/palettes/14_gbp.gbapal"
dSpriteBank8Palette15: @ 083D64F8
	.incbin "assets/sprites/bank8/palettes/15.gbapal"
dSpriteBank8GameBoyPlayerPalette15: @ 083D6518
	.incbin "assets/sprites/bank8/palettes/15_gbp.gbapal"
dSpriteBank8Palette16: @ 083D6538
	.incbin "assets/sprites/bank8/palettes/16.gbapal"
dSpriteBank8GameBoyPlayerPalette16: @ 083D6558
	.incbin "assets/sprites/bank8/palettes/16_gbp.gbapal"
dSpriteBank8Palette17: @ 083D6578
	.incbin "assets/sprites/bank8/palettes/17.gbapal"
dSpriteBank8GameBoyPlayerPalette17: @ 083D6598
	.incbin "assets/sprites/bank8/palettes/17_gbp.gbapal"
dSpriteBank8Palette18: @ 083D65B8
	.incbin "assets/sprites/bank8/palettes/18.gbapal"
dSpriteBank8GameBoyPlayerPalette18: @ 083D65D8
	.incbin "assets/sprites/bank8/palettes/18_gbp.gbapal"
dSpriteBank8Palette19: @ 083D65F8
	.incbin "assets/sprites/bank8/palettes/19.gbapal"
dSpriteBank8GameBoyPlayerPalette19: @ 083D6618
	.incbin "assets/sprites/bank8/palettes/19_gbp.gbapal"
dSpriteBank8Palette20: @ 083D6638
	.incbin "assets/sprites/bank8/palettes/20.gbapal"
dSpriteBank8GameBoyPlayerPalette20: @ 083D6658
	.incbin "assets/sprites/bank8/palettes/20_gbp.gbapal"
dSpriteBank8Palette21: @ 083D6678
	.incbin "assets/sprites/bank8/palettes/21.gbapal"
dSpriteBank8GameBoyPlayerPalette21: @ 083D6698
	.incbin "assets/sprites/bank8/palettes/21_gbp.gbapal"
dSpriteBank8Palette22: @ 083D66B8
	.incbin "assets/sprites/bank8/palettes/22.gbapal"
dSpriteBank8GameBoyPlayerPalette22: @ 083D66D8
	.incbin "assets/sprites/bank8/palettes/22_gbp.gbapal"
dSpriteBank8Palette23: @ 083D66F8
	.incbin "assets/sprites/bank8/palettes/23.gbapal"
dSpriteBank8GameBoyPlayerPalette23: @ 083D6718
	.incbin "assets/sprites/bank8/palettes/23_gbp.gbapal"
dSpriteBank8Palette24: @ 083D6738
	.incbin "assets/sprites/bank8/palettes/24.gbapal"
dSpriteBank8GameBoyPlayerPalette24: @ 083D6758
	.incbin "assets/sprites/bank8/palettes/24_gbp.gbapal"
dSpriteBank8Palette25: @ 083D6778
	.incbin "assets/sprites/bank8/palettes/25.gbapal"
dSpriteBank8GameBoyPlayerPalette25: @ 083D6798
	.incbin "assets/sprites/bank8/palettes/25_gbp.gbapal"
dSpriteBank8Palette26: @ 083D67B8
	.incbin "assets/sprites/bank8/palettes/26.gbapal"
dSpriteBank8GameBoyPlayerPalette26: @ 083D67D8
	.incbin "assets/sprites/bank8/palettes/26_gbp.gbapal"
dSpriteBank8Palette27: @ 083D67F8
	.incbin "assets/sprites/bank8/palettes/27.gbapal"
dSpriteBank8GameBoyPlayerPalette27: @ 083D6818
	.incbin "assets/sprites/bank8/palettes/27_gbp.gbapal"
dSpriteBank8Palette28: @ 083D6838
	.incbin "assets/sprites/bank8/palettes/28.gbapal"
dSpriteBank8GameBoyPlayerPalette28: @ 083D6858
	.incbin "assets/sprites/bank8/palettes/28_gbp.gbapal"
dSpriteBank8Palette29: @ 083D6878
	.incbin "assets/sprites/bank8/palettes/29.gbapal"
dSpriteBank8GameBoyPlayerPalette29: @ 083D6898
	.incbin "assets/sprites/bank8/palettes/29_gbp.gbapal"
dSpriteBank8Palette30: @ 083D68B8
	.incbin "assets/sprites/bank8/palettes/30.gbapal"
dSpriteBank8GameBoyPlayerPalette30: @ 083D68D8
	.incbin "assets/sprites/bank8/palettes/30_gbp.gbapal"
dSpriteBank8Palette31: @ 083D68F8
	.incbin "assets/sprites/bank8/palettes/31.gbapal"
dSpriteBank8GameBoyPlayerPalette31: @ 083D6918
	.incbin "assets/sprites/bank8/palettes/31_gbp.gbapal"
dSpriteBank8Palette32: @ 083D6938
	.incbin "assets/sprites/bank8/palettes/32.gbapal"
dSpriteBank8GameBoyPlayerPalette32: @ 083D6958
	.incbin "assets/sprites/bank8/palettes/32_gbp.gbapal"
dSpriteBank8Palette33: @ 083D6978
	.incbin "assets/sprites/bank8/palettes/33.gbapal"
dSpriteBank8GameBoyPlayerPalette33: @ 083D6998
	.incbin "assets/sprites/bank8/palettes/33_gbp.gbapal"
dSpriteBank8Palette34: @ 083D69B8
	.incbin "assets/sprites/bank8/palettes/34.gbapal"
dSpriteBank8GameBoyPlayerPalette34: @ 083D69D8
	.incbin "assets/sprites/bank8/palettes/34_gbp.gbapal"
dSpriteBank8Palette35: @ 083D69F8
	.incbin "assets/sprites/bank8/palettes/35.gbapal"
dSpriteBank8GameBoyPlayerPalette35: @ 083D6A18
	.incbin "assets/sprites/bank8/palettes/35_gbp.gbapal"
dSpriteBank8Palette36: @ 083D6A38
	.incbin "assets/sprites/bank8/palettes/36.gbapal"
dSpriteBank8GameBoyPlayerPalette36: @ 083D6A58
	.incbin "assets/sprites/bank8/palettes/36_gbp.gbapal"
dSpriteBank8Palette37: @ 083D6A78
	.incbin "assets/sprites/bank8/palettes/37.gbapal"
dSpriteBank8GameBoyPlayerPalette37: @ 083D6A98
	.incbin "assets/sprites/bank8/palettes/37_gbp.gbapal"
dSpriteBank8Palette38: @ 083D6AB8
	.incbin "assets/sprites/bank8/palettes/38.gbapal"
dSpriteBank8GameBoyPlayerPalette38: @ 083D6AD8
	.incbin "assets/sprites/bank8/palettes/38_gbp.gbapal"

	.global dSpriteBank8Palettes
dSpriteBank8Palettes: @ 083D6AF8
	.4byte dSpriteBank8Palette0
	.4byte dSpriteBank8Palette1
	.4byte dSpriteBank8Palette2
	.4byte dSpriteBank8Palette3
	.4byte dSpriteBank8Palette4
	.4byte dSpriteBank8Palette5
	.4byte dSpriteBank8Palette6
	.4byte dSpriteBank8Palette7
	.4byte dSpriteBank8Palette8
	.4byte dSpriteBank8Palette9
	.4byte dSpriteBank8Palette10
	.4byte dSpriteBank8Palette11
	.4byte dSpriteBank8Palette12
	.4byte dSpriteBank8Palette13
	.4byte dSpriteBank8Palette14
	.4byte dSpriteBank8Palette15
	.4byte dSpriteBank8Palette16
	.4byte dSpriteBank8Palette17
	.4byte dSpriteBank8Palette18
	.4byte dSpriteBank8Palette19
	.4byte dSpriteBank8Palette20
	.4byte dSpriteBank8Palette21
	.4byte dSpriteBank8Palette22
	.4byte dSpriteBank8Palette23
	.4byte dSpriteBank8Palette24
	.4byte dSpriteBank8Palette25
	.4byte dSpriteBank8Palette26
	.4byte dSpriteBank8Palette27
	.4byte dSpriteBank8Palette28
	.4byte dSpriteBank8Palette29
	.4byte dSpriteBank8Palette30
	.4byte dSpriteBank8Palette31
	.4byte dSpriteBank8Palette32
	.4byte dSpriteBank8Palette33
	.4byte dSpriteBank8Palette34
	.4byte dSpriteBank8Palette35
	.4byte dSpriteBank8Palette36
	.4byte dSpriteBank8Palette37
	.4byte dSpriteBank8Palette38

	.global dSpriteBank8GameBoyPlayerPalettes
dSpriteBank8GameBoyPlayerPalettes: @ 083D6B94
	.4byte dSpriteBank8GameBoyPlayerPalette0
	.4byte dSpriteBank8GameBoyPlayerPalette1
	.4byte dSpriteBank8GameBoyPlayerPalette2
	.4byte dSpriteBank8GameBoyPlayerPalette3
	.4byte dSpriteBank8GameBoyPlayerPalette4
	.4byte dSpriteBank8GameBoyPlayerPalette5
	.4byte dSpriteBank8GameBoyPlayerPalette6
	.4byte dSpriteBank8GameBoyPlayerPalette7
	.4byte dSpriteBank8GameBoyPlayerPalette8
	.4byte dSpriteBank8GameBoyPlayerPalette9
	.4byte dSpriteBank8GameBoyPlayerPalette10
	.4byte dSpriteBank8GameBoyPlayerPalette11
	.4byte dSpriteBank8GameBoyPlayerPalette12
	.4byte dSpriteBank8GameBoyPlayerPalette13
	.4byte dSpriteBank8GameBoyPlayerPalette14
	.4byte dSpriteBank8GameBoyPlayerPalette15
	.4byte dSpriteBank8GameBoyPlayerPalette16
	.4byte dSpriteBank8GameBoyPlayerPalette17
	.4byte dSpriteBank8GameBoyPlayerPalette18
	.4byte dSpriteBank8GameBoyPlayerPalette19
	.4byte dSpriteBank8GameBoyPlayerPalette20
	.4byte dSpriteBank8GameBoyPlayerPalette21
	.4byte dSpriteBank8GameBoyPlayerPalette22
	.4byte dSpriteBank8GameBoyPlayerPalette23
	.4byte dSpriteBank8GameBoyPlayerPalette24
	.4byte dSpriteBank8GameBoyPlayerPalette25
	.4byte dSpriteBank8GameBoyPlayerPalette26
	.4byte dSpriteBank8GameBoyPlayerPalette27
	.4byte dSpriteBank8GameBoyPlayerPalette28
	.4byte dSpriteBank8GameBoyPlayerPalette29
	.4byte dSpriteBank8GameBoyPlayerPalette30
	.4byte dSpriteBank8GameBoyPlayerPalette31
	.4byte dSpriteBank8GameBoyPlayerPalette32
	.4byte dSpriteBank8GameBoyPlayerPalette33
	.4byte dSpriteBank8GameBoyPlayerPalette34
	.4byte dSpriteBank8GameBoyPlayerPalette35
	.4byte dSpriteBank8GameBoyPlayerPalette36
	.4byte dSpriteBank8GameBoyPlayerPalette37
	.4byte dSpriteBank8GameBoyPlayerPalette38

	.global dSpriteBank8PaletteCounts
dSpriteBank8PaletteCounts: @ 083D6C30
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1
	.align 2, 0
