	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dMenuSpriteAnimation0
dMenuSpriteAnimation0: @ 083958DC
	.incbin "assets/sprites/menu/animations/0.bin"
	.global dMenuSpriteAnimation1
dMenuSpriteAnimation1: @ 08395AB0
	.incbin "assets/sprites/menu/animations/1.bin"
	.global dMenuSpriteAnimation2
dMenuSpriteAnimation2: @ 08396185
	.incbin "assets/sprites/menu/animations/2.bin"
	.global dMenuSpriteAnimation3
dMenuSpriteAnimation3: @ 08396468
	.incbin "assets/sprites/menu/animations/3.bin"
	.global dMenuSpriteAnimation4
dMenuSpriteAnimation4: @ 08396685
	.incbin "assets/sprites/menu/animations/4.bin"
	.global dMenuSpriteAnimation5
dMenuSpriteAnimation5: @ 08396899
	.incbin "assets/sprites/menu/animations/5.bin"
	.global dMenuSpriteAnimation6
dMenuSpriteAnimation6: @ 083970AD
	.incbin "assets/sprites/menu/animations/6.bin"
	.align 2, 0
