	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank4Info
dSpriteBank4Info: @ 0851A0EC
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

	.global dSpriteBank4Animations
dSpriteBank4Animations: @ 0851A124
	.4byte dSpriteBank4Animation0 + 0x5e
	.4byte dSpriteBank4Animation1 + 0x729
	.4byte dSpriteBank4Animation2 + 0x101
	.4byte dSpriteBank4Animation3 + 0x4c
	.4byte dSpriteBank4Animation4 + 0x42
	.4byte dSpriteBank4Animation5 + 0x25c
	.4byte dSpriteBank4Animation6 + 0x2eb
	.4byte dSpriteBank4Animation7 + 0x376
	.4byte dSpriteBank4Animation8 + 0x871
	.4byte dSpriteBank4Animation9 + 0x55f
	.4byte dSpriteBank4Animation10 + 0xb0
	.4byte dSpriteBank4Animation11 + 0x125
	.4byte dSpriteBank4Animation12 + 0xdd
	.4byte dSpriteBank4Animation13 + 0x91

dSpriteBank4Palette0: @ 0851A15C
	.incbin "assets/sprites/bank4/palettes/0.gbapal"
dSpriteBank4GameBoyPlayerPalette0: @ 0851A17C
	.incbin "assets/sprites/bank4/palettes/0_gbp.gbapal"
dSpriteBank4Palette1: @ 0851A19C
	.incbin "assets/sprites/bank4/palettes/1.gbapal"
dSpriteBank4GameBoyPlayerPalette1: @ 0851A1DC
	.incbin "assets/sprites/bank4/palettes/1_gbp.gbapal"
dSpriteBank4Palette2: @ 0851A21C
	.incbin "assets/sprites/bank4/palettes/2.gbapal"
dSpriteBank4GameBoyPlayerPalette2: @ 0851A29C
	.incbin "assets/sprites/bank4/palettes/2_gbp.gbapal"
dSpriteBank4Palette3: @ 0851A31C
	.incbin "assets/sprites/bank4/palettes/3.gbapal"
dSpriteBank4GameBoyPlayerPalette3: @ 0851A33C
	.incbin "assets/sprites/bank4/palettes/3_gbp.gbapal"
dSpriteBank4Palette4: @ 0851A35C
	.incbin "assets/sprites/bank4/palettes/4.gbapal"
dSpriteBank4GameBoyPlayerPalette4: @ 0851A3BC
	.incbin "assets/sprites/bank4/palettes/4_gbp.gbapal"
dSpriteBank4Palette5: @ 0851A41C
	.incbin "assets/sprites/bank4/palettes/5.gbapal"
dSpriteBank4GameBoyPlayerPalette5: @ 0851A43C
	.incbin "assets/sprites/bank4/palettes/5_gbp.gbapal"
dSpriteBank4Palette6: @ 0851A45C
	.incbin "assets/sprites/bank4/palettes/6.gbapal"
dSpriteBank4GameBoyPlayerPalette6: @ 0851A59C
	.incbin "assets/sprites/bank4/palettes/6_gbp.gbapal"
dSpriteBank4Palette7: @ 0851A6DC
	.incbin "assets/sprites/bank4/palettes/7.gbapal"
dSpriteBank4GameBoyPlayerPalette7: @ 0851A7FC
	.incbin "assets/sprites/bank4/palettes/7_gbp.gbapal"
dSpriteBank4Palette8: @ 0851A91C
	.incbin "assets/sprites/bank4/palettes/8.gbapal"
dSpriteBank4GameBoyPlayerPalette8: @ 0851AABC
	.incbin "assets/sprites/bank4/palettes/8_gbp.gbapal"
dSpriteBank4Palette9: @ 0851AC5C
	.incbin "assets/sprites/bank4/palettes/9.gbapal"
dSpriteBank4GameBoyPlayerPalette9: @ 0851AD9C
	.incbin "assets/sprites/bank4/palettes/9_gbp.gbapal"
dSpriteBank4Palette10: @ 0851AEDC
	.incbin "assets/sprites/bank4/palettes/10.gbapal"
dSpriteBank4GameBoyPlayerPalette10: @ 0851AEFC
	.incbin "assets/sprites/bank4/palettes/10_gbp.gbapal"
dSpriteBank4Palette11: @ 0851AF1C
	.incbin "assets/sprites/bank4/palettes/11.gbapal"
dSpriteBank4GameBoyPlayerPalette11: @ 0851AF3C
	.incbin "assets/sprites/bank4/palettes/11_gbp.gbapal"
dSpriteBank4Palette12: @ 0851AF5C
	.incbin "assets/sprites/bank4/palettes/12.gbapal"
dSpriteBank4GameBoyPlayerPalette12: @ 0851AF7C
	.incbin "assets/sprites/bank4/palettes/12_gbp.gbapal"

	.global dSpriteBank4Palettes
dSpriteBank4Palettes: @ 0851AF9C
	.4byte dSpriteBank4Palette0
	.4byte dSpriteBank4Palette1
	.4byte dSpriteBank4Palette2
	.4byte dSpriteBank4Palette3
	.4byte dSpriteBank4Palette4
	.4byte dSpriteBank4Palette5
	.4byte dSpriteBank4Palette6
	.4byte dSpriteBank4Palette7
	.4byte dSpriteBank4Palette8
	.4byte dSpriteBank4Palette9
	.4byte dSpriteBank4Palette10
	.4byte dSpriteBank4Palette11
	.4byte dSpriteBank4Palette12

	.global dSpriteBank4GameBoyPlayerPalettes
dSpriteBank4GameBoyPlayerPalettes: @ 0851AFD0
	.4byte dSpriteBank4GameBoyPlayerPalette0
	.4byte dSpriteBank4GameBoyPlayerPalette1
	.4byte dSpriteBank4GameBoyPlayerPalette2
	.4byte dSpriteBank4GameBoyPlayerPalette3
	.4byte dSpriteBank4GameBoyPlayerPalette4
	.4byte dSpriteBank4GameBoyPlayerPalette5
	.4byte dSpriteBank4GameBoyPlayerPalette6
	.4byte dSpriteBank4GameBoyPlayerPalette7
	.4byte dSpriteBank4GameBoyPlayerPalette8
	.4byte dSpriteBank4GameBoyPlayerPalette9
	.4byte dSpriteBank4GameBoyPlayerPalette10
	.4byte dSpriteBank4GameBoyPlayerPalette11
	.4byte dSpriteBank4GameBoyPlayerPalette12

	.global dSpriteBank4PaletteCounts
dSpriteBank4PaletteCounts: @ 0851B004
	.byte 1, 2, 4, 1, 3, 1, 10, 9, 13, 10, 1, 1, 1
	.align 2, 0
