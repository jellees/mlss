	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dBattleInterfaceSpriteInfo
dBattleInterfaceSpriteInfo: @ 084FB5E0
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=0, tiles=1, animation=1, uncompressed=1 @ 1
	sprite_info palette=1, tiles=2, animation=2 @ 2
	sprite_info palette=1, tiles=3, animation=3 @ 3
	sprite_info palette=1, tiles=4, animation=4 @ 4
	sprite_info palette=1, tiles=5, animation=4 @ 5
	sprite_info palette=1, tiles=6, animation=4 @ 6
	sprite_info palette=1, tiles=7, animation=4 @ 7
	sprite_info palette=1, tiles=8, animation=4 @ 8
	sprite_info palette=0, tiles=9, animation=5 @ 9
	sprite_info palette=0, tiles=10, animation=6 @ 10
	sprite_info palette=0, tiles=10, animation=7 @ 11
	sprite_info palette=0, tiles=10, animation=8 @ 12
	sprite_info palette=0, tiles=10, animation=9 @ 13
	sprite_info palette=0, tiles=10, animation=10 @ 14
	sprite_info palette=0, tiles=10, animation=11 @ 15
	sprite_info palette=0, tiles=10, animation=12 @ 16
	sprite_info palette=0, tiles=10, animation=13 @ 17
	sprite_info palette=0, tiles=10, animation=14 @ 18
	sprite_info palette=0, tiles=10, animation=15 @ 19
	sprite_info palette=0, tiles=10, animation=16 @ 20
	sprite_info palette=0, tiles=10, animation=17 @ 21

	.global dBattleInterfaceSpriteAnimations
dBattleInterfaceSpriteAnimations: @ 084FB638
	.4byte dBattleInterfaceSpriteAnimation0 + 0xf8
	.4byte dBattleInterfaceSpriteAnimation1 + 0x931
	.4byte dBattleInterfaceSpriteAnimation2 + 0xe
	.4byte dBattleInterfaceSpriteAnimation3 + 0x4ac
	.4byte dBattleInterfaceSpriteAnimation4 + 0x1a9
	.4byte dBattleInterfaceSpriteAnimation5 + 0x569
	.4byte dBattleInterfaceSpriteAnimation6 + 0x11
	.4byte dBattleInterfaceSpriteAnimation7 + 0x11
	.4byte dBattleInterfaceSpriteAnimation8 + 0x11
	.4byte dBattleInterfaceSpriteAnimation9 + 0x11
	.4byte dBattleInterfaceSpriteAnimation10 + 0x18
	.4byte dBattleInterfaceSpriteAnimation11 + 0x18
	.4byte dBattleInterfaceSpriteAnimation12 + 0x18
	.4byte dBattleInterfaceSpriteAnimation13 + 0x18
	.4byte dBattleInterfaceSpriteAnimation14 + 0x6
	.4byte dBattleInterfaceSpriteAnimation15 + 0x6
	.4byte dBattleInterfaceSpriteAnimation16 + 0x6
	.4byte dBattleInterfaceSpriteAnimation17 + 0x6

dBattleInterfaceSpritePalette0: @ 084FB680
	.incbin "assets/sprites/battle_interface/palettes/0.gbapal"
dBattleInterfaceSpriteGameBoyPlayerPalette0: @ 084FB700
	.incbin "assets/sprites/battle_interface/palettes/0_gbp.gbapal"
dBattleInterfaceSpritePalette1: @ 084FB780
	.incbin "assets/sprites/battle_interface/palettes/1.gbapal"
dBattleInterfaceSpriteGameBoyPlayerPalette1: @ 084FB7C0
	.incbin "assets/sprites/battle_interface/palettes/1_gbp.gbapal"

	.global dBattleInterfaceSpritePalettes
dBattleInterfaceSpritePalettes: @ 084FB800
	.4byte dBattleInterfaceSpritePalette0
	.4byte dBattleInterfaceSpritePalette1

	.global dBattleInterfaceSpriteGameBoyPlayerPalettes
dBattleInterfaceSpriteGameBoyPlayerPalettes: @ 084FB808
	.4byte dBattleInterfaceSpriteGameBoyPlayerPalette0
	.4byte dBattleInterfaceSpriteGameBoyPlayerPalette1

	.global dBattleInterfaceSpritePaletteCounts
dBattleInterfaceSpritePaletteCounts: @ 084FB810
	.byte 4, 2
	.align 2, 0
