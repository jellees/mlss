	.include "asm/macros.inc"
	.include "constants/constants.inc"

	.syntax unified
	.text

	.global sub_080003A4_start
sub_080003A4_start:

	arm_func_start sub_080003A4
sub_080003A4: @ 0x080003A4
	push {r8, sb, sl, fp}
	mov ip, #REG_BASE
	ldr fp, _080003E4 @ =gUnk_03000D0C
	ldr fp, [fp]
	add sl, fp, #0x28
	mov sb, #1
	mov r8, #0
	strb r8, [ip, #OFFSET_REG_IME]
	ldm sl, {r0, r1}
	stm sl!, {r1}
	stm sl!, {r0}
	ldrb r0, [fp, #5]
	strb r8, [fp, #5]
	strb sb, [ip, #OFFSET_REG_IME]
	pop {r8, sb, sl, fp}
	bx lr
	.align 2, 0
_080003E4: .4byte gUnk_03000D0C

	.global sub_080003A4_end
sub_080003A4_end:

	.global sub_080003E8_start
sub_080003E8_start:

	arm_func_start sub_080003E8
sub_080003E8: @ 0x080003E8
	mov ip, #REG_BASE
	add ip, ip, #0x120
	ldm ip, {r0, r1}
	push {r7, r8, sb, sl, fp}
	ldr fp, _08000528 @ =gUnk_03000D0C
	ldr fp, [fp]
	mov r8, #0xfe
	add r8, r8, #0xfe00
	push {r0, r1}
	mov r0, #1
	ldrh r1, [ip, #8]
	and r1, r0, r1, lsr #6
	strb r1, [fp, #7]
	ldr sb, [fp, #0x14]
	ldr sl, [fp, #0x18]
	ldrh r2, [sp]
	cmp r2, r8
	bne _0800048C
	cmp sl, #0x12
	ble _0800048C
	mvn sl, #1
	ldr r0, [fp, #0x28]
	ldr r1, [fp, #0x24]
	str r0, [fp, #0x24]
	str r1, [fp, #0x28]
	mov r2, #0
	ldrb r0, [fp, #4]
	beq _08000470
	ldr r0, [fp, #0x1c]
	ldr r1, [fp, #0x20]
	str r0, [fp, #0x20]
	str r1, [fp, #0x1c]
	strb r2, [fp, #4]
	mov sb, #0
_08000470:
	strh r2, [ip, #0xe8]
	ldr r1, _0800052C @ =INTR_CHECK
	ldrh r0, [r1]
	orr r0, r0, #0x80
	strh r0, [r1]
	mov r3, #1
	strh r3, [ip, #0xe8]
_0800048C:
	cmp sb, #0x12
	ldrle r0, [fp, #0x20]
	ldrhle r1, [r0, sb]
	strhle r1, [ip, #0xa]
	cmp sb, #0x16
	addlt sb, sb, #2
	cmp sl, #0
	addlt sp, sp, #8
	blt _080004D8
	mov r8, #3
	ldr r7, [fp, #0x24]
	add r7, r7, sl
_080004BC:
	ldrh r0, [sp], #2
	strh r0, [r7], #0x18
	subs r8, r8, #1
	bge _080004BC
	cmp sl, #0x12
	moveq r0, #1
	strbeq r0, [fp, #5]
_080004D8:
	cmp sl, #0x16
	addlt sl, sl, #2
	ldrb r0, [fp]
	movne r2, #0
	strhne r2, [ip, #-0x12]
	cmp sb, #0x16
	bge _08000510
	cmp r0, #0
	beq _08000510
	ldrh r1, [ip, #8]
	orr r1, r1, #0x80
	strh r1, [ip, #8]
	mov r2, #0xc0
	strh r2, [ip, #-0x12]
_08000510:
	str sb, [fp, #0x14]
	str sl, [fp, #0x18]
	mov r0, #1
	strb r0, [fp, #9]
	pop {r7, r8, sb, sl, fp}
	bx lr
	.align 2, 0
_08000528: .4byte gUnk_03000D0C
_0800052C: .4byte INTR_CHECK

	.global sub_080003E8_end
sub_080003E8_end:

	@ Meaningless, differs per build (end of the original object file)
_08000530:
	.byte 0x42, 0xA5, 0x54, 0xF1
