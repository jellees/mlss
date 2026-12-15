	@ Sprite data, see asm/sprites and tools/split_sprites.py

	@ An entry of dSpriteInfo[bank] (struct SpriteInfo)
	.macro sprite_info palette:req, tiles:req, animation:req, field_0_27=0, field_0_28=0, field_0_29=0, uncompressed=0
	.4byte \palette | (\tiles << 9) | (\animation << 18) | (\field_0_27 << 27) | (\field_0_28 << 28) | (\field_0_29 << 29) | (\uncompressed << 31)
	.endm

	@ An entry of dSpriteTiles[bank]: the offset of tiles from the start of the table
	.macro sprite_tiles_offset table:req, tiles:req
	.4byte \tiles - \table
	.endm
