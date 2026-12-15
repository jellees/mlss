	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank5Animation0
dSpriteBank5Animation0: @ 083958DC
	.incbin "assets/sprites/bank5/animations/0.bin"
	.global dSpriteBank5Animation1
dSpriteBank5Animation1: @ 08395AB0
	.incbin "assets/sprites/bank5/animations/1.bin"
	.global dSpriteBank5Animation2
dSpriteBank5Animation2: @ 08396185
	.incbin "assets/sprites/bank5/animations/2.bin"
	.global dSpriteBank5Animation3
dSpriteBank5Animation3: @ 08396468
	.incbin "assets/sprites/bank5/animations/3.bin"
	.global dSpriteBank5Animation4
dSpriteBank5Animation4: @ 08396685
	.incbin "assets/sprites/bank5/animations/4.bin"
	.global dSpriteBank5Animation5
dSpriteBank5Animation5: @ 08396899
	.incbin "assets/sprites/bank5/animations/5.bin"
	.global dSpriteBank5Animation6
dSpriteBank5Animation6: @ 083970AD
	.incbin "assets/sprites/bank5/animations/6.bin"
	.align 2, 0
