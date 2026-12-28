	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_819A694
sub_819A694:
	ldrh r2, [r0, #0x00]
	ldr r1, _0819A6A4 @ =0x0000CFFF
	ands r1, r2
	strh r1, [r0, #0x00]
	ldrb r1, [r0, #0x16]
	strb r1, [r0, #0x17]
	bx lr
	.align 2, 0
_0819A6A4: .4byte 0x0000CFFF
	thumb_func_start sub_819A6A8
sub_819A6A8:
	push {r4, lr}
	adds r2, r0, #0x0
	adds r4, r1, #0x0
	ldrb r0, [r2, #0x17]
	cmp r0, #0x00
	beq _0819A6BA
	subs r0, #0x01
	strb r0, [r2, #0x17]
	b _0819A6E6
_0819A6BA:
	ldrb r0, [r2, #0x15]
	strb r0, [r2, #0x17]
	ldrh r3, [r2, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r1, #0x0
	ands r0, r3
	cmp r0, #0x00
	beq _0819A6E0
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r1, #0x0
	eors r0, r3
	strh r0, [r2, #0x00]
	ldr r1, [r4, #0x08]
	adds r0, r2, #0x0
	bl _call_via_r1
	b _0819A6E6
_0819A6E0:
	adds r0, r1, #0x0
	orrs r0, r3
	strh r0, [r2, #0x00]
_0819A6E6:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_819A6EC
sub_819A6EC:
	push {lr}
	adds r1, r0, #0x0
	ldrh r2, [r1, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r2
	cmp r0, #0x00
	beq _0819A710
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r2
	cmp r0, #0x00
	beq _0819A70C
	ldrb r0, [r1, #0x14]
	negs r0, r0
	b _0819A712
_0819A70C:
	ldrb r0, [r1, #0x14]
	b _0819A712
_0819A710:
	movs r0, #0x00
_0819A712:
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819A718
sub_819A718:
	ldrh r2, [r0, #0x00]
	ldr r1, _0819A728 @ =0x0000F9FF
	ands r1, r2
	strh r1, [r0, #0x00]
	ldrb r1, [r0, #0x1A]
	strb r1, [r0, #0x1B]
	bx lr
	.align 2, 0
_0819A728: .4byte 0x0000F9FF
	thumb_func_start sub_819A72C
sub_819A72C:
	push {r4, lr}
	adds r2, r0, #0x0
	adds r4, r1, #0x0
	ldrb r0, [r2, #0x1B]
	cmp r0, #0x00
	beq _0819A73E
	subs r0, #0x01
	strb r0, [r2, #0x1B]
	b _0819A76A
_0819A73E:
	ldrb r0, [r2, #0x19]
	strb r0, [r2, #0x1B]
	ldrh r3, [r2, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r1, #0x0
	ands r0, r3
	cmp r0, #0x00
	beq _0819A764
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r1, #0x0
	eors r0, r3
	strh r0, [r2, #0x00]
	ldr r1, [r4, #0x10]
	adds r0, r2, #0x0
	bl _call_via_r1
	b _0819A76A
_0819A764:
	adds r0, r1, #0x0
	orrs r0, r3
	strh r0, [r2, #0x00]
_0819A76A:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_819A770
sub_819A770:
	push {lr}
	adds r1, r0, #0x0
	ldrh r2, [r1, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	beq _0819A794
	movs r0, #0x80
	lsls r0, r0, #0x03
	ands r0, r2
	cmp r0, #0x00
	beq _0819A790
	ldrb r0, [r1, #0x18]
	negs r0, r0
	b _0819A796
_0819A790:
	ldrb r0, [r1, #0x18]
	b _0819A796
_0819A794:
	movs r0, #0x00
_0819A796:
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819A79C
sub_819A79C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldrb r0, [r5, #0x0B]
	lsls r4, r0, #0x08
	movs r1, #0x10
	ldrsb r1, [r5, r1]
	ldrb r0, [r5, #0x0F]
	lsls r0, r0, #0x01
	muls r0, r1
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	movs r0, #0x11
	ldrsb r0, [r5, r0]
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	ldrh r1, [r5, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819A7D6
	adds r0, r5, #0x0
	bl sub_819A770
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
_0819A7D6:
	ldrb r0, [r5, #0x12]
	lsls r0, r0, #0x04
	ldr r1, _0819A7E8 @ =0x03001B5A
	adds r0, r0, r1
	strh r4, [r0, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.align 2, 0
_0819A7E8: .4byte 0x03001B5A
	thumb_func_start sub_819A7EC
sub_819A7EC: @ 0x0819A7EC
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0
	ldrb r0, [r6, #0x12]
	lsls r0, r0, #4
	ldr r1, _0819A830 @ =0x03001B50
	adds r4, r0, r1
	movs r7, #0
	strb r7, [r4]
	ldrb r0, [r6, #0xc]
	ldrb r1, [r6, #0xb]
	bl sub_819A8EC
	adds r5, r0, #0
	cmp r5, #0
	beq _0819A82A
	adds r0, r6, #0
	bl sub_819A79C
	ldrh r0, [r5, #2]
	strh r0, [r4, #2]
	ldrb r0, [r5, #4]
	strb r0, [r4, #0xc]
	ldrb r0, [r5, #5]
	strb r0, [r4, #0xd]
	ldrb r0, [r5, #6]
	strb r0, [r4, #0xe]
	ldrb r0, [r5, #7]
	strb r0, [r4, #0xf]
	str r7, [r4, #4]
	movs r0, #0x80
	strb r0, [r4]
_0819A82A:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.align 2, 0
_0819A830: .4byte 0x03001B50
	thumb_func_start sub_819A834
sub_819A834:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	ldrb r1, [r5, #0x0E]
	movs r0, #0x0E
	ldrsb r0, [r5, r0]
	cmp r0, #0x00
	blt _0819A848
	movs r7, #0x7F
	ldrb r6, [r5, #0x0E]
	b _0819A852
_0819A848:
	movs r0, #0xFF
	subs r0, r0, r1
	lsls r0, r0, #0x18
	lsrs r7, r0, #0x18
	movs r6, #0x7F
_0819A852:
	ldrb r4, [r5, #0x0D]
	ldrh r1, [r5, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _0819A876
	adds r0, r5, #0x0
	bl sub_819A6EC
	adds r4, r4, r0
	cmp r4, #0x00
	bge _0819A870
	movs r4, #0x00
	b _0819A876
_0819A870:
	cmp r4, #0xFF
	ble _0819A876
	movs r4, #0xFF
_0819A876:
	ldr r0, _0819A8B8 @ =0x03007FF0
	ldr r1, [r0, #0x00]
	ldrb r0, [r5, #0x13]
	lsls r0, r0, #0x01
	movs r2, #0x93
	lsls r2, r2, #0x03
	adds r1, r1, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	lsrs r0, r0, #0x08
	adds r0, #0x01
	muls r0, r4
	asrs r4, r0, #0x08
	adds r0, r4, #0x1
	adds r1, r7, #0x0
	muls r1, r0
	asrs r1, r1, #0x08
	adds r2, r6, #0x0
	muls r2, r0
	asrs r2, r2, #0x08
	ldr r3, _0819A8BC @ =0x03001B50
	ldrb r0, [r5, #0x12]
	lsls r0, r0, #0x04
	adds r0, r0, r3
	strb r1, [r0, #0x08]
	ldrb r0, [r5, #0x12]
	lsls r0, r0, #0x04
	adds r0, r0, r3
	strb r2, [r0, #0x09]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.align 2, 0
_0819A8B8: .4byte 0x03007FF0
_0819A8BC: .4byte 0x03001B50
	thumb_func_start sub_819A8C0
sub_819A8C0: @ 0x0819A8C0
	ldr r2, _0819A8D4 @ =0x03001B50
	ldrb r1, [r0, #0x12]
	lsls r1, r1, #4
	adds r1, r1, r2
	ldrb r2, [r1]
	movs r0, #0x40
	orrs r0, r2
	strb r0, [r1]
	bx lr
	.align 2, 0
_0819A8D4: .4byte 0x03001B50
	thumb_func_start sub_819A8D8
sub_819A8D8: @ 0x0819A8D8
	push {r4, lr}
	adds r4, r0, #0
	bl sub_819A79C
	adds r0, r4, #0
	bl sub_819A834
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_819A8EC
sub_819A8EC:
	push {lr}
	adds r3, r1, #0x0
	ldr r2, _0819A918 @ =dInstruments
	lsls r1, r0, #0x01
	adds r1, r1, r2
	ldrh r1, [r1, #0x00]
	adds r1, r1, r2
	adds r0, #0x01
	lsls r0, r0, #0x01
	adds r0, r0, r2
	ldrh r0, [r0, #0x00]
	adds r2, r0, r2
	cmp r1, r2
	beq _0819A922
_0819A908:
	ldrb r0, [r1, #0x00]
	cmp r0, r3
	bgt _0819A91C
	ldrb r0, [r1, #0x01]
	cmp r0, r3
	blt _0819A91C
	adds r0, r1, #0x0
	b _0819A924
_0819A918: .4byte dInstruments
_0819A91C:
	adds r1, #0x08
	cmp r1, r2
	bne _0819A908
_0819A922:
	movs r0, #0x00
_0819A924:
	pop {r1}
	bx r1
	thumb_func_start SoundPsgInit
SoundPsgInit:
	ldr r1, _0819A958 @ =0x04000080
	movs r0, #0x77
	strb r0, [r1, #0x00]
	adds r1, #0x04
	movs r0, #0x8F
	strb r0, [r1, #0x00]
	ldr r2, _0819A95C @ =0x04000082
	ldrh r1, [r2, #0x00]
	ldr r0, _0819A960 @ =0x0000FFFC
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strh r0, [r2, #0x00]
	ldr r1, _0819A964 @ =0x04000065
	movs r0, #0x80
	strb r0, [r1, #0x00]
	ldr r0, _0819A968 @ =0x03007FF0
	ldr r0, [r0, #0x00]
	movs r1, #0x9F
	lsls r1, r1, #0x03
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	bx lr
_0819A958: .4byte 0x04000080
_0819A95C: .4byte 0x04000082
_0819A960: .4byte 0x0000FFFC
_0819A964: .4byte 0x04000065
_0819A968: .4byte 0x03007FF0
	thumb_func_start sub_819A96C
sub_819A96C:
	push {r4, lr}
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x18
	movs r1, #0xFF
	lsls r1, r1, #0x10
	ands r1, r0
	lsrs r4, r1, #0x10
	subs r3, #0x24
	cmp r3, #0x00
	blt _0819A9AC
	ldr r2, _0819A9A8 @ =0x0821C9A8
	lsls r0, r3, #0x01
	adds r0, r0, r2
	ldrh r1, [r0, #0x00]
	adds r0, r3, #0x1
	lsls r0, r0, #0x01
	adds r0, r0, r2
	ldrh r0, [r0, #0x00]
	subs r0, r0, r1
	muls r0, r4
	lsrs r0, r0, #0x08
	adds r1, r1, r0
	movs r2, #0x80
	lsls r2, r2, #0x04
	adds r0, r2, #0x0
	subs r0, r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	b _0819A9AE
	.align 2, 0
_0819A9A8: .4byte 0x0821C9A8
_0819A9AC:
	movs r0, #0x00
_0819A9AE:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_819A9B4
sub_819A9B4:
	push {lr}
	adds r1, r0, #0x0
	cmp r1, #0x14
	bgt _0819A9C0
	movs r0, #0xD7
	b _0819A9D6
_0819A9C0:
	cmp r1, #0x50
	bgt _0819A9D4
	ldr r0, _0819A9D0 @ =0x0821CA74
	subs r1, #0x15
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	b _0819A9D6
	.align 2, 0
_0819A9D0: .4byte 0x0821CA74
_0819A9D4:
	movs r0, #0x00
_0819A9D6:
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819A9DC
sub_819A9DC:
	lsls r0, r0, #0x04
	ldr r1, _0819AA2C @ =dWavePatterns
	adds r0, r0, r1
	ldr r3, _0819AA30 @ =0x04000070
	movs r1, #0xC0
	strb r1, [r3, #0x00]
	ldr r1, _0819AA34 @ =0x04000090
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x02
	adds r1, #0x02
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r1, #0x02
	ldrh r0, [r0, #0x02]
	strh r0, [r1, #0x00]
	movs r0, #0x80
	strb r0, [r3, #0x00]
	bx lr
	.align 2, 0
_0819AA2C: .4byte dWavePatterns
_0819AA30: .4byte 0x04000070
_0819AA34: .4byte 0x04000090
	thumb_func_start sub_819AA38
sub_819AA38:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldrb r0, [r5, #0x0B]
	lsls r4, r0, #0x08
	movs r1, #0x10
	ldrsb r1, [r5, r1]
	ldrb r0, [r5, #0x0F]
	muls r0, r1
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	movs r0, #0x11
	ldrsb r0, [r5, r0]
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	ldrh r1, [r5, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819AA70
	adds r0, r5, #0x0
	bl sub_819A770
	adds r0, r4, r0
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
_0819AA70:
	adds r0, r4, #0x0
	bl sub_819A96C
	ldr r1, _0819AA98 @ =0x03007FF0
	ldr r3, [r1, #0x00]
	ldrb r1, [r5, #0x12]
	movs r2, #0x03
	ands r2, r1
	lsls r1, r2, #0x01
	adds r1, r1, r2
	lsls r1, r1, #0x02
	adds r3, r3, r1
	movs r1, #0x9A
	lsls r1, r1, #0x03
	adds r3, r3, r1
	strh r0, [r3, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.align 2, 0
_0819AA98: .4byte 0x03007FF0
	thumb_func_start sub_819AA9C
sub_819AA9C: @ 0x0819AA9C
	push {lr}
	ldrb r0, [r0, #0xb]
	bl sub_819A9B4
	ldr r1, _0819AAB8 @ =0x03007FF0
	ldr r1, [r1]
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	ldr r2, _0819AABC @ =0x000004F4
	adds r1, r1, r2
	strh r0, [r1]
	pop {r0}
	bx r0
	.align 2, 0
_0819AAB8: .4byte 0x03007FF0
_0819AABC: .4byte 0x000004F4
	thumb_func_start sub_819AAC0
sub_819AAC0: @ 0x0819AAC0
	ldr r1, _0819AADC @ =0x03007FF0
	ldr r2, [r1]
	ldrb r0, [r0, #0x12]
	movs r1, #3
	ands r1, r0
	lsls r0, r1, #1
	adds r0, r0, r1
	lsls r0, r0, #2
	adds r2, r2, r0
	ldr r0, _0819AAE0 @ =0x000004CF
	adds r2, r2, r0
	movs r0, #5
	strb r0, [r2]
	bx lr
	.align 2, 0
_0819AADC: .4byte 0x03007FF0
_0819AAE0: .4byte 0x000004CF
	thumb_func_start sub_819AAE4
sub_819AAE4: @ 0x0819AAE4
	push {r4, lr}
	adds r4, r0, #0
	ldrb r0, [r4, #0xc]
	ldrb r1, [r4, #0xb]
	bl sub_819A8EC
	adds r3, r0, #0
	cmp r3, #0
	beq _0819AB26
	ldr r2, _0819AB2C @ =0x03007FF0
	ldrb r0, [r4, #0x12]
	movs r1, #3
	ands r1, r0
	lsls r0, r1, #1
	adds r0, r0, r1
	lsls r0, r0, #2
	movs r1, #0x99
	lsls r1, r1, #3
	adds r0, r0, r1
	ldr r1, [r2]
	adds r1, r1, r0
	ldrb r0, [r3, #4]
	strb r0, [r1]
	ldrb r0, [r3, #5]
	strb r0, [r1, #1]
	ldrb r0, [r3, #6]
	strb r0, [r1, #2]
	ldrb r0, [r3, #7]
	strb r0, [r1, #3]
	ldrh r0, [r3, #2]
	strb r0, [r1, #6]
	movs r0, #1
	strb r0, [r1, #7]
_0819AB26:
	pop {r4}
	pop {r0}
	bx r0
	.align 2, 0
_0819AB2C: .4byte 0x03007FF0
	thumb_func_start sub_819AB30
sub_819AB30: @ 0x0819AB30
	push {r4, lr}
	ldrb r2, [r0, #0xc]
	ldrb r1, [r0, #0xb]
	adds r0, r2, #0
	bl sub_819A8EC
	adds r1, r0, #0
	cmp r1, #0
	beq _0819AB6A
	ldr r4, _0819AB70 @ =0x03007FF0
	ldr r0, [r4]
	movs r3, #0x9f
	lsls r3, r3, #3
	adds r2, r0, r3
	ldrh r1, [r1, #2]
	ldrb r0, [r2]
	cmp r0, r1
	beq _0819AB60
	strb r1, [r2]
	ldr r0, [r4]
	adds r0, r0, r3
	ldrb r0, [r0]
	bl sub_819A9DC
_0819AB60:
	ldr r0, [r4]
	ldr r1, _0819AB74 @ =0x000004E7
	adds r0, r0, r1
	movs r1, #1
	strb r1, [r0]
_0819AB6A:
	pop {r4}
	pop {r0}
	bx r0
	.align 2, 0
_0819AB70: .4byte 0x03007FF0
_0819AB74: .4byte 0x000004E7
	thumb_func_start sub_819AB78
sub_819AB78:
	push {r4, r5, r6, lr}
	ldrb r1, [r0, #0x12]
	movs r2, #0x03
	ands r2, r1
	movs r1, #0x80
	lsls r1, r1, #0x11
	lsls r1, r2
	lsrs r3, r1, #0x18
	ldr r5, _0819ABB4 @ =0x04000081
	ldrb r2, [r5, #0x00]
	lsls r4, r3, #0x04
	adds r1, r3, #0x0
	orrs r1, r4
	adds r6, r2, #0x0
	bics r6, r1
	adds r1, r6, #0x0
	ldrb r0, [r0, #0x0E]
	cmp r0, #0x80
	bhi _0819ABA0
	orrs r1, r3
_0819ABA0:
	cmp r0, #0x7E
	bls _0819ABAA
	orrs r1, r4
	lsls r0, r1, #0x18
	lsrs r1, r0, #0x18
_0819ABAA:
	strb r1, [r5, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.align 2, 0
_0819ABB4: .4byte 0x04000081
	thumb_func_start sub_819ABB8
sub_819ABB8:
	push {r4, lr}
	ldr r1, _0819ABF0 @ =0x03007FF0
	ldr r3, [r1, #0x00]
	ldrb r2, [r0, #0x12]
	movs r1, #0x03
	ands r1, r2
	lsls r2, r1, #0x01
	adds r2, r2, r1
	lsls r2, r2, #0x02
	adds r2, r3, r2
	ldrb r1, [r0, #0x13]
	lsls r1, r1, #0x01
	movs r4, #0x93
	lsls r4, r4, #0x03
	adds r3, r3, r4
	adds r3, r3, r1
	ldrh r1, [r3, #0x00]
	lsrs r1, r1, #0x08
	adds r1, #0x01
	ldrb r0, [r0, #0x0D]
	muls r0, r1
	asrs r0, r0, #0x0C
	ldr r1, _0819ABF4 @ =0x000004CC
	adds r2, r2, r1
	strb r0, [r2, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_0819ABF0: .4byte 0x03007FF0
_0819ABF4: .4byte 0x000004CC
	thumb_func_start sub_819ABF8
sub_819ABF8: @ 0x0819ABF8
	push {r4, lr}
	adds r4, r0, #0
	bl sub_819AA38
	adds r0, r4, #0
	bl sub_819ABB8
	adds r0, r4, #0
	bl sub_819AB78
	pop {r4}
	pop {r0}
	bx r0
	.align 2, 0
	thumb_func_start sub_819AC14
sub_819AC14:
	push {r4, lr}
	ldr r1, _0819AC38 @ =0x03007FF0
	ldr r2, [r1, #0x00]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x02
	adds r2, r2, r1
	ldr r1, _0819AC3C @ =0x000004D2
	adds r0, r2, r1
	ldrb r3, [r0, #0x00]
	lsrs r4, r3, #0x04
	movs r0, #0x0F
	ands r0, r3
	cmp r0, #0x00
	bne _0819AC40
	adds r0, r4, #0x0
	b _0819AC7A
	.align 2, 0
_0819AC38: .4byte 0x03007FF0
_0819AC3C: .4byte 0x000004D2
_0819AC40:
	movs r1, #0x07
	ands r1, r3
	movs r0, #0x08
	ands r3, r0
	cmp r3, #0x00
	beq _0819AC64
	ldr r3, _0819AC60 @ =0x000004CD
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	bl __divsi3
	adds r4, r4, r0
	cmp r4, #0x0F
	ble _0819AC76
	movs r4, #0x0F
	b _0819AC76
_0819AC60: .4byte 0x000004CD
_0819AC64:
	ldr r3, _0819AC80 @ =0x000004CD
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	bl __divsi3
	subs r4, r4, r0
	cmp r4, #0x00
	bge _0819AC76
	movs r4, #0x00
_0819AC76:
	lsls r0, r4, #0x18
	lsrs r0, r0, #0x18
_0819AC7A:
	pop {r4}
	pop {r1}
	bx r1
_0819AC80: .4byte 0x000004CD
	thumb_func_start sub_819AC84
sub_819AC84: @ 0x0819AC84
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	sub sp, #0x30
	adds r6, r0, #0
	mov r1, sp
	ldr r0, _0819ACF0 @ =0x0821CB20
	ldm r0!, {r2, r3, r4}
	stm r1!, {r2, r3, r4}
	ldr r0, [r0]
	str r0, [r1]
	add r3, sp, #0x10
	adds r1, r3, #0
	ldr r0, _0819ACF4 @ =0x0821CB30
	ldm r0!, {r2, r5, r7}
	stm r1!, {r2, r5, r7}
	ldr r0, [r0]
	str r0, [r1]
	add r2, sp, #0x20
	adds r1, r2, #0
	ldr r0, _0819ACF8 @ =0x0821CB40
	ldm r0!, {r4, r5, r7}
	stm r1!, {r4, r5, r7}
	ldr r0, [r0]
	str r0, [r1]
	ldr r1, _0819ACFC @ =0x03007FF0
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	movs r4, #0x99
	lsls r4, r4, #3
	adds r0, r0, r4
	ldr r1, [r1]
	adds r5, r1, r0
	ldrb r0, [r5, #0xa]
	adds r7, r3, #0
	mov r8, r2
	cmp r0, #0
	beq _0819ACDE
	ldrb r1, [r5, #5]
	adds r0, r1, #0
	cmp r0, #0xff
	beq _0819ACDE
	adds r0, r1, #1
	strb r0, [r5, #5]
_0819ACDE:
	ldrb r0, [r5, #7]
	cmp r0, #6
	bls _0819ACE6
	b _0819AF0C
_0819ACE6:
	lsls r0, r0, #2
	ldr r1, _0819AD00 @ =_0819AD04
	adds r0, r0, r1
	ldr r0, [r0]
	mov pc, r0
	.align 2, 0
_0819ACF0: .4byte 0x0821CB20
_0819ACF4: .4byte 0x0821CB30
_0819ACF8: .4byte 0x0821CB40
_0819ACFC: .4byte 0x03007FF0
_0819AD00: .4byte _0819AD04
_0819AD04: @ jump table
	.4byte _0819AF0C @ case 0
	.4byte _0819AD20 @ case 1
	.4byte _0819AD7C @ case 2
	.4byte _0819AE04 @ case 3
	.4byte _0819AEDE @ case 4
	.4byte _0819AE6C @ case 5
	.4byte _0819AED0 @ case 6
_0819AD20:
	ldrb r0, [r5, #7]
	adds r0, #1
	strb r0, [r5, #7]
	ldrb r0, [r5]
	cmp r0, #0xff
	beq _0819ADAC
	movs r0, #0
	strb r0, [r5, #5]
	lsls r2, r6, #2
	adds r0, r7, r2
	ldr r3, [r0]
	ldrb r1, [r5]
	movs r0, #0xff
	subs r0, r0, r1
	asrs r0, r0, #5
	movs r1, #8
	orrs r0, r1
	strb r0, [r5, #0xa]
	movs r1, #0xff
	ands r0, r1
	strb r0, [r3]
	mov r7, sp
	adds r0, r7, r2
	ldr r3, [r0]
	ldr r0, _0819AD78 @ =0x03007FF0
	ldr r0, [r0]
	movs r1, #0x9a
	lsls r1, r1, #3
	adds r0, r0, r1
	ldrh r0, [r0]
	movs r4, #0x80
	lsls r4, r4, #8
	adds r1, r4, #0
	orrs r0, r1
	strh r0, [r3]
	add r2, r8
	ldr r2, [r2]
	cmp r2, #0
	bne _0819AD70
	b _0819AF0C
_0819AD70:
	ldrb r0, [r5, #6]
	lsls r0, r0, #6
	strb r0, [r2]
	b _0819AF0C
	.align 2, 0
_0819AD78: .4byte 0x03007FF0
_0819AD7C:
	adds r0, r6, #0
	bl sub_819AC14
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldrb r0, [r5, #4]
	cmp r4, r0
	bhs _0819ADAC
	lsls r0, r6, #2
	add r0, sp
	ldr r2, [r0]
	ldr r0, _0819ADA8 @ =0x03007FF0
	ldr r1, [r0]
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	adds r1, r1, r0
	movs r3, #0x9a
	lsls r3, r3, #3
	adds r1, r1, r3
	b _0819AEF6
	.align 2, 0
_0819ADA8: .4byte 0x03007FF0
_0819ADAC:
	movs r0, #0
	strb r0, [r5, #5]
	lsls r2, r6, #2
	adds r0, r7, r2
	ldr r3, [r0]
	ldrb r0, [r5, #1]
	movs r1, #0xff
	subs r1, r1, r0
	asrs r1, r1, #5
	ldrb r0, [r5, #4]
	lsls r0, r0, #4
	orrs r1, r0
	strb r1, [r5, #0xa]
	movs r0, #0xff
	ands r1, r0
	strb r1, [r3]
	mov r4, sp
	adds r0, r4, r2
	ldr r3, [r0]
	ldr r0, _0819AE00 @ =0x03007FF0
	ldr r1, [r0]
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	adds r1, r1, r0
	movs r7, #0x9a
	lsls r7, r7, #3
	adds r1, r1, r7
	ldrh r0, [r1]
	movs r4, #0x80
	lsls r4, r4, #8
	adds r1, r4, #0
	orrs r0, r1
	strh r0, [r3]
	add r2, r8
	ldr r2, [r2]
	cmp r2, #0
	beq _0819AEC4
	ldrb r0, [r5, #6]
	lsls r0, r0, #6
	strb r0, [r2]
	b _0819AEC4
	.align 2, 0
_0819AE00: .4byte 0x03007FF0
_0819AE04:
	adds r0, r6, #0
	bl sub_819AC14
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldrb r1, [r5, #4]
	ldrb r0, [r5, #2]
	muls r0, r1, r0
	lsrs r1, r0, #8
	cmp r4, r1
	bls _0819AE38
	lsls r0, r6, #2
	add r0, sp
	ldr r2, [r0]
	ldr r0, _0819AE34 @ =0x03007FF0
	ldr r1, [r0]
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	adds r1, r1, r0
	movs r5, #0x9a
	lsls r5, r5, #3
	adds r1, r1, r5
	b _0819AEF6
	.align 2, 0
_0819AE34: .4byte 0x03007FF0
_0819AE38:
	movs r0, #0
	strb r0, [r5, #5]
	lsls r3, r6, #2
	adds r0, r7, r3
	ldr r2, [r0]
	lsls r0, r1, #4
	strb r0, [r5, #0xa]
	movs r1, #0xff
	ands r0, r1
	strb r0, [r2]
	mov r7, sp
	adds r0, r7, r3
	ldr r2, [r0]
	ldr r0, _0819AE68 @ =0x03007FF0
	ldr r1, [r0]
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	adds r1, r1, r0
	movs r0, #0x9a
	lsls r0, r0, #3
	adds r1, r1, r0
	ldrh r0, [r1]
	b _0819AEBA
	.align 2, 0
_0819AE68: .4byte 0x03007FF0
_0819AE6C:
	adds r0, r6, #0
	bl sub_819AC14
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	movs r2, #0
	strb r2, [r5, #5]
	ldrb r1, [r5, #3]
	movs r0, #0xff
	subs r0, r0, r1
	asrs r1, r0, #5
	cmp r1, #0
	beq _0819AE8A
	cmp r4, #0
	bne _0819AE96
_0819AE8A:
	lsls r0, r6, #2
	adds r0, r7, r0
	ldr r0, [r0]
	strb r2, [r0]
	strb r2, [r5, #7]
	b _0819AF0C
_0819AE96:
	lsls r2, r6, #2
	adds r0, r7, r2
	ldr r3, [r0]
	lsls r0, r4, #4
	orrs r0, r1
	strb r0, [r5, #0xa]
	movs r1, #0xff
	ands r0, r1
	strb r0, [r3]
	mov r7, sp
	adds r0, r7, r2
	ldr r2, [r0]
	ldr r0, _0819AECC @ =0x03007FF0
	ldr r0, [r0]
	movs r1, #0x9a
	lsls r1, r1, #3
	adds r0, r0, r1
	ldrh r0, [r0]
_0819AEBA:
	movs r3, #0x80
	lsls r3, r3, #8
	adds r1, r3, #0
	orrs r0, r1
	strh r0, [r2]
_0819AEC4:
	ldrb r0, [r5, #7]
	adds r0, #1
	strb r0, [r5, #7]
	b _0819AF0C
	.align 2, 0
_0819AECC: .4byte 0x03007FF0
_0819AED0:
	adds r0, r6, #0
	bl sub_819AC14
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0
	beq _0819AF00
_0819AEDE:
	lsls r0, r6, #2
	add r0, sp
	ldr r2, [r0]
	ldr r0, _0819AEFC @ =0x03007FF0
	ldr r1, [r0]
	lsls r0, r6, #1
	adds r0, r0, r6
	lsls r0, r0, #2
	adds r1, r1, r0
	movs r4, #0x9a
	lsls r4, r4, #3
	adds r1, r1, r4
_0819AEF6:
	ldrh r0, [r1]
	strh r0, [r2]
	b _0819AF0C
	.align 2, 0
_0819AEFC: .4byte 0x03007FF0
_0819AF00:
	lsls r0, r6, #2
	adds r0, r7, r0
	ldr r0, [r0]
	strb r4, [r5, #0xa]
	strb r4, [r0]
	strb r4, [r5, #7]
_0819AF0C:
	add sp, #0x30
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_819AF18
sub_819AF18:
	push {r4, lr}
	ldr r0, _0819AF38 @ =0x03007FF0
	ldr r0, [r0, #0x00]
	movs r1, #0x9C
	lsls r1, r1, #0x03
	adds r3, r0, r1
	ldrb r0, [r3, #0x07]
	cmp r0, #0x01
	beq _0819AF3C
	cmp r0, #0x01
	ble _0819AF7E
	cmp r0, #0x02
	beq _0819AF68
	cmp r0, #0x05
	beq _0819AF74
	b _0819AF7E
_0819AF38: .4byte 0x03007FF0
_0819AF3C:
	ldr r2, _0819AF60 @ =0x04000074
	ldrh r0, [r3, #0x08]
	movs r4, #0x80
	lsls r4, r4, #0x08
	adds r1, r4, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	subs r2, #0x02
	ldr r1, _0819AF64 @ =0x0821CB50
	ldrb r0, [r3, #0x04]
	lsrs r0, r0, #0x02
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x08
	strh r0, [r2, #0x00]
	ldrb r0, [r3, #0x07]
	adds r0, #0x01
	b _0819AF7C
_0819AF60: .4byte 0x04000074
_0819AF64: .4byte 0x0821CB50
_0819AF68:
	ldr r1, _0819AF70 @ =0x04000074
	ldrh r0, [r3, #0x08]
	strh r0, [r1, #0x00]
	b _0819AF7E
_0819AF70: .4byte 0x04000074
_0819AF74:
	ldr r0, _0819AF84 @ =0x04000073
	movs r1, #0x00
	strb r1, [r0, #0x00]
	movs r0, #0x00
_0819AF7C:
	strb r0, [r3, #0x07]
_0819AF7E:
	pop {r4}
	pop {r0}
	bx r0
_0819AF84: .4byte 0x04000073
	thumb_func_start sub_819AF88
sub_819AF88:
	push {lr}
	movs r0, #0x00
	bl sub_819AC84
	movs r0, #0x01
	bl sub_819AC84
	bl sub_819AF18
	movs r0, #0x03
	bl sub_819AC84
	pop {r0}
	bx r0
	thumb_func_start nullsub_7
nullsub_7: @ 0819AFA4
	bx lr
	.align 2, 0
	thumb_func_start SoundInit
SoundInit:
	push {r4, r5, r6, lr}
	ldr r4, _0819B02C @ =0x03007FF0
	str r0, [r4, #0x00]
	bl SoundPsgInit
	ldr r0, [r4, #0x00]
	ldr r1, _0819B030 @ =0x00000492
	adds r2, r0, r1
	movs r3, #0x00
	movs r1, #0x00
	strh r1, [r2, #0x00]
	movs r2, #0x92
	lsls r2, r2, #0x03
	adds r0, r0, r2
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _0819B034 @ =0x00000494
	adds r0, r0, r1
	movs r1, #0x01
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r2, #0x05
	adds r0, r0, r2
	strb r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _0819B038 @ =0x00000496
	adds r0, r0, r1
	strb r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r2, #0x0F
	adds r0, r0, r2
	movs r1, #0x4B
	str r1, [r0, #0x00]
	movs r3, #0x00
	movs r6, #0x00
_0819AFEE:
	ldr r0, [r4, #0x00]
	lsls r2, r3, #0x01
	movs r1, #0x93
	lsls r1, r1, #0x03
	adds r0, r0, r1
	adds r0, r0, r2
	ldr r1, _0819B03C @ =0x0000FFFF
	strh r1, [r0, #0x00]
	movs r1, #0x00
	adds r5, r3, #0x1
	adds r2, r2, r3
	lsls r2, r2, #0x07
_0819B006:
	ldr r0, [r4, #0x00]
	adds r0, r0, r2
	strh r6, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r0, r0, r2
	strb r1, [r0, #0x12]
	ldr r0, [r4, #0x00]
	adds r0, r0, r2
	strb r3, [r0, #0x13]
	adds r2, #0x20
	adds r1, #0x01
	cmp r1, #0x0B
	ble _0819B006
	adds r3, r5, #0x0
	cmp r3, #0x02
	ble _0819AFEE
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0819B02C: .4byte 0x03007FF0
_0819B030: .4byte 0x00000492
_0819B034: .4byte 0x00000494
_0819B038: .4byte 0x00000496
_0819B03C: .4byte 0x0000FFFF
	thumb_func_start SoundTrackInit
SoundTrackInit:
	push {r4, lr}
	movs r3, #0x00
	movs r4, #0x00
	movs r2, #0x83
	strh r2, [r0, #0x00]
	str r1, [r0, #0x04]
	strh r4, [r0, #0x08]
	movs r1, #0x78
	strb r1, [r0, #0x02]
	strb r3, [r0, #0x03]
	strb r3, [r0, #0x0C]
	movs r1, #0x7F
	strb r1, [r0, #0x0E]
	movs r1, #0x01
	strb r1, [r0, #0x0A]
	movs r1, #0xC8
	strb r1, [r0, #0x0D]
	strb r3, [r0, #0x10]
	movs r1, #0x02
	strb r1, [r0, #0x0F]
	strb r3, [r0, #0x11]
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_819B070
sub_819B070:
	push {r4, lr}
	adds r4, r1, #0x0
	ldrh r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0819B0A0
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0819B098
	ldr r1, _0819B0A8 @ =0x08A80688
	ldrb r0, [r4, #0x12]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x14]
	adds r0, r4, #0x0
	bl _call_via_r1
_0819B098:
	ldrh r0, [r4, #0x00]
	movs r1, #0x02
	orrs r0, r1
	strh r0, [r4, #0x00]
_0819B0A0:
	pop {r4}
	pop {r0}
	bx r0
	.align 2, 0
_0819B0A8: .4byte 0x08A80688
	thumb_func_start sub_819B0AC
sub_819B0AC:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	movs r5, #0x00
	ldr r0, _0819B0F0 @ =0x03007FF0
	lsls r1, r6, #0x01
	adds r1, r1, r6
	lsls r1, r1, #0x07
	ldr r0, [r0, #0x00]
	adds r4, r0, r1
_0819B0BE:
	ldrh r1, [r4, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819B0D0
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_819B070
_0819B0D0:
	adds r5, #0x01
	adds r4, #0x20
	cmp r5, #0x0B
	ble _0819B0BE
	ldr r0, _0819B0F0 @ =0x03007FF0
	ldr r1, [r0, #0x00]
	ldr r0, _0819B0F4 @ =0x00000494
	adds r1, r1, r0
	adds r1, r1, r6
	ldrb r2, [r1, #0x00]
	movs r0, #0xFE
	ands r0, r2
	strb r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0819B0F0: .4byte 0x03007FF0
_0819B0F4: .4byte 0x00000494
	thumb_func_start sub_819B0F8
sub_819B0F8:
	ldr r2, _0819B108 @ =0x03007FF0
	ldr r2, [r2, #0x00]
	lsls r0, r0, #0x02
	ldr r3, _0819B10C @ =0x000004A4
	adds r2, r2, r3
	adds r2, r2, r0
	str r1, [r2, #0x00]
	bx lr
_0819B108: .4byte 0x03007FF0
_0819B10C: .4byte 0x000004A4
	thumb_func_start sub_819B110
sub_819B110:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	bl sub_819B0AC
	adds r0, r4, #0x0
	movs r1, #0x4B
	bl sub_819B0F8
	ldr r6, _0819B178 @ =0x03007FF0
	ldr r1, [r6, #0x00]
	ldr r3, _0819B17C @ =0x00000494
	adds r1, r1, r3
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	movs r0, #0x01
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r6, #0x00]
	adds r1, r1, r3
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	movs r0, #0xFD
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, _0819B180 @ =dSongs
	lsls r5, r5, #0x02
	adds r5, r5, r0
	ldr r5, [r5, #0x00]
	mov r8, r5
	lsls r0, r4, #0x01
	adds r0, r0, r4
	lsls r0, r0, #0x07
	ldr r1, [r6, #0x00]
	adds r4, r1, r0
	ldrh r6, [r5, #0x00]
	adds r5, #0x02
	movs r7, #0x0B
_0819B160:
	movs r0, #0x01
	ands r0, r6
	cmp r0, #0x00
	beq _0819B184
	ldrh r1, [r5, #0x00]
	add r1, r8
	adds r5, #0x02
	adds r0, r4, #0x0
	bl SoundTrackInit
	b _0819B186
	.align 2, 0
_0819B178: .4byte 0x03007FF0
_0819B17C: .4byte 0x00000494
_0819B180: .4byte dSongs
_0819B184:
	strh r0, [r4, #0x00]
_0819B186:
	adds r4, #0x20
	lsrs r6, r6, #0x01
	subs r7, #0x01
	cmp r7, #0x00
	bge _0819B160
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.align 2, 0
	thumb_func_start sub_819B19C
sub_819B19C:
	ldr r1, _0819B1B0 @ =0x03007FF0
	ldr r1, [r1, #0x00]
	ldr r2, _0819B1B4 @ =0x00000494
	adds r1, r1, r2
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x01
	orrs r0, r2
	strb r0, [r1, #0x00]
	bx lr
_0819B1B0: .4byte 0x03007FF0
_0819B1B4: .4byte 0x00000494
	thumb_func_start sub_819B1B8
sub_819B1B8:
	push {r4, r5, r6, r7, lr}
	adds r3, r0, #0x0
	ldr r5, _0819B220 @ =0x03007FF0
	ldr r2, [r5, #0x00]
	lsls r6, r3, #0x01
	movs r0, #0x93
	lsls r0, r0, #0x03
	adds r2, r2, r0
	adds r2, r2, r6
	lsls r0, r1, #0x08
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, _0819B224 @ =0x00000494
	adds r0, r0, r1
	adds r0, r0, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819B21A
	movs r4, #0x00
	adds r7, r5, #0x0
	adds r0, r6, r3
	lsls r5, r0, #0x07
_0819B1EA:
	ldr r0, [r7, #0x00]
	adds r0, r0, r5
	lsls r1, r4, #0x05
	adds r2, r0, r1
	ldrh r1, [r2, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819B214
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0819B214
	ldr r1, _0819B228 @ =0x08A80688
	lsls r0, r4, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x08]
	adds r0, r2, #0x0
	bl _call_via_r1
_0819B214:
	adds r4, #0x01
	cmp r4, #0x0B
	ble _0819B1EA
_0819B21A:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0819B220: .4byte 0x03007FF0
_0819B224: .4byte 0x00000494
_0819B228: .4byte 0x08A80688
	thumb_func_start sub_819B22C
sub_819B22C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r8, r0
	ldr r0, _0819B288 @ =dSoundEffects
	mov r2, r8
	lsls r1, r2, #0x02
	adds r1, r1, r0
	ldr r4, [r1, #0x00]
	mov r9, r4
	ldrh r5, [r4, #0x00]
	adds r4, #0x02
	ldr r0, _0819B28C @ =0x03007FF0
	ldr r6, [r0, #0x00]
	movs r7, #0x00
_0819B24C:
	movs r0, #0x01
	ands r0, r5
	cmp r0, #0x00
	beq _0819B272
	ldrh r1, [r4, #0x00]
	add r1, r9
	adds r4, #0x02
	adds r0, r6, #0x0
	bl SoundTrackInit
	ldr r0, _0819B28C @ =0x03007FF0
	ldr r0, [r0, #0x00]
	lsls r1, r7, #0x01
	movs r2, #0x96
	lsls r2, r2, #0x03
	adds r0, r0, r2
	adds r0, r0, r1
	mov r1, r8
	strh r1, [r0, #0x00]
_0819B272:
	adds r7, #0x01
	adds r6, #0x20
	lsrs r5, r5, #0x01
	cmp r7, #0x0B
	ble _0819B24C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0819B288: .4byte dSoundEffects
_0819B28C: .4byte 0x03007FF0
	thumb_func_start sub_819B290
sub_819B290:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	movs r5, #0x00
	ldr r0, _0819B2D8 @ =0x03007FF0
	ldr r4, [r0, #0x00]
	ldr r0, _0819B2DC @ =0x0000FFFE
	adds r7, r0, #0x0
_0819B29E:
	ldrh r1, [r4, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819B2CA
	ldr r0, _0819B2D8 @ =0x03007FF0
	ldr r0, [r0, #0x00]
	lsls r1, r5, #0x01
	movs r2, #0x96
	lsls r2, r2, #0x03
	adds r0, r0, r2
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	cmp r0, r6
	bne _0819B2CA
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_819B070
	ldrh r0, [r4, #0x00]
	ands r0, r7
	strh r0, [r4, #0x00]
_0819B2CA:
	adds r5, #0x01
	adds r4, #0x20
	cmp r5, #0x0B
	ble _0819B29E
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0819B2D8: .4byte 0x03007FF0
_0819B2DC: .4byte 0x0000FFFE
	thumb_func_start sub_819B2E0
sub_819B2E0:
	push {r4, r5, r6, lr}
	movs r5, #0x00
	ldr r0, _0819B314 @ =0x03007FF0
	ldr r4, [r0, #0x00]
	ldr r0, _0819B318 @ =0x0000FFFE
	adds r6, r0, #0x0
_0819B2EC:
	ldrh r1, [r4, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819B304
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_819B070
	ldrh r0, [r4, #0x00]
	ands r0, r6
	strh r0, [r4, #0x00]
_0819B304:
	adds r5, #0x01
	adds r4, #0x20
	cmp r5, #0x0B
	ble _0819B2EC
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.align 2, 0
_0819B314: .4byte 0x03007FF0
_0819B318: .4byte 0x0000FFFE
	thumb_func_start sub_819B31C
sub_819B31C: @ 0x0819B31C
	push {r4, lr}
	b _0819B3EE
_0819B320:
	ldr r1, [r3]
	adds r2, r1, r2
	movs r3, #0
	ldrsh r0, [r2, r3]
	lsls r0, r0, #1
	movs r4, #0x90
	lsls r4, r4, #3
	adds r1, r1, r4
	adds r1, r1, r0
	ldrh r3, [r1]
	ldrh r0, [r2]
	adds r0, #1
	movs r1, #7
	ands r0, r1
	strh r0, [r2]
	lsrs r0, r3, #0xc
	cmp r0, #9
	bhi _0819B3EE
	lsls r0, r0, #2
	ldr r1, _0819B350 @ =_0819B354
	adds r0, r0, r1
	ldr r0, [r0]
	mov pc, r0
	.align 2, 0
_0819B350: .4byte _0819B354
_0819B354: @ jump table
	.4byte _0819B37C @ case 0
	.4byte _0819B38E @ case 1
	.4byte _0819B39A @ case 2
	.4byte _0819B3EE @ case 3
	.4byte _0819B3EE @ case 4
	.4byte _0819B3B8 @ case 5
	.4byte _0819B3C8 @ case 6
	.4byte _0819B3D8 @ case 7
	.4byte _0819B3DE @ case 8
	.4byte _0819B3A6 @ case 9
_0819B37C:
	lsrs r0, r3, #8
	movs r1, #0xf
	ands r0, r1
	movs r1, #0xff
	ands r3, r1
	adds r1, r3, #0
	bl sub_819B110
	b _0819B3EE
_0819B38E:
	lsrs r0, r3, #8
	movs r1, #0xf
	ands r0, r1
	bl sub_819B0AC
	b _0819B3EE
_0819B39A:
	lsrs r0, r3, #8
	movs r1, #0xf
	ands r0, r1
	bl sub_819B19C
	b _0819B3EE
_0819B3A6:
	lsrs r0, r3, #8
	movs r1, #0xf
	ands r0, r1
	movs r1, #0xff
	ands r3, r1
	adds r1, r3, #0
	bl sub_819B1B8
	b _0819B3EE
_0819B3B8:
	ldr r0, _0819B3C4 @ =0x00000FFF
	ands r3, r0
	adds r0, r3, #0
	bl sub_819B22C
	b _0819B3EE
	.align 2, 0
_0819B3C4: .4byte 0x00000FFF
_0819B3C8:
	ldr r0, _0819B3D4 @ =0x00000FFF
	ands r3, r0
	adds r0, r3, #0
	bl sub_819B290
	b _0819B3EE
	.align 2, 0
_0819B3D4: .4byte 0x00000FFF
_0819B3D8:
	bl sub_819B2E0
	b _0819B3EE
_0819B3DE:
	lsrs r0, r3, #8
	movs r1, #0xf
	ands r0, r1
	movs r1, #0xff
	ands r3, r1
	adds r1, r3, #0
	bl sub_819B0F8
_0819B3EE:
	ldr r3, _0819B410 @ =0x03007FF0
	ldr r0, [r3]
	movs r2, #0x92
	lsls r2, r2, #3
	adds r1, r0, r2
	ldr r4, _0819B414 @ =0x00000492
	adds r0, r0, r4
	movs r4, #0
	ldrsh r1, [r1, r4]
	movs r4, #0
	ldrsh r0, [r0, r4]
	cmp r1, r0
	bne _0819B320
	pop {r4}
	pop {r0}
	bx r0
	.align 2, 0
_0819B410: .4byte 0x03007FF0
_0819B414: .4byte 0x00000492
	thumb_func_start sub_819B418
sub_819B418:
	push {r4, r5, lr}
	ldr r4, _0819B448 @ =0x03007FF0
	ldr r2, [r4, #0x00]
	ldr r3, _0819B44C @ =0x00000492
	adds r1, r2, r3
	movs r5, #0x00
	ldrsh r1, [r1, r5]
	lsls r1, r1, #0x01
	movs r5, #0x90
	lsls r5, r5, #0x03
	adds r2, r2, r5
	adds r2, r2, r1
	strh r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	adds r2, r2, r3
	ldrh r0, [r2, #0x00]
	adds r0, #0x01
	movs r1, #0x07
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x00
	pop {r4, r5}
	pop {r1}
	bx r1
_0819B448: .4byte 0x03007FF0
_0819B44C: .4byte 0x00000492
	thumb_func_start sub_819B450
sub_819B450: @ 0x0819B450
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r5, r0, #0
	adds r7, r1, #0
	adds r4, r2, #0
	ldrh r1, [r5]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0
	beq _0819B48C
	movs r0, #0x80
	lsls r0, r0, #1
	ands r0, r1
	cmp r0, #0
	beq _0819B478
	adds r0, r5, #0
	adds r1, r7, #0
	bl sub_819A72C
_0819B478:
	ldrh r1, [r5]
	movs r0, #0x80
	lsls r0, r0, #4
	ands r0, r1
	cmp r0, #0
	beq _0819B48C
	adds r0, r5, #0
	adds r1, r7, #0
	bl sub_819A6A8
_0819B48C:
	ldrb r1, [r5, #3]
	ldrb r0, [r5, #2]
	adds r1, r1, r0
	movs r0, #0
	mov r8, r0
	cmp r1, r4
	ble _0819B4A4
_0819B49A:
	movs r2, #1
	add r8, r2
	subs r1, r1, r4
	cmp r1, r4
	bgt _0819B49A
_0819B4A4:
	strb r1, [r5, #3]
	mov r0, r8
	cmp r0, #0
	bne _0819B4AE
	b _0819B85A
_0819B4AE:
	ldrb r0, [r5, #0xa]
	mov r1, r8
	subs r1, r1, r0
	mov r8, r1
	cmp r1, #0
	bge _0819B4C0
	rsbs r0, r1, #0
	strb r0, [r5, #0xa]
	b _0819B85A
_0819B4C0:
	ldrh r1, [r5]
	movs r0, #0xc0
	ands r0, r1
	cmp r0, #0x80
	bne _0819B4F8
	ldr r0, _0819B4F4 @ =0x0000FF3F
	ands r0, r1
	strh r0, [r5]
	ldr r1, [r7, #0x14]
	adds r0, r5, #0
	bl _call_via_r1
	ldrh r1, [r5]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0
	beq _0819B4F8
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	b _0819B77C
	.align 2, 0
_0819B4F4: .4byte 0x0000FF3F
_0819B4F8:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r1, [r5, #4]
	adds r0, r1, r0
	ldrb r6, [r0]
	adds r0, r6, #0
	subs r0, #0xe0
	adds r2, r1, #0
	cmp r0, #0x1f
	bhi _0819B5A0
	lsls r0, r0, #2
	ldr r1, _0819B51C @ =_0819B520
	adds r0, r0, r1
	ldr r0, [r0]
	mov pc, r0
	.align 2, 0
_0819B51C: .4byte _0819B520
_0819B520: @ jump table
	.4byte _0819B648 @ case 0
	.4byte _0819B678 @ case 1
	.4byte _0819B680 @ case 2
	.4byte _0819B68C @ case 3
	.4byte _0819B6BC @ case 4
	.4byte _0819B6CA @ case 5
	.4byte _0819B5A0 @ case 6
	.4byte _0819B5A0 @ case 7
	.4byte _0819B7A8 @ case 8
	.4byte _0819B7A8 @ case 9
	.4byte _0819B7A8 @ case 10
	.4byte _0819B7A8 @ case 11
	.4byte _0819B7F6 @ case 12
	.4byte _0819B7F6 @ case 13
	.4byte _0819B7F6 @ case 14
	.4byte _0819B7F6 @ case 15
	.4byte _0819B6D8 @ case 16
	.4byte _0819B700 @ case 17
	.4byte _0819B716 @ case 18
	.4byte _0819B72C @ case 19
	.4byte _0819B740 @ case 20
	.4byte _0819B754 @ case 21
	.4byte _0819B770 @ case 22
	.4byte _0819B4C0 @ case 23
	.4byte _0819B782 @ case 24
	.4byte _0819B6EC @ case 25
	.4byte _0819B5A0 @ case 26
	.4byte _0819B5A0 @ case 27
	.4byte _0819B5A0 @ case 28
	.4byte _0819B5A0 @ case 29
	.4byte _0819B5A0 @ case 30
	.4byte _0819B844 @ case 31
_0819B5A0:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, r2, r0
	ldrb r4, [r0]
	movs r0, #0x7f
	ands r0, r4
	strb r0, [r5, #0xb]
	ldrh r1, [r5]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0
	beq _0819B5D4
	ldr r1, [r7, #0x10]
	adds r0, r5, #0
	bl _call_via_r1
	ldrh r1, [r5]
	ldr r0, _0819B5D0 @ =0x0000FFBF
	ands r0, r1
	b _0819B60C
	.align 2, 0
_0819B5D0: .4byte 0x0000FFBF
_0819B5D4:
	movs r0, #0x80
	lsls r0, r0, #4
	ands r0, r1
	cmp r0, #0
	beq _0819B5E4
	adds r0, r5, #0
	bl sub_819A694
_0819B5E4:
	ldrh r1, [r5]
	movs r0, #0x80
	lsls r0, r0, #1
	ands r0, r1
	cmp r0, #0
	beq _0819B5F6
	adds r0, r5, #0
	bl sub_819A718
_0819B5F6:
	ldr r1, [r7, #0x10]
	adds r0, r5, #0
	bl _call_via_r1
	ldr r1, [r7]
	adds r0, r5, #0
	bl _call_via_r1
	ldrh r1, [r5]
	movs r0, #0x80
	orrs r0, r1
_0819B60C:
	strh r0, [r5]
	cmp r6, #0
	bne _0819B634
	ldrh r0, [r5]
	movs r1, #0x40
	orrs r1, r0
	strh r1, [r5]
	movs r0, #0x80
	ands r4, r0
	cmp r4, #0
	bne _0819B624
	b _0819B4F8
_0819B624:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	b _0819B77C
_0819B634:
	movs r0, #0x80
	ands r4, r0
	cmp r4, #0
	beq _0819B644
	ldrh r1, [r5]
	movs r0, #0x20
	orrs r0, r1
	strh r0, [r5]
_0819B644:
	strb r6, [r5, #0xa]
	b _0819B4AE
_0819B648:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r2, [r5, #4]
	adds r0, r2, r0
	ldrb r0, [r0]
	strb r0, [r5, #0x18]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r1, r2, r1
	ldrb r1, [r1]
	strb r1, [r5, #0x19]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r2, r2, r0
	ldrb r0, [r2]
	strb r0, [r5, #0x1a]
	b _0819B4F8
_0819B678:
	ldrh r1, [r5]
	movs r2, #0x80
	lsls r2, r2, #1
	b _0819B6C2
_0819B680:
	ldrh r1, [r5]
	ldr r0, _0819B688 @ =0x0000FEFF
	b _0819B6CE
	.align 2, 0
_0819B688: .4byte 0x0000FEFF
_0819B68C:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r2, [r5, #4]
	adds r0, r2, r0
	ldrb r0, [r0]
	strb r0, [r5, #0x14]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r1, r2, r1
	ldrb r1, [r1]
	strb r1, [r5, #0x15]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r2, r2, r0
	ldrb r0, [r2]
	strb r0, [r5, #0x16]
	b _0819B4F8
_0819B6BC:
	ldrh r1, [r5]
	movs r2, #0x80
	lsls r2, r2, #4
_0819B6C2:
	adds r0, r2, #0
	orrs r0, r1
	strh r0, [r5]
	b _0819B4F8
_0819B6CA:
	ldrh r1, [r5]
	ldr r0, _0819B6D4 @ =0x0000F7FF
_0819B6CE:
	ands r0, r1
	strh r0, [r5]
	b _0819B4F8
	.align 2, 0
_0819B6D4: .4byte 0x0000F7FF
_0819B6D8:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0xc]
	b _0819B4F8
_0819B6EC:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #2]
	b _0819B4F8
_0819B700:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0xd]
	ldr r1, [r7, #8]
	b _0819B768
_0819B716:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0xe]
	ldr r1, [r7, #0xc]
	b _0819B768
_0819B72C:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0x11]
	b _0819B4F8
_0819B740:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0xf]
	b _0819B766
_0819B754:
	ldrh r1, [r5, #8]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	ldr r0, [r5, #4]
	adds r0, r0, r1
	ldrb r0, [r0]
	strb r0, [r5, #0x10]
_0819B766:
	ldr r1, [r7, #0x10]
_0819B768:
	adds r0, r5, #0
	bl _call_via_r1
	b _0819B4F8
_0819B770:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, r2, r0
_0819B77C:
	ldrb r0, [r0]
	strb r0, [r5, #0xa]
	b _0819B4AE
_0819B782:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r2, [r5, #4]
	adds r0, r2, r0
	ldrb r4, [r0]
	adds r3, r1, #1
	strh r3, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r2, r2, r1
	ldrb r0, [r2]
	lsls r0, r0, #8
	orrs r4, r0
	adds r3, r3, r4
	strh r3, [r5, #8]
	b _0819B4F8
_0819B7A8:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r2, [r5, #4]
	adds r0, r2, r0
	ldrb r3, [r0]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r1, r2, r1
	ldrb r4, [r1]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r2, r2, r0
	ldrb r0, [r2]
	lsls r0, r0, #8
	orrs r4, r0
	movs r0, #3
	ands r6, r0
	adds r0, r5, #0
	adds r0, #0x1c
	adds r1, r0, r6
	ldrb r0, [r1]
	adds r0, #1
	strb r0, [r1]
	cmp r3, r0
	bge _0819B7F0
	ldrh r0, [r5, #8]
	adds r0, r0, r4
	strh r0, [r5, #8]
	b _0819B4F8
_0819B7F0:
	movs r0, #0
	strb r0, [r1]
	b _0819B4F8
_0819B7F6:
	ldrh r0, [r5, #8]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r2, [r5, #4]
	adds r0, r2, r0
	ldrb r3, [r0]
	adds r0, r1, #1
	strh r0, [r5, #8]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r1, r2, r1
	ldrb r4, [r1]
	adds r1, r0, #1
	strh r1, [r5, #8]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r2, r2, r0
	ldrb r0, [r2]
	lsls r0, r0, #8
	orrs r4, r0
	movs r0, #3
	ands r6, r0
	adds r0, r5, #0
	adds r0, #0x1c
	adds r2, r0, r6
	ldrb r0, [r2]
	adds r0, #1
	strb r0, [r2]
	cmp r3, r0
	bge _0819B838
	b _0819B4F8
_0819B838:
	ldrh r0, [r5, #8]
	adds r0, r0, r4
	movs r1, #0
	strh r0, [r5, #8]
	strb r1, [r2]
	b _0819B4F8
_0819B844:
	ldrh r1, [r5]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0
	beq _0819B856
	ldr r1, [r7, #0x14]
	adds r0, r5, #0
	bl _call_via_r1
_0819B856:
	movs r0, #0
	strh r0, [r5]
_0819B85A:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_819B864
sub_819B864:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	movs r0, #0x00
	mov r9, r0
	movs r2, #0x00
_0819B876:
	ldr r3, _0819B8D8 @ =0x03007FF0
	ldr r0, [r3, #0x00]
	ldr r1, _0819B8DC @ =0x00000494
	adds r0, r0, r1
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	adds r1, r2, #0x1
	str r1, [sp, #0x000]
	cmp r0, #0x00
	beq _0819B93A
	movs r6, #0x00
	lsls r0, r2, #0x01
	mov r8, r3
	lsls r7, r2, #0x02
	adds r0, r0, r2
	lsls r0, r0, #0x07
	mov r10, r0
_0819B89C:
	mov r1, r8
	ldr r0, [r1, #0x00]
	add r0, r10
	lsls r1, r6, #0x05
	adds r4, r0, r1
	ldrh r2, [r4, #0x00]
	movs r1, #0x01
	adds r0, r1, #0x0
	ands r0, r2
	cmp r0, #0x00
	beq _0819B934
	lsls r1, r6
	mov r0, r9
	ands r0, r1
	cmp r0, #0x00
	beq _0819B8E8
	movs r0, #0x02
	orrs r0, r2
	strh r0, [r4, #0x00]
	mov r1, r8
	ldr r0, [r1, #0x00]
	ldr r1, _0819B8E0 @ =0x000004A4
	adds r0, r0, r1
	adds r0, r0, r7
	ldr r2, [r0, #0x00]
	adds r0, r4, #0x0
	ldr r1, _0819B8E4 @ =0x0821CB54
	bl sub_819B450
	b _0819B934
_0819B8D8: .4byte 0x03007FF0
_0819B8DC: .4byte 0x00000494
_0819B8E0: .4byte 0x000004A4
_0819B8E4: .4byte 0x0821CB54
_0819B8E8:
	mov r0, r9
	orrs r0, r1
	mov r9, r0
	ldr r0, _0819B950 @ =0x08A80688
	lsls r1, r6, #0x02
	adds r1, r1, r0
	ldr r5, [r1, #0x00]
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	beq _0819B920
	ldr r1, _0819B954 @ =0x0000FFFD
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r4, #0x00]
	ldr r1, [r5, #0x18]
	adds r0, r4, #0x0
	bl _call_via_r1
	ldrh r1, [r4, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0819B920
	ldr r1, [r5, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r1
_0819B920:
	mov r1, r8
	ldr r0, [r1, #0x00]
	ldr r1, _0819B958 @ =0x000004A4
	adds r0, r0, r1
	adds r0, r0, r7
	ldr r2, [r0, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl sub_819B450
_0819B934:
	adds r6, #0x01
	cmp r6, #0x0B
	ble _0819B89C
_0819B93A:
	ldr r2, [sp, #0x000]
	cmp r2, #0x02
	ble _0819B876
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0819B950: .4byte 0x08A80688
_0819B954: .4byte 0x0000FFFD
_0819B958: .4byte 0x000004A4
	thumb_func_start sub_819B95C
sub_819B95C:
	push {lr}
	bl sub_819B31C
	bl sub_819B864
	bl sub_819AF88
	pop {r0}
	bx r0
	.align 2, 0
	thumb_func_start sub_819B970
sub_819B970:
	push {lr}
	lsls r0, r0, #0x08
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819B984
sub_819B984:
	push {lr}
	lsls r0, r0, #0x08
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r1, r2, #0x0
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
	thumb_func_start sub_819B99C
sub_819B99C:
	push {lr}
	lsls r0, r0, #0x08
	movs r2, #0x80
	lsls r2, r2, #0x06
	adds r1, r2, #0x0
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
	thumb_func_start sub_819B9B4
sub_819B9B4:
	push {lr}
	lsls r0, r0, #0x08
	ldr r3, _0819B9CC @ =0xFFFF9000
	adds r2, r3, #0x0
	orrs r0, r2
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
_0819B9CC: .4byte 0xFFFF9000
	thumb_func_start sub_819B9D0
sub_819B9D0:
	push {lr}
	movs r2, #0xA0
	lsls r2, r2, #0x07
	adds r1, r2, #0x0
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819B9E8
sub_819B9E8:
	push {lr}
	movs r2, #0xC0
	lsls r2, r2, #0x07
	adds r1, r2, #0x0
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819BA00
sub_819BA00:
	push {lr}
	movs r0, #0xE0
	lsls r0, r0, #0x07
	bl sub_819B418
	pop {r1}
	bx r1
	.align 2, 0
	thumb_func_start sub_819BA10
sub_819BA10:
	push {lr}
	lsls r0, r0, #0x08
	ldr r3, _0819BA28 @ =0xFFFF8000
	adds r2, r3, #0x0
	orrs r0, r2
	orrs r0, r1
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	bl sub_819B418
	pop {r1}
	bx r1
_0819BA28: .4byte 0xFFFF8000
	thumb_func_start SoundGetActivePlayers
SoundGetActivePlayers:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	movs r6, #0x00
	movs r3, #0x00
	ldr r0, _0819BA78 @ =0x03007FF0
	mov r9, r0
	ldr r1, [r0, #0x00]
	mov r12, r1
	ldr r0, _0819BA7C @ =0x00000494
	add r0, r12
	mov r10, r0
	movs r1, #0x01
	mov r8, r1
_0819BA4C:
	mov r1, r10
	adds r0, r1, r3
	ldrb r1, [r0, #0x00]
	mov r0, r8
	ands r0, r1
	adds r7, r3, #0x1
	cmp r0, #0x00
	beq _0819BAA6
	movs r4, #0x00
	lsls r2, r3, #0x01
	adds r0, r2, r3
	lsls r0, r0, #0x07
	add r0, r12
	ldrh r1, [r0, #0x00]
	mov r0, r8
	ands r0, r1
	adds r5, r2, #0x0
	cmp r0, #0x00
	beq _0819BA80
	mov r0, r8
	b _0819BAA2
	.align 2, 0
_0819BA78: .4byte 0x03007FF0
_0819BA7C: .4byte 0x00000494
_0819BA80:
	adds r4, #0x01
	cmp r4, #0x0B
	bgt _0819BAA6
	mov r0, r9
	ldr r2, [r0, #0x00]
	lsls r1, r4, #0x05
	adds r0, r5, r3
	lsls r0, r0, #0x07
	adds r1, r1, r0
	adds r2, r2, r1
	ldrh r1, [r2, #0x00]
	movs r2, #0x01
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0819BA80
	adds r0, r2, #0x0
_0819BAA2:
	lsls r0, r3
	orrs r6, r0
_0819BAA6:
	adds r3, r7, #0x0
	cmp r3, #0x02
	ble _0819BA4C
	adds r0, r6, #0x0
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start SoundGetChannelsPlayingSfx
SoundGetChannelsPlayingSfx:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	movs r6, #0x00
	ldr r0, _0819BB24 @ =0x03007FF0
	ldr r2, [r0, #0x00]
	ldr r1, _0819BB28 @ =0x00000494
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r5, #0x01
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0819BB1C
	movs r3, #0x00
	ldrh r1, [r2, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0819BAF4
	movs r5, #0x96
	lsls r5, r5, #0x03
	adds r0, r2, r5
	ldrh r0, [r0, #0x00]
	cmp r0, r4
	bne _0819BB1C
_0819BAEE:
	movs r0, #0x01
	lsls r0, r3
	orrs r6, r0
_0819BAF4:
	adds r3, #0x01
	cmp r3, #0x0B
	bgt _0819BB1C
	ldr r0, _0819BB24 @ =0x03007FF0
	ldr r2, [r0, #0x00]
	lsls r0, r3, #0x05
	adds r0, r2, r0
	ldrh r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0819BAF4
	lsls r0, r3, #0x01
	movs r5, #0x96
	lsls r5, r5, #0x03
	adds r1, r2, r5
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	cmp r0, r4
	beq _0819BAEE
_0819BB1C:
	adds r0, r6, #0x0
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_0819BB24: .4byte 0x03007FF0
_0819BB28: .4byte 0x00000494
