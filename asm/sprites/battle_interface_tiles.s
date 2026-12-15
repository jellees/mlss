	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dBattleInterfaceSpriteTiles
dBattleInterfaceSpriteTiles: @ 089F4698
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles0
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles1
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles2
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles3
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles4
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles5
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles6
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles7
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles8
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles9
	sprite_tiles_offset dBattleInterfaceSpriteTiles, dBattleInterfaceSpriteTiles10
dBattleInterfaceSpriteTiles0: @ 089F46C4
	.incbin "assets/sprites/battle_interface/tiles/0.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles1: @ 089F4C70
	.incbin "assets/sprites/battle_interface/tiles/1.4bpp"
	.align 2, 0
dBattleInterfaceSpriteTiles2: @ 089F6610
	.incbin "assets/sprites/battle_interface/tiles/2.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles3: @ 089F6700
	.incbin "assets/sprites/battle_interface/tiles/3.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles4: @ 089F6B9C
	.incbin "assets/sprites/battle_interface/tiles/4.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles5: @ 089F6E28
	.incbin "assets/sprites/battle_interface/tiles/5.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles6: @ 089F7100
	.incbin "assets/sprites/battle_interface/tiles/6.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles7: @ 089F738C
	.incbin "assets/sprites/battle_interface/tiles/7.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles8: @ 089F762C
	.incbin "assets/sprites/battle_interface/tiles/8.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles9: @ 089F7900
	.incbin "assets/sprites/battle_interface/tiles/9.4bpp.mlz"
	.align 2, 0
dBattleInterfaceSpriteTiles10: @ 089F7FDC
	.incbin "assets/sprites/battle_interface/tiles/10.4bpp.mlz"
	.align 2, 0
