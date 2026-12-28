	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_80F9D5C__4TmevP11EventThreadPiUc
sub_80F9D5C__4TmevP11EventThreadPiUc:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	mov r8, r1
	adds r5, r2, #0x0
	lsls r3, r3, #0x18
	lsrs r3, r3, #0x18
	mov r12, r3
	ldr r1, [r5, #0x04]
	movs r0, #0xA8
	muls r1, r0
	ldr r0, [r4, #0x24]
	adds r0, r0, r1
	adds r6, r0, #0x0
	adds r6, #0xA8
	movs r7, #0x01
	ldr r0, [r5, #0x00]
	ands r0, r7
	cmp r0, #0x00
	beq _080F9D96
	mov r2, r8
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r0, #0x04
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r7, #0x09
_080F9D96:
	ldr r0, [r5, #0x00]
	cmp r0, #0x07
	bhi _080F9E4C
	lsls r0, r0, #0x02
	ldr r1, _080F9DA8 @ =0x080F9DAC
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_080F9DA8: .4byte 0x080F9DAC
	.byte 0xDC, 0x9D, 0x0F, 0x08, 0xDC, 0x9D, 0x0F, 0x08, 0x22, 0x9E, 0x0F, 0x08, 0x22, 0x9E, 0x0F, 0x08
	.byte 0xCC, 0x9D, 0x0F, 0x08, 0xCC, 0x9D, 0x0F, 0x08, 0x12, 0x9E, 0x0F, 0x08, 0x12, 0x9E, 0x0F, 0x08
	.byte 0x30, 0x1C, 0xA0, 0x30, 0x00, 0x78, 0x01, 0x21, 0x48, 0x40, 0x08, 0x40, 0x00, 0x28, 0x0B, 0xD0
	.byte 0x20, 0x1C, 0x1C, 0x30, 0x41, 0x46, 0x0A, 0x68, 0xAB, 0x68, 0x00, 0x97, 0x61, 0x46, 0x01, 0x91
	.byte 0x31, 0x1C, 0xF0, 0xF7, 0xEB, 0xFB, 0x0A, 0xE0, 0x20, 0x1C, 0x1C, 0x30, 0x41, 0x46, 0x0A, 0x68
	.byte 0xAB, 0x68, 0x00, 0x97, 0x61, 0x46, 0x01, 0x91, 0x31, 0x1C, 0xF0, 0xF7, 0xBD, 0xFB, 0xA8, 0x68
	.byte 0x41, 0x46, 0x08, 0x60, 0x1C, 0xE0, 0x30, 0x1C, 0xA0, 0x30, 0x00, 0x78, 0x01, 0x21, 0x48, 0x40
	.byte 0x08, 0x40, 0x00, 0x28, 0x0A, 0xD0, 0x20, 0x1C, 0x1C, 0x30, 0xAA, 0x68, 0x00, 0x97, 0x61, 0x46
	.byte 0x01, 0x91, 0x31, 0x1C, 0x00, 0x23, 0xF0, 0xF7, 0xC9, 0xFB, 0x09, 0xE0, 0x20, 0x1C, 0x1C, 0x30
	.byte 0xAA, 0x68, 0x00, 0x97, 0x61, 0x46, 0x01, 0x91, 0x31, 0x1C, 0x00, 0x23, 0xF0, 0xF7, 0x9C, 0xFB
_080F9E4C:
	mov r0, r8
	adds r0, #0xA0
	ldrh r1, [r0, #0x00]
	lsrs r1, r1, #0x02
	movs r0, #0x01
	bics r0, r1
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_80F9E64__4TmevP11EventThreadPi
sub_80F9E64__4TmevP11EventThreadPi:
	push {r4, lr}
	adds r3, r0, #0x0
	adds r4, r2, #0x0
	ldr r0, [r4, #0x00]
	cmp r0, #0x04
	bhi _080F9F24
	lsls r0, r0, #0x02
	ldr r1, _080F9E7C @ =0x080F9E80
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_080F9E7C: .4byte 0x080F9E80
	.byte 0x94, 0x9E, 0x0F, 0x08, 0x94, 0x9E, 0x0F, 0x08, 0xC0, 0x9E, 0x0F, 0x08, 0xE0, 0x9E, 0x0F, 0x08
	.byte 0x02, 0x9F, 0x0F, 0x08, 0x5A, 0x69, 0x58, 0x6A, 0x9A, 0x21, 0x09, 0x01, 0x40, 0x18, 0x01, 0x78
	.byte 0xAC, 0x20, 0x40, 0x00, 0x12, 0x18, 0x10, 0x68, 0x89, 0x01, 0x09, 0x18, 0x22, 0x68, 0x01, 0x20
	.byte 0x02, 0x40, 0x04, 0x39, 0x0B, 0x78, 0x03, 0x38, 0x18, 0x40, 0x10, 0x43, 0x08, 0x70, 0x31, 0xE0
	.byte 0x59, 0x69, 0x58, 0x6A, 0x9A, 0x22, 0x12, 0x01, 0x80, 0x18, 0x00, 0x78, 0xAC, 0x22, 0x52, 0x00
	.byte 0x89, 0x18, 0x09, 0x68, 0x80, 0x01, 0x40, 0x18, 0x40, 0x38, 0x01, 0x68, 0x00, 0x20, 0x20, 0xE0
	.byte 0x59, 0x69, 0x58, 0x6A, 0x9A, 0x22, 0x12, 0x01, 0x80, 0x18, 0x00, 0x78, 0xAC, 0x22, 0x52, 0x00
	.byte 0x89, 0x18, 0x09, 0x68, 0x80, 0x01, 0x40, 0x18, 0x40, 0x38, 0x01, 0x68, 0xF0, 0x20, 0x00, 0x02
	.byte 0x0F, 0xE0, 0x59, 0x69, 0x58, 0x6A, 0x9A, 0x22, 0x12, 0x01, 0x80, 0x18, 0x00, 0x78, 0xAC, 0x22
	.byte 0x52, 0x00, 0x89, 0x18, 0x09, 0x68, 0x80, 0x01, 0x40, 0x18, 0x40, 0x38, 0x01, 0x68, 0x80, 0x20
	.byte 0x00, 0x02, 0xC8, 0x81
_080F9F24:
	movs r0, #0x01
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_80F9F2C__4TmevP11EventThreadPi
sub_80F9F2C__4TmevP11EventThreadPi:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r0, [r3, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldm r2!, {r0}
	cmp r0, #0x05
	bls _080F9F48
	b _080FA06E
_080F9F48:
	lsls r0, r0, #0x02
	ldr r1, _080F9F54 @ =0x080F9F58
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_080F9F54: .4byte 0x080F9F58
	.byte 0x70, 0x9F, 0x0F, 0x08, 0xA6, 0x9F, 0x0F, 0x08, 0xE2, 0x9F, 0x0F, 0x08, 0x06, 0xA0, 0x0F, 0x08
	.byte 0x2E, 0xA0, 0x0F, 0x08, 0x44, 0xA0, 0x0F, 0x08, 0x12, 0x68, 0x40, 0x20, 0x10, 0x40, 0x00, 0x28
	.byte 0x0B, 0xD0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00, 0x40, 0x18, 0x00, 0x68, 0xA1, 0x01, 0x09, 0x18
	.byte 0x0F, 0x20, 0x02, 0x40, 0x10, 0x01, 0x48, 0x87, 0x6D, 0xE0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00
	.byte 0x40, 0x18, 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18, 0x11, 0x02, 0x41, 0x87, 0x63, 0xE0, 0x12, 0x68
	.byte 0x40, 0x20, 0x10, 0x40, 0x00, 0x28, 0x0C, 0xD0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00, 0x40, 0x18
	.byte 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18, 0x00, 0x68, 0x0F, 0x21, 0x0A, 0x40, 0x20, 0x30, 0x02, 0x70
	.byte 0x51, 0xE0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00, 0x40, 0x18, 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18
	.byte 0x00, 0x68, 0x11, 0x01, 0x20, 0x30, 0x01, 0x70, 0x45, 0xE0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00
	.byte 0x40, 0x18, 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18, 0x03, 0x68, 0x10, 0x68, 0x80, 0x01, 0x40, 0x18
	.byte 0x00, 0x68, 0xC1, 0x89, 0x00, 0x29, 0x36, 0xD0, 0x48, 0x1E, 0xD8, 0x81, 0x33, 0xE0, 0x58, 0x69
	.byte 0xAC, 0x21, 0x49, 0x00, 0x40, 0x18, 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18, 0x03, 0x68, 0x10, 0x68
	.byte 0x80, 0x01, 0x40, 0x18, 0x00, 0x68, 0xC1, 0x89, 0xF0, 0x20, 0x00, 0x02, 0x81, 0x42, 0x22, 0xD9
	.byte 0x48, 0x1C, 0xD8, 0x81, 0x1F, 0xE0, 0x58, 0x69, 0xAC, 0x21, 0x49, 0x00, 0x40, 0x18, 0x01, 0x68
	.byte 0xA0, 0x01, 0x40, 0x18, 0x11, 0x68, 0x3D, 0x30, 0x01, 0x70, 0x14, 0xE0, 0x58, 0x69, 0xAC, 0x21
	.byte 0x49, 0x00, 0x40, 0x18, 0x01, 0x68, 0xA0, 0x01, 0x40, 0x18, 0x04, 0x68, 0x12, 0x68, 0x03, 0x20
	.byte 0x02, 0x40, 0x93, 0x00, 0xE1, 0x7F, 0x10, 0x38, 0x08, 0x40, 0x18, 0x43, 0x04, 0x21, 0x49, 0x42
	.byte 0x08, 0x40, 0x10, 0x43, 0xE0, 0x77
_080FA06E:
	movs r0, #0x01
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA078__4TmevP11EventThreadPi
sub_80FA078__4TmevP11EventThreadPi:
	push {lr}
	adds r1, r0, #0x0
	ldm r2!, {r0}
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	ldm r2!, {r0}
	cmp r0, #0x00
	beq _080FA08E
	cmp r0, #0x01
	beq _080FA0C4
	b _080FA0FE
_080FA08E:
	ldr r2, [r2, #0x00]
	movs r0, #0x40
	ands r0, r2
	cmp r0, #0x00
	beq _080FA0B0
	ldr r0, [r1, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r1, r3, #0x06
	adds r1, r1, r0
	movs r0, #0x0F
	ands r2, r0
	lsls r0, r2, #0x04
	strh r0, [r1, #0x3A]
	b _080FA0FE
_080FA0B0:
	ldr r0, [r1, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r3, #0x06
	adds r0, r0, r1
	lsls r1, r2, #0x08
	strh r1, [r0, #0x3A]
	b _080FA0FE
_080FA0C4:
	ldr r2, [r2, #0x00]
	movs r0, #0x40
	ands r0, r2
	cmp r0, #0x00
	beq _080FA0E8
	ldr r0, [r1, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r3, #0x06
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x0F
	ands r2, r1
	adds r0, #0x20
	strb r2, [r0, #0x00]
	b _080FA0FE
_080FA0E8:
	ldr r0, [r1, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r3, #0x06
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r1, r2, #0x04
	adds r0, #0x20
	strb r1, [r0, #0x00]
_080FA0FE:
	movs r0, #0x01
	pop {r1}
	bx r1
	thumb_func_start sub_80FA104__4TmevP11EventThreadPi
sub_80FA104__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r4, r2, #0x0
	ldrb r1, [r4, #0x00]
	bl sub_80F9544__4TmevUc
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x04]
	bl sub_8121910__4MenuUci
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x08]
	movs r3, #0x00
	bl sub_81218E4__4MenuUcii
	ldrb r1, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_80F95FC__4TmevUc
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r1, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r4, #0x0C]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r3, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x11]
	adds r5, #0x1C
	ldrb r3, [r4, #0x10]
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl sub_80EA60C__9EventBaseP11EventThreadP6SpriteUcUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA180__4TmevP11EventThreadPi
sub_80FA180__4TmevP11EventThreadPi:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r5, r0, #0x0
	mov r8, r1
	ldr r1, [r2, #0x04]
	asrs r4, r1, #0x01
	movs r0, #0x03
	ands r4, r0
	movs r6, #0x01
	ands r6, r1
	ldr r0, [r5, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	lsls r0, r0, #0x18
	lsrs r7, r0, #0x18
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	beq _080FA1BA
	ldr r0, [r2, #0x08]
	lsls r0, r0, #0x04
	str r0, [r2, #0x08]
	ldr r0, [r2, #0x0C]
	lsls r0, r0, #0x04
	str r0, [r2, #0x0C]
_080FA1BA:
	cmp r4, #0x01
	bne _080FA1EA
	ldr r1, [r2, #0x10]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _080FA1D0
	movs r0, #0x0F
	ands r1, r0
	lsls r0, r1, #0x04
	b _080FA1D2
_080FA1D0:
	lsls r0, r1, #0x08
_080FA1D2:
	str r0, [r2, #0x10]
	ldr r3, [r2, #0x10]
	cmp r3, #0x00
	beq _080FA1EA
	ldr r0, [r5, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r7, #0x06
	adds r0, r0, r1
	strh r3, [r0, #0x3A]
_080FA1EA:
	ldr r0, [r5, #0x14]
	ldr r1, [r2, #0x08]
	str r1, [sp, #0x000]
	ldr r1, [r2, #0x0C]
	str r1, [sp, #0x004]
	movs r3, #0x10
	ldsh r1, [r2, r3]
	str r1, [sp, #0x008]
	adds r1, r7, #0x0
	adds r2, r4, #0x0
	adds r3, r6, #0x0
	bl sub_8120C54__4MenuUciiiiUs
	mov r2, r8
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r0, #0x02
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x00
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA220__4TmevP11EventThreadPi
sub_80FA220__4TmevP11EventThreadPi:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r12, r0
	adds r4, r2, #0x0
	ldr r0, [r0, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	ldr r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FA264
	ldr r0, [r4, #0x04]
	lsls r3, r0, #0x04
	str r3, [r4, #0x04]
	ldr r0, [r4, #0x08]
	lsls r2, r0, #0x04
	str r2, [r4, #0x08]
	movs r0, #0x01
	ands r1, r0
	cmp r1, #0x00
	bne _080FA264
	adds r0, r3, #0x0
	adds r0, #0x08
	str r0, [r4, #0x04]
	adds r0, r2, #0x0
	adds r0, #0x08
	str r0, [r4, #0x08]
_080FA264:
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FA286
	mov r0, r12
	ldr r2, [r0, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	lsls r1, r6, #0x06
	adds r0, r1, r0
	ldr r5, [r0, #0x14]
	ldr r7, [r0, #0x18]
	adds r6, r1, #0x0
	b _080FA290
_080FA286:
	movs r7, #0x00
	movs r5, #0x00
	mov r0, r12
	ldr r2, [r0, #0x14]
	lsls r6, r6, #0x06
_080FA290:
	movs r1, #0xAC
	lsls r1, r1, #0x01
	mov r8, r1
	adds r3, r2, r1
	ldr r1, [r3, #0x00]
	adds r2, r6, #0x0
	adds r1, r2, r1
	ldr r0, [r4, #0x04]
	lsls r0, r0, #0x08
	adds r0, r0, r5
	str r0, [r1, #0x14]
	ldr r1, [r3, #0x00]
	adds r1, r2, r1
	ldr r0, [r4, #0x08]
	lsls r0, r0, #0x08
	adds r0, r0, r7
	str r0, [r1, #0x18]
	ldr r0, [r3, #0x00]
	adds r2, r2, r0
	ldr r2, [r2, #0x00]
	ldr r1, [r4, #0x04]
	adds r0, r5, #0x0
	cmp r0, #0x00
	bge _080FA2C2
	adds r0, #0xFF
_080FA2C2:
	asrs r0, r0, #0x08
	adds r0, r1, r0
	strh r0, [r2, #0x00]
	mov r1, r12
	ldr r0, [r1, #0x14]
	add r0, r8
	ldr r0, [r0, #0x00]
	adds r0, r6, r0
	ldr r1, [r0, #0x00]
	ldr r2, [r4, #0x08]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _080FA2DE
	adds r0, #0xFF
_080FA2DE:
	asrs r0, r0, #0x08
	adds r0, r2, r0
	strh r0, [r1, #0x02]
	movs r0, #0x00
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_80FA2F0__4TmevP13struc_3000FCCP11EventThreadPi
sub_80FA2F0__4TmevP13struc_3000FCCP11EventThreadPi:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	str r0, [sp, #0x018]
	str r3, [sp, #0x01C]
	ldr r0, [r0, #0x14]
	ldr r1, [r3, #0x04]
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r0, [r1, #0x14]
	cmp r0, #0x00
	bge _080FA318
	adds r0, #0xFF
_080FA318:
	asrs r5, r0, #0x08
	ldr r0, [r1, #0x18]
	cmp r0, #0x00
	bge _080FA322
	adds r0, #0xFF
_080FA322:
	asrs r0, r0, #0x08
	mov r8, r0
	adds r0, r1, #0x0
	adds r0, #0x3D
	ldrb r4, [r0, #0x00]
	lsls r0, r5, #0x10
	lsrs r7, r0, #0x10
	ldr r1, _080FA378 @ =0x083BA4B4
	ldr r3, [sp, #0x01C]
	ldrb r0, [r3, #0x08]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	mov r10, r0
	ldr r1, [r3, #0x0C]
	movs r6, #0x1F
	ands r6, r1
	lsls r0, r1, #0x01
	movs r3, #0xF0
	lsls r3, r3, #0x02
	adds r2, r3, #0x0
	ands r0, r2
	orrs r6, r0
	lsls r1, r1, #0x02
	movs r2, #0x80
	lsls r2, r2, #0x04
	adds r0, r2, #0x0
	ands r1, r0
	orrs r6, r1
	movs r0, #0x03
	ands r0, r6
	ldr r3, [sp, #0x01C]
	ldr r3, [r3, #0x08]
	mov r9, r3
	cmp r0, #0x02
	bne _080FA38E
	mov r0, r10
	cmp r0, #0x03
	bhi _080FA37C
	movs r1, #0x04
	mov r10, r1
	b _080FA38E
	.byte 0x00, 0x00
_080FA378: .4byte 0x083BA4B4
_080FA37C:
	mov r0, r10
	adds r0, #0x01
	movs r2, #0x02
	negs r2, r2
	adds r1, r2, #0x0
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r10, r0
_080FA38E:
	movs r3, #0xC0
	lsls r3, r3, #0x02
	adds r0, r6, #0x0
	ands r0, r3
	cmp r0, #0x00
	bne _080FA3B8
	movs r2, #0x02
	mov r0, r8
	subs r1, r0, r4
	mov r0, r10
	adds r0, #0x03
	lsls r0, r0, #0x10
	asrs r0, r0, #0x0D
	subs r1, r1, r0
	cmp r1, #0x00
	bge _080FA3B0
	movs r2, #0x01
_080FA3B0:
	lsls r0, r2, #0x08
	ands r0, r3
	orrs r6, r0
	b _080FA3DA
_080FA3B8:
	movs r0, #0x40
	ands r0, r6
	cmp r0, #0x00
	beq _080FA3DA
	movs r0, #0x80
	ands r0, r6
	movs r1, #0x18
	cmp r0, #0x00
	beq _080FA3CC
	ldr r1, _080FA3FC @ =0x0000FFE8
_080FA3CC:
	lsls r0, r7, #0x10
	asrs r0, r0, #0x10
	lsls r1, r1, #0x10
	asrs r1, r1, #0x10
	adds r0, r0, r1
	lsls r0, r0, #0x10
	lsrs r7, r0, #0x10
_080FA3DA:
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r6
	movs r1, #0x80
	lsls r1, r1, #0x02
	cmp r0, r1
	bne _080FA400
	mov r1, r8
	subs r1, #0x0D
	mov r0, r10
	adds r0, #0x02
	lsls r0, r0, #0x03
	adds r0, r0, r4
	subs r1, r1, r0
	mov r8, r1
	b _080FA406
	.byte 0x00, 0x00
_080FA3FC: .4byte 0x0000FFE8
_080FA400:
	movs r1, #0x02
	negs r1, r1
	add r8, r1
_080FA406:
	mov r2, r8
	cmp r2, #0x00
	bge _080FA420
	movs r3, #0x00
	mov r8, r3
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r6
	cmp r0, #0x00
	beq _080FA44C
	movs r0, #0x10
	mov r8, r0
	b _080FA444
_080FA420:
	mov r2, r10
	lsls r1, r2, #0x03
	mov r3, r8
	adds r0, r3, r1
	adds r0, #0x14
	cmp r0, #0x9F
	ble _080FA44C
	movs r0, #0x90
	subs r0, r0, r1
	mov r8, r0
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r0, r6
	cmp r0, #0x00
	beq _080FA44C
	movs r0, #0x10
	negs r0, r0
	add r8, r0
_080FA444:
	movs r0, #0x40
	orrs r6, r0
	lsls r0, r6, #0x10
	lsrs r6, r0, #0x10
_080FA44C:
	mov r1, r9
	asrs r4, r1, #0x08
	movs r2, #0xFF
	mov r9, r2
	mov r3, r9
	ands r4, r3
	cmp r4, #0x00
	bne _080FA46E
	ldr r1, [sp, #0x018]
	ldr r0, [r1, #0x28]
	ldr r2, [sp, #0x01C]
	ldr r1, [r2, #0x14]
	bl sub_80E9310__13struc_3000FCCPPUc
	lsrs r4, r0, #0x10
	mov r3, r9
	ands r4, r3
_080FA46E:
	movs r0, #0x03
	ands r0, r6
	cmp r0, #0x02
	bne _080FA490
	adds r0, r4, #0x2
	movs r1, #0x03
	bl __divsi3
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x10
	lsrs r4, r1, #0x10
	movs r0, #0x01
	ands r0, r4
	cmp r0, #0x00
	beq _080FA490
	adds r5, #0x04
_080FA490:
	lsls r0, r4, #0x18
	lsrs r0, r0, #0x18
	mov r9, r0
	cmp r0, #0x00
	bne _080FA49E
	movs r4, #0x02
	mov r9, r4
_080FA49E:
	cmp r5, #0x00
	bge _080FA4B0
	movs r7, #0x20
	ldr r0, _080FA4AC @ =0x0000FF7F
	ands r6, r0
	movs r0, #0x40
	b _080FA4B8
_080FA4AC: .4byte 0x0000FF7F
_080FA4B0:
	cmp r5, #0xEF
	ble _080FA4BA
	movs r7, #0xD0
	movs r0, #0xC0
_080FA4B8:
	orrs r6, r0
_080FA4BA:
	adds r1, r5, #0x0
	subs r1, #0x10
	lsls r0, r4, #0x02
	subs r5, r1, r0
	adds r1, r5, #0x0
	adds r1, #0x18
	lsls r0, r7, #0x10
	asrs r3, r0, #0x10
	adds r2, r0, #0x0
	cmp r1, r3
	ble _080FA4D6
	adds r5, r3, #0x0
	subs r5, #0x18
	b _080FA4E6
_080FA4D6:
	lsls r1, r4, #0x03
	adds r0, r5, r1
	adds r0, #0x08
	cmp r0, r3
	bge _080FA4E6
	adds r0, r3, #0x0
	subs r0, #0x08
	subs r5, r0, r1
_080FA4E6:
	asrs r3, r2, #0x10
	cmp r3, #0x17
	bgt _080FA520
	movs r1, #0xC0
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0xC0
	bne _080FA500
	adds r0, r3, #0x0
	adds r0, #0x30
	lsls r0, r0, #0x10
	lsrs r7, r0, #0x10
	b _080FA502
_080FA500:
	movs r7, #0x18
_080FA502:
	movs r5, #0x00
	ldr r0, _080FA51C @ =0x0000FF7F
	ands r6, r0
	movs r0, #0x40
	orrs r6, r0
	lsls r2, r7, #0x10
	asrs r0, r2, #0x10
	lsls r1, r4, #0x01
	subs r0, r0, r1
	subs r0, #0x18
	cmp r5, r0
	bge _080FA552
	b _080FA550
_080FA51C: .4byte 0x0000FF7F
_080FA520:
	cmp r3, #0xD7
	ble _080FA552
	movs r1, #0xC0
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x40
	bne _080FA538
	adds r0, r3, #0x0
	subs r0, #0x30
	lsls r0, r0, #0x10
	lsrs r7, r0, #0x10
	b _080FA53A
_080FA538:
	movs r7, #0xD8
_080FA53A:
	lsls r1, r4, #0x03
	movs r0, #0xD0
	subs r5, r0, r1
	movs r0, #0xC0
	orrs r6, r0
	lsls r1, r7, #0x10
	asrs r0, r1, #0x10
	subs r0, #0x18
	adds r2, r1, #0x0
	cmp r5, r0
	ble _080FA552
_080FA550:
	adds r5, r0, #0x0
_080FA552:
	cmp r5, #0x00
	bge _080FA578
	movs r0, #0x03
	ands r0, r6
	cmp r0, #0x02
	bne _080FA574
	asrs r1, r2, #0x10
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _080FA568
	adds r0, r1, #0x7
_080FA568:
	asrs r0, r0, #0x03
	lsls r0, r0, #0x03
	subs r0, r1, r0
	lsls r0, r0, #0x10
	asrs r5, r0, #0x10
	b _080FA5AC
_080FA574:
	movs r5, #0x00
	b _080FA5AC
_080FA578:
	lsls r1, r4, #0x03
	adds r0, r5, r1
	adds r0, #0x20
	cmp r0, #0xF0
	ble _080FA5AC
	movs r0, #0xD0
	subs r1, r0, r1
	movs r0, #0x03
	ands r0, r6
	cmp r0, #0x02
	bne _080FA5A8
	subs r1, #0x08
	asrs r3, r2, #0x10
	adds r0, r3, #0x0
	cmp r3, #0x00
	bge _080FA59A
	adds r0, r3, #0x7
_080FA59A:
	asrs r0, r0, #0x03
	lsls r0, r0, #0x03
	subs r0, r3, r0
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	adds r0, r1, r0
	b _080FA5AA
_080FA5A8:
	adds r0, r1, #0x0
_080FA5AA:
	adds r5, r0, #0x0
_080FA5AC:
	asrs r4, r2, #0x10
	subs r4, r4, r5
	ldr r1, _080FA5FC @ =0xFFFFFF00
	adds r0, r6, r1
	lsls r0, r0, #0x10
	lsrs r6, r0, #0x10
	ldr r2, [sp, #0x018]
	ldr r0, [r2, #0x28]
	ldr r3, [sp, #0x01C]
	ldrb r1, [r3, #0x00]
	lsls r2, r5, #0x10
	asrs r2, r2, #0x10
	mov r5, r8
	lsls r3, r5, #0x10
	asrs r3, r3, #0x10
	mov r5, r9
	str r5, [sp, #0x000]
	mov r5, r10
	str r5, [sp, #0x004]
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	str r4, [sp, #0x008]
	str r6, [sp, #0x00C]
	ldr r5, [sp, #0x01C]
	ldrb r4, [r5, #0x10]
	str r4, [sp, #0x010]
	ldr r4, [r5, #0x14]
	str r4, [sp, #0x014]
	bl sub_80E5BCC__13struc_3000FCCUcssUcUcUsUsUci
	movs r0, #0x01
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FA5FC: .4byte 0xFFFFFF00
	thumb_func_start sub_80FA600__4TmevP11EventThreadPi
sub_80FA600__4TmevP11EventThreadPi:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r5, r2, #0x0
	ldr r0, [r6, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	movs r7, #0x00
	mov r9, r7
	movs r0, #0x00
	mov r8, r0
	ldr r0, [r5, #0x08]
	cmp r0, #0x00
	beq _080FA658
	ldr r0, [r6, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r2, #0x06
	adds r1, r0, r1
	ldr r0, [r1, #0x14]
	cmp r0, #0x00
	bge _080FA642
	adds r0, #0xFF
_080FA642:
	asrs r0, r0, #0x08
	mov r8, r0
	ldr r0, [r1, #0x18]
	cmp r0, #0x00
	bge _080FA64E
	adds r0, #0xFF
_080FA64E:
	asrs r0, r0, #0x08
	adds r1, #0x3D
	ldrb r1, [r1, #0x00]
	subs r0, r0, r1
	mov r9, r0
_080FA658:
	ldr r0, [r5, #0x14]
	ldr r2, [r5, #0x04]
	cmp r0, #0xFF
	bne _080FA668
	ldr r0, _080FA6B8 @ =0x083B950C
	adds r0, r2, r0
	ldrb r0, [r0, #0x00]
	str r0, [r5, #0x14]
_080FA668:
	ldr r0, [r6, #0x20]
	ldrb r1, [r5, #0x00]
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	ldrb r3, [r5, #0x08]
	movs r7, #0x0C
	ldsh r4, [r5, r7]
	str r4, [sp, #0x000]
	movs r7, #0x10
	ldsh r4, [r5, r7]
	str r4, [sp, #0x004]
	ldrb r4, [r5, #0x14]
	str r4, [sp, #0x008]
	bl sub_80E8878__13struc_3000FC8UcUcUcssUc
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	cmp r2, #0x3F
	beq _080FA6A6
	ldr r0, [r6, #0x20]
	lsls r1, r2, #0x04
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	mov r1, r8
	strh r1, [r0, #0x08]
	mov r7, r9
	strh r7, [r0, #0x0A]
	ldr r0, [r6, #0x20]
	adds r1, r2, #0x0
	bl sub_80E8E78__13struc_3000FC8Uc
_080FA6A6:
	movs r0, #0x01
	add sp, #0x00C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FA6B8: .4byte 0x083B950C
	thumb_func_start sub_80FA6BC__4TmevP11EventThread
sub_80FA6BC__4TmevP11EventThread:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, [r0, #0x14]
	bl sub_81219C4__4Menu
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FA6D0
	movs r0, #0x01
	b _080FA6D6
_080FA6D0:
	ldr r0, [r4, #0x14]
	str r0, [r4, #0x00]
	movs r0, #0x00
_080FA6D6:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_80FA6DC__4TmevP11EventThreadPi
sub_80FA6DC__4TmevP11EventThreadPi:
	push {lr}
	adds r3, r0, #0x0
	ldr r0, [r2, #0x00]
	movs r1, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FA6F2
	ldr r0, [r3, #0x14]
	bl sub_81219EC__4Menu
	b _080FA6F8
_080FA6F2:
	ldr r0, [r3, #0x14]
	bl sub_8121A20__4Menu
_080FA6F8:
	movs r0, #0x01
	pop {r1}
	bx r1
	.byte 0x00, 0x00, 0x30, 0xB5, 0x04, 0x1C, 0x0D, 0x1C, 0x60, 0x69, 0x27, 0xF0, 0xEA, 0xF8, 0x00, 0x06
	.byte 0x00, 0x0E, 0x01, 0x28, 0x09, 0xD1, 0x60, 0x6A, 0x03, 0x49, 0x40, 0x18, 0x02, 0x21, 0x01, 0x70
	.byte 0x01, 0x20, 0x05, 0xE0, 0x00, 0x00, 0xA1, 0x09, 0x00, 0x00, 0x68, 0x69, 0x28, 0x60, 0x00, 0x20
	.byte 0x30, 0xBC, 0x02, 0xBC, 0x08, 0x47
	thumb_func_start sub_80FA734__4TmevP11EventThreadPi
sub_80FA734__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x018
	adds r6, r0, #0x0
	mov r8, r1
	adds r5, r2, #0x0
	ldr r0, [r6, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	subs r4, #0x01
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	adds r0, r6, #0x0
	adds r0, #0x1C
	add r3, sp, #0x010
	add r1, sp, #0x014
	str r1, [sp, #0x000]
	adds r1, r5, #0x0
	add r2, sp, #0x00C
	bl sub_80EA6D4__9EventBasePiN31
	adds r5, #0x0C
	ldr r0, [r6, #0x14]
	ldr r2, [r5, #0x00]
	movs r1, #0x03
	ands r2, r1
	ldr r1, [sp, #0x00C]
	str r1, [sp, #0x000]
	ldr r1, [sp, #0x010]
	str r1, [sp, #0x004]
	movs r3, #0x04
	ldsh r1, [r5, r3]
	str r1, [sp, #0x008]
	adds r1, r4, #0x0
	movs r3, #0x01
	bl sub_8120C54__4MenuUciiiiUs
	movs r0, #0xA0
	add r8, r0
	mov r3, r8
	ldrh r1, [r3, #0x00]
	movs r0, #0x02
	orrs r0, r1
	strh r0, [r3, #0x00]
	movs r0, #0x00
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_80FA7A0__4TmevP11EventThreadPi
sub_80FA7A0__4TmevP11EventThreadPi:
	push {lr}
	ldr r2, [r2, #0x00]
	cmp r2, #0x00
	beq _080FA7AE
	cmp r2, #0x01
	beq _080FA7B6
	b _080FA7BC
_080FA7AE:
	ldr r0, [r0, #0x14]
	bl sub_81218C8__4Menu
	b _080FA7BC
_080FA7B6:
	ldr r0, [r0, #0x14]
	bl sub_81218D4__4Menu
_080FA7BC:
	movs r0, #0x01
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA7C4__4TmevP11EventThreadPi
sub_80FA7C4__4TmevP11EventThreadPi:
	push {lr}
	ldr r2, [r0, #0x24]
	ldr r3, _080FA7E0 @ =0x000009A1
	adds r2, r2, r3
	movs r3, #0x01
	strb r3, [r2, #0x00]
	adds r0, #0x1C
	bl commandReturn__9EventBaseP11EventThread
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FA7E0: .4byte 0x000009A1
	thumb_func_start sub_80FA7E4__4TmevP11EventThread
sub_80FA7E4__4TmevP11EventThread:
	push {lr}
	adds r2, r1, #0x0
	ldr r0, [r0, #0x24]
	ldr r1, _080FA804 @ =0x000009A2
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	ldr r0, _080FA808 @ =0x03000C80
	ldrb r0, [r0, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	bne _080FA80C
	movs r0, #0x01
	b _080FA812
	.byte 0x00, 0x00
_080FA804: .4byte 0x000009A2
_080FA808: .4byte 0x03000C80
_080FA80C:
	ldr r0, [r2, #0x14]
	str r0, [r2, #0x00]
	movs r0, #0x00
_080FA812:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA818__4TmevP11EventThreadPi
sub_80FA818__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r10
	mov r5, r9
	mov r4, r8
	push {r4, r5, r6}
	add sp, #-0x00C
	mov r10, r0
	ldr r1, [r2, #0x00]
	movs r4, #0x01
	negs r4, r4
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	str r4, [sp, #0x008]
	movs r0, #0x00
	movs r2, #0x01
	adds r3, r4, #0x0
	bl sprite_create__Fiiiiiii
	mov r9, r0
	movs r0, #0x00
	str r0, [sp, #0x000]
	mov r0, r9
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	mov r0, r10
	ldr r3, [r0, #0x24]
	ldr r6, _080FA89C @ =0x000009A2
	adds r5, r3, r6
	ldrb r4, [r5, #0x00]
	lsls r2, r4, #0x18
	lsrs r1, r2, #0x19
	adds r1, #0x01
	lsls r1, r1, #0x01
	movs r0, #0x01
	mov r8, r0
	movs r0, #0x01
	ands r0, r4
	orrs r0, r1
	strb r0, [r5, #0x00]
	lsrs r2, r2, #0x19
	lsls r2, r2, #0x02
	ldr r0, _080FA8A0 @ =0x00000888
	adds r3, r3, r0
	adds r3, r3, r2
	mov r2, r9
	str r2, [r3, #0x00]
	mov r0, r10
	ldr r1, [r0, #0x24]
	adds r1, r1, r6
	ldrb r0, [r1, #0x00]
	mov r2, r8
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x00
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FA89C: .4byte 0x000009A2
_080FA8A0: .4byte 0x00000888
	thumb_func_start sub_80FA8A4__4TmevP11EventThreadPi
sub_80FA8A4__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	adds r4, r2, #0x0
	ldr r0, [r6, #0x14]
	ldr r3, [r4, #0x00]
	ldrb r1, [r4, #0x00]
	movs r5, #0xAC
	lsls r5, r5, #0x01
	adds r2, r0, r5
	ldr r2, [r2, #0x00]
	lsls r3, r3, #0x06
	adds r3, r3, r2
	ldr r2, [r3, #0x00]
	adds r2, #0x24
	ldrb r2, [r2, #0x00]
	ldr r3, [r4, #0x04]
	bl sub_81218E4__4MenuUcii
	ldr r0, [r6, #0x14]
	ldr r1, [r4, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r3, [r1, #0x00]
	ldr r1, [r4, #0x08]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	ldr r0, [r6, #0x14]
	ldr r1, [r4, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r1, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_80FA908__4TmevP11EventThreadPi
sub_80FA908__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r4, r2, #0x0
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x04]
	ldr r3, [r4, #0x08]
	bl sub_81218E4__4MenuUcii
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	movs r6, #0xAC
	lsls r6, r6, #0x01
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r3, [r1, #0x00]
	ldr r1, [r4, #0x0C]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r1, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA960__4TmevP11EventThreadPi
sub_80FA960__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r4, r2, #0x0
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x04]
	movs r3, #0x00
	bl sub_81218E4__4MenuUcii
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r1, #0x00]
	ldr r1, [r4, #0x08]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r3, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x11]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	adds r5, #0x1C
	ldrb r3, [r4, #0x0C]
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl sub_80EA60C__9EventBaseP11EventThreadP6SpriteUcUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FA9C4__4TmevP11EventThreadPi
sub_80FA9C4__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r4, r2, #0x0
	ldrb r1, [r4, #0x00]
	bl sub_80F9544__4TmevUc
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x04]
	bl sub_8121910__4MenuUci
	ldr r0, [r5, #0x14]
	ldrb r1, [r4, #0x00]
	ldr r2, [r4, #0x08]
	ldr r3, [r4, #0x0C]
	bl sub_81218E4__4MenuUcii
	ldrb r1, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_80F95FC__4TmevUc
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	movs r6, #0xAC
	lsls r6, r6, #0x01
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r3, [r1, #0x00]
	ldr r1, [r4, #0x10]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	ldr r0, [r5, #0x14]
	ldr r1, [r4, #0x00]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r1, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FAA34__4TmevP11EventThreadPi
sub_80FAA34__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	adds r6, r0, #0x0
	adds r5, r2, #0x0
	ldr r0, [r6, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	subs r4, #0x01
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	ldr r0, [r6, #0x14]
	ldr r2, [r5, #0x00]
	ldr r3, [r5, #0x04]
	adds r1, r4, #0x0
	bl sub_81218E4__4MenuUcii
	ldr r0, [r6, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	mov r8, r1
	add r0, r8
	ldr r0, [r0, #0x00]
	lsls r4, r4, #0x06
	adds r0, r4, r0
	ldr r3, [r0, #0x00]
	ldr r1, [r5, #0x08]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	ldr r0, [r6, #0x14]
	add r0, r8
	ldr r0, [r0, #0x00]
	adds r4, r4, r0
	ldr r2, [r4, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FAAA0__4TmevP11EventThreadPi
sub_80FAAA0__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x004
	adds r5, r0, #0x0
	mov r8, r1
	adds r6, r2, #0x0
	ldr r0, [r5, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	subs r4, #0x01
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	ldr r0, [r5, #0x14]
	ldr r2, [r6, #0x00]
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_81218E4__4MenuUcii
	ldr r0, [r5, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r4, r4, #0x06
	adds r4, r4, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r6, #0x04]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r3, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x11]
	adds r5, #0x1C
	ldrb r3, [r6, #0x08]
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	mov r1, r8
	bl sub_80EA60C__9EventBaseP11EventThreadP6SpriteUcUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_80FAB18__4TmevP11EventThreadPi
sub_80FAB18__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	adds r5, r0, #0x0
	adds r6, r2, #0x0
	ldr r0, [r5, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	subs r4, #0x01
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80F9544__4TmevUc
	ldr r0, [r5, #0x14]
	ldr r2, [r6, #0x00]
	adds r1, r4, #0x0
	bl sub_8121910__4MenuUci
	ldr r0, [r5, #0x14]
	ldr r2, [r6, #0x04]
	ldr r3, [r6, #0x08]
	adds r1, r4, #0x0
	bl sub_81218E4__4MenuUcii
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80F95FC__4TmevUc
	ldr r0, [r5, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	mov r8, r1
	add r0, r8
	ldr r0, [r0, #0x00]
	lsls r4, r4, #0x06
	adds r0, r4, r0
	ldr r3, [r0, #0x00]
	ldr r1, [r6, #0x0C]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	ldr r0, [r5, #0x14]
	add r0, r8
	ldr r0, [r0, #0x00]
	adds r4, r4, r0
	ldr r2, [r4, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_80FAB9C__4TmevP11EventThreadPi
sub_80FAB9C__4TmevP11EventThreadPi:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x004
	adds r5, r0, #0x0
	mov r8, r1
	adds r6, r2, #0x0
	ldr r0, [r5, #0x24]
	movs r1, #0x9A
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	subs r4, #0x01
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80F9544__4TmevUc
	ldr r0, [r5, #0x14]
	ldr r2, [r6, #0x00]
	adds r1, r4, #0x0
	bl sub_8121910__4MenuUci
	ldr r0, [r5, #0x14]
	ldr r2, [r6, #0x04]
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_81218E4__4MenuUcii
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80F95FC__4TmevUc
	ldr r0, [r5, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r4, r4, #0x06
	adds r4, r4, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r6, #0x08]
	movs r0, #0x01
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r3, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x11]
	adds r5, #0x1C
	ldrb r3, [r6, #0x0C]
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	mov r1, r8
	bl sub_80EA60C__9EventBaseP11EventThreadP6SpriteUcUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FAC30__4TmevP11EventThreadPi
sub_80FAC30__4TmevP11EventThreadPi:
	push {lr}
	add sp, #-0x008
	adds r0, #0x1C
	ldr r1, _080FAC58 @ =0x03000FD0
	ldr r1, [r1, #0x00]
	movs r3, #0xFC
	lsls r3, r3, #0x01
	adds r1, r1, r3
	ldr r2, [r2, #0x04]
	movs r3, #0x01
	str r3, [sp, #0x000]
	movs r3, #0xFF
	str r3, [sp, #0x004]
	movs r3, #0x00
	bl startScript__9EventBaseP11EventThreadPUcT2UsUc
	movs r0, #0x01
	add sp, #0x008
	pop {r1}
	bx r1
_080FAC58: .4byte 0x03000FD0
	thumb_func_start sub_80FAC5C__4TmevP11EventThreadPi
sub_80FAC5C__4TmevP11EventThreadPi:
	push {r4, lr}
	ldr r2, [r2, #0x00]
	movs r1, #0xA8
	adds r3, r2, #0x0
	muls r3, r1
	ldr r1, [r0, #0x24]
	adds r1, r1, r3
	adds r3, r1, #0x0
	adds r3, #0xA8
	ldr r0, [r0, #0x14]
	movs r4, #0xAC
	lsls r4, r4, #0x01
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	lsls r2, r2, #0x06
	adds r2, r2, r0
	ldr r2, [r2, #0x00]
	movs r0, #0xA4
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r0, [r3, #0x04]
	str r0, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x01
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FACA4__4TmevP11EventThreadPi
sub_80FACA4__4TmevP11EventThreadPi:
	ldr r0, [r0, #0x14]
	ldr r1, [r2, #0x00]
	movs r3, #0xAC
	lsls r3, r3, #0x01
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x06
	adds r1, r1, r0
	ldr r2, [r2, #0x04]
	adds r1, #0x3C
	movs r0, #0x01
	ands r2, r0
	ldrb r3, [r1, #0x00]
	subs r0, #0x03
	ands r0, r3
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x01
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_80FACCC__4TmevP11EventThreadPiUc
sub_80FACCC__4TmevP11EventThreadPiUc:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	lsls r3, r3, #0x18
	lsrs r5, r3, #0x18
	ldr r0, [r0, #0x24]
	adds r0, #0xA8
	mov r12, r0
	movs r1, #0x0C
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bne _080FACEC
	ldr r0, [r2, #0x04]
	movs r1, #0xA8
	muls r0, r1
	add r12, r0
	movs r1, #0x01
_080FACEC:
	adds r3, r1, #0x0
	cmp r3, #0x00
	beq _080FAD1E
_080FACF2:
	mov r2, r12
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FAD0E
	ldrb r0, [r2, #0x04]
	cmp r0, r5
	bne _080FAD0E
	ldr r0, [r4, #0x14]
	str r0, [r4, #0x00]
	movs r0, #0x00
	b _080FAD20
_080FAD0E:
	lsls r0, r3, #0x10
	ldr r1, _080FAD28 @ =0xFFFF0000
	adds r0, r0, r1
	movs r1, #0xA8
	add r12, r1
	lsrs r3, r0, #0x10
	cmp r0, #0x00
	bgt _080FACF2
_080FAD1E:
	movs r0, #0x01
_080FAD20:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FAD28: .4byte 0xFFFF0000
	thumb_func_start sub_80FAD2C__4TmevP11EventThreadPi
sub_80FAD2C__4TmevP11EventThreadPi:
	push {lr}
	ldr r3, [r2, #0x04]
	movs r1, #0xA8
	muls r1, r3
	ldr r0, [r0, #0x24]
	adds r0, r0, r1
	ldr r2, [r2, #0x00]
	cmp r2, #0x00
	beq _080FAD44
	cmp r2, #0x01
	beq _080FAD52
	b _080FAD60
_080FAD44:
	movs r1, #0xA4
	lsls r1, r1, #0x01
	adds r2, r0, r1
	ldrh r1, [r2, #0x00]
	movs r0, #0x04
	orrs r0, r1
	b _080FAD5E
_080FAD52:
	movs r1, #0xA4
	lsls r1, r1, #0x01
	adds r2, r0, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _080FAD68 @ =0x0000FFFB
	ands r0, r1
_080FAD5E:
	strh r0, [r2, #0x00]
_080FAD60:
	movs r0, #0x01
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FAD68: .4byte 0x0000FFFB
	thumb_func_start sub_80FAD6C__4TmevP11EventThread
sub_80FAD6C__4TmevP11EventThread:
	push {r4, r5, r6, lr}
	add sp, #-0x03C
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldrb r0, [r0, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _080FADB2
	movs r0, #0x00
	b _080FADC4
_080FAD88:
	ldr r0, _080FADCC @ =0x03000FC0
	ldr r2, [r0, #0x00]
	ldr r0, [r5, #0x24]
	ldr r6, _080FADD0 @ =0x00000908
	adds r3, r0, r6
	adds r6, #0x94
	adds r0, r0, r6
	str r0, [sp, #0x000]
	str r1, [sp, #0x004]
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl readCommand__11CommonEventP11EventThreadPiPvPUiN24
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	add r2, sp, #0x008
	bl executeNextCommand__4TmevP11EventThreadPi
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FADC2
_080FADB2:
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80F9668__4TmevP11EventThread
	lsls r0, r0, #0x18
	lsrs r1, r0, #0x18
	cmp r1, #0x00
	beq _080FAD88
_080FADC2:
	movs r0, #0x01
_080FADC4:
	add sp, #0x03C
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_080FADCC: .4byte 0x03000FC0
_080FADD0: .4byte 0x00000908
	thumb_func_start sub_80FADD4
sub_80FADD4:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r0, [r6, #0x24]
	ldr r2, _080FAE28 @ =0x000009A2
	adds r1, r0, r2
	ldrb r1, [r1, #0x00]
	lsrs r5, r1, #0x01
	ldr r1, _080FAE2C @ =0x00000888
	adds r4, r0, r1
	cmp r5, #0x00
	beq _080FAE06
_080FADEA:
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	beq _080FADF8
	bl sprite_destroy__FP6Sprite
	movs r0, #0x00
	str r0, [r4, #0x00]
_080FADF8:
	lsls r0, r5, #0x10
	ldr r2, _080FAE30 @ =0xFFFF0000
	adds r0, r0, r2
	adds r4, #0x04
	lsrs r5, r0, #0x10
	cmp r0, #0x00
	bgt _080FADEA
_080FAE06:
	ldr r1, [r6, #0x24]
	ldr r3, _080FAE28 @ =0x000009A2
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x01
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r6, #0x24]
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_080FAE28: .4byte 0x000009A2
_080FAE2C: .4byte 0x00000888
_080FAE30: .4byte 0xFFFF0000
	thumb_func_start sub_80FAE34
sub_80FAE34:
	push {r4, r5, lr}
	movs r5, #0x0D
	ldr r4, [r0, #0x24]
_080FAE3A:
	ldr r0, _080FAE5C @ =0x03001034
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r1, r4, #0x0
	movs r2, #0xA8
	bl _call_via_r3
	adds r4, #0xA8
	lsls r0, r5, #0x10
	ldr r1, _080FAE60 @ =0xFFFF0000
	adds r0, r0, r1
	lsrs r5, r0, #0x10
	cmp r0, #0x00
	bgt _080FAE3A
	pop {r4, r5}
	pop {r0}
	bx r0
_080FAE5C: .4byte 0x03001034
_080FAE60: .4byte 0xFFFF0000
	thumb_func_start sub_80FAE64__4TmevP11EventThreadUc
sub_80FAE64__4TmevP11EventThreadUc:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	lsls r2, r2, #0x18
	ldr r0, [r0, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsrs r2, r2, #0x12
	adds r2, r2, r0
	ldr r3, [r2, #0x00]
	ldrb r1, [r3, #0x12]
	movs r5, #0x07
	negs r5, r5
	adds r0, r5, #0x0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x12]
	movs r1, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _080FAEBC
	adds r1, r4, #0x0
	adds r1, #0x9C
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _080FAEB4
	ldrb r0, [r3, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r3, #0x12]
	adds r2, r4, #0x0
	adds r2, #0xA0
	ldrh r0, [r2, #0x00]
	movs r1, #0x20
	eors r0, r1
	strh r0, [r2, #0x00]
_080FAEB4:
	ldrb r1, [r3, #0x12]
	adds r0, r5, #0x0
	ands r0, r1
	strb r0, [r3, #0x12]
_080FAEBC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_80FAEC4__4TmevP11EventThreadUc
sub_80FAEC4__4TmevP11EventThreadUc:
	push {r4, lr}
	adds r4, r1, #0x0
	lsls r1, r2, #0x18
	lsrs r1, r1, #0x18
	ldr r0, [r0, #0x14]
	bl sub_8120E90__4MenuUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _080FAEE6
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldrh r1, [r0, #0x00]
	movs r2, #0x02
	eors r1, r2
	strh r1, [r0, #0x00]
_080FAEE6:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_80FAEEC
sub_80FAEEC:
	ldr r0, [r0, #0x24]
	ldr r1, _080FAEF8 @ =0x000009A1
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
_080FAEF8: .4byte 0x000009A1
	thumb_func_start sub_80FAEFC
sub_80FAEFC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_80F94A8__4Tmev
	adds r0, r4, #0x0
	bl sub_80FADD4
	ldr r0, _080FAF24 @ =0x03000FC0
	ldr r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	movs r2, #0x02
	negs r2, r2
	ands r0, r2
	str r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_080FAF24: .4byte 0x03000FC0
	thumb_func_start sub_80FAF28
sub_80FAF28:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r0, [r3, #0x24]
	ldr r1, _080FAF70 @ =0x000009A3
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FAF62
	movs r2, #0x0C
	ldr r0, [r3, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	movs r4, #0x00
_080FAF4A:
	ldr r0, [r1, #0x00]
	cmp r0, #0x00
	beq _080FAF54
	adds r0, #0x20
	strb r4, [r0, #0x00]
_080FAF54:
	adds r1, #0x40
	lsls r0, r2, #0x10
	ldr r2, _080FAF74 @ =0xFFFF0000
	adds r0, r0, r2
	lsrs r2, r0, #0x10
	cmp r0, #0x00
	bgt _080FAF4A
_080FAF62:
	adds r0, r3, #0x0
	bl sub_80FAE34
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FAF70: .4byte 0x000009A3
_080FAF74: .4byte 0xFFFF0000
	.byte 0x10, 0xB5, 0x04, 0x1C, 0xFF, 0xF7, 0x5A, 0xFF, 0x20, 0x1C, 0xFE, 0xF7, 0x91, 0xFA, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47
	thumb_func_start sub_80FAF8C
sub_80FAF8C:
	push {r4, lr}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r2, r1, #0x0
	adds r0, #0x1C
	ldr r1, [r4, #0x24]
	movs r3, #0x01
	str r3, [sp, #0x000]
	movs r3, #0xFF
	str r3, [sp, #0x004]
	movs r3, #0x00
	bl startScript__9EventBaseP11EventThreadPUcT2UsUc
	ldr r0, [r4, #0x24]
	ldr r1, _080FAFB8 @ =0x000009A1
	adds r0, r0, r1
	movs r1, #0x02
	strb r1, [r0, #0x00]
	add sp, #0x008
	pop {r4}
	pop {r0}
	bx r0
_080FAFB8: .4byte 0x000009A1
	.byte 0x10, 0xB5, 0x04, 0x1C, 0xA0, 0x6A, 0x04, 0x21, 0xEB, 0xF7, 0xF8, 0xFF, 0xA0, 0x6A, 0x10, 0x21
	.byte 0xEC, 0xF7, 0xA4, 0xF8, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_80FAFD8
sub_80FAFD8:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	ldr r0, _080FB058 @ =0x08CDC328
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	bl sub_80FAEFC
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _080FAFF8
	movs r1, #0x03
	bl _._13struc_3000FC8
	movs r0, #0x00
	str r0, [r4, #0x20]
_080FAFF8:
	ldr r0, [r4, #0x28]
	cmp r0, #0x00
	beq _080FB008
	movs r1, #0x03
	bl _._13struc_3000FCC
	movs r0, #0x00
	str r0, [r4, #0x28]
_080FB008:
	ldr r0, [r4, #0x24]
	bl heap_free__FPv
	ldr r0, _080FB05C @ =0x03000FC0
	ldr r1, [r0, #0x00]
	ldr r0, _080FB060 @ =0x0000055C
	adds r2, r1, r0
	ldr r0, _080FB064 @ =0x083B9704
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB068 @ =0x083B98C4
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	ldr r0, _080FB06C @ =0x00000564
	adds r2, r1, r0
	ldr r0, _080FB070 @ =0x083B9D00
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	movs r0, #0xAD
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB074 @ =0x083BA13C
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	ldr r0, _080FB078 @ =0x0000056C
	adds r1, r1, r0
	ldr r0, _080FB07C @ =0x083BA4A8
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _._7Process
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FB058: .4byte 0x08CDC328
_080FB05C: .4byte 0x03000FC0
_080FB060: .4byte 0x0000055C
_080FB064: .4byte 0x083B9704
_080FB068: .4byte 0x083B98C4
_080FB06C: .4byte 0x00000564
_080FB070: .4byte 0x083B9D00
_080FB074: .4byte 0x083BA13C
_080FB078: .4byte 0x0000056C
_080FB07C: .4byte 0x083BA4A8
	thumb_func_start sub_80FB080
sub_80FB080:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	bl __7ProcessUcPc
	ldr r0, _080FB0F4 @ =0x08CDC328
	str r0, [r4, #0x18]
	movs r0, #0x00
	str r0, [r4, #0x28]
	str r0, [r4, #0x20]
	ldr r5, _080FB0F8 @ =0x000009A8
	ldr r2, _080FB0FC @ =0x082001E0
	movs r0, #0x01
	adds r1, r5, #0x0
	bl heap_alloc__FiUiPc
	adds r1, r0, #0x0
	str r1, [r4, #0x24]
	ldr r0, _080FB100 @ =0x03001034
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r2, r5, #0x0
	bl _call_via_r3
	ldr r0, _080FB104 @ =0x03000FC0
	ldr r1, [r0, #0x00]
	ldr r0, _080FB108 @ =0x0000055C
	adds r2, r1, r0
	ldr r0, _080FB10C @ =0x083B9704
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB110 @ =0x083B98C4
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, _080FB114 @ =0x00000564
	adds r2, r1, r0
	ldr r0, _080FB118 @ =0x083B9D00
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	movs r0, #0xAD
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB11C @ =0x083BA13C
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, _080FB120 @ =0x0000056C
	adds r1, r1, r0
	ldr r0, _080FB124 @ =0x083BA4A8
	ldr r0, [r0, #0x08]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	pop {r4, r5}
	pop {r1}
	bx r1
_080FB0F4: .4byte 0x08CDC328
_080FB0F8: .4byte 0x000009A8
_080FB0FC: .4byte 0x082001E0
_080FB100: .4byte 0x03001034
_080FB104: .4byte 0x03000FC0
_080FB108: .4byte 0x0000055C
_080FB10C: .4byte 0x083B9704
_080FB110: .4byte 0x083B98C4
_080FB114: .4byte 0x00000564
_080FB118: .4byte 0x083B9D00
_080FB11C: .4byte 0x083BA13C
_080FB120: .4byte 0x0000056C
_080FB124: .4byte 0x083BA4A8

	.section .rodata
	.align 2, 0

	.byte 0x41, 0x4D, 0x45, 0x57, 0x00, 0x00, 0x00, 0x00

	.section .gnu.linkonce.d.asm_menu_event_script, "aw"
	.align 2, 0

	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79, 0x8F, 0x0F, 0x08
