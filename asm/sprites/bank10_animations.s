	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dBank10SpriteAnimation0
dBank10SpriteAnimation0: @ 0831B308
	.incbin "assets/sprites/bank10/animations/0.bin"
	.align 2, 0
