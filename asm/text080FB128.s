	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start init_fobj_with_data_80FB128
init_fobj_with_data_80FB128: @ 080FB128
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	mov r10, r2
	lsls r0, r0, #0x10
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	lsrs r0, r0, #0x0E
	ldr r2, _080FB3F8 @ =0x083D6C58
	adds r0, r0, r2
	ldr r3, [r0, #0x00]
	ldrb r0, [r3, #0x07]
	lsls r0, r0, #0x08
	ldrb r2, [r3, #0x06]
	orrs r0, r2
	subs r3, r3, r0
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r7, r3, r0
	ldrb r1, [r7, #0x03]
	movs r2, #0x1F
	ands r2, r1
	ldrb r0, [r7, #0x00]
	lsls r3, r0, #0x04
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080FB16E
	movs r0, #0x20
	negs r0, r0
	orrs r2, r0
_080FB16E:
	adds r0, r3, r2
	lsls r5, r0, #0x08
	ldrb r1, [r7, #0x04]
	movs r2, #0x1F
	ands r2, r1
	ldrb r0, [r7, #0x01]
	lsls r3, r0, #0x04
	movs r0, #0x10
	ands r0, r1
	adds r4, r1, #0x0
	cmp r0, #0x00
	beq _080FB18C
	movs r0, #0x20
	negs r0, r0
	orrs r2, r0
_080FB18C:
	adds r0, r3, r2
	lsls r2, r0, #0x08
	lsrs r3, r4, #0x02
	movs r0, #0x18
	ands r3, r0
	ldrb r0, [r7, #0x03]
	lsrs r0, r0, #0x05
	orrs r3, r0
	ldrb r1, [r7, #0x02]
	movs r0, #0x7F
	ands r0, r1
	lsls r1, r0, #0x03
	movs r0, #0x40
	ands r0, r4
	cmp r0, #0x00
	beq _080FB1B2
	movs r0, #0x20
	negs r0, r0
	orrs r3, r0
_080FB1B2:
	adds r0, r1, r3
	lsls r3, r0, #0x08
	movs r0, #0x01
	mov r9, r0
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	mov r0, r10
	adds r1, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldrb r0, [r7, #0x10]
	movs r6, #0x01
	movs r1, #0x83
	lsls r1, r1, #0x02
	add r1, r10
	mov r12, r1
	mov r1, r9
	ands r1, r0
	mov r3, r12
	ldrb r2, [r3, #0x00]
	movs r0, #0x02
	negs r0, r0
	mov r8, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r2, _080FB3FC @ =0x0000020F
	add r2, r10
	str r2, [sp, #0x008]
	lsls r1, r1, #0x01
	ldrb r2, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	ldr r3, [sp, #0x008]
	strb r0, [r3, #0x00]
	ldrb r0, [r7, #0x10]
	lsrs r0, r0, #0x01
	movs r1, #0x07
	ands r0, r1
	ands r0, r1
	lsls r0, r0, #0x01
	mov r3, r12
	ldrb r2, [r3, #0x00]
	subs r1, #0x16
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r0, [r7, #0x10]
	lsrs r0, r0, #0x04
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x04
	movs r2, #0x11
	negs r2, r2
	ands r2, r1
	orrs r2, r0
	strb r2, [r3, #0x00]
	ldrb r0, [r7, #0x10]
	lsrs r0, r0, #0x05
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x05
	movs r4, #0x21
	negs r4, r4
	adds r3, r4, #0x0
	ands r3, r2
	orrs r3, r0
	mov r0, r12
	strb r3, [r0, #0x00]
	ldrb r0, [r7, #0x10]
	lsrs r0, r0, #0x06
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x06
	movs r5, #0x41
	negs r5, r5
	adds r1, r5, #0x0
	ands r1, r3
	orrs r1, r0
	mov r2, r12
	strb r1, [r2, #0x00]
	ldrb r0, [r7, #0x10]
	lsrs r0, r0, #0x07
	ands r0, r6
	lsls r0, r0, #0x07
	movs r3, #0x7F
	ands r1, r3
	orrs r1, r0
	strb r1, [r2, #0x00]
	ldrb r0, [r7, #0x11]
	mov r1, r9
	ands r1, r0
	ldr r3, _080FB400 @ =0x0000020D
	add r3, r10
	ands r1, r6
	ldrb r0, [r3, #0x00]
	mov r2, r8
	ands r2, r0
	orrs r2, r1
	strb r2, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x01
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x01
	movs r1, #0x03
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x02
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x03
	movs r2, #0x09
	negs r2, r2
	ands r2, r1
	orrs r2, r0
	strb r2, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x03
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x04
	movs r1, #0x11
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	str r1, [sp, #0x00C]
	strb r1, [r3, #0x00]
	ldrb r0, [r7, #0x12]
	lsrs r0, r0, #0x07
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x02
	movs r1, #0x05
	negs r1, r1
	mov r8, r1
	ldr r2, [sp, #0x00C]
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x04
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x05
	ands r4, r1
	orrs r4, r0
	strb r4, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x05
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x06
	ands r4, r5
	orrs r4, r0
	strb r4, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x06
	ands r0, r6
	ldr r3, _080FB404 @ =0x0000020E
	add r3, r10
	ands r0, r6
	lsls r0, r0, #0x02
	ldrb r2, [r3, #0x00]
	mov r1, r8
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r0, [r7, #0x12]
	lsrs r0, r0, #0x03
	movs r2, #0x07
	ands r0, r2
	ands r0, r2
	lsls r0, r0, #0x03
	subs r2, #0x40
	ands r2, r1
	orrs r2, r0
	strb r2, [r3, #0x00]
	ldrb r0, [r7, #0x11]
	lsrs r0, r0, #0x07
	ands r0, r6
	ands r0, r6
	lsls r0, r0, #0x06
	ands r5, r2
	orrs r5, r0
	strb r5, [r3, #0x00]
	ldrb r0, [r7, #0x12]
	lsrs r0, r0, #0x06
	ands r0, r6
	lsls r0, r0, #0x07
	movs r1, #0x7F
	ands r5, r1
	orrs r5, r0
	strb r5, [r3, #0x00]
	ldrb r0, [r7, #0x05]
	ands r1, r0
	movs r2, #0xFF
	cmp r1, #0x7F
	beq _080FB34E
	adds r2, r1, #0x0
_080FB34E:
	ldr r0, _080FB408 @ =0x00000222
	add r0, r10
	strb r2, [r0, #0x00]
	ldrb r0, [r7, #0x06]
	movs r1, #0x3F
	ands r1, r0
	movs r2, #0xFF
	cmp r1, #0x3F
	beq _080FB362
	adds r2, r1, #0x0
_080FB362:
	ldr r0, _080FB40C @ =0x00000223
	add r0, r10
	strb r2, [r0, #0x00]
	ldrb r1, [r7, #0x02]
	lsrs r1, r1, #0x07
	ands r1, r6
	ldr r3, _080FB410 @ =0x00000216
	add r3, r10
	ands r1, r6
	lsls r1, r1, #0x01
	ldrb r2, [r3, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldrb r0, [r7, #0x07]
	mov r1, r10
	adds r1, #0x55
	strb r0, [r1, #0x00]
	movs r2, #0x8A
	lsls r2, r2, #0x02
	add r2, r10
	ldrb r1, [r7, #0x0B]
	lsls r1, r1, #0x18
	ldrb r0, [r7, #0x0A]
	lsls r0, r0, #0x10
	orrs r1, r0
	ldrb r0, [r7, #0x09]
	lsls r0, r0, #0x08
	orrs r1, r0
	ldrb r0, [r7, #0x08]
	orrs r1, r0
	str r1, [r2, #0x00]
	movs r2, #0x8B
	lsls r2, r2, #0x02
	add r2, r10
	ldrb r1, [r7, #0x0F]
	lsls r1, r1, #0x18
	ldrb r0, [r7, #0x0E]
	lsls r0, r0, #0x10
	orrs r1, r0
	ldrb r0, [r7, #0x0D]
	lsls r0, r0, #0x08
	orrs r1, r0
	ldrb r0, [r7, #0x0C]
	orrs r1, r0
	str r1, [r2, #0x00]
	ldrb r1, [r7, #0x12]
	movs r0, #0x07
	ands r0, r1
	lsls r1, r0, #0x0F
	mov r3, r12
	ldr r2, [r3, #0x00]
	ldr r3, _080FB414 @ =0xFFFC7FFF
	ands r2, r3
	orrs r2, r1
	mov r1, r12
	str r2, [r1, #0x00]
	cmp r0, #0x00
	bne _080FB418
	adds r0, r3, #0x0
	ands r0, r2
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	mov r2, r12
	str r0, [r2, #0x00]
	ldr r3, [sp, #0x008]
	ldrb r1, [r3, #0x00]
	mov r0, r8
	ands r0, r1
	strb r0, [r3, #0x00]
	b _080FB424
	.byte 0x00, 0x00
_080FB3F8: .4byte 0x083D6C58
_080FB3FC: .4byte 0x0000020F
_080FB400: .4byte 0x0000020D
_080FB404: .4byte 0x0000020E
_080FB408: .4byte 0x00000222
_080FB40C: .4byte 0x00000223
_080FB410: .4byte 0x00000216
_080FB414: .4byte 0xFFFC7FFF
_080FB418:
	ldr r1, [sp, #0x008]
	ldrb r0, [r1, #0x00]
	movs r1, #0x04
	orrs r0, r1
	ldr r2, [sp, #0x008]
	strb r0, [r2, #0x00]
_080FB424:
	ldr r0, _080FB444 @ =0x0000020F
	add r0, r10
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	orrs r1, r2
	strb r1, [r0, #0x00]
	mov r0, r10
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FB444: .4byte 0x0000020F
	thumb_func_start sub_80FB448
sub_80FB448:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	mov r10, r1
	adds r7, r2, #0x0
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	lsls r1, r0, #0x03
	mov r9, r1
	add r9, r0
	ldr r0, _080FB674 @ =0x082FBDC4
	add r9, r0
	movs r5, #0x83
	lsls r5, r5, #0x02
	adds r2, r7, r5
	mov r12, r2
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r3, _080FB678 @ =0x0000020F
	adds r3, r7, r3
	str r3, [sp, #0x000]
	ldrb r1, [r3, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	mov r1, r9
	ldrb r0, [r1, #0x05]
	lsls r0, r0, #0x08
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	mov r3, r9
	ldrb r0, [r3, #0x06]
	lsls r0, r0, #0x08
	adds r2, #0x02
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldrb r0, [r3, #0x07]
	lsls r0, r0, #0x08
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	mov r1, r9
	ldrb r0, [r1, #0x02]
	lsls r0, r0, #0x08
	subs r2, #0x08
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	mov r3, r9
	ldrb r0, [r3, #0x03]
	lsls r0, r0, #0x08
	adds r2, #0x02
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldrb r0, [r3, #0x04]
	lsls r0, r0, #0x08
	ldr r3, _080FB67C @ =0x00000276
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	add r5, r10
	ldrb r1, [r5, #0x00]
	movs r0, #0x0E
	ands r0, r1
	mov r1, r12
	ldrb r2, [r1, #0x00]
	movs r1, #0x0F
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	mov r2, r12
	strb r1, [r2, #0x00]
	ldrb r2, [r5, #0x00]
	movs r0, #0x10
	ands r0, r2
	movs r3, #0x11
	negs r3, r3
	mov r8, r3
	mov r2, r8
	ands r2, r1
	orrs r2, r0
	mov r0, r12
	strb r2, [r0, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x20
	ands r0, r1
	movs r4, #0x21
	negs r4, r4
	adds r3, r4, #0x0
	ands r3, r2
	orrs r3, r0
	mov r1, r12
	strb r3, [r1, #0x00]
	ldrb r0, [r5, #0x00]
	movs r1, #0x40
	ands r1, r0
	movs r6, #0x41
	negs r6, r6
	adds r0, r6, #0x0
	ands r0, r3
	orrs r0, r1
	mov r2, r12
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x00]
	lsrs r1, r1, #0x07
	lsls r1, r1, #0x07
	movs r3, #0x7F
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r3, _080FB680 @ =0x0000020D
	mov r0, r10
	adds r5, r0, r3
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x1F
	lsrs r0, r0, #0x1F
	adds r3, r7, r3
	ldrb r1, [r3, #0x00]
	movs r2, #0x02
	negs r2, r2
	ands r2, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
	ldrb r2, [r5, #0x00]
	movs r1, #0x02
	ands r1, r2
	movs r2, #0x03
	negs r2, r2
	ands r2, r0
	orrs r2, r1
	strb r2, [r3, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x08
	ands r0, r1
	movs r1, #0x09
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r2, [r5, #0x00]
	movs r0, #0x10
	ands r0, r2
	mov r2, r8
	ands r2, r1
	orrs r2, r0
	strb r2, [r3, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x04
	ands r0, r1
	movs r1, #0x05
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r2, [r5, #0x00]
	movs r0, #0x20
	ands r0, r2
	ands r4, r1
	orrs r4, r0
	strb r4, [r3, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x40
	ands r0, r1
	ands r4, r6
	orrs r4, r0
	strb r4, [r3, #0x00]
	ldr r3, _080FB684 @ =0x0000020E
	mov r0, r10
	adds r4, r0, r3
	ldrb r1, [r4, #0x00]
	adds r3, r7, r3
	movs r0, #0x04
	ands r0, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x05
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldrb r2, [r4, #0x00]
	movs r0, #0x38
	ands r0, r2
	movs r2, #0x39
	negs r2, r2
	ands r2, r1
	orrs r2, r0
	strb r2, [r3, #0x00]
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	ands r6, r2
	orrs r6, r0
	strb r6, [r3, #0x00]
	ldrb r0, [r4, #0x00]
	lsrs r0, r0, #0x07
	lsls r0, r0, #0x07
	movs r1, #0x7F
	ands r6, r1
	orrs r6, r0
	strb r6, [r3, #0x00]
	ldr r0, _080FB688 @ =0x00000222
	mov r2, r10
	adds r1, r2, r0
	ldrb r1, [r1, #0x00]
	adds r0, r7, r0
	strb r1, [r0, #0x00]
	ldr r0, _080FB68C @ =0x00000223
	adds r1, r2, r0
	ldrb r1, [r1, #0x00]
	adds r0, r7, r0
	strb r1, [r0, #0x00]
	ldr r1, _080FB690 @ =0x00000216
	adds r0, r2, r1
	ldrb r2, [r0, #0x00]
	adds r1, r7, r1
	movs r0, #0x02
	ands r0, r2
	ldrb r2, [r1, #0x00]
	movs r3, #0x03
	negs r3, r3
	ands r3, r2
	orrs r3, r0
	strb r3, [r1, #0x00]
	mov r0, r10
	adds r0, #0x55
	ldrb r0, [r0, #0x00]
	adds r1, r7, #0x0
	adds r1, #0x55
	strb r0, [r1, #0x00]
	movs r0, #0x8A
	lsls r0, r0, #0x02
	adds r1, r7, r0
	add r0, r10
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	movs r0, #0x8B
	lsls r0, r0, #0x02
	adds r1, r7, r0
	add r0, r10
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	mov r2, r9
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	ands r0, r1
	lsls r1, r0, #0x0F
	mov r3, r12
	ldr r2, [r3, #0x00]
	ldr r3, _080FB694 @ =0xFFFC7FFF
	ands r2, r3
	orrs r2, r1
	mov r1, r12
	str r2, [r1, #0x00]
	cmp r0, #0x00
	bne _080FB698
	adds r0, r3, #0x0
	ands r0, r2
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	mov r2, r12
	str r0, [r2, #0x00]
	ldr r3, [sp, #0x000]
	ldrb r1, [r3, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	b _080FB6A4
	.byte 0x00, 0x00
_080FB674: .4byte 0x082FBDC4
_080FB678: .4byte 0x0000020F
_080FB67C: .4byte 0x00000276
_080FB680: .4byte 0x0000020D
_080FB684: .4byte 0x0000020E
_080FB688: .4byte 0x00000222
_080FB68C: .4byte 0x00000223
_080FB690: .4byte 0x00000216
_080FB694: .4byte 0xFFFC7FFF
_080FB698:
	ldr r1, [sp, #0x000]
	ldrb r0, [r1, #0x00]
	movs r1, #0x04
	orrs r0, r1
	ldr r2, [sp, #0x000]
	strb r0, [r2, #0x00]
_080FB6A4:
	ldr r2, _080FB6D0 @ =0x0000020F
	mov r3, r10
	adds r0, r3, r2
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	adds r2, r7, r2
	lsrs r1, r1, #0x1F
	ldrb r3, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FB6D0: .4byte 0x0000020F
	thumb_func_start sub_80FB6D4
sub_80FB6D4:
	push {r4, r5, lr}
	adds r5, r1, #0x0
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r1, _080FB708 @ =0x083D6C58
	adds r0, r0, r1
	ldr r3, [r0, #0x00]
	ldrb r0, [r3, #0x03]
	lsls r0, r0, #0x08
	ldrb r1, [r3, #0x02]
	orrs r0, r1
	subs r3, r3, r0
	ldr r4, _080FB70C @ =0x082FBDC4
	ldr r0, _080FB710 @ =0x00000222
	adds r2, r2, r0
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r3
	ldrh r2, [r0, #0x00]
	ldrb r0, [r4, #0x01]
	lsls r0, r0, #0x08
	ldrb r1, [r4, #0x00]
	orrs r1, r0
	movs r0, #0x00
	b _080FB72A
	.byte 0x00, 0x00
_080FB708: .4byte 0x083D6C58
_080FB70C: .4byte 0x082FBDC4
_080FB710: .4byte 0x00000222
_080FB714:
	cmp r1, r2
	bne _080FB71C
	movs r0, #0x01
	b _080FB732
_080FB71C:
	adds r4, #0x09
	ldrb r0, [r4, #0x01]
	lsls r0, r0, #0x08
	ldrb r1, [r4, #0x00]
	orrs r1, r0
	ldrb r0, [r5, #0x00]
	adds r0, #0x01
_080FB72A:
	strb r0, [r5, #0x00]
	cmp r1, #0x00
	bne _080FB714
	movs r0, #0x00
_080FB732:
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start get_field_object_type
get_field_object_type: @ 080FB738
	push {lr}
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	lsls r1, r1, #0x18
	lsrs r3, r1, #0x18
	cmp r3, #0x01
	bls _080FB770
	lsls r0, r0, #0x02
	ldr r1, _080FB76C @ =0x083D6C58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldrb r0, [r1, #0x07]
	lsls r0, r0, #0x08
	ldrb r2, [r1, #0x06]
	orrs r0, r2
	subs r1, r1, r0
	lsls r0, r3, #0x02
	adds r0, r0, r3
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldrb r0, [r1, #0x12]
	lsrs r0, r0, #0x03
	movs r1, #0x07
	ands r0, r1
	b _080FB772
	.byte 0x00, 0x00
_080FB76C: .4byte 0x083D6C58
_080FB770:
	movs r0, #0x00
_080FB772:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start get_field_object_count
get_field_object_count: @ 080FB778
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r2, _080FB78C @ =0x083D6C58
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x01]
	lsrs r0, r0, #0x03
	strb r0, [r1, #0x00]
	ldrb r0, [r1, #0x00]
	bx lr
_080FB78C: .4byte 0x083D6C58
	thumb_func_start sub_80FB790
sub_80FB790:
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r2, _080FB7B8 @ =0x083D6C58
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	ldrb r3, [r0, #0x01]
	lsls r3, r3, #0x02
	ldrb r2, [r0, #0x00]
	lsrs r2, r2, #0x06
	orrs r3, r2
	movs r2, #0x1F
	ands r3, r2
	strb r3, [r1, #0x00]
	ldrb r1, [r0, #0x05]
	lsls r1, r1, #0x08
	ldrb r2, [r0, #0x04]
	orrs r1, r2
	subs r0, r0, r1
	bx lr
	.byte 0x00, 0x00
_080FB7B8: .4byte 0x083D6C58
	thumb_func_start sub_80FB7BC
sub_80FB7BC:
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r2, _080FB7DC @ =0x083D6C58
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	ldrb r3, [r0, #0x00]
	movs r2, #0x3F
	ands r2, r3
	strb r2, [r1, #0x00]
	ldrb r1, [r0, #0x03]
	lsls r1, r1, #0x08
	ldrb r2, [r0, #0x02]
	orrs r1, r2
	subs r0, r0, r1
	bx lr
	.byte 0x00, 0x00
_080FB7DC: .4byte 0x083D6C58
	thumb_func_start sub_80FB7E0
sub_80FB7E0:
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r1, _080FB7EC @ =0x083D7458
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bx lr
_080FB7EC: .4byte 0x083D7458
	thumb_func_start sub_80FB7F0
sub_80FB7F0:
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0E
	ldr r1, _080FB7FC @ =0x0851FA00
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bx lr
_080FB7FC: .4byte 0x0851FA00
	thumb_func_start sub_80FB800
sub_80FB800:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r4, #0x0
	adds r5, #0x0C
	ldr r7, [r4, #0x00]
	ldr r2, _080FB848 @ =0x00007FFF
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FB844
	adds r5, r4, #0x0
	adds r5, #0x1C
	movs r0, #0x0C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bge _080FB862
	ldrb r1, [r4, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FB84C
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FB85C
_080FB844:
	movs r0, #0x00
	b _080FB87C
_080FB848: .4byte 0x00007FFF
_080FB84C:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FB85C:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FB866
_080FB862:
	movs r0, #0x0C
	ldsb r0, [r5, r0]
_080FB866:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	ldr r3, _080FB884 @ =0x00007FFF
	str r3, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FB87C:
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_080FB884: .4byte 0x00007FFF
	thumb_func_start sub_80FB888
sub_80FB888:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r4, r5, #0x0
	adds r4, #0x0C
	ldr r7, [r5, #0x00]
	ldr r2, _080FB8D0 @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r7, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FB8CC
	adds r4, r5, #0x0
	adds r4, #0x1C
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	bge _080FB8EA
	ldrb r1, [r5, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FB8D4
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FB8E4
_080FB8CC:
	movs r0, #0x00
	b _080FB90A
_080FB8D0: .4byte 0x00007FFF
_080FB8D4:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FB8E4:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FB8EE
_080FB8EA:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
_080FB8EE:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	movs r0, #0x08
	ldsh r3, [r4, r0]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r7, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FB90A:
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FB914
sub_80FB914:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r5, #0x0C
	ldr r7, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bge _080FB958
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FB942
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FB952
	b _080FB990
_080FB942:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FB952:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FB95C
_080FB958:
	movs r0, #0x0C
	ldsb r0, [r5, r0]
_080FB95C:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	ldr r6, _080FB98C @ =0x00007FFF
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	adds r2, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FB990
	adds r5, #0x10
	str r6, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r4, #0x0
	adds r3, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	b _080FB992
_080FB98C: .4byte 0x00007FFF
_080FB990:
	movs r0, #0x00
_080FB992:
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FB99C
sub_80FB99C:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r4, #0x0C
	ldr r6, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	bge _080FB9E0
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FB9CA
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FB9DA
	b _080FBA1C
_080FB9CA:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FB9DA:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FB9E4
_080FB9E0:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
_080FB9E4:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r5, [r0, #0x28]
	ldr r2, _080FBA18 @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FBA1C
	adds r4, #0x10
	movs r0, #0x08
	ldsh r3, [r4, r0]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	b _080FBA1E
_080FBA18: .4byte 0x00007FFF
_080FBA1C:
	movs r0, #0x00
_080FBA1E:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBA28
sub_80FBA28:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r2, r1, #0x0
	adds r2, #0x0C
	ldr r5, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r2, r0]
	cmp r0, #0x00
	bge _080FBA6C
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FBA56
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FBA66
	b _080FBB44
_080FBA56:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	mov r1, sp
	strb r0, [r1, #0x00]
_080FBA66:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _080FBA70
_080FBA6C:
	movs r0, #0x0C
	ldsb r0, [r2, r0]
_080FBA70:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	ldr r0, [r5, #0x0C]
	ldr r1, [r4, #0x0C]
	subs r0, r0, r1
	ldr r1, [r5, #0x10]
	ldr r2, [r4, #0x10]
	subs r1, r1, r2
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x1D
	cmp r0, #0x07
	bhi _080FBB44
	lsls r0, r0, #0x02
	ldr r1, _080FBA98 @ =0x080FBA9C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_080FBA98: .4byte 0x080FBA9C
	.byte 0xBC, 0xBA, 0x0F, 0x08, 0xCA, 0xBA, 0x0F, 0x08, 0xD6, 0xBA, 0x0F, 0x08, 0xF0, 0xBA, 0x0F, 0x08
	.byte 0xFE, 0xBA, 0x0F, 0x08, 0x0C, 0xBB, 0x0F, 0x08, 0x1E, 0xBB, 0x0F, 0x08, 0x2E, 0xBB, 0x0F, 0x08
	.byte 0x20, 0x1C, 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x02, 0x38, 0x2E, 0xE0, 0x20, 0x1C
	.byte 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x20, 0xE0, 0x20, 0x1C, 0x24, 0x30, 0x01, 0x78
	.byte 0x07, 0x20, 0x08, 0x40, 0x00, 0x28, 0x2F, 0xD0, 0x48, 0x07, 0x40, 0x0F, 0x03, 0x28, 0x2B, 0xD8
	.byte 0x01, 0x20, 0x2A, 0xE0, 0x20, 0x1C, 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x02, 0x38
	.byte 0x0C, 0xE0, 0x20, 0x1C, 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x03, 0x38, 0x05, 0xE0
	.byte 0x20, 0x1C, 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x04, 0x38, 0x02, 0x28, 0x13, 0xD8
	.byte 0xE6, 0xE7, 0x20, 0x1C, 0x24, 0x30, 0x00, 0x78, 0x40, 0x07, 0x40, 0x0F, 0x04, 0x28, 0x0B, 0xD9
	.byte 0xDE, 0xE7, 0x20, 0x1C, 0x24, 0x30, 0x01, 0x78, 0x48, 0x07, 0x40, 0x0F, 0x05, 0x28, 0xD7, 0xD8
	.byte 0x07, 0x20, 0x08, 0x40, 0x00, 0x28, 0xD3, 0xD0
_080FBB44:
	movs r0, #0x00
	add sp, #0x004
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBB50
sub_80FBB50:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	mov r12, r2
	ldr r0, [sp, #0x01C]
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	mov r9, r3
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r8, r0
	ldr r2, [r7, #0x0C]
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _080FBB76
	adds r0, #0xFF
_080FBB76:
	asrs r5, r0, #0x08
	movs r1, #0x00
	ldsh r0, [r6, r1]
	subs r4, r5, r0
	mov r3, r12
	ldr r1, [r3, #0x0C]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _080FBB8A
	adds r0, #0xFF
_080FBB8A:
	asrs r3, r0, #0x08
	cmp r4, r3
	bgt _080FBC06
	movs r2, #0x02
	ldsh r0, [r6, r2]
	adds r0, r5, r0
	cmp r0, r3
	blt _080FBC06
	ldr r2, [r7, #0x10]
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _080FBBA4
	adds r0, #0xFF
_080FBBA4:
	asrs r5, r0, #0x08
	movs r3, #0x06
	ldsh r0, [r6, r3]
	subs r4, r5, r0
	mov r0, r12
	ldr r1, [r0, #0x10]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _080FBBB8
	adds r0, #0xFF
_080FBBB8:
	asrs r3, r0, #0x08
	cmp r4, r3
	bgt _080FBC06
	movs r2, #0x04
	ldsh r0, [r6, r2]
	adds r0, r5, r0
	cmp r0, r3
	blt _080FBC06
	ldr r1, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r2, r1, r0
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _080FBBD6
	adds r0, #0xFF
_080FBBD6:
	asrs r5, r0, #0x08
	mov r3, r8
	lsls r0, r3, #0x10
	asrs r0, r0, #0x10
	subs r4, r5, r0
	mov r0, r12
	ldr r1, [r0, #0x14]
	ldr r0, [r0, #0x18]
	adds r1, r1, r0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _080FBBF0
	adds r0, #0xFF
_080FBBF0:
	asrs r3, r0, #0x08
	cmp r4, r3
	bgt _080FBC06
	mov r2, r9
	lsls r0, r2, #0x10
	asrs r0, r0, #0x10
	adds r0, r5, r0
	cmp r0, r3
	blt _080FBC06
	movs r0, #0x01
	b _080FBC08
_080FBC06:
	movs r0, #0x00
_080FBC08:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_80FBC14
sub_80FBC14:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	adds r4, r0, #0x0
	mov r12, r1
	mov r8, r2
	ldr r0, [sp, #0x020]
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	mov r10, r3
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r9, r0
	ldr r2, _080FBC60 @ =0x083A05EC
	ldr r0, _080FBC64 @ =0x00000216
	add r0, r12
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	mov r0, r12
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _080FBC78
	cmp r0, #0x01
	bgt _080FBC68
	cmp r0, #0x00
	beq _080FBC6E
	b _080FBC8C
_080FBC60: .4byte 0x083A05EC
_080FBC64: .4byte 0x00000216
_080FBC68:
	cmp r0, #0x02
	beq _080FBC82
	b _080FBC8C
_080FBC6E:
	ldrh r0, [r4, #0x00]
	ldrh r3, [r4, #0x02]
	ldrh r5, [r4, #0x04]
	ldrh r6, [r4, #0x06]
	b _080FBC94
_080FBC78:
	ldrh r0, [r4, #0x06]
	ldrh r3, [r4, #0x04]
	ldrh r5, [r4, #0x00]
	ldrh r6, [r4, #0x02]
	b _080FBC94
_080FBC82:
	ldrh r0, [r4, #0x02]
	ldrh r3, [r4, #0x00]
	ldrh r5, [r4, #0x06]
	ldrh r6, [r4, #0x04]
	b _080FBC94
_080FBC8C:
	ldrh r0, [r4, #0x04]
	ldrh r3, [r4, #0x06]
	ldrh r5, [r4, #0x02]
	ldrh r6, [r4, #0x00]
_080FBC94:
	mov r1, r12
	ldr r4, [r1, #0x0C]
	adds r1, r4, #0x0
	cmp r4, #0x00
	bge _080FBCA0
	adds r1, #0xFF
_080FBCA0:
	asrs r7, r1, #0x08
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	subs r0, r7, r0
	mov r2, r8
	ldr r1, [r2, #0x0C]
	adds r2, r1, #0x0
	cmp r1, #0x00
	bge _080FBCB4
	adds r2, #0xFF
_080FBCB4:
	asrs r2, r2, #0x08
	cmp r0, r2
	bgt _080FBD34
	lsls r0, r3, #0x10
	asrs r0, r0, #0x10
	adds r0, r7, r0
	cmp r0, r2
	blt _080FBD34
	mov r3, r12
	ldr r4, [r3, #0x10]
	adds r0, r4, #0x0
	cmp r4, #0x00
	bge _080FBCD0
	adds r0, #0xFF
_080FBCD0:
	asrs r7, r0, #0x08
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	subs r0, r7, r0
	mov r2, r8
	ldr r1, [r2, #0x10]
	adds r2, r1, #0x0
	cmp r1, #0x00
	bge _080FBCE4
	adds r2, #0xFF
_080FBCE4:
	asrs r2, r2, #0x08
	cmp r0, r2
	bgt _080FBD34
	lsls r0, r6, #0x10
	asrs r0, r0, #0x10
	adds r0, r7, r0
	cmp r0, r2
	blt _080FBD34
	mov r3, r12
	ldr r1, [r3, #0x14]
	ldr r0, [r3, #0x18]
	adds r2, r1, r0
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _080FBD04
	adds r0, #0xFF
_080FBD04:
	asrs r6, r0, #0x08
	mov r1, r9
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	subs r5, r6, r0
	mov r3, r8
	ldr r1, [r3, #0x14]
	ldr r0, [r3, #0x18]
	adds r1, r1, r0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _080FBD1E
	adds r0, #0xFF
_080FBD1E:
	asrs r4, r0, #0x08
	cmp r5, r4
	bgt _080FBD34
	mov r2, r10
	lsls r0, r2, #0x10
	asrs r0, r0, #0x10
	adds r0, r6, r0
	cmp r0, r4
	blt _080FBD34
	movs r0, #0x01
	b _080FBD36
_080FBD34:
	movs r0, #0x00
_080FBD36:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_80FBD44
sub_80FBD44:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r3, r0, #0x0
	adds r6, r1, #0x0
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r4, [r0, #0x00]
	lsls r0, r4, #0x1D
	lsrs r5, r0, #0x1F
	lsls r0, r5, #0x02
	adds r0, r0, r3
	ldr r2, [r0, #0x28]
	movs r7, #0x83
	lsls r7, r7, #0x02
	mov r12, r7
	mov r1, r12
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	ldr r7, _080FBDBC @ =0x00000352
	mov r8, r7
	adds r0, r2, r7
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r1, r0
	ldr r7, _080FBDC0 @ =0x0000020D
	adds r0, r2, r7
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	ands r1, r0
	cmp r1, #0x00
	bne _080FBDD0
	adds r1, r3, #0x0
	adds r1, #0x28
	movs r0, #0x04
	ands r0, r4
	cmp r0, #0x00
	bne _080FBD9C
	adds r1, #0x04
_080FBD9C:
	ldr r2, [r1, #0x00]
	mov r1, r12
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	mov r3, r8
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r1, r0
	cmp r1, #0x00
	bne _080FBDC4
	movs r0, #0x00
	b _080FBDD4
_080FBDBC: .4byte 0x00000352
_080FBDC0: .4byte 0x0000020D
_080FBDC4:
	lsrs r0, r4, #0x02
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	strb r0, [r6, #0x00]
	b _080FBDD2
_080FBDD0:
	strb r5, [r6, #0x00]
_080FBDD2:
	movs r0, #0x01
_080FBDD4:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBDE0
sub_80FBDE0:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	lsls r2, r2, #0x10
	lsrs r7, r2, #0x10
	lsls r3, r3, #0x10
	lsrs r6, r3, #0x10
	ldr r0, [r4, #0x0C]
	cmp r0, #0x00
	bge _080FBDF6
	adds r0, #0xFF
_080FBDF6:
	lsls r0, r0, #0x08
	lsrs r2, r0, #0x10
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _080FBE02
	adds r0, #0xFF
_080FBE02:
	lsls r0, r0, #0x08
	lsrs r3, r0, #0x10
	ldr r1, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r0, r1, r0
	cmp r0, #0x00
	bge _080FBE12
	adds r0, #0xFF
_080FBE12:
	lsls r0, r0, #0x08
	lsrs r1, r0, #0x10
	lsls r0, r2, #0x10
	asrs r4, r0, #0x10
	movs r2, #0x00
	ldsh r0, [r5, r2]
	cmp r4, r0
	blt _080FBE54
	movs r2, #0x02
	ldsh r0, [r5, r2]
	cmp r4, r0
	bgt _080FBE54
	lsls r0, r3, #0x10
	asrs r4, r0, #0x10
	movs r2, #0x06
	ldsh r0, [r5, r2]
	cmp r4, r0
	blt _080FBE54
	movs r2, #0x04
	ldsh r0, [r5, r2]
	cmp r4, r0
	bgt _080FBE54
	lsls r0, r1, #0x10
	lsls r1, r6, #0x10
	asrs r3, r0, #0x10
	cmp r0, r1
	blt _080FBE54
	lsls r0, r7, #0x10
	asrs r0, r0, #0x10
	cmp r3, r0
	bgt _080FBE54
	movs r0, #0x01
	b _080FBE56
_080FBE54:
	movs r0, #0x00
_080FBE56:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_80FBE5C
sub_80FBE5C:
	push {lr}
	ldr r0, [r1, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _080FBE74
	movs r0, #0x00
	b _080FBE76
_080FBE74:
	movs r0, #0x01
_080FBE76:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBE7C
sub_80FBE7C:
	push {lr}
	ldr r0, [r1, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r1, r0, #0x1D
	lsrs r1, r1, #0x1F
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r0, r1
	cmp r0, #0x00
	bne _080FBE9A
	movs r0, #0x01
	b _080FBE9C
_080FBE9A:
	movs r0, #0x00
_080FBE9C:
	pop {r1}
	bx r1
	thumb_func_start sub_80FBEA0
sub_80FBEA0:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r4, #0x0C
	ldr r6, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	bge _080FBEE6
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FBED0
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FBEE0
	movs r0, #0x00
	b _080FBF06
_080FBED0:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FBEE0:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FBEEA
_080FBEE6:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
_080FBEEA:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	movs r0, #0x08
	ldsh r3, [r4, r0]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FBF06:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBF10
sub_80FBF10:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r5, #0x0C
	ldr r6, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bge _080FBF56
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FBF40
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FBF50
	movs r0, #0x00
	b _080FBF70
_080FBF40:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FBF50:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FBF5A
_080FBF56:
	movs r0, #0x0C
	ldsb r0, [r5, r0]
_080FBF5A:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	ldr r3, _080FBF78 @ =0x00007FFF
	str r3, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FBF70:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_080FBF78: .4byte 0x00007FFF
	thumb_func_start sub_80FBF7C
sub_80FBF7C:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r4, #0x0C
	ldr r6, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	bge _080FBFC2
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FBFAC
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FBFBC
	movs r0, #0x00
	b _080FBFE2
_080FBFAC:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FBFBC:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FBFC6
_080FBFC2:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
_080FBFC6:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	movs r0, #0x08
	ldsh r3, [r4, r0]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FBFE2:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FBFEC
sub_80FBFEC:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r5, #0x0C
	ldr r6, [r1, #0x00]
	movs r0, #0x0C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bge _080FC032
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FC01C
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FC02C
	movs r0, #0x00
	b _080FC04C
_080FC01C:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	add r1, sp, #0x004
	strb r0, [r1, #0x00]
_080FC02C:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _080FC036
_080FC032:
	movs r0, #0x0C
	ldsb r0, [r5, r0]
_080FC036:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	ldr r3, _080FC054 @ =0x00007FFF
	str r3, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FC04C:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_080FC054: .4byte 0x00007FFF
	thumb_func_start sub_80FC058
sub_80FC058:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r4, #0x0C
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	bge _080FC09C
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FC086
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FC096
	movs r0, #0x00
	b _080FC0B8
_080FC086:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	mov r1, sp
	strb r0, [r1, #0x00]
_080FC096:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _080FC0A0
_080FC09C:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
_080FC0A0:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x28]
	movs r0, #0x08
	ldsh r2, [r4, r0]
	movs r0, #0x0A
	ldsh r3, [r4, r0]
	adds r0, r4, #0x0
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FC0B8:
	add sp, #0x004
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start sub_80FC0C0
sub_80FC0C0:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r5, #0x0C
	movs r0, #0x0C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bge _080FC104
	ldrb r1, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FC0EE
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FC0FE
	movs r0, #0x00
	b _080FC11C
_080FC0EE:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	mov r1, sp
	strb r0, [r1, #0x00]
_080FC0FE:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _080FC108
_080FC104:
	movs r0, #0x0C
	ldsb r0, [r5, r0]
_080FC108:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r1, [r0, #0x28]
	ldr r2, _080FC124 @ =0x00007FFF
	adds r0, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
_080FC11C:
	add sp, #0x004
	pop {r4, r5}
	pop {r1}
	bx r1
_080FC124: .4byte 0x00007FFF
	thumb_func_start sub_80FC128
sub_80FC128:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r0, #0x0C
	ldr r1, [r1, #0x00]
	movs r3, #0x08
	ldsh r2, [r0, r3]
	movs r4, #0x0A
	ldsh r3, [r0, r4]
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FC148
sub_80FC148:
	push {lr}
	adds r0, r1, #0x0
	ldr r1, [r0, #0x00]
	adds r0, #0x0C
	ldr r2, _080FC160 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	pop {r1}
	bx r1
_080FC160: .4byte 0x00007FFF
	thumb_func_start sub_80FC164
sub_80FC164:
	push {lr}
	adds r2, r0, #0x0
	ldr r3, [r1, #0x00]
	adds r1, #0x0C
	movs r0, #0x0C
	ldsb r0, [r1, r0]
	cmp r0, #0x00
	blt _080FC178
	ldrb r1, [r1, #0x0C]
	b _080FC184
_080FC178:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r1, r0, #0x1F
_080FC184:
	movs r0, #0x00
	ldsb r0, [r3, r0]
	cmp r0, r1
	beq _080FC190
	movs r0, #0x00
	b _080FC192
_080FC190:
	movs r0, #0x01
_080FC192:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80FC198
sub_80FC198:
	push {lr}
	ldr r2, _080FC1E4 @ =0x03000FFC
	ldr r0, _080FC1E8 @ =0x03000D40
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	lsls r1, r0, #0x03
	subs r1, r1, r0
	lsls r1, r1, #0x05
	subs r1, r1, r0
	lsls r1, r1, #0x03
	adds r1, #0x10
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	ldr r2, _080FC1EC @ =0x040000D4
	movs r3, #0xEE
	lsls r3, r3, #0x01
	adds r1, r0, r3
	str r1, [r2, #0x00]
	ldr r1, _080FC1F0 @ =0x03000FC0
	ldr r3, [r1, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x20
	str r1, [r2, #0x04]
	ldr r1, _080FC1F4 @ =0x840000DB
	str r1, [r2, #0x08]
	ldr r1, [r2, #0x08]
	movs r1, #0xA9
	lsls r1, r1, #0x03
	adds r0, r0, r1
	movs r2, #0xE5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	movs r2, #0xD4
	bl CpuSet
	pop {r0}
	bx r0
_080FC1E4: .4byte 0x03000FFC
_080FC1E8: .4byte 0x03000D40
_080FC1EC: .4byte 0x040000D4
_080FC1F0: .4byte 0x03000FC0
_080FC1F4: .4byte 0x840000DB
	thumb_func_start sub_80FC1F8
sub_80FC1F8:
	push {r4, lr}
	ldr r2, _080FC248 @ =0x03000FFC
	ldr r0, _080FC24C @ =0x03000D40
	ldr r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x05
	subs r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, #0x10
	ldr r1, [r2, #0x00]
	adds r1, r1, r0
	ldr r2, _080FC250 @ =0x040000D4
	ldr r0, _080FC254 @ =0x03000FC0
	ldr r3, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x20
	str r0, [r2, #0x00]
	movs r4, #0xEE
	lsls r4, r4, #0x01
	adds r0, r1, r4
	str r0, [r2, #0x04]
	ldr r0, _080FC258 @ =0x840000DB
	str r0, [r2, #0x08]
	ldr r0, [r2, #0x08]
	movs r2, #0xE5
	lsls r2, r2, #0x02
	adds r0, r3, r2
	movs r4, #0xA9
	lsls r4, r4, #0x03
	adds r1, r1, r4
	movs r2, #0xD4
	bl CpuSet
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FC248: .4byte 0x03000FFC
_080FC24C: .4byte 0x03000D40
_080FC250: .4byte 0x040000D4
_080FC254: .4byte 0x03000FC0
_080FC258: .4byte 0x840000DB
	thumb_func_start init_btl_process_80FC25C
init_btl_process_80FC25C: @ 080FC25C
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	adds r5, r3, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	bl __7ProcessUcPc
	ldr r0, _080FC2F0 @ =0x08CDC338
	str r0, [r6, #0x18]
	ldr r0, _080FC2F4 @ =0x03000FDC
	str r5, [r0, #0x00]
	ldr r4, _080FC2F8 @ =0x0300034C
	movs r1, #0x8D
	lsls r1, r1, #0x04
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r4, #0x1C]
	bl init_genrand__FP6RandomUl
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrh r0, [r2, #0x00]
	ldr r3, _080FC2FC @ =0x000003FF
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x01
	ldrb r1, [r2, #0x00]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	movs r1, #0x11
	negs r1, r1
	ands r0, r1
	subs r1, #0x10
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x44
	movs r0, #0x0A
	strb r0, [r1, #0x00]
	adds r1, #0x01
	movs r0, #0x08
	strb r0, [r1, #0x00]
	ldr r1, _080FC300 @ =0x03000FE0
	ldr r0, _080FC304 @ =0x080FC439
	str r0, [r1, #0x00]
	movs r0, #0x02
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bgt _080FC2E6
	ldr r0, _080FC308 @ =0x0850300C
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x05
	adds r1, r1, r0
	ldrb r0, [r1, #0x03]
	strb r0, [r5, #0x02]
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bgt _080FC2E6
	ldr r1, _080FC30C @ =0x08200205
	ldr r0, [r6, #0x14]
	movs r2, #0x92
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	strb r0, [r5, #0x02]
_080FC2E6:
	adds r0, r6, #0x0
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_080FC2F0: .4byte 0x08CDC338
_080FC2F4: .4byte 0x03000FDC
_080FC2F8: .4byte 0x0300034C
_080FC2FC: .4byte 0x000003FF
_080FC300: .4byte 0x03000FE0
_080FC304: .4byte btl_80FC438
_080FC308: .4byte 0x0850300C
_080FC30C: .4byte 0x08200205
	thumb_func_start btl_80FC310
btl_80FC310: @ 080FC310
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	ldr r0, _080FC424 @ =0x08CDC338
	str r0, [r5, #0x18]
	ldr r1, _080FC428 @ =0x0300034C
	adds r2, r1, #0x0
	adds r2, #0x44
	movs r0, #0x0A
	strb r0, [r2, #0x00]
	adds r1, #0x45
	movs r0, #0x02
	strb r0, [r1, #0x00]
	ldr r4, _080FC42C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	beq _080FC3F0
	bl sub_810CDB4
	ldr r0, [r4, #0x00]
	movs r1, #0x97
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x02
	bl runtime_install_interrupt_callback__FiPFv_v
	ldr r0, [r4, #0x00]
	ldr r4, [r0, #0x78]
	cmp r4, #0x00
	beq _080FC35A
_080FC34E:
	adds r0, r4, #0x0
	bl sub_807C298
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _080FC34E
_080FC35A:
	ldr r4, _080FC42C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC370
	movs r1, #0x03
	bl sub_80F2130
_080FC370:
	ldr r0, [r4, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC384
	movs r1, #0x03
	bl sub_8082D60
_080FC384:
	ldr r0, [r4, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC398
	movs r1, #0x03
	bl sub_81166AC
_080FC398:
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC3AC
	movs r1, #0x03
	bl sub_80854F8
_080FC3AC:
	ldr r0, [r4, #0x00]
	movs r1, #0xBC
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC3C0
	movs r1, #0x03
	bl sub_80E2EDC
_080FC3C0:
	ldr r0, _080FC430 @ =0x02000010
	movs r1, #0x00
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	bl heap_free__FPv
	movs r0, #0x00
	str r0, [r4, #0x00]
	bl sprite_context_release__Fv
_080FC3F0:
	ldr r4, _080FC434 @ =0x03000FDC
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	beq _080FC400
	bl heap_free__FPv
	movs r0, #0x00
	str r0, [r4, #0x00]
_080FC400:
	ldr r0, [r5, #0x14]
	bl enable__7Process
	ldr r1, _080FC428 @ =0x0300034C
	adds r1, #0x79
	ldrb r2, [r1, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl _._7Process
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FC424: .4byte 0x08CDC338
_080FC428: .4byte 0x0300034C
_080FC42C: .4byte 0x03000FD8
_080FC430: .4byte 0x02000010
_080FC434: .4byte 0x03000FDC
	thumb_func_start btl_80FC438
btl_80FC438: @ 080FC438
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	ldr r0, _080FC588 @ =0x03000FD8
	mov r8, r0
	movs r4, #0xEA
	lsls r4, r4, #0x02
	ldr r2, _080FC58C @ =0x082001F8
	movs r0, #0x00
	adds r1, r4, #0x0
	bl heap_alloc__FiUiPc
	adds r1, r0, #0x0
	mov r2, r8
	str r1, [r2, #0x00]
	ldr r0, _080FC590 @ =0x03001034
	mov r9, r0
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r2, r4, #0x0
	bl _call_via_r3
	mov r2, r8
	ldr r1, [r2, #0x00]
	subs r4, #0xD0
	adds r1, r1, r4
	ldr r5, _080FC594 @ =0x03000FDC
	ldr r0, [r5, #0x00]
	str r0, [r1, #0x00]
	ldr r6, _080FC598 @ =0x00008E5C
	ldr r2, _080FC59C @ =0x08200200
	movs r0, #0x01
	adds r1, r6, #0x0
	bl heap_alloc__FiUiPc
	adds r1, r0, #0x0
	str r1, [r5, #0x00]
	mov r0, r9
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r2, r6, #0x0
	bl _call_via_r3
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r4, r2, r4
	ldr r1, [r4, #0x00]
	ldr r0, _080FC5A0 @ =0x0000FFFE
	strh r0, [r1, #0x06]
	movs r4, #0xF8
	lsls r4, r4, #0x01
	adds r2, r2, r4
	ldr r0, [r5, #0x00]
	ldr r1, _080FC5A4 @ =0x0000548F
	adds r0, r0, r1
	movs r1, #0x20
	negs r1, r1
	ands r0, r1
	str r0, [r2, #0x00]
	movs r3, #0x00
	mov r4, r8
	adds r7, r4, #0x0
	movs r2, #0x00
	movs r6, #0x98
	lsls r6, r6, #0x01
_080FC4BC:
	ldr r1, [r4, #0x00]
	lsls r0, r3, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r5, #0x00]
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r2, r2, r6
	adds r0, r3, #0x1
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r5, #0x00]
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r2, r2, r6
	adds r0, r3, #0x2
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r5, #0x00]
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r2, r2, r6
	adds r0, r3, #0x3
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r5, #0x00]
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r2, r2, r6
	adds r3, #0x04
	cmp r3, #0x07
	ble _080FC4BC
	ldr r2, [r7, #0x00]
	ldr r0, _080FC5A8 @ =0x080802DD
	str r0, [r2, #0x24]
	ldr r1, _080FC5AC @ =0x03000FE0
	ldr r0, _080FC5B0 @ =0x080FC8A5
	str r0, [r1, #0x00]
	movs r4, #0xB6
	lsls r4, r4, #0x02
	adds r0, r2, r4
	ldr r3, [r0, #0x00]
	ldrh r1, [r3, #0x00]
	subs r4, #0x22
	adds r0, r2, r4
	strh r1, [r0, #0x00]
	ldrb r0, [r3, #0x05]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	ldr r1, _080FC5B4 @ =0x000002B9
	adds r2, r2, r1
	strb r0, [r2, #0x00]
	ldr r0, [r7, #0x00]
	ldrb r1, [r3, #0x02]
	movs r2, #0xAE
	lsls r2, r2, #0x02
	adds r0, r0, r2
	strb r1, [r0, #0x00]
	ldr r0, [r7, #0x00]
	ldrb r1, [r3, #0x04]
	adds r4, #0x04
	adds r0, r0, r4
	strb r1, [r0, #0x00]
	ldr r2, [r7, #0x00]
	ldrb r1, [r3, #0x05]
	lsls r1, r1, #0x1B
	ldr r0, _080FC5B8 @ =0x000002BE
	adds r2, r2, r0
	movs r4, #0x01
	lsrs r1, r1, #0x1F
	ldrb r3, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x03
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0xAA
	bl sprite_context_init__FUsUcUcUc
	ldr r2, _080FC5BC @ =0x0203FFB8
	ldrb r0, [r2, #0x00]
	orrs r0, r4
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FC588: .4byte 0x03000FD8
_080FC58C: .4byte 0x082001F8
_080FC590: .4byte 0x03001034
_080FC594: .4byte 0x03000FDC
_080FC598: .4byte 0x00008E5C
_080FC59C: .4byte 0x08200200
_080FC5A0: .4byte 0x0000FFFE
_080FC5A4: .4byte 0x0000548F
_080FC5A8: .4byte sub_80802DC
_080FC5AC: .4byte 0x03000FE0
_080FC5B0: .4byte btl_80FC8A4
_080FC5B4: .4byte 0x000002B9
_080FC5B8: .4byte 0x000002BE
_080FC5BC: .4byte 0x0203FFB8
	thumb_func_start btl_80FC5C0
btl_80FC5C0: @ 080FC5C0
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	mov r0, sp
	bl sub_8199470
	bl sub_8018818__Fv
	ldr r4, _080FC65C @ =0x0300034C
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r5, _080FC660 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r1, #0xAD
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrh r1, [r4, #0x2A]
	ldrh r0, [r0, #0x00]
	ands r0, r1
	cmp r0, #0x00
	beq _080FC5FA
	ldr r0, _080FC664 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_080FC5FA:
	ldr r0, [r5, #0x00]
	ldr r2, _080FC668 @ =0x000002C1
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _080FC61E
	ldrh r1, [r4, #0x2A]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	beq _080FC61E
	ldr r0, _080FC664 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_080FC61E:
	ldr r3, _080FC660 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	ldrb r0, [r2, #0x07]
	movs r1, #0x1F
	orrs r0, r1
	strb r0, [r2, #0x07]
	ldr r2, _080FC65C @ =0x0300034C
	ldr r1, _080FC66C @ =0x00000884
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC684
	ldr r1, [r3, #0x00]
	ldrb r0, [r1, #0x10]
	cmp r0, #0x00
	beq _080FC684
	subs r0, #0x01
	strb r0, [r1, #0x10]
	ldr r0, [r3, #0x00]
	ldrb r0, [r0, #0x10]
	cmp r0, #0x00
	bne _080FC674
	ldr r0, _080FC670 @ =0x00000888
	adds r2, r2, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _080FC684
	.byte 0x00, 0x00
_080FC65C: .4byte 0x0300034C
_080FC660: .4byte 0x03000FD8
_080FC664: .4byte 0x0000015F
_080FC668: .4byte 0x000002C1
_080FC66C: .4byte 0x00000884
_080FC670: .4byte 0x00000888
_080FC674:
	ldr r1, _080FC880 @ =0x00000888
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080FC684
	b _080FC878
_080FC684:
	ldr r6, _080FC884 @ =0x03000FD8
	ldr r0, [r6, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC698
	bl sub_8082B20
_080FC698:
	ldr r0, [r6, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC6AA
	bl sub_808539C
_080FC6AA:
	bl sub_807A698
	ldr r0, [r6, #0x00]
	adds r0, #0x40
	bl sub_807FFFC
	bl sub_807AF64
	bl sprites_draw__Fv
	ldr r0, [r6, #0x00]
	adds r0, #0x44
	bl sub_807FFFC
	ldr r0, [r6, #0x00]
	adds r0, #0x48
	bl sub_807FFFC
	bl sub_807C3E8
	ldr r7, _080FC888 @ =0x03000D74
	ldr r1, [r7, #0x00]
	ldrb r0, [r1, #0x02]
	cmp r0, #0x00
	beq _080FC6E8
	ldr r2, _080FC88C @ =0x03000D48
	ldr r0, [r1, #0x3C]
	ldr r1, [r1, #0x38]
	ldr r2, [r2, #0x00]
	bl _call_via_r2
_080FC6E8:
	bl sub_8109C08
	bl sub_8107380
	ldr r1, [r7, #0x00]
	ldrb r0, [r1, #0x02]
	cmp r0, #0x00
	beq _080FC71E
	ldr r0, [r1, #0x38]
	ldr r5, [r0, #0x0C]
	movs r0, #0x00
	str r0, [r5, #0x10]
	ldr r2, _080FC890 @ =0x03000D4C
	ldr r0, _080FC894 @ =0x0203FFB8
	ldr r0, [r0, #0x3C]
	ldr r4, _080FC898 @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r4, r4, r1
	ldr r1, [r4, #0x00]
	ldr r2, [r2, #0x00]
	bl _call_via_r2
	str r0, [r4, #0x00]
	ldr r0, [r7, #0x00]
	ldr r0, [r0, #0x38]
	str r0, [r5, #0x10]
_080FC71E:
	ldr r5, _080FC898 @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r4, r5, r2
	ldr r0, [r4, #0x00]
	bl sub_807C6D0
	str r0, [r4, #0x00]
	bl sprites_update__Fv
	bl sub_807AD2C
	ldr r3, [r6, #0x00]
	movs r1, #0xBE
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC746
	b _080FC852
_080FC746:
	ldrh r0, [r5, #0x3E]
	movs r7, #0x01
	ldr r4, _080FC89C @ =0x000002BE
	adds r3, r3, r4
	adds r1, r7, #0x0
	ands r1, r0
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x00]
	movs r0, #0x41
	negs r0, r0
	mov r12, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r2, [r6, #0x00]
	ldrh r1, [r5, #0x3E]
	lsrs r1, r1, #0x01
	ands r1, r7
	adds r2, r2, r4
	lsls r1, r1, #0x07
	ldrb r3, [r2, #0x00]
	movs r5, #0x7F
	adds r0, r5, #0x0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r4, [r6, #0x00]
	ldr r0, [r4, #0x7C]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bne _080FC7B8
	ldr r0, _080FC89C @ =0x000002BE
	adds r4, r4, r0
	ldrb r2, [r4, #0x00]
	lsls r3, r2, #0x19
	lsrs r3, r3, #0x1F
	lsrs r0, r2, #0x07
	adds r1, r7, #0x0
	ands r1, r0
	lsls r1, r1, #0x06
	mov r0, r12
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, _080FC89C @ =0x000002BE
	adds r1, r1, r2
	lsls r3, r3, #0x07
	ldrb r2, [r1, #0x00]
	adds r0, r5, #0x0
	ands r0, r2
	orrs r0, r3
	strb r0, [r1, #0x00]
_080FC7B8:
	ldr r0, [r6, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x58
	movs r2, #0x80
	lsls r2, r2, #0x01
	ldr r0, [r0, #0x58]
	cmp r0, #0x00
	beq _080FC7D0
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC7D0
	strh r2, [r0, #0x0A]
_080FC7D0:
	ldr r0, [r1, #0x04]
	cmp r0, #0x00
	beq _080FC7DE
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC7DE
	strh r2, [r0, #0x0A]
_080FC7DE:
	ldr r0, [r1, #0x08]
	cmp r0, #0x00
	beq _080FC7EC
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC7EC
	strh r2, [r0, #0x0A]
_080FC7EC:
	ldr r0, [r1, #0x0C]
	cmp r0, #0x00
	beq _080FC7FA
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC7FA
	strh r2, [r0, #0x0A]
_080FC7FA:
	ldr r0, [r1, #0x10]
	cmp r0, #0x00
	beq _080FC808
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC808
	strh r2, [r0, #0x0A]
_080FC808:
	ldr r0, [r1, #0x14]
	cmp r0, #0x00
	beq _080FC816
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC816
	strh r2, [r0, #0x0A]
_080FC816:
	ldr r0, [r1, #0x18]
	cmp r0, #0x00
	beq _080FC824
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC824
	strh r2, [r0, #0x0A]
_080FC824:
	ldr r0, [r1, #0x1C]
	cmp r0, #0x00
	beq _080FC832
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _080FC832
	strh r2, [r0, #0x0A]
_080FC832:
	ldr r4, _080FC884 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x20
	ldr r1, [r1, #0x24]
	bl _call_via_r1
	bl sub_807E084
	ldr r1, [r4, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x01
	str r0, [r1, #0x00]
_080FC852:
	ldr r4, _080FC884 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	adds r0, #0x4C
	bl sub_807FFFC
	mov r0, sp
	ldrb r0, [r0, #0x00]
	bl sub_8082584
	ldr r0, [r4, #0x00]
	ldr r4, [r0, #0x24]
	cmp r4, #0x00
	bne _080FC878
	movs r0, #0x03
	movs r1, #0x00
	bl runtime_install_interrupt_callback__FiPFv_v
	ldr r0, _080FC8A0 @ =0x03000FE0
	str r4, [r0, #0x00]
_080FC878:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FC880: .4byte 0x00000888
_080FC884: .4byte 0x03000FD8
_080FC888: .4byte 0x03000D74
_080FC88C: .4byte 0x03000D48
_080FC890: .4byte 0x03000D4C
_080FC894: .4byte 0x0203FFB8
_080FC898: .4byte 0x0300034C
_080FC89C: .4byte 0x000002BE
_080FC8A0: .4byte 0x03000FE0
	thumb_func_start btl_80FC8A4
btl_80FC8A4: @ 080FC8A4
	push {r4, lr}
	add sp, #-0x004
	mov r0, sp
	bl sub_8199470
	ldr r4, _080FC8E8 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x20
	ldr r1, [r1, #0x24]
	bl _call_via_r1
	ldr r0, [r4, #0x00]
	adds r0, #0x4C
	bl sub_807FFFC
	mov r0, sp
	ldrb r0, [r0, #0x00]
	bl sub_8082584
	ldr r0, [r4, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FC8E0
	ldr r1, _080FC8EC @ =0x03000FE0
	ldr r0, _080FC8F0 @ =0x080FC5C1
	str r0, [r1, #0x00]
_080FC8E0:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_080FC8E8: .4byte 0x03000FD8
_080FC8EC: .4byte 0x03000FE0
_080FC8F0: .4byte btl_80FC5C0
	thumb_func_start btl_update_80FC8F4
btl_update_80FC8F4: @ 080FC8F4
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r4, _080FC918 @ =0x03000FE0
	ldr r0, [r4, #0x00]
	bl _call_via_r0
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _080FC912
	cmp r5, #0x00
	beq _080FC912
	adds r0, r5, #0x0
	movs r1, #0x03
	bl btl_80FC310
_080FC912:
	pop {r4, r5}
	pop {r0}
	bx r0
_080FC918: .4byte 0x03000FE0
	thumb_func_start sub_80FC91C
sub_80FC91C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	bl sub_80E3CF4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FC998
	ldr r0, _080FC94C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldrb r2, [r0, #0x03]
	movs r1, #0x03
	ldsb r1, [r0, r1]
	cmp r1, #0x00
	ble _080FC950
	movs r2, #0x01
	negs r2, r2
	movs r0, #0x01
	bl MusicPlayerPlayBgm
	b _080FC994
_080FC94C: .4byte 0x03000FD8
_080FC950:
	movs r4, #0x01
	negs r4, r4
	cmp r1, r4
	beq _080FC96C
	adds r0, r2, #0x3
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bhi _080FC978
	movs r0, #0x01
	bl MusicPlayerGetBgmSongId
	cmp r0, #0x0A
	beq _080FC978
_080FC96C:
	movs r0, #0x01
	movs r1, #0x0A
	adds r2, r4, #0x0
	bl MusicPlayerPlayBgm
	b _080FC994
_080FC978:
	ldr r0, _080FC9A0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x03]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x00
	bne _080FC994
	movs r0, #0x01
	bl MusicPlayerStopBgm
_080FC994:
	movs r0, #0x00
	str r0, [r5, #0x04]
_080FC998:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FC9A0: .4byte 0x03000FD8
	thumb_func_start sub_80FC9A4
sub_80FC9A4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	bl startGameBoyPlayerSerial__Fv
	movs r2, #0x00
	ldr r6, _080FCA80 @ =0x03000FD8
_080FC9B4:
	ldr r5, _080FCA80 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	lsls r1, r2, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0xF6
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	beq _080FC9EA
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x18]
	str r0, [r1, #0x40]
	adds r0, r1, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x1C]
	str r0, [r1, #0x44]
	adds r0, r1, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x20]
	str r0, [r1, #0x48]
_080FC9EA:
	movs r4, #0x87
	lsls r4, r4, #0x01
	adds r0, r1, r4
	movs r3, #0x00
	strh r3, [r0, #0x00]
	adds r1, r2, #0x1
	ldr r0, [r5, #0x00]
	lsls r1, r1, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0xF6
	movs r5, #0x00
	ldsh r0, [r0, r5]
	cmp r0, #0x00
	beq _080FCA2A
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x18]
	str r0, [r1, #0x40]
	adds r0, r1, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x1C]
	str r0, [r1, #0x44]
	adds r0, r1, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x20]
	str r0, [r1, #0x48]
_080FCA2A:
	adds r0, r1, r4
	strh r3, [r0, #0x00]
	adds r2, #0x02
	cmp r2, #0x07
	ble _080FC9B4
	ldr r0, [r6, #0x00]
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FCA9C
	adds r4, r0, #0x0
	ldr r1, _080FCA84 @ =0x0000012B
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x08
	bne _080FCA54
	adds r1, #0x55
	adds r0, r4, #0x0
	movs r2, #0xC8
	bl sub_810857C
_080FCA54:
	movs r3, #0x96
	lsls r3, r3, #0x01
	adds r5, r4, r3
	ldrb r0, [r5, #0x00]
	cmp r0, #0x16
	bne _080FCA6C
	movs r1, #0xC0
	lsls r1, r1, #0x01
	adds r0, r4, #0x0
	movs r2, #0xC8
	bl sub_81086B4
_080FCA6C:
	ldr r0, [r6, #0x00]
	ldrb r1, [r5, #0x00]
	cmp r1, #0x0C
	beq _080FCA88
	movs r3, #0x00
	cmp r1, #0x0D
	bne _080FCA8A
	movs r3, #0x02
	b _080FCA8A
	.byte 0x00, 0x00
_080FCA80: .4byte 0x03000FD8
_080FCA84: .4byte 0x0000012B
_080FCA88:
	movs r3, #0x01
_080FCA8A:
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r2, r0, r5
	lsls r3, r3, #0x06
	ldrb r1, [r2, #0x00]
	movs r0, #0x3F
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
_080FCA9C:
	ldr r6, _080FCB84 @ =0x03000FD8
	ldr r0, [r6, #0x00]
	adds r0, #0x80
	ldr r4, [r0, #0x00]
	ldr r1, _080FCB88 @ =0x0000012B
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x08
	bne _080FCAB8
	adds r1, #0x55
	adds r0, r4, #0x0
	movs r2, #0xC8
	bl sub_810857C
_080FCAB8:
	movs r3, #0x96
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x16
	bne _080FCAD0
	movs r1, #0xC0
	lsls r1, r1, #0x01
	adds r0, r4, #0x0
	movs r2, #0xC8
	bl sub_81086B4
_080FCAD0:
	movs r2, #0x00
	ldr r0, [r6, #0x00]
	movs r1, #0xCB
	lsls r1, r1, #0x02
	adds r5, r0, r1
	ldr r0, _080FCB8C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x8A
	movs r3, #0x00
	ldr r7, _080FCB90 @ =0x080FCB9D
_080FCAE6:
	adds r0, r4, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCAF8
	cmp r0, #0x00
	beq _080FCAF8
	adds r0, r5, r2
	strb r3, [r0, #0x00]
	adds r2, #0x01
_080FCAF8:
	adds r1, r3, #0x1
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCB0C
	cmp r0, #0x00
	beq _080FCB0C
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	adds r2, #0x01
_080FCB0C:
	adds r1, r3, #0x2
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCB20
	cmp r0, #0x00
	beq _080FCB20
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	adds r2, #0x01
_080FCB20:
	adds r1, r3, #0x3
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCB34
	cmp r0, #0x00
	beq _080FCB34
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	adds r2, #0x01
_080FCB34:
	adds r1, r3, #0x4
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCB48
	cmp r0, #0x00
	beq _080FCB48
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	adds r2, #0x01
_080FCB48:
	adds r1, r3, #0x5
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _080FCB5C
	cmp r0, #0x00
	beq _080FCB5C
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	adds r2, #0x01
_080FCB5C:
	adds r3, #0x06
	cmp r3, #0x11
	ble _080FCAE6
	ldr r0, [r6, #0x00]
	ldr r3, _080FCB94 @ =0x00000341
	adds r0, r0, r3
	strb r2, [r0, #0x00]
	ldr r0, [r6, #0x00]
	ldr r5, _080FCB98 @ =0x000002BB
	adds r0, r0, r5
	movs r1, #0x01
	strb r1, [r0, #0x00]
	mov r0, r8
	str r7, [r0, #0x04]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FCB84: .4byte 0x03000FD8
_080FCB88: .4byte 0x0000012B
_080FCB8C: .4byte 0x03000FF4
_080FCB90: .4byte sub_80FCB9C
_080FCB94: .4byte 0x00000341
_080FCB98: .4byte 0x000002BB
	thumb_func_start sub_80FCB9C
sub_80FCB9C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	bl sub_80E3CF4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _080FCC4A
	ldr r4, _080FCC50 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_80844C4
	movs r0, #0x00
	bl sub_8105790
	ldr r0, [r4, #0x00]
	ldr r1, _080FCC54 @ =0x0000034A
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0xD3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _080FCC58 @ =0x0000034E
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0xD4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r2, #0x80
	strb r2, [r0, #0x00]
	ldr r0, [r4, #0x00]
	subs r1, #0x05
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _080FCC5C @ =0x0000034D
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _080FCC60 @ =0x0000034F
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r4, #0x00]
	ldr r1, _080FCC64 @ =0x00000351
	adds r0, r0, r1
	strb r2, [r0, #0x00]
	ldr r3, _080FCC68 @ =0x03001034
	ldr r0, _080FCC6C @ =0x33333333
	ldr r1, _080FCC70 @ =0x06017600
	movs r2, #0x80
	lsls r2, r2, #0x02
	ldr r3, [r3, #0x00]
	bl _call_via_r3
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x0A]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x0A]
	movs r0, #0x01
	bl sub_80F75D8
	ldr r0, [r4, #0x00]
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	strh r5, [r0, #0x0A]
	ldr r0, _080FCC74 @ =0x080FCC79
	str r0, [r6, #0x04]
_080FCC4A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_080FCC50: .4byte 0x03000FD8
_080FCC54: .4byte 0x0000034A
_080FCC58: .4byte 0x0000034E
_080FCC5C: .4byte 0x0000034D
_080FCC60: .4byte 0x0000034F
_080FCC64: .4byte 0x00000351
_080FCC68: .4byte 0x03001034
_080FCC6C: .4byte 0x33333333
_080FCC70: .4byte 0x06017600
_080FCC74: .4byte sub_80FCC78
	thumb_func_start sub_80FCC78
sub_80FCC78:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	movs r6, #0x00
	movs r5, #0x00
_080FCC84:
	ldr r7, _080FCD4C @ =0x03000FD8
	ldr r0, [r7, #0x00]
	lsls r1, r6, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	ldr r1, [r4, #0x70]
	cmp r1, #0x00
	beq _080FCC9E
	adds r0, r4, #0x0
	adds r0, #0x08
	bl _call_via_r1
_080FCC9E:
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	beq _080FCCDA
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_807F47C
	adds r0, r4, #0x0
	adds r0, #0xB6
	strh r5, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x7E
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r2, #0x02
	ldrb r0, [r2, #0x00]
	movs r3, #0x11
	negs r3, r3
	adds r1, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	str r5, [r4, #0x74]
	str r5, [r4, #0x70]
	str r5, [r4, #0x5C]
_080FCCDA:
	adds r1, r6, #0x1
	ldr r0, [r7, #0x00]
	lsls r1, r1, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	ldr r1, [r4, #0x70]
	cmp r1, #0x00
	beq _080FCCF4
	adds r0, r4, #0x0
	adds r0, #0x08
	bl _call_via_r1
_080FCCF4:
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	beq _080FCD30
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_807F47C
	adds r0, r4, #0x0
	adds r0, #0xB6
	strh r5, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x7E
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r2, #0x02
	ldrb r0, [r2, #0x00]
	movs r3, #0x11
	negs r3, r3
	adds r1, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	str r5, [r4, #0x74]
	str r5, [r4, #0x70]
	str r5, [r4, #0x5C]
_080FCD30:
	adds r6, #0x02
	cmp r6, #0x07
	ble _080FCC84
	bl sub_8082994
	ldr r1, [r7, #0x00]
	ldrb r0, [r1, #0x04]
	cmp r0, #0x00
	beq _080FCD48
	ldrb r0, [r1, #0x05]
	cmp r0, #0x00
	bne _080FCD54
_080FCD48:
	ldr r0, _080FCD50 @ =0x08101471
	b _080FCD56
_080FCD4C: .4byte 0x03000FD8
_080FCD50: .4byte sub_8101470
_080FCD54:
	ldr r0, _080FCD64 @ =0x080FCD69
_080FCD56:
	mov r1, r8
	str r0, [r1, #0x04]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FCD64: .4byte sub_80FCD68
	thumb_func_start sub_80FCD68
sub_80FCD68:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r10, r0
	movs r7, #0x00
	movs r0, #0x00
	mov r9, r0
	mov r8, r0
	movs r1, #0x00
	str r1, [sp, #0x000]
	ldr r0, _080FCE60 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x00
	beq _080FCDDA
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r4, [r0, #0x00]
	str r7, [sp, #0x000]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FCDDA
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	mvns r0, r0
	cmp r0, #0x00
	beq _080FCDDA
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	movs r2, #0x88
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _080FCDDA
	movs r0, #0x01
	str r0, [sp, #0x000]
_080FCDDA:
	movs r6, #0x00
_080FCDDC:
	ldr r0, _080FCE60 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	lsls r1, r6, #0x02
	adds r0, r2, #0x0
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r1, #0x06
	ands r1, r0
	cmp r1, #0x02
	beq _080FCDFC
	cmp r1, #0x04
	bne _080FCE8A
_080FCDFC:
	movs r3, #0x88
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldrb r1, [r0, #0x00]
	movs r5, #0x80
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _080FCE8A
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	movs r1, #0x02
	negs r1, r1
	cmp r0, r1
	bne _080FCE36
	ldr r0, [sp, #0x000]
	cmp r0, #0x00
	beq _080FCE36
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, r0, r3
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _080FCE8A
_080FCE36:
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	beq _080FCE64
	movs r2, #0x83
	lsls r2, r2, #0x01
	adds r0, r4, r2
	movs r1, #0x00
	ldsh r0, [r0, r1]
	adds r2, #0x16
	adds r1, r4, r2
	ldrh r1, [r1, #0x00]
	muls r0, r1
	cmp r0, #0x00
	bge _080FCE5A
	adds r0, #0xFF
_080FCE5A:
	asrs r5, r0, #0x08
	b _080FCE66
	.byte 0x00, 0x00
_080FCE60: .4byte 0x03000FD8
_080FCE64:
	ldr r5, _080FCF4C @ =0x7FFFFFFF
_080FCE66:
	cmp r5, r9
	bne _080FCE7E
	movs r0, #0x01
	add r8, r0
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	mov r0, r8
	bl sub_81DD77C
	cmp r0, #0x00
	beq _080FCE86
_080FCE7E:
	cmp r5, r9
	ble _080FCE8A
	movs r1, #0x01
	mov r8, r1
_080FCE86:
	adds r7, r4, #0x0
	mov r9, r5
_080FCE8A:
	adds r6, #0x01
	cmp r6, #0x07
	ble _080FCDDC
	cmp r7, #0x00
	bne _080FCF58
	movs r3, #0x00
	ldr r2, _080FCF50 @ =0x03000FD8
	mov r8, r2
	mov r6, r8
	movs r0, #0x06
	mov r12, r0
	movs r5, #0x88
	lsls r5, r5, #0x01
	movs r7, #0x7F
_080FCEA6:
	ldr r0, [r6, #0x00]
	lsls r1, r3, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	mov r0, r12
	ands r0, r1
	cmp r0, #0x06
	beq _080FCEC8
	adds r2, r4, r5
	ldrb r1, [r2, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
_080FCEC8:
	adds r1, r3, #0x1
	ldr r0, [r6, #0x00]
	lsls r1, r1, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	mov r0, r12
	ands r0, r1
	cmp r0, #0x06
	beq _080FCEEC
	adds r2, r4, r5
	ldrb r1, [r2, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
_080FCEEC:
	adds r1, r3, #0x2
	ldr r0, [r6, #0x00]
	lsls r1, r1, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	mov r0, r12
	ands r0, r1
	cmp r0, #0x06
	beq _080FCF10
	adds r2, r4, r5
	ldrb r1, [r2, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
_080FCF10:
	adds r1, r3, #0x3
	ldr r0, [r6, #0x00]
	lsls r1, r1, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	mov r0, r12
	ands r0, r1
	cmp r0, #0x06
	beq _080FCF34
	adds r2, r4, r5
	ldrb r1, [r2, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
_080FCF34:
	adds r3, #0x04
	cmp r3, #0x07
	ble _080FCEA6
	mov r2, r8
	ldr r1, [r2, #0x00]
	ldr r0, _080FCF54 @ =0x000002BB
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	b _080FD07C
	.byte 0x00, 0x00
_080FCF4C: .4byte 0x7FFFFFFF
_080FCF50: .4byte 0x03000FD8
_080FCF54: .4byte 0x000002BB
_080FCF58:
	ldr r1, [sp, #0x000]
	cmp r1, #0x00
	beq _080FCFBA
	ldr r0, _080FCF8C @ =0x03000FD8
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r3, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FCFBA
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsrs r0, r0, #0x06
	cmp r0, #0x01
	beq _080FCF90
	cmp r0, #0x02
	beq _080FCFA8
	b _080FCFBA
	.byte 0x00, 0x00
_080FCF8C: .4byte 0x03000FD8
_080FCF90:
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	movs r2, #0x88
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FCFBA
	b _080FCFB8
_080FCFA8:
	adds r0, r7, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _080FCFBA
_080FCFB8:
	adds r7, r3, #0x0
_080FCFBA:
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x15
	bne _080FD014
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x03
	bl sub_81DD77C
	cmp r0, #0x01
	beq _080FCFF4
	cmp r0, #0x01
	bcc _080FCFE0
	cmp r0, #0x02
	beq _080FCFFE
	b _080FD006
_080FCFE0:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldrh r1, [r2, #0x00]
	ldr r0, _080FCFF0 @ =0x0000F3FF
	ands r0, r1
	strh r0, [r2, #0x00]
	b _080FD006
_080FCFF0: .4byte 0x0000F3FF
_080FCFF4:
	adds r0, r7, #0x0
	movs r1, #0xC8
	bl sub_81084B4
	b _080FD006
_080FCFFE:
	adds r0, r7, #0x0
	movs r1, #0xC8
	bl sub_81083EC
_080FD006:
	movs r1, #0x90
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	ldr r2, _080FD08C @ =0xFFFC7FFF
	ands r1, r2
	str r1, [r0, #0x00]
_080FD014:
	ldr r0, _080FD090 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	str r7, [r0, #0x7C]
	movs r0, #0x88
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0x87
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	movs r4, #0x00
	strh r0, [r1, #0x00]
	ldr r0, _080FD094 @ =0x080FD09D
	mov r1, r10
	str r0, [r1, #0x04]
	bl sub_810CBC8
	mov r2, r10
	strh r4, [r2, #0x18]
	adds r0, r7, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _080FD07C
	bl sub_810C950
	movs r2, #0x96
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0B
	bne _080FD066
	movs r0, #0x01
	mov r1, r10
	strh r0, [r1, #0x18]
_080FD066:
	ldr r2, _080FD098 @ =0x0000012B
	adds r0, r7, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x03
	bne _080FD07C
	mov r1, r10
	ldrh r0, [r1, #0x18]
	movs r1, #0x02
	orrs r0, r1
	mov r2, r10
	strh r0, [r2, #0x18]
_080FD07C:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FD08C: .4byte 0xFFFC7FFF
_080FD090: .4byte 0x03000FD8
_080FD094: .4byte sub_80FD09C
_080FD098: .4byte 0x0000012B
	thumb_func_start sub_80FD09C
sub_80FD09C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r0, _080FD11C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r4, [r0, #0x7C]
	bl sub_80813A0
	movs r1, #0x18
	ldsh r0, [r6, r1]
	ldr r1, _080FD120 @ =0x080FD39D
	cmp r0, #0x00
	beq _080FD0B6
	ldr r1, _080FD124 @ =0x080FD1AD
_080FD0B6:
	str r1, [r6, #0x04]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x21
	negs r1, r1
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r5, r4, r1
	ldrh r1, [r5, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FD138
	ldr r0, _080FD128 @ =0x00000121
	adds r0, r0, r4
	mov r12, r0
	ldrb r3, [r0, #0x00]
	lsls r2, r3, #0x19
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x04
	movs r0, #0x71
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	mov r1, r12
	strb r0, [r1, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD192
	adds r0, r4, #0x0
	bl sub_8108928
	ldr r0, _080FD12C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD130 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r6, #0x04]
	str r1, [r0, #0x00]
	ldr r0, _080FD134 @ =0x0810707D
	str r0, [r6, #0x04]
	b _080FD192
_080FD11C: .4byte 0x03000FD8
_080FD120: .4byte sub_80FD39C
_080FD124: .4byte sub_80FD1AC
_080FD128: .4byte 0x00000121
_080FD12C: .4byte 0x03000FDC
_080FD130: .4byte 0x00008E58
_080FD134: .4byte sub_810707C
_080FD138:
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FD192
	ldr r0, _080FD198 @ =0x00000121
	adds r0, r0, r4
	mov r12, r0
	ldrb r3, [r0, #0x00]
	lsls r2, r3, #0x19
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x04
	movs r0, #0x71
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	mov r1, r12
	strb r0, [r1, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD192
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r2, #0xA0
	lsls r2, r2, #0x03
	movs r1, #0x10
	bl sub_8087318
	ldr r0, _080FD19C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD1A0 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r6, #0x04]
	str r1, [r0, #0x00]
	ldr r0, _080FD1A4 @ =0x08107041
	str r0, [r6, #0x04]
	ldrh r1, [r5, #0x00]
	ldr r0, _080FD1A8 @ =0x0000FCFF
	ands r0, r1
	strh r0, [r5, #0x00]
_080FD192:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_080FD198: .4byte 0x00000121
_080FD19C: .4byte 0x03000FDC
_080FD1A0: .4byte 0x00008E58
_080FD1A4: .4byte sub_8107040
_080FD1A8: .4byte 0x0000FCFF
	thumb_func_start sub_80FD1AC
sub_80FD1AC:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _080FD200 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	ldr r0, [r3, #0x7C]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _080FD210
	ldrb r1, [r3, #0x0C]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FD210
	adds r0, r3, #0x0
	adds r0, #0x80
	ldr r1, [r0, #0x00]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r1, r1, r2
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	adds r0, r0, r2
	ldrh r1, [r1, #0x00]
	ldrh r0, [r0, #0x00]
	orrs r1, r0
	subs r2, #0x1E
	adds r0, r2, #0x0
	ands r1, r0
	cmp r1, #0x00
	bne _080FD210
	ldr r0, _080FD204 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD208 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r4, #0x04]
	str r1, [r0, #0x00]
	ldr r0, _080FD20C @ =0x080FDA35
	str r0, [r4, #0x04]
	b _080FD22C
	.byte 0x00, 0x00
_080FD200: .4byte 0x03000FD8
_080FD204: .4byte 0x03000FDC
_080FD208: .4byte 0x00008E58
_080FD20C: .4byte sub_80FDA34
_080FD210:
	movs r0, #0x02
	strh r0, [r4, #0x12]
	strh r0, [r4, #0x14]
	ldr r2, _080FD234 @ =0x081071B9
	str r2, [r4, #0x04]
	ldr r0, _080FD238 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD23C @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _080FD240 @ =0x080FD39D
	str r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r2
_080FD22C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FD234: .4byte sub_81071B8
_080FD238: .4byte 0x03000FDC
_080FD23C: .4byte 0x00008E58
_080FD240: .4byte sub_80FD39C
	thumb_func_start sub_80FD244
sub_80FD244:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r7, r0, #0x0
	ldr r0, _080FD274 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x40]
	cmp r0, #0x00
	beq _080FD25A
	b _080FD38C
_080FD25A:
	ldr r6, [r1, #0x7C]
	adds r5, r6, #0x0
	adds r5, #0x08
	movs r0, #0x18
	ldsh r4, [r7, r0]
	cmp r4, #0x02
	beq _080FD2A6
	cmp r4, #0x02
	bgt _080FD278
	cmp r4, #0x01
	beq _080FD27E
	b _080FD334
	.byte 0x00, 0x00
_080FD274: .4byte 0x03000FD8
_080FD278:
	cmp r4, #0x03
	beq _080FD2D2
	b _080FD334
_080FD27E:
	adds r0, r6, #0x0
	bl sub_8083E78
	adds r3, r0, #0x0
	movs r1, #0x12
	ldsh r0, [r7, r1]
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _080FD292
	adds r1, #0xFF
_080FD292:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _080FD29C
	adds r2, #0xFF
_080FD29C:
	asrs r2, r2, #0x08
	str r4, [sp, #0x000]
	bl sub_807CFB8
	b _080FD334
_080FD2A6:
	adds r0, r6, #0x0
	bl sub_8083E78
	adds r3, r0, #0x0
	movs r0, #0x14
	ldsh r4, [r7, r0]
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _080FD2BA
	adds r1, #0xFF
_080FD2BA:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _080FD2C4
	adds r2, #0xFF
_080FD2C4:
	asrs r2, r2, #0x08
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_807CFB8
	b _080FD334
_080FD2D2:
	adds r0, r6, #0x0
	bl sub_8083E78
	adds r3, r0, #0x0
	movs r1, #0x12
	ldsh r4, [r7, r1]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _080FD2E6
	adds r0, #0xFF
_080FD2E6:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x0C
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _080FD2F4
	adds r2, #0xFF
_080FD2F4:
	asrs r2, r2, #0x08
	adds r2, #0x04
	movs r0, #0x01
	mov r8, r0
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_807CFB8
	adds r0, r6, #0x0
	bl sub_8083E78
	adds r3, r0, #0x0
	movs r1, #0x14
	ldsh r4, [r7, r1]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _080FD318
	adds r0, #0xFF
_080FD318:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x0C
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _080FD326
	adds r2, #0xFF
_080FD326:
	asrs r2, r2, #0x08
	subs r2, #0x04
	mov r0, r8
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_807CFB8
_080FD334:
	ldrh r1, [r7, #0x18]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FD35E
	adds r2, r6, #0x0
	adds r2, #0xF6
	ldrh r0, [r7, #0x12]
	ldrh r1, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xF8
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	ldrh r3, [r1, #0x00]
	movs r4, #0x00
	ldsh r1, [r1, r4]
	cmp r0, r1
	ble _080FD35E
	strh r3, [r2, #0x00]
_080FD35E:
	ldrh r1, [r7, #0x18]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FD388
	adds r2, r6, #0x0
	adds r2, #0xFC
	ldrh r0, [r7, #0x14]
	ldrh r1, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xFE
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	ldrh r3, [r1, #0x00]
	movs r4, #0x00
	ldsh r1, [r1, r4]
	cmp r0, r1
	ble _080FD388
	strh r3, [r2, #0x00]
_080FD388:
	ldr r0, _080FD398 @ =0x08107119
	str r0, [r7, #0x04]
_080FD38C:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FD398: .4byte sub_8107118
	thumb_func_start sub_80FD39C
sub_80FD39C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _080FD3F0 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	ldr r4, [r3, #0x7C]
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _080FD400
	ldrb r1, [r3, #0x0C]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FD400
	adds r0, r3, #0x0
	adds r0, #0x80
	ldr r1, [r0, #0x00]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r1, r1, r2
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	adds r0, r0, r2
	ldrh r1, [r1, #0x00]
	ldrh r0, [r0, #0x00]
	orrs r1, r0
	subs r2, #0x1E
	adds r0, r2, #0x0
	ands r1, r0
	cmp r1, #0x00
	bne _080FD400
	ldr r0, _080FD3F4 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD3F8 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r5, #0x04]
	str r1, [r0, #0x00]
	ldr r0, _080FD3FC @ =0x080FDA35
	b _080FD43E
	.byte 0x00, 0x00
_080FD3F0: .4byte 0x03000FD8
_080FD3F4: .4byte 0x03000FDC
_080FD3F8: .4byte 0x00008E58
_080FD3FC: .4byte sub_80FDA34
_080FD400:
	bl sub_80813A0
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	beq _080FD43C
	movs r1, #0x90
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x01
	beq _080FD43C
	adds r4, #0x08
	adds r0, r4, #0x0
	bl sub_810DEB8
	adds r0, r4, #0x0
	bl sub_807D77C
	ldr r0, _080FD438 @ =0x081070B9
	b _080FD43E
	.byte 0x00, 0x00
_080FD438: .4byte sub_81070B8
_080FD43C:
	ldr r0, _080FD448 @ =0x080FD44D
_080FD43E:
	str r0, [r5, #0x04]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FD448: .4byte sub_80FD44C
	thumb_func_start sub_80FD44C
sub_80FD44C:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	ldr r0, _080FD498 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	ldr r5, [r3, #0x7C]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x01
	bne _080FD494
	ldrb r1, [r3, #0x0C]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _080FD494
	adds r0, r3, #0x0
	adds r0, #0x80
	ldr r1, [r0, #0x00]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r1, r1, r2
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	adds r0, r0, r2
	ldrh r1, [r1, #0x00]
	ldrh r0, [r0, #0x00]
	orrs r1, r0
	movs r2, #0xC0
	lsls r2, r2, #0x02
	adds r0, r2, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _080FD4A0
_080FD494:
	ldr r0, _080FD49C @ =0x080FD6D5
	b _080FD4A2
_080FD498: .4byte 0x03000FD8
_080FD49C: .4byte sub_80FD6D4
_080FD4A0:
	ldr r0, _080FD634 @ =0x080FD829
_080FD4A2:
	str r0, [r7, #0x04]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r3, [r4, #0x00]
	movs r0, #0x1C
	ands r0, r3
	cmp r0, #0x00
	beq _080FD4E2
	lsls r2, r3, #0x1B
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x02
	movs r0, #0x1D
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r4, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD4E2
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _080FD638 @ =0x00000FFF
	ands r0, r1
	strh r0, [r2, #0x00]
_080FD4E2:
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r2, r2, r5
	mov r12, r2
	ldrh r1, [r2, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	beq _080FD532
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r3, [r4, #0x00]
	lsls r2, r3, #0x1A
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x03
	movs r0, #0x39
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r4, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD532
	mov r1, r12
	ldrh r0, [r1, #0x00]
	ldr r1, _080FD63C @ =0x0000FFF3
	ands r1, r0
	mov r2, r12
	strh r1, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x01
	adds r1, r5, r0
	subs r0, #0x0A
	strh r0, [r1, #0x00]
_080FD532:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r1, r1, r5
	mov r12, r1
	ldrh r1, [r1, #0x00]
	movs r0, #0x30
	ands r0, r1
	cmp r0, #0x00
	beq _080FD582
	movs r2, #0x90
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldrh r3, [r4, #0x00]
	lsls r2, r3, #0x17
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x06
	ldr r0, _080FD640 @ =0xFFFFFE3F
	ands r0, r3
	orrs r0, r1
	strh r0, [r4, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD582
	mov r0, r12
	ldrh r1, [r0, #0x00]
	ldr r0, _080FD644 @ =0x0000FFCF
	ands r0, r1
	mov r1, r12
	strh r0, [r1, #0x00]
	movs r2, #0x86
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
_080FD582:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrh r1, [r4, #0x00]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x00
	beq _080FD5D0
	ldr r1, _080FD648 @ =0x00000121
	adds r1, r1, r5
	mov r12, r1
	ldrb r3, [r1, #0x00]
	lsls r2, r3, #0x1C
	lsrs r2, r2, #0x1D
	subs r2, #0x01
	movs r0, #0x07
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x01
	movs r0, #0x0F
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	mov r1, r12
	strb r0, [r1, #0x00]
	movs r0, #0x07
	ands r2, r0
	cmp r2, #0x00
	bne _080FD5D0
	ldrh r1, [r4, #0x00]
	ldr r0, _080FD64C @ =0x0000FF3F
	ands r0, r1
	strh r0, [r4, #0x00]
	movs r2, #0x8E
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
_080FD5D0:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldrh r1, [r6, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FD670
	movs r1, #0x90
	lsls r1, r1, #0x01
	adds r4, r5, r1
	ldrb r3, [r4, #0x00]
	lsls r1, r3, #0x1D
	lsrs r1, r1, #0x1D
	subs r1, #0x01
	movs r0, #0x07
	adds r2, r1, #0x0
	ands r2, r0
	movs r0, #0x08
	negs r0, r0
	ands r0, r3
	orrs r0, r2
	strb r0, [r4, #0x00]
	movs r0, #0x07
	ands r1, r0
	cmp r1, #0x00
	bne _080FD670
	ldrh r1, [r6, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _080FD65C
	ldr r0, _080FD650 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r2, _080FD654 @ =0x00008E58
	adds r0, r0, r2
	ldr r1, [r7, #0x04]
	str r1, [r0, #0x00]
	ldr r0, _080FD658 @ =0x0810707D
	str r0, [r7, #0x04]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	b _080FD668
	.byte 0x00, 0x00
_080FD634: .4byte sub_80FD828
_080FD638: .4byte 0x00000FFF
_080FD63C: .4byte 0x0000FFF3
_080FD640: .4byte 0xFFFFFE3F
_080FD644: .4byte 0x0000FFCF
_080FD648: .4byte 0x00000121
_080FD64C: .4byte 0x0000FF3F
_080FD650: .4byte 0x03000FDC
_080FD654: .4byte 0x00008E58
_080FD658: .4byte sub_810707C
_080FD65C:
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
_080FD668:
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	bl sub_8108CD0
_080FD670:
	movs r2, #0x90
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldr r3, [r4, #0x00]
	movs r0, #0xE0
	lsls r0, r0, #0x0A
	ands r0, r3
	cmp r0, #0x00
	beq _080FD6AE
	lsls r0, r3, #0x0E
	lsrs r0, r0, #0x1D
	subs r0, #0x01
	movs r1, #0x07
	ands r0, r1
	lsls r1, r0, #0x0F
	ldr r6, _080FD6CC @ =0xFFFC7FFF
	adds r2, r6, #0x0
	ands r2, r3
	orrs r2, r1
	str r2, [r4, #0x00]
	cmp r0, #0x00
	bne _080FD6AE
	adds r0, r6, #0x0
	ands r0, r2
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_81089A4
_080FD6AE:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FD6C4
	ldr r0, _080FD6D0 @ =0x080FCD69
	str r0, [r7, #0x04]
_080FD6C4:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FD6CC: .4byte 0xFFFC7FFF
_080FD6D0: .4byte sub_80FCD68
	thumb_func_start sub_80FD6D4
sub_80FD6D4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r7, r0, #0x0
	ldr r0, _080FD7F0 @ =0x03000FD8
	mov r8, r0
	ldr r0, [r0, #0x00]
	ldr r4, [r0, #0x7C]
	bl sub_8082B00
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	beq _080FD6F2
	b _080FD81A
_080FD6F2:
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r6, #0x06
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x04
	beq _080FD704
	b _080FD80C
_080FD704:
	adds r0, r4, #0x0
	adds r0, #0xE8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FD800
	mov r1, r8
	ldr r0, [r1, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x80
	ldr r2, [r1, #0x00]
	adds r0, #0x84
	ldr r3, [r0, #0x00]
	cmp r2, #0x00
	beq _080FD730
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _080FD730
	str r5, [r2, #0x74]
_080FD730:
	cmp r3, #0x00
	beq _080FD746
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FD746
	movs r0, #0x00
	str r0, [r3, #0x74]
_080FD746:
	ldr r5, _080FD7F0 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r6, #0xB0
	lsls r6, r6, #0x02
	adds r1, r1, r6
	ldrb r2, [r1, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	bl nullsub_4
	ldr r0, _080FD7F4 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FD7F8 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _080FD7FC @ =0x08106F35
	str r1, [r0, #0x00]
	str r1, [r7, #0x04]
	movs r4, #0x91
	lsls r4, r4, #0x01
	movs r3, #0x41
	negs r3, r3
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x58]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x5C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x60]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x64]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x68]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x6C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x70]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x74]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	ands r3, r1
	strb r3, [r0, #0x00]
	ldr r1, [r5, #0x00]
	adds r1, r1, r6
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	b _080FD81A
_080FD7F0: .4byte 0x03000FD8
_080FD7F4: .4byte 0x03000FDC
_080FD7F8: .4byte 0x00008E58
_080FD7FC: .4byte sub_8106F34
_080FD800:
	ldr r0, _080FD808 @ =0x080FCC79
	str r0, [r7, #0x04]
	b _080FD81A
	.byte 0x00, 0x00
_080FD808: .4byte sub_80FCC78
_080FD80C:
	bl sub_8083C74
	ldr r1, _080FD824 @ =0x080FDC3D
	str r1, [r7, #0x04]
	adds r0, r7, #0x0
	bl _call_via_r1
_080FD81A:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FD824: .4byte sub_80FDC3C
	thumb_func_start sub_80FD828
sub_80FD828:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FD8AA
	ldr r6, _080FD8B0 @ =0x03000FD8
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r4, #0x04
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _080FD8AA
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	movs r2, #0x15
	cmp r0, #0x00
	beq _080FD85A
	movs r2, #0x03
_080FD85A:
	movs r1, #0x01
	negs r1, r1
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
	ldr r2, [r6, #0x00]
	adds r0, r2, r5
	ldrb r3, [r0, #0x00]
	lsls r1, r3, #0x1D
	lsrs r1, r1, #0x1F
	movs r0, #0x01
	eors r0, r1
	lsls r0, r0, #0x02
	adds r2, #0x80
	adds r2, r2, r0
	ldr r0, [r2, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x08
	adds r0, r4, #0x0
	ands r0, r3
	ldr r2, _080FD8B4 @ =0x00002068
	cmp r0, #0x00
	beq _080FD88A
	subs r2, #0x2F
_080FD88A:
	adds r0, r1, #0x0
	movs r1, #0x02
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	ldrb r1, [r2, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _080FD8B8 @ =0x08106FFD
	str r0, [r7, #0x04]
_080FD8AA:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FD8B0: .4byte 0x03000FD8
_080FD8B4: .4byte 0x00002068
_080FD8B8: .4byte sub_8106FFC
	thumb_func_start sub_80FD8BC
sub_80FD8BC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r7, r0, #0x0
	ldr r4, _080FD8FC @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r5, #0x04
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _080FD950
	bl sub_810C950
	ldr r2, [r4, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _080FD904
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x08
	movs r6, #0x28
	movs r5, #0x7C
	ldr r2, _080FD900 @ =0x00002039
	b _080FD914
	.byte 0x00, 0x00
_080FD8FC: .4byte 0x03000FD8
_080FD900: .4byte 0x00002039
_080FD904:
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x08
	movs r6, #0x36
	movs r5, #0x5C
	ldr r2, _080FD958 @ =0x00002068
_080FD914:
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	movs r2, #0x20
	bl sub_808842C
	ldr r1, _080FD95C @ =0x08106F8D
	str r1, [r7, #0x04]
	adds r0, r7, #0x0
	bl _call_via_r1
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x2B
	bl MusicPlayerPlaySfx
_080FD950:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FD958: .4byte 0x00002068
_080FD95C: .4byte sub_8106F8C
	thumb_func_start sub_80FD960
sub_80FD960:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	ldr r6, _080FDA28 @ =0x03000FD8
	ldr r2, [r6, #0x00]
	movs r7, #0xB0
	lsls r7, r7, #0x02
	adds r0, r2, r7
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r3, r1, #0x1F
	movs r0, #0x01
	eors r0, r3
	lsls r0, r0, #0x02
	adds r2, #0x80
	adds r0, r2, r0
	ldr r3, [r0, #0x00]
	adds r4, r3, #0x0
	adds r4, #0x08
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x02
	adds r2, r2, r1
	ldr r2, [r2, #0x00]
	movs r0, #0x08
	adds r0, r0, r2
	mov r8, r0
	ldr r0, [r4, #0x08]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FD9B0
	adds r0, r2, #0x0
	adds r0, #0x7D
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r3, #0x0
	adds r1, #0x7D
	strb r0, [r1, #0x00]
_080FD9B0:
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _080FDA1C
	ldr r2, [r6, #0x00]
	ldrb r0, [r2, #0x0C]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x0C]
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	ldrb r1, [r0, #0x00]
	movs r5, #0x04
	adds r0, r5, #0x0
	ands r0, r1
	ldr r2, _080FDA2C @ =0x00002069
	cmp r0, #0x00
	beq _080FD9DA
	subs r2, #0x2F
_080FD9DA:
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	ldr r2, _080FDA30 @ =0x0000203B
	cmp r0, #0x00
	beq _080FD9F6
	adds r2, #0x2F
_080FD9F6:
	mov r0, r8
	movs r1, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x28]
	adds r1, r2, #0x0
	adds r1, #0xD8
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x18]
	str r0, [r1, #0x00]
	mov r1, r9
	ldr r0, [r1, #0x08]
	str r0, [r1, #0x04]
_080FDA1C:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FDA28: .4byte 0x03000FD8
_080FDA2C: .4byte 0x00002069
_080FDA30: .4byte 0x0000203B
	thumb_func_start sub_80FDA34
sub_80FDA34:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	ldr r6, _080FDAE8 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	movs r4, #0xB0
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r2, r1, #0x1F
	movs r0, #0x01
	eors r0, r2
	lsls r0, r0, #0x02
	adds r2, r3, #0x0
	adds r2, #0x80
	adds r0, r2, r0
	ldr r0, [r0, #0x00]
	adds r0, #0x08
	mov r8, r0
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x02
	adds r2, r2, r1
	ldr r0, [r2, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x08
	ldrb r1, [r3, #0x0C]
	movs r0, #0x7F
	ands r0, r1
	strb r0, [r3, #0x0C]
	ldr r0, [r6, #0x00]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	movs r7, #0x04
	adds r0, r7, #0x0
	ands r0, r1
	ldr r2, _080FDAEC @ =0x00002068
	cmp r0, #0x00
	beq _080FDA88
	subs r2, #0x2F
_080FDA88:
	mov r0, r8
	movs r1, #0x05
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r6, #0x00]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	ldr r2, _080FDAF0 @ =0x00002039
	cmp r0, #0x00
	beq _080FDAA4
	adds r2, #0x2F
_080FDAA4:
	adds r0, r5, #0x0
	movs r1, #0x0A
	movs r3, #0x00
	bl sub_8082E1C
	mov r0, r8
	ldr r4, [r0, #0x08]
	ldr r3, [r5, #0x08]
	ldrb r2, [r3, #0x12]
	movs r1, #0x07
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	movs r2, #0x02
	orrs r0, r2
	strb r0, [r3, #0x12]
	ldrb r0, [r4, #0x12]
	ands r1, r0
	orrs r1, r2
	strb r1, [r4, #0x12]
	ldr r0, [r5, #0x10]
	ldr r1, _080FDAF4 @ =0xFFFFEA00
	adds r0, r0, r1
	str r0, [r5, #0x10]
	ldr r0, _080FDAF8 @ =0x080FDAFD
	mov r1, r9
	str r0, [r1, #0x04]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FDAE8: .4byte 0x03000FD8
_080FDAEC: .4byte 0x00002068
_080FDAF0: .4byte 0x00002039
_080FDAF4: .4byte 0xFFFFEA00
_080FDAF8: .4byte sub_80FDAFC
	thumb_func_start sub_80FDAFC
sub_80FDAFC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	ldr r7, _080FDBA8 @ =0x03000FD8
	ldr r2, [r7, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r3, r0, #0x1D
	lsrs r1, r3, #0x1F
	movs r0, #0x01
	eors r0, r1
	lsls r0, r0, #0x02
	adds r2, #0x80
	adds r0, r2, r0
	ldr r0, [r0, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x08
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _080FDBA0
	lsrs r0, r3, #0x1F
	lsls r0, r0, #0x02
	adds r0, r2, r0
	ldr r4, [r0, #0x00]
	adds r4, #0x08
	adds r0, r5, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r7, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	movs r1, #0x28
	cmp r0, #0x00
	beq _080FDB6A
	movs r1, #0x36
_080FDB6A:
	movs r2, #0x7C
	cmp r0, #0x00
	beq _080FDB72
	movs r2, #0x5C
_080FDB72:
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r5, #0x0
	movs r2, #0x20
	bl sub_808842C
	ldr r1, _080FDBAC @ =0x080FDBB1
	str r1, [r6, #0x04]
	adds r0, r6, #0x0
	bl _call_via_r1
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x2B
	bl MusicPlayerPlaySfx
_080FDBA0:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FDBA8: .4byte 0x03000FD8
_080FDBAC: .4byte sub_80FDBB0
	thumb_func_start sub_80FDBB0
sub_80FDBB0:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	ldr r6, _080FDC30 @ =0x03000FD8
	ldr r2, [r6, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	movs r1, #0x01
	eors r1, r0
	lsls r1, r1, #0x02
	adds r2, #0x80
	adds r2, r2, r1
	ldr r0, [r2, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x08
	adds r0, r4, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FDC2A
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x28]
	adds r1, r2, #0x0
	adds r1, #0xD8
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x18]
	str r0, [r1, #0x00]
	ldr r2, [r6, #0x00]
	movs r0, #0xB0
	lsls r0, r0, #0x02
	adds r2, r2, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _080FDC34 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _080FDC38 @ =0x00008E58
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x04]
	movs r0, #0x0A
	strh r0, [r5, #0x10]
_080FDC2A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_080FDC30: .4byte 0x03000FD8
_080FDC34: .4byte 0x03000FDC
_080FDC38: .4byte 0x00008E58
	thumb_func_start sub_80FDC3C
sub_80FDC3C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	str r0, [sp, #0x000]
	ldrh r1, [r0, #0x10]
	movs r2, #0x10
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	beq _080FDC5C
	subs r0, r1, #0x1
	ldr r3, [sp, #0x000]
	strh r0, [r3, #0x10]
	b _080FE2E0
_080FDC5C:
	ldr r2, _080FDCBC @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r1, [r0, #0x7C]
	movs r4, #0x00
	str r4, [sp, #0x004]
	movs r5, #0x00
	str r5, [sp, #0x008]
	adds r0, r1, #0x0
	adds r0, #0xEC
	movs r6, #0x00
	ldsh r0, [r0, r6]
	mvns r0, r0
	mov r10, r0
	str r5, [r1, #0x34]
	movs r7, #0x02
	negs r7, r7
	movs r6, #0x01
	negs r6, r6
_080FDC80:
	ldr r1, _080FDCBC @ =0x03000FD8
	ldr r0, [r1, #0x00]
	lsls r1, r5, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	beq _080FDCC8
	adds r0, #0x76
	ldrb r0, [r0, #0x00]
	movs r1, #0x06
	ands r1, r0
	cmp r1, #0x02
	beq _080FDCA4
	cmp r1, #0x04
	bne _080FDCC8
_080FDCA4:
	adds r0, r4, #0x0
	bl sub_8108E94
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, r7
	bne _080FDCC0
	movs r3, #0x01
	str r3, [sp, #0x008]
	b _080FDCC8
_080FDCBC: .4byte 0x03000FD8
_080FDCC0:
	cmp r0, r6
	bne _080FDCC8
	movs r4, #0x01
	str r4, [sp, #0x004]
_080FDCC8:
	adds r0, r5, #0x1
	ldr r2, _080FDD08 @ =0x03000FD8
	ldr r1, [r2, #0x00]
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r4, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	beq _080FDD14
	adds r0, #0x76
	ldrb r0, [r0, #0x00]
	movs r1, #0x06
	ands r1, r0
	cmp r1, #0x02
	beq _080FDCEE
	cmp r1, #0x04
	bne _080FDD14
_080FDCEE:
	adds r0, r4, #0x0
	bl sub_8108E94
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, r7
	bne _080FDD0C
	movs r4, #0x01
	str r4, [sp, #0x008]
	b _080FDD14
	.byte 0x00, 0x00
_080FDD08: .4byte 0x03000FD8
_080FDD0C:
	cmp r0, r6
	bne _080FDD14
	movs r0, #0x01
	str r0, [sp, #0x004]
_080FDD14:
	adds r5, #0x02
	cmp r5, #0x07
	ble _080FDC80
	ldr r4, _080FDE0C @ =0x03000FD8
	ldr r1, [r4, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	movs r5, #0x00
	ldr r0, [r4, #0x00]
	movs r3, #0xC7
	lsls r3, r3, #0x02
	adds r0, r0, r3
	strb r5, [r0, #0x00]
	movs r5, #0x01
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FDD74
	adds r0, r1, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FDD74
	ldr r0, _080FDE10 @ =0x03000FC0
	ldr r0, [r0, #0x00]
	movs r6, #0xE3
	lsls r6, r6, #0x02
	adds r0, r0, r6
	ldr r2, _080FDE14 @ =0x00000232
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FDD74
	ldr r0, [r4, #0x00]
	ldr r1, _080FDE18 @ =0x0000031D
	adds r0, r0, r1
	strb r5, [r0, #0x00]
	movs r5, #0x02
_080FDD74:
	ldr r6, _080FDE10 @ =0x03000FC0
	ldr r0, [r6, #0x00]
	movs r7, #0xE3
	lsls r7, r7, #0x02
	adds r0, r0, r7
	movs r2, #0x8D
	lsls r2, r2, #0x02
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FDDA0
	ldr r0, _080FDE0C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0xC7
	lsls r2, r2, #0x02
	adds r0, r0, r2
	adds r0, r0, r5
	movs r1, #0x03
	strb r1, [r0, #0x00]
	adds r5, #0x01
_080FDDA0:
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	ldr r2, _080FDE1C @ =0x00000233
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FDDC4
	ldr r0, _080FDE0C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0xC7
	lsls r3, r3, #0x02
	adds r0, r0, r3
	adds r0, r0, r5
	movs r1, #0x02
	strb r1, [r0, #0x00]
	adds r5, #0x01
_080FDDC4:
	ldr r4, _080FDE0C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldr r1, _080FDE20 @ =0x0000033E
	adds r0, r0, r1
	strb r5, [r0, #0x00]
	movs r5, #0x00
	ldr r0, [r4, #0x00]
	movs r2, #0xC8
	lsls r2, r2, #0x02
	mov r8, r2
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	movs r5, #0x01
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	ldr r2, _080FDE24 @ =0x00000203
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FDDFA
	ldr r0, [r4, #0x00]
	ldr r3, _080FDE28 @ =0x00000321
	adds r0, r0, r3
	strb r5, [r0, #0x00]
	movs r5, #0x02
_080FDDFA:
	mov r0, r10
	cmp r0, #0x00
	bne _080FDE2C
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	movs r2, #0x82
	lsls r2, r2, #0x02
	b _080FDE32
	.byte 0x00, 0x00
_080FDE0C: .4byte 0x03000FD8
_080FDE10: .4byte 0x03000FC0
_080FDE14: .4byte 0x00000232
_080FDE18: .4byte 0x0000031D
_080FDE1C: .4byte 0x00000233
_080FDE20: .4byte 0x0000033E
_080FDE24: .4byte 0x00000203
_080FDE28: .4byte 0x00000321
_080FDE2C:
	ldr r0, [r6, #0x00]
	adds r0, r0, r7
	ldr r2, _080FE09C @ =0x00000209
_080FDE32:
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _080FDE4A
	ldr r0, [r4, #0x00]
	add r0, r8
	adds r0, r0, r5
	movs r1, #0x02
	strb r1, [r0, #0x00]
	adds r5, #0x01
_080FDE4A:
	ldr r2, _080FE0A0 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r1, _080FE0A4 @ =0x0000033F
	adds r0, r0, r1
	strb r5, [r0, #0x00]
	ldr r1, _080FE0A8 @ =0x03000FF4
	mov r3, r10
	lsls r0, r3, #0x04
	subs r0, r0, r3
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x00]
	adds r7, r1, r0
	ldr r4, _080FE0AC @ =0x084FE8CC
	mov r9, r4
	cmp r3, #0x00
	beq _080FDE6E
	ldr r5, _080FE0B0 @ =0x084FE9C8
	mov r9, r5
_080FDE6E:
	movs r6, #0x00
	mov r8, r6
	movs r2, #0x00
	ldr r0, [sp, #0x004]
	cmp r0, #0x00
	bne _080FDE7C
	b _080FE2C0
_080FDE7C:
	ldr r1, [sp, #0x008]
	cmp r1, #0x00
	bne _080FDE84
	b _080FE2C0
_080FDE84:
	movs r4, #0x01
	mov r3, r10
	cmp r3, #0x00
	beq _080FDE8E
	b _080FE0B8
_080FDE8E:
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FDEB6
	mov r5, r9
	ldrb r0, [r5, #0x11]
	ldr r6, _080FE0A0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r5, #0x00
	ldsh r1, [r1, r5]
	cmp r0, r1
	ble _080FDEAE
	mov r8, r4
_080FDEAE:
	ldr r6, _080FE0B4 @ =0x00000323
	adds r0, r3, r6
	strb r2, [r0, #0x00]
	movs r2, #0x01
_080FDEB6:
	lsls r4, r4, #0x01
	mov r1, r9
	adds r1, #0x18
	movs r5, #0x01
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FDEE6
	ldrb r0, [r1, #0x11]
	ldr r1, _080FE0A0 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FDEDC
	add r8, r5
_080FDEDC:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FDEE6:
	lsls r4, r4, #0x01
	mov r1, r9
	adds r1, #0x30
	movs r5, #0x02
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FDF18
	ldrb r0, [r1, #0x11]
	ldr r4, _080FE0A0 @ =0x03000FD8
	ldr r3, [r4, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FDF0E
	movs r0, #0x01
	add r8, r0
_080FDF0E:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FDF18:
	movs r5, #0x03
	movs r4, #0x01
	movs r3, #0x48
	add r3, r9
	mov r12, r3
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FDF4C
	ldrb r0, [r3, #0x11]
	ldr r6, _080FE0A0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FDF42
	add r8, r4
_080FDF42:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FDF4C:
	lsls r4, r4, #0x01
	movs r3, #0x18
	add r12, r3
	adds r5, #0x01
	cmp r5, #0x05
	bgt _080FDFCA
_080FDF58:
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FDF86
	mov r6, r12
	ldrb r0, [r6, #0x11]
	ldr r1, _080FE0A0 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FDF7C
	movs r0, #0x01
	add r8, r0
_080FDF7C:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FDF86:
	lsls r4, r4, #0x01
	mov r1, r12
	adds r1, #0x18
	adds r3, r5, #0x1
	mov r10, r3
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FDFBE
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE0A0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FDFB2
	movs r0, #0x01
	add r8, r0
_080FDFB2:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	mov r3, r10
	strb r3, [r0, #0x00]
	adds r2, #0x01
_080FDFBE:
	lsls r4, r4, #0x01
	movs r6, #0x30
	add r12, r6
	adds r5, #0x02
	cmp r5, #0x05
	ble _080FDF58
_080FDFCA:
	movs r4, #0x01
	cmp r5, #0x08
	ble _080FDFD2
	b _080FE2C0
_080FDFD2:
	lsls r0, r5, #0x01
	adds r0, r0, r5
	lsls r0, r0, #0x03
	add r0, r9
	mov r12, r0
	movs r0, #0x09
	subs r0, r0, r5
	ands r0, r4
	cmp r5, #0x09
	bge _080FDFEA
	cmp r0, #0x00
	beq _080FE026
_080FDFEA:
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE018
	mov r1, r12
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE0A0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE00E
	movs r0, #0x01
	add r8, r0
_080FE00E:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE018:
	lsls r4, r4, #0x01
	movs r3, #0x18
	add r12, r3
	adds r5, #0x01
	cmp r5, #0x08
	ble _080FE026
	b _080FE2C0
_080FE026:
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE054
	mov r6, r12
	ldrb r0, [r6, #0x11]
	ldr r1, _080FE0A0 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE04A
	movs r0, #0x01
	add r8, r0
_080FE04A:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE054:
	lsls r4, r4, #0x01
	mov r1, r12
	adds r1, #0x18
	adds r3, r5, #0x1
	mov r9, r3
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE08C
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE0A0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE080
	movs r0, #0x01
	add r8, r0
_080FE080:
	ldr r1, _080FE0B4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	mov r3, r9
	strb r3, [r0, #0x00]
	adds r2, #0x01
_080FE08C:
	lsls r4, r4, #0x01
	movs r6, #0x30
	add r12, r6
	adds r5, #0x02
	cmp r5, #0x08
	ble _080FE026
	b _080FE2C0
	.byte 0x00, 0x00
_080FE09C: .4byte 0x00000209
_080FE0A0: .4byte 0x03000FD8
_080FE0A4: .4byte 0x0000033F
_080FE0A8: .4byte 0x03000FF4
_080FE0AC: .4byte 0x084FE8CC
_080FE0B0: .4byte 0x084FE9C8
_080FE0B4: .4byte 0x00000323
_080FE0B8:
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FE0E2
	mov r1, r9
	ldrb r0, [r1, #0x11]
	ldr r5, _080FE2F0 @ =0x03000FD8
	ldr r3, [r5, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE0DA
	movs r0, #0x01
	mov r8, r0
_080FE0DA:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	strb r2, [r0, #0x00]
	movs r2, #0x01
_080FE0E2:
	lsls r4, r4, #0x01
	mov r1, r9
	adds r1, #0x18
	movs r5, #0x01
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FE112
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE2F0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE108
	add r8, r5
_080FE108:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE112:
	lsls r4, r4, #0x01
	mov r1, r9
	adds r1, #0x30
	movs r5, #0x02
	ldrb r0, [r7, #0x07]
	lsrs r0, r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _080FE144
	ldrb r0, [r1, #0x11]
	ldr r4, _080FE2F0 @ =0x03000FD8
	ldr r3, [r4, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE13A
	movs r0, #0x01
	add r8, r0
_080FE13A:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE144:
	movs r5, #0x03
	movs r4, #0x01
	movs r3, #0x48
	add r3, r9
	mov r12, r3
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE178
	ldrb r0, [r3, #0x11]
	ldr r6, _080FE2F0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE16E
	add r8, r4
_080FE16E:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE178:
	lsls r4, r4, #0x01
	movs r3, #0x18
	add r12, r3
	adds r5, #0x01
	cmp r5, #0x05
	bgt _080FE1F6
_080FE184:
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE1B2
	mov r6, r12
	ldrb r0, [r6, #0x11]
	ldr r1, _080FE2F0 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE1A8
	movs r0, #0x01
	add r8, r0
_080FE1A8:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE1B2:
	lsls r4, r4, #0x01
	mov r1, r12
	adds r1, #0x18
	adds r3, r5, #0x1
	mov r10, r3
	ldrb r0, [r7, #0x08]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE1EA
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE2F0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE1DE
	movs r0, #0x01
	add r8, r0
_080FE1DE:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	mov r3, r10
	strb r3, [r0, #0x00]
	adds r2, #0x01
_080FE1EA:
	lsls r4, r4, #0x01
	movs r6, #0x30
	add r12, r6
	adds r5, #0x02
	cmp r5, #0x05
	ble _080FE184
_080FE1F6:
	movs r4, #0x01
	cmp r5, #0x08
	bgt _080FE2C0
	lsls r0, r5, #0x01
	adds r0, r0, r5
	lsls r0, r0, #0x03
	add r0, r9
	mov r12, r0
	movs r0, #0x09
	subs r0, r0, r5
	ands r0, r4
	cmp r5, #0x09
	bge _080FE214
	cmp r0, #0x00
	beq _080FE24E
_080FE214:
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE242
	mov r1, r12
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE2F0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE238
	movs r0, #0x01
	add r8, r0
_080FE238:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE242:
	lsls r4, r4, #0x01
	movs r3, #0x18
	add r12, r3
	adds r5, #0x01
	cmp r5, #0x08
	bgt _080FE2C0
_080FE24E:
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE27C
	mov r6, r12
	ldrb r0, [r6, #0x11]
	ldr r1, _080FE2F0 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE272
	movs r0, #0x01
	add r8, r0
_080FE272:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	strb r5, [r0, #0x00]
	adds r2, #0x01
_080FE27C:
	lsls r4, r4, #0x01
	mov r1, r12
	adds r1, #0x18
	adds r3, r5, #0x1
	mov r9, r3
	ldrh r0, [r7, #0x08]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x1A
	ands r0, r4
	cmp r0, #0x00
	beq _080FE2B4
	ldrb r0, [r1, #0x11]
	ldr r6, _080FE2F0 @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, [r3, #0x7C]
	adds r1, #0xFC
	movs r6, #0x00
	ldsh r1, [r1, r6]
	cmp r0, r1
	ble _080FE2A8
	movs r0, #0x01
	add r8, r0
_080FE2A8:
	ldr r1, _080FE2F4 @ =0x00000323
	adds r0, r3, r1
	adds r0, r0, r2
	mov r3, r9
	strb r3, [r0, #0x00]
	adds r2, #0x01
_080FE2B4:
	lsls r4, r4, #0x01
	movs r6, #0x30
	add r12, r6
	adds r5, #0x02
	cmp r5, #0x08
	ble _080FE24E
_080FE2C0:
	ldr r1, _080FE2F0 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	movs r1, #0x00
	cmp r2, r8
	ble _080FE2CC
	adds r1, r2, #0x0
_080FE2CC:
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r0, r0, r2
	strb r1, [r0, #0x00]
	ldr r3, _080FE2F8 @ =0x080FE2FD
	ldr r4, [sp, #0x000]
	str r3, [r4, #0x04]
	movs r0, #0x02
	bl sub_80F7538
_080FE2E0:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FE2F0: .4byte 0x03000FD8
_080FE2F4: .4byte 0x00000323
_080FE2F8: .4byte sub_80FE2FC
	thumb_func_start sub_80FE2FC
sub_80FE2FC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r7, r0, #0x0
	movs r6, #0x00
_080FE304:
	ldr r0, _080FE378 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	lsls r1, r6, #0x02
	adds r0, r2, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	bne _080FE318
	b _080FE488
_080FE318:
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _080FE328
	b _080FE488
_080FE328:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x02
	adds r0, r3, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _080FE33E
	b _080FE488
_080FE33E:
	adds r0, r4, #0x0
	adds r0, #0x9C
	str r1, [r0, #0x00]
	cmp r6, #0x01
	bne _080FE3A4
	ldr r0, [r2, #0x7C]
	cmp r0, r4
	bne _080FE37C
	adds r1, r4, #0x0
	adds r1, #0xF4
	ldrb r3, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r0, #0x00
	bge _080FE362
	adds r0, #0xFF
_080FE362:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x12
	ldr r2, [r4, #0x44]
	cmp r2, #0x00
	bge _080FE370
	adds r2, #0xFF
_080FE370:
	asrs r2, r2, #0x08
	str r6, [sp, #0x000]
	b _080FE3F6
	.byte 0x00, 0x00
_080FE378: .4byte 0x03000FD8
_080FE37C:
	adds r1, r4, #0x0
	adds r1, #0xF4
	ldrb r3, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r0, #0x00
	bge _080FE390
	adds r0, #0xFF
_080FE390:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x10
	ldr r2, [r4, #0x44]
	cmp r2, #0x00
	bge _080FE39E
	adds r2, #0xFF
_080FE39E:
	asrs r2, r2, #0x08
	str r6, [sp, #0x000]
	b _080FE3F6
_080FE3A4:
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FE400
	ldr r0, [r2, #0x7C]
	cmp r0, r4
	bne _080FE3CE
	adds r1, r4, #0x0
	adds r1, #0xF4
	ldrb r3, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r0, #0x00
	bge _080FE3C8
	adds r0, #0xFF
_080FE3C8:
	asrs r0, r0, #0x08
	adds r1, r0, #0x4
	b _080FE3E8
_080FE3CE:
	adds r1, r4, #0x0
	adds r1, #0xF4
	ldrb r3, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r0, #0x00
	bge _080FE3E2
	adds r0, #0xFF
_080FE3E2:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x1E
_080FE3E8:
	ldr r2, [r4, #0x44]
	cmp r2, #0x00
	bge _080FE3F0
	adds r2, #0xFF
_080FE3F0:
	asrs r2, r2, #0x08
	movs r0, #0x01
	str r0, [sp, #0x000]
_080FE3F6:
	adds r0, r3, #0x0
	movs r3, #0x00
	bl sub_80F76FC
	b _080FE430
_080FE400:
	adds r1, r4, #0x0
	adds r1, #0xF4
	ldrb r3, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r0, #0x00
	bge _080FE414
	adds r0, #0xFF
_080FE414:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x0B
	ldr r2, [r4, #0x44]
	cmp r2, #0x00
	bge _080FE422
	adds r2, #0xFF
_080FE422:
	asrs r2, r2, #0x08
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r3, #0x0
	movs r3, #0x00
	bl sub_80F76FC
_080FE430:
	ldrb r0, [r5, #0x00]
	movs r1, #0x04
	bl sub_80F76B8
	ldrb r0, [r5, #0x00]
	movs r1, #0x00
	bl sub_80F7644
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _080FE464
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _080FE460 @ =0x00002002
	movs r3, #0x00
	bl sub_8082E1C
	b _080FE472
_080FE460: .4byte 0x00002002
_080FE464:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _080FE49C @ =0x0000204F
	movs r3, #0x00
	bl sub_8082E1C
_080FE472:
	adds r0, r4, #0x0
	adds r0, #0x8C
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x40]
	cmp r1, r0
	bge _080FE488
	ldr r0, [r4, #0x10]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_080FE488:
	adds r6, #0x01
	cmp r6, #0x01
	bgt _080FE490
	b _080FE304
_080FE490:
	ldr r0, _080FE4A0 @ =0x080FE4A5
	str r0, [r7, #0x04]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FE49C: .4byte 0x0000204F
_080FE4A0: .4byte sub_80FE4A4
	thumb_func_start sub_80FE4A4
sub_80FE4A4:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _080FE508 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _080FE4C6
	adds r0, r2, #0x0
	adds r0, #0x81
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080FE4C6
	b _080FE5CE
_080FE4C6:
	adds r0, r3, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _080FE4DC
	adds r0, #0x81
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _080FE5CE
_080FE4DC:
	adds r4, r2, #0x0
	cmp r4, #0x00
	beq _080FE52A
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FE52A
	ldr r0, [r3, #0x7C]
	cmp r4, r0
	bne _080FE50C
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x01
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	bl sub_8082E1C
	b _080FE51C
_080FE508: .4byte 0x03000FD8
_080FE50C:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r2, #0x01
	negs r2, r2
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
_080FE51C:
	ldr r0, [r4, #0x10]
	ldrb r1, [r0, #0x11]
	movs r3, #0x41
	negs r3, r3
	adds r2, r3, #0x0
	ands r1, r2
	strb r1, [r0, #0x11]
_080FE52A:
	ldr r0, _080FE560 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _080FE582
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FE582
	ldr r0, [r2, #0x7C]
	cmp r4, r0
	bne _080FE564
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x01
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	bl sub_8082E1C
	b _080FE574
	.byte 0x00, 0x00
_080FE560: .4byte 0x03000FD8
_080FE564:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r2, #0x01
	negs r2, r2
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
_080FE574:
	ldr r0, [r4, #0x10]
	ldrb r1, [r0, #0x11]
	movs r3, #0x41
	negs r3, r3
	adds r2, r3, #0x0
	ands r1, r2
	strb r1, [r0, #0x11]
_080FE582:
	ldr r2, _080FE5D4 @ =0x03001034
	ldr r0, _080FE5D8 @ =0x08198154
	ldr r1, _080FE5DC @ =0x081980D8
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r3, r1, r0
	ldr r2, _080FE5E0 @ =0x084FB588
	ldr r4, _080FE5E4 @ =0x0300034C
	ldr r1, _080FE5E8 @ =0x00000888
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	movs r1, #0x1E
	cmp r0, #0x00
	beq _080FE5A4
	movs r1, #0x20
_080FE5A4:
	adds r0, r1, r2
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r1, _080FE5EC @ =0x089F808C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _080FE5F0 @ =0x02000440
	movs r2, #0x20
	bl _call_via_r3
	ldrh r1, [r4, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x07
	adds r0, r2, #0x0
	orrs r0, r1
	strh r0, [r4, #0x00]
	bl sub_810B7EC
	ldr r0, _080FE5F4 @ =0x080FE5F9
	str r0, [r5, #0x04]
_080FE5CE:
	pop {r4, r5}
	pop {r0}
	bx r0
_080FE5D4: .4byte 0x03001034
_080FE5D8: .4byte 0x08198154
_080FE5DC: .4byte 0x081980D8
_080FE5E0: .4byte 0x084FB588
_080FE5E4: .4byte 0x0300034C
_080FE5E8: .4byte 0x00000888
_080FE5EC: .4byte 0x089F808C
_080FE5F0: .4byte 0x02000440
_080FE5F4: .4byte sub_80FE5F8
	thumb_func_start sub_80FE5F8
sub_80FE5F8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r10, r0
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r4, _080FE670 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	ldr r0, [r1, #0x7C]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	mvns r7, r0
	ldr r3, _080FE674 @ =0x00000342
	adds r1, r1, r3
	movs r2, #0x80
	strb r2, [r1, #0x00]
	ldr r1, [r4, #0x00]
	ldr r5, _080FE678 @ =0x0000034A
	adds r0, r1, r5
	adds r0, r0, r7
	ldrb r3, [r0, #0x00]
	ldr r6, _080FE67C @ =0x00000343
	adds r1, r1, r6
	strb r2, [r1, #0x00]
	cmp r3, #0xFF
	beq _080FE6B8
	movs r2, #0x00
	ldr r1, [r4, #0x00]
	ldr r4, _080FE680 @ =0x0000033F
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	cmp r2, r0
	bge _080FE6B8
	subs r5, #0x2A
	adds r4, r1, r5
	adds r5, r0, #0x0
	movs r0, #0x03
	ands r0, r5
	cmp r5, #0x00
	ble _080FE6A8
	cmp r0, #0x00
	beq _080FE684
	cmp r0, #0x01
	ble _080FE6A8
	cmp r0, #0x02
	ble _080FE69C
	subs r6, #0x23
	adds r0, r1, r6
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE66A
	b _080FE862
_080FE66A:
	movs r2, #0x01
	b _080FE69C
	.byte 0x00, 0x00
_080FE670: .4byte 0x03000FD8
_080FE674: .4byte 0x00000342
_080FE678: .4byte 0x0000034A
_080FE67C: .4byte 0x00000343
_080FE680: .4byte 0x0000033F
_080FE684:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE68E
	b _080FE862
_080FE68E:
	adds r2, #0x01
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE69A
	b _080FE862
_080FE69A:
	adds r2, #0x01
_080FE69C:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE6A6
	b _080FE862
_080FE6A6:
	adds r2, #0x01
_080FE6A8:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE6B2
	b _080FE862
_080FE6B2:
	adds r2, #0x01
	cmp r2, r5
	blt _080FE684
_080FE6B8:
	ldr r2, _080FE71C @ =0x03000FD8
	ldr r1, [r2, #0x00]
	movs r3, #0xD3
	lsls r3, r3, #0x02
	adds r0, r1, r3
	adds r0, r0, r7
	ldrb r3, [r0, #0x00]
	movs r4, #0xD1
	lsls r4, r4, #0x02
	adds r1, r1, r4
	movs r0, #0x80
	strb r0, [r1, #0x00]
	mov r9, r2
	ldr r5, _080FE720 @ =0x03000FF4
	mov r12, r5
	lsls r6, r7, #0x04
	mov r8, r6
	lsls r6, r7, #0x01
	cmp r3, #0xFF
	beq _080FE75C
	movs r2, #0x00
	mov r0, r9
	ldr r1, [r0, #0x00]
	subs r4, #0x04
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	cmp r2, r0
	bge _080FE75C
	ldr r5, _080FE724 @ =0x00000323
	adds r4, r1, r5
	adds r5, r0, #0x0
	movs r0, #0x03
	ands r0, r5
	cmp r5, #0x00
	ble _080FE74C
	cmp r0, #0x00
	beq _080FE728
	cmp r0, #0x01
	ble _080FE74C
	cmp r0, #0x02
	ble _080FE740
	ldr r0, _080FE724 @ =0x00000323
	adds r0, r1, r0
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE716
	b _080FE850
_080FE716:
	movs r2, #0x01
	b _080FE740
	.byte 0x00, 0x00
_080FE71C: .4byte 0x03000FD8
_080FE720: .4byte 0x03000FF4
_080FE724: .4byte 0x00000323
_080FE728:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE732
	b _080FE850
_080FE732:
	adds r2, #0x01
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE73E
	b _080FE850
_080FE73E:
	adds r2, #0x01
_080FE740:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE74A
	b _080FE850
_080FE74A:
	adds r2, #0x01
_080FE74C:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bne _080FE756
	b _080FE850
_080FE756:
	adds r2, #0x01
	cmp r2, r5
	blt _080FE728
_080FE75C:
	mov r1, r9
	ldr r2, [r1, #0x00]
	movs r4, #0xC6
	lsls r4, r4, #0x02
	adds r3, r2, r4
	mov r5, r12
	ldr r1, [r5, #0x00]
	mov r4, r8
	subs r0, r4, r7
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	str r0, [r3, #0x00]
	ldr r5, _080FE7C8 @ =0x0000034E
	adds r0, r2, r5
	adds r0, r0, r7
	ldrb r3, [r0, #0x00]
	ldr r0, _080FE7CC @ =0x00000345
	adds r2, r2, r0
	movs r0, #0x80
	strb r0, [r2, #0x00]
	cmp r3, #0xFF
	bne _080FE78C
	b _080FE8A2
_080FE78C:
	movs r2, #0x00
	mov r4, r9
	ldr r1, [r4, #0x00]
	subs r5, #0x0D
	adds r0, r1, r5
	ldrb r0, [r0, #0x00]
	cmp r2, r0
	bge _080FE7FC
	subs r5, #0x15
	adds r4, r1, r5
	adds r5, r0, #0x0
	movs r0, #0x03
	ands r0, r5
	cmp r5, #0x00
	ble _080FE7EE
	cmp r0, #0x00
	beq _080FE7D0
	cmp r0, #0x01
	ble _080FE7EE
	cmp r0, #0x02
	ble _080FE7E4
	movs r0, #0xCB
	lsls r0, r0, #0x02
	ldrb r0, [r0, r1]
	mov r8, r0
	cmp r8, r3
	bcs _080FE83C
	movs r2, #0x01
	b _080FE7E4
	.byte 0x00, 0x00
_080FE7C8: .4byte 0x0000034E
_080FE7CC: .4byte 0x00000345
_080FE7D0:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bcs _080FE83C
	adds r2, #0x01
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bcs _080FE83C
	adds r2, #0x01
_080FE7E4:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bcs _080FE83C
	adds r2, #0x01
_080FE7EE:
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, r3
	bcs _080FE83C
	adds r2, #0x01
	cmp r2, r5
	blt _080FE7D0
_080FE7FC:
	mov r1, r9
	ldr r3, [r1, #0x00]
	ldr r2, _080FE834 @ =0x00000345
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	movs r2, #0x7F
	ands r2, r0
	adds r1, r6, r7
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r0, r3, r4
	adds r0, r0, r1
	movs r4, #0x00
	ldsb r4, [r0, r4]
	subs r0, r2, r4
	cmp r0, #0x00
	bge _080FE826
	ldr r5, _080FE838 @ =0x00000341
	adds r0, r3, r5
	ldrb r0, [r0, #0x00]
	adds r2, r2, r0
_080FE826:
	ldr r1, _080FE838 @ =0x00000341
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x05
	bls _080FE878
	subs r2, r2, r4
	b _080FE87C
_080FE834: .4byte 0x00000345
_080FE838: .4byte 0x00000341
_080FE83C:
	movs r3, #0x80
	negs r3, r3
	adds r0, r3, #0x0
	ldr r4, _080FE84C @ =0x00000345
	adds r1, r1, r4
	orrs r2, r0
	strb r2, [r1, #0x00]
	b _080FE7FC
_080FE84C: .4byte 0x00000345
_080FE850:
	movs r5, #0x80
	negs r5, r5
	adds r0, r5, #0x0
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r1, r1, r3
	orrs r2, r0
	strb r2, [r1, #0x00]
	b _080FE75C
_080FE862:
	movs r4, #0x80
	negs r4, r4
	adds r0, r4, #0x0
	ldr r5, _080FE874 @ =0x00000343
	adds r1, r1, r5
	orrs r2, r0
	strb r2, [r1, #0x00]
	b _080FE6B8
	.byte 0x00, 0x00
_080FE874: .4byte 0x00000343
_080FE878:
	adds r4, r2, #0x0
	movs r2, #0x00
_080FE87C:
	mov r1, r9
	ldr r0, [r1, #0x00]
	adds r1, r6, r7
	ldr r3, _080FE980 @ =0x000002CA
	adds r0, r0, r3
	adds r0, r0, r1
	strb r2, [r0, #0x00]
	mov r5, r9
	ldr r0, [r5, #0x00]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r0, r0, r2
	adds r0, r0, r1
	strb r4, [r0, #0x00]
	ldr r0, [r5, #0x00]
	adds r3, #0x7F
	adds r0, r0, r3
	movs r1, #0xFF
	strb r1, [r0, #0x00]
_080FE8A2:
	ldr r4, _080FE984 @ =0x03000FD8
	adds r3, r6, r7
	movs r5, #0xB2
	lsls r5, r5, #0x02
	mov r12, r5
	ldr r0, [r4, #0x00]
	ldr r6, _080FE988 @ =0x000002C2
	adds r1, r0, r6
	add r0, r12
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	ldr r2, _080FE98C @ =0x000002C5
	adds r1, r0, r2
	adds r5, #0x06
	adds r0, r0, r5
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	movs r6, #0x00
	mov r8, r6
	ldr r0, [r4, #0x00]
	subs r2, #0x02
	adds r1, r0, r2
	adds r2, r3, #0x1
	add r0, r12
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	ldr r6, _080FE990 @ =0x000002C6
	adds r1, r0, r6
	adds r0, r0, r5
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	movs r2, #0xB1
	lsls r2, r2, #0x02
	adds r1, r0, r2
	adds r3, #0x02
	add r0, r12
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	ldr r4, _080FE994 @ =0x000002C7
	adds r1, r0, r4
	adds r0, r0, r5
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	mov r5, r9
	ldr r1, [r5, #0x00]
	adds r6, #0x8A
	adds r0, r1, r6
	adds r0, r0, r7
	ldrb r0, [r0, #0x00]
	adds r2, #0x8E
	adds r1, r1, r2
	strb r0, [r1, #0x00]
	ldr r1, [r5, #0x00]
	movs r3, #0xC5
	lsls r3, r3, #0x02
	adds r0, r1, r3
	movs r4, #0x00
	mov r5, r8
	strh r5, [r0, #0x00]
	subs r6, #0x3A
	adds r1, r1, r6
	movs r0, #0x7F
	strh r0, [r1, #0x00]
	bl sub_810B754
	mov r0, r9
	ldr r1, [r0, #0x00]
	ldr r2, _080FE998 @ =0x0000033E
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	movs r3, #0xC7
	lsls r3, r3, #0x02
	adds r1, r1, r3
	movs r2, #0x00
	bl sub_810D524
	mov r5, r9
	ldr r0, [r5, #0x00]
	adds r6, #0x8F
	adds r0, r0, r6
	strb r4, [r0, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r2, [r1, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, _080FE99C @ =0x080FE9A1
	mov r1, r10
	str r0, [r1, #0x04]
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FE980: .4byte 0x000002CA
_080FE984: .4byte 0x03000FD8
_080FE988: .4byte 0x000002C2
_080FE98C: .4byte 0x000002C5
_080FE990: .4byte 0x000002C6
_080FE994: .4byte 0x000002C7
_080FE998: .4byte 0x0000033E
_080FE99C: .4byte sub_80FE9A0
	thumb_func_start sub_80FE9A0
sub_80FE9A0:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	bl sub_810D57C
	ldr r7, _080FEA28 @ =0x03000FD8
	ldr r1, [r7, #0x00]
	ldr r4, _080FEA2C @ =0x00000342
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	ldr r2, _080FEA30 @ =0x0000033E
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	bl sub_8109E8C
	adds r6, r0, #0x0
	ldr r1, [r7, #0x00]
	movs r2, #0xC7
	lsls r2, r2, #0x02
	adds r0, r1, r2
	adds r0, r0, r6
	ldrb r2, [r0, #0x00]
	ldr r0, _080FEA34 @ =0x00000346
	adds r1, r1, r0
	strb r2, [r1, #0x00]
	ldr r1, [r7, #0x00]
	adds r0, r1, r0
	ldrb r5, [r0, #0x00]
	adds r1, r1, r4
	ldrb r0, [r1, #0x00]
	cmp r6, r0
	beq _080FEA0C
	strb r6, [r1, #0x00]
	ldr r1, _080FEA38 @ =0x083BA650
	ldr r0, _080FEA3C @ =0x0300034C
	movs r2, #0x8C
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r5, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_810D038
	ldr r0, [r7, #0x00]
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	movs r1, #0x00
	str r1, [r0, #0x00]
_080FEA0C:
	adds r0, r6, #0x0
	bl sub_8109F4C
	cmp r0, #0x00
	bne _080FEA18
	b _080FEB58
_080FEA18:
	cmp r5, #0x01
	beq _080FEA94
	cmp r5, #0x01
	bgt _080FEA40
	cmp r5, #0x00
	beq _080FEA4A
	b _080FEB58
	.byte 0x00, 0x00
_080FEA28: .4byte 0x03000FD8
_080FEA2C: .4byte 0x00000342
_080FEA30: .4byte 0x0000033E
_080FEA34: .4byte 0x00000346
_080FEA38: .4byte 0x083BA650
_080FEA3C: .4byte 0x0300034C
_080FEA40:
	cmp r5, #0x02
	beq _080FEADC
	cmp r5, #0x03
	beq _080FEB18
	b _080FEB58
_080FEA4A:
	ldr r1, [r7, #0x00]
	ldr r2, _080FEA7C @ =0x0000033F
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bls _080FEA84
	ldr r1, [r1, #0x7C]
	adds r1, #0x7F
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x01
	bl sub_81069B4
	movs r0, #0x00
	bl sub_810AC60
	ldr r0, _080FEA80 @ =0x080FECE9
	mov r1, r8
	str r0, [r1, #0x04]
	bl sub_810D00C
	b _080FEB54
	.byte 0x00, 0x00
_080FEA7C: .4byte 0x0000033F
_080FEA80: .4byte sub_80FECE8
_080FEA84:
	ldr r2, _080FEA90 @ =0x00000347
	adds r0, r1, r2
	strb r5, [r0, #0x00]
	bl sub_80FEB64
	b _080FEB54
_080FEA90: .4byte 0x00000347
_080FEA94:
	ldr r0, [r7, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x03
	bl sub_81069B4
	movs r0, #0x01
	bl sub_810AC60
	ldr r0, [r7, #0x00]
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r3, r0, r1
	ldr r1, [r0, #0x7C]
	ldr r0, [r0, #0x70]
	ldr r2, _080FEAD0 @ =0x084FE9C8
	cmp r1, r0
	bne _080FEAC2
	ldr r2, _080FEAD4 @ =0x084FE8CC
_080FEAC2:
	str r2, [r3, #0x00]
	bl sub_810D11C
	ldr r0, _080FEAD8 @ =0x080FEF15
	mov r2, r8
	str r0, [r2, #0x04]
	b _080FEB54
_080FEAD0: .4byte 0x084FE9C8
_080FEAD4: .4byte 0x084FE8CC
_080FEAD8: .4byte sub_80FEF14
_080FEADC:
	ldr r0, [r7, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r7, #0x00]
	ldr r0, _080FEB10 @ =0x00000345
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x80
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x06
	bl sub_81069B4
	ldr r0, _080FEB14 @ =0x080FF411
	mov r1, r8
	str r0, [r1, #0x04]
	movs r0, #0x02
	bl sub_810AC60
	bl sub_810CB84
	b _080FEB54
_080FEB10: .4byte 0x00000345
_080FEB14: .4byte sub_80FF410
_080FEB18:
	ldr r0, [r7, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	bl sub_8109600
	bl sub_810D170
	ldr r0, [r7, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	ands r5, r0
	ldr r0, _080FEB4C @ =0x080FD8BD
	cmp r5, #0x00
	bne _080FEB3E
	ldr r0, _080FEB50 @ =0x08101471
_080FEB3E:
	mov r2, r8
	str r0, [r2, #0x04]
	ldr r0, _080FEB50 @ =0x08101471
	str r0, [r2, #0x08]
	bl sub_810D00C
	b _080FEB58
_080FEB4C: .4byte sub_80FD8BC
_080FEB50: .4byte sub_8101470
_080FEB54:
	bl sub_810D4C4
_080FEB58:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_80FEB64
sub_80FEB64:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	ldr r6, _080FEC8C @ =0x03000FD8
	ldr r0, [r6, #0x00]
	ldr r7, [r0, #0x7C]
	adds r0, r7, #0x0
	movs r1, #0x02
	bl sub_810C414
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FEB80
	b _080FECCE
_080FEB80:
	movs r5, #0x00
	movs r4, #0x00
	ldr r0, _080FEC90 @ =0x0300034C
	mov r8, r0
	ldr r6, [r6, #0x00]
	mov r12, r6
	ldr r6, _080FEC94 @ =0x00000352
	add r6, r12
_080FEB90:
	lsls r1, r4, #0x02
	mov r0, r12
	adds r0, #0x58
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _080FEC00
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _080FEC00
	movs r1, #0x00
	ldsb r1, [r6, r1]
	adds r0, r2, #0x0
	adds r0, #0xF4
	ldrb r0, [r0, #0x00]
	cmp r1, r0
	beq _080FECA0
	cmp r5, #0x00
	beq _080FEBFE
	ldr r1, [r2, #0x40]
	cmp r1, #0x00
	bge _080FEBD2
	adds r1, #0xFF
_080FEBD2:
	asrs r1, r1, #0x08
	adds r0, r2, #0x0
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r3, r1, r0
	ldr r1, [r5, #0x40]
	cmp r1, #0x00
	bge _080FEBEA
	adds r1, #0xFF
_080FEBEA:
	asrs r1, r1, #0x08
	adds r0, r5, #0x0
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r1, r1, r0
	cmp r3, r1
	bge _080FEC00
_080FEBFE:
	adds r5, r2, #0x0
_080FEC00:
	adds r4, #0x01
	cmp r4, #0x07
	ble _080FEB90
_080FEC06:
	ldr r4, _080FEC8C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x01
	adds r0, r0, r1
	adds r1, r5, #0x0
	adds r1, #0x08
	str r1, [r0, #0x00]
	str r1, [r7, #0x34]
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r1, [r0, #0x00]
	movs r0, #0x8C
	lsls r0, r0, #0x04
	add r0, r8
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	bl sub_810CF84
	bl sub_810D468
	movs r0, #0x01
	movs r1, #0x00
	movs r2, #0x00
	bl sub_810D524
	bl sub_810CCF4
	adds r0, r5, #0x0
	movs r1, #0x0D
	bl sub_810A78C
	movs r0, #0x02
	bl sub_81069B4
	ldr r0, [r4, #0x00]
	ldr r1, _080FEC98 @ =0x00000347
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x7F
	ands r1, r0
	movs r0, #0x88
	lsls r0, r0, #0x01
	adds r2, r7, r0
	movs r0, #0x1F
	ands r1, r0
	ldrb r0, [r2, #0x00]
	movs r3, #0x20
	negs r3, r3
	ands r3, r0
	orrs r3, r1
	strb r3, [r2, #0x00]
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x70]
	cmp r7, r0
	bne _080FECA4
	lsls r0, r3, #0x1B
	lsrs r0, r0, #0x1B
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, _080FEC9C @ =0x084FE8A8
	b _080FECB0
_080FEC8C: .4byte 0x03000FD8
_080FEC90: .4byte 0x0300034C
_080FEC94: .4byte 0x00000352
_080FEC98: .4byte 0x00000347
_080FEC9C: .4byte 0x084FE8A8
_080FECA0:
	adds r5, r2, #0x0
	b _080FEC06
_080FECA4:
	lsls r0, r3, #0x1B
	lsrs r0, r0, #0x1B
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, _080FECD8 @ =0x084FE9A4
_080FECB0:
	adds r0, r1, r0
	str r0, [r7, #0x74]
	ldr r4, _080FECDC @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldr r1, _080FECE0 @ =0x000002BD
	adds r0, r0, r1
	movs r1, #0x02
	strb r1, [r0, #0x00]
	subs r1, #0x03
	movs r0, #0x77
	bl MusicPlayerPlaySfx
	ldr r1, [r4, #0x00]
	ldr r0, _080FECE4 @ =0x080FFD21
	str r0, [r1, #0x24]
_080FECCE:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FECD8: .4byte 0x084FE9A4
_080FECDC: .4byte 0x03000FD8
_080FECE0: .4byte 0x000002BD
_080FECE4: .4byte sub_80FFD20
	thumb_func_start sub_80FECE8
sub_80FECE8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r10, r0
	ldr r0, _080FEDDC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _080FEDE0 @ =0x000002C1
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _080FED1E
	ldr r0, _080FEDE4 @ =0x0300034C
	ldrh r1, [r0, #0x2A]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FED1E
	ldr r0, _080FEDE8 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_080FED1E:
	ldr r7, _080FEDDC @ =0x03000FD8
	ldr r0, [r7, #0x00]
	ldr r6, [r0, #0x7C]
	bl sub_810D57C
	ldr r1, [r7, #0x00]
	ldr r2, _080FEDEC @ =0x00000342
	mov r8, r2
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	subs r2, #0x04
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	bl sub_8109E8C
	adds r4, r0, #0x0
	ldr r2, [r7, #0x00]
	mov r1, r8
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r3, #0x7F
	adds r0, r3, #0x0
	ands r0, r1
	cmp r4, r0
	beq _080FEDFC
	adds r5, r6, #0x0
	adds r5, #0x08
	adds r6, #0x7F
	ldrb r1, [r6, #0x00]
	movs r2, #0x09
	negs r2, r2
	mov r9, r2
	mov r0, r9
	ands r0, r1
	strb r0, [r6, #0x00]
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _080FED7A
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FED7A:
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	bne _080FED90
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FED90:
	ldrb r1, [r6, #0x00]
	mov r0, r9
	ands r0, r1
	strb r0, [r6, #0x00]
	movs r0, #0x00
	str r0, [r5, #0x2C]
	bl sub_810CCF4
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r0, [r7, #0x00]
	ldr r1, _080FEDF0 @ =0x00000347
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r1, [r7, #0x00]
	ldr r2, _080FEDF4 @ =0x00000343
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x80
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r7, #0x00]
	movs r2, #0x80
	negs r2, r2
	adds r1, r2, #0x0
	add r0, r8
	orrs r4, r1
	strb r4, [r0, #0x00]
	movs r0, #0x00
	bl sub_81069B4
	ldr r0, _080FEDF8 @ =0x080FE9A1
	mov r1, r10
	str r0, [r1, #0x04]
	b _080FEF06
	.byte 0x00, 0x00
_080FEDDC: .4byte 0x03000FD8
_080FEDE0: .4byte 0x000002C1
_080FEDE4: .4byte 0x0300034C
_080FEDE8: .4byte 0x0000015F
_080FEDEC: .4byte 0x00000342
_080FEDF0: .4byte 0x00000347
_080FEDF4: .4byte 0x00000343
_080FEDF8: .4byte sub_80FE9A0
_080FEDFC:
	ldr r1, _080FEEE8 @ =0x00000343
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	adds r4, r3, #0x0
	ands r4, r0
	subs r1, #0x04
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	subs r5, r0, #0x1
	ldr r2, _080FEEEC @ =0x0300034C
	adds r0, r2, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	adds r6, r2, #0x0
	cmp r0, #0x00
	beq _080FEE30
	cmp r5, #0x00
	beq _080FEE2E
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FEE2E:
	subs r4, #0x01
_080FEE30:
	adds r0, r6, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FEE4E
	cmp r5, #0x00
	beq _080FEE4C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FEE4C:
	adds r4, #0x01
_080FEE4E:
	cmp r4, #0x00
	bge _080FEE54
	adds r4, r5, #0x0
_080FEE54:
	cmp r4, r5
	ble _080FEE5A
	movs r4, #0x00
_080FEE5A:
	ldr r5, _080FEEF0 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r2, #0xC8
	lsls r2, r2, #0x02
	adds r0, r1, r2
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	ldr r6, _080FEEF4 @ =0x00000347
	adds r1, r1, r6
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, _080FEEE8 @ =0x00000343
	adds r0, r0, r1
	ldrb r2, [r0, #0x00]
	cmp r4, r2
	beq _080FEEB0
	strb r4, [r0, #0x00]
	ldr r1, [r5, #0x00]
	ldr r0, [r1, #0x7C]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrh r2, [r0, #0x00]
	lsrs r2, r2, #0x0C
	adds r1, r1, r6
	ldrb r1, [r1, #0x00]
	asrs r2, r1
	movs r0, #0x01
	eors r2, r0
	ands r2, r0
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r3, #0x00
	bl sub_810A84C
	ldr r0, [r5, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x08]
	movs r0, #0x00
	strb r0, [r1, #0x1F]
_080FEEB0:
	ldr r0, [r5, #0x00]
	ldr r2, _080FEEF8 @ =0x00000342
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x7F
	ands r0, r1
	bl sub_8109F4C
	cmp r0, #0x00
	ble _080FEF06
	ldr r1, [r5, #0x00]
	ldr r0, [r1, #0x7C]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrh r0, [r0, #0x00]
	lsrs r0, r0, #0x0C
	adds r1, r1, r6
	ldrb r1, [r1, #0x00]
	asrs r0, r1
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _080FEEFC
	bl sub_80FEB64
	b _080FEF06
_080FEEE8: .4byte 0x00000343
_080FEEEC: .4byte 0x0300034C
_080FEEF0: .4byte 0x03000FD8
_080FEEF4: .4byte 0x00000347
_080FEEF8: .4byte 0x00000342
_080FEEFC:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
_080FEF06:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_80FEF14
sub_80FEF14:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	str r0, [sp, #0x000]
	ldr r5, _080FEFD8 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x7C]
	mov r9, r0
	bl sub_810D57C
	ldr r1, [r5, #0x00]
	ldr r7, _080FEFDC @ =0x00000342
	adds r0, r1, r7
	ldrb r0, [r0, #0x00]
	ldr r2, _080FEFE0 @ =0x0000033E
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	bl sub_8109E8C
	adds r6, r0, #0x0
	ldr r2, [r5, #0x00]
	adds r0, r2, r7
	ldrb r1, [r0, #0x00]
	movs r3, #0x7F
	adds r0, r3, #0x0
	ands r0, r1
	cmp r6, r0
	beq _080FEFE8
	mov r4, r9
	adds r4, #0x08
	mov r2, r9
	adds r2, #0x7F
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _080FEF7A
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FEF7A:
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	bne _080FEF90
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FEF90:
	movs r0, #0x00
	str r0, [r4, #0x2C]
	bl sub_810CCF4
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r0, [r5, #0x00]
	movs r4, #0xD2
	lsls r4, r4, #0x02
	adds r0, r0, r4
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r1, [r5, #0x00]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x80
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	movs r2, #0x80
	negs r2, r2
	adds r1, r2, #0x0
	adds r0, r0, r7
	orrs r6, r1
	strb r6, [r0, #0x00]
	movs r0, #0x00
	bl sub_81069B4
	ldr r0, _080FEFE4 @ =0x080FE9A1
	ldr r4, [sp, #0x000]
	str r0, [r4, #0x04]
	b _080FF3FE
	.byte 0x00, 0x00
_080FEFD8: .4byte 0x03000FD8
_080FEFDC: .4byte 0x00000342
_080FEFE0: .4byte 0x0000033E
_080FEFE4: .4byte sub_80FE9A0
_080FEFE8:
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	adds r6, r3, #0x0
	ands r6, r0
	movs r4, #0xD0
	lsls r4, r4, #0x02
	adds r0, r2, r4
	ldrb r0, [r0, #0x00]
	subs r4, r0, #0x1
	ldr r1, _080FF024 @ =0x0300034C
	adds r0, r1, #0x0
	adds r0, #0x42
	ldrh r2, [r0, #0x00]
	movs r0, #0x40
	ands r0, r2
	mov r10, r1
	cmp r0, #0x00
	beq _080FF028
	cmp r4, #0x00
	beq _080FF01E
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FF01E:
	subs r6, #0x01
	b _080FF040
	.byte 0x00, 0x00
_080FF024: .4byte 0x0300034C
_080FF028:
	movs r0, #0x80
	ands r0, r2
	cmp r0, #0x00
	beq _080FF040
	cmp r4, #0x00
	beq _080FF03E
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FF03E:
	adds r6, #0x01
_080FF040:
	cmp r6, #0x00
	bge _080FF046
	adds r6, r4, #0x0
_080FF046:
	cmp r6, r4
	ble _080FF04C
	movs r6, #0x00
_080FF04C:
	ldr r3, _080FF0A0 @ =0x03000FD8
	ldr r1, [r3, #0x00]
	ldr r2, _080FF0A4 @ =0x00000323
	adds r0, r1, r2
	adds r0, r0, r6
	ldrb r2, [r0, #0x00]
	movs r0, #0xD2
	lsls r0, r0, #0x02
	adds r1, r1, r0
	strb r2, [r1, #0x00]
	ldr r1, [r3, #0x00]
	adds r0, r1, r0
	ldrb r0, [r0, #0x00]
	movs r4, #0x7F
	mov r8, r4
	mov r2, r8
	ands r2, r0
	mov r8, r2
	movs r4, #0xC6
	lsls r4, r4, #0x02
	adds r1, r1, r4
	lsls r0, r2, #0x01
	ldr r5, [r1, #0x00]
	lsrs r5, r0
	movs r0, #0x03
	ands r5, r0
	str r5, [sp, #0x004]
	mov r0, r10
	ldrh r1, [r0, #0x3E]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FF0A8
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
	adds r5, #0x01
	b _080FF0BE
	.byte 0x00, 0x00
_080FF0A0: .4byte 0x03000FD8
_080FF0A4: .4byte 0x00000323
_080FF0A8:
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FF0BE
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
	subs r5, #0x01
_080FF0BE:
	cmp r5, #0x00
	bge _080FF0C4
	movs r5, #0x02
_080FF0C4:
	cmp r5, #0x02
	ble _080FF0CA
	movs r5, #0x00
_080FF0CA:
	ldr r2, _080FF130 @ =0x03000FD8
	ldr r3, [r2, #0x00]
	movs r4, #0xDC
	lsls r4, r4, #0x01
	adds r1, r3, r4
	mov r0, r8
	lsls r7, r0, #0x01
	adds r0, r7, r0
	lsls r0, r0, #0x03
	ldr r1, [r1, #0x00]
	adds r1, r1, r0
	mov r10, r1
	ldr r0, [r3, #0x7C]
	str r1, [r0, #0x74]
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r2, [r0, #0x00]
	cmp r6, r2
	bne _080FF0F4
	b _080FF204
_080FF0F4:
	strb r6, [r0, #0x00]
	ldr r4, _080FF130 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	ldr r0, _080FF134 @ =0x000002BF
	adds r1, r1, r0
	lsls r3, r5, #0x06
	ldrb r2, [r1, #0x00]
	movs r0, #0x3F
	ands r0, r2
	orrs r0, r3
	strb r0, [r1, #0x00]
	ldr r2, _080FF138 @ =0x03000FF4
	mov r0, r9
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r0, r0
	lsls r1, r0, #0x04
	subs r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	mov r2, r8
	cmp r2, #0x02
	ble _080FF13C
	movs r1, #0x02
	cmp r2, #0x05
	bgt _080FF13E
	movs r1, #0x01
	b _080FF13E
_080FF130: .4byte 0x03000FD8
_080FF134: .4byte 0x000002BF
_080FF138: .4byte 0x03000FF4
_080FF13C:
	movs r1, #0x00
_080FF13E:
	adds r4, r1, #0x0
	movs r7, #0x00
	cmp r4, #0x01
	beq _080FF172
	cmp r4, #0x01
	bgt _080FF150
	cmp r4, #0x00
	beq _080FF156
	b _080FF1A2
_080FF150:
	cmp r4, #0x02
	beq _080FF186
	b _080FF1A2
_080FF156:
	ldr r1, [r0, #0x08]
	lsls r1, r1, #0x0E
	lsrs r1, r1, #0x1A
	ldrb r3, [r0, #0x0B]
	lsrs r3, r3, #0x06
	ldrb r0, [r0, #0x0C]
	movs r2, #0x0F
	ands r0, r2
	lsls r0, r0, #0x02
	orrs r0, r3
	orrs r1, r0
	movs r0, #0x01
	mov r2, r8
	b _080FF198
_080FF172:
	ldrb r1, [r0, #0x0A]
	lsrs r1, r1, #0x02
	ldrh r0, [r0, #0x0C]
	lsls r0, r0, #0x16
	lsrs r0, r0, #0x1A
	orrs r1, r0
	mov r2, r8
	subs r2, #0x03
	adds r0, r4, #0x0
	b _080FF198
_080FF186:
	ldrb r1, [r0, #0x0B]
	lsls r1, r1, #0x1A
	lsrs r1, r1, #0x1A
	ldrb r0, [r0, #0x0D]
	lsrs r0, r0, #0x02
	orrs r1, r0
	mov r2, r8
	subs r2, #0x06
	movs r0, #0x01
_080FF198:
	lsls r0, r2
	ands r1, r0
	cmp r1, #0x00
	beq _080FF1A2
	movs r7, #0x0A
_080FF1A2:
	ldr r1, _080FF1FC @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x7C]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrh r2, [r0, #0x00]
	lsrs r2, r2, #0x0C
	asrs r2, r4
	movs r0, #0x01
	eors r2, r0
	ands r2, r0
	adds r0, r6, #0x0
	movs r1, #0x01
	adds r3, r7, #0x0
	bl sub_810A84C
	ldr r4, _080FF1FC @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x08]
	movs r0, #0x00
	strb r0, [r1, #0x1F]
	ldr r0, _080FF200 @ =0x0300034C
	movs r2, #0x8C
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	mov r4, r10
	ldr r1, [r4, #0x0C]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	bl sub_810D038
	lsls r4, r5, #0x10
	lsrs r0, r4, #0x10
	bl sub_810D098
	b _080FF242
	.byte 0x00, 0x00
_080FF1FC: .4byte 0x03000FD8
_080FF200: .4byte 0x0300034C
_080FF204:
	lsls r4, r5, #0x10
	ldr r0, [sp, #0x004]
	cmp r5, r0
	beq _080FF242
	ldr r1, _080FF26C @ =0x000002BF
	adds r2, r3, r1
	lsls r3, r5, #0x06
	ldrb r1, [r2, #0x00]
	movs r0, #0x3F
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r0, _080FF270 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xC6
	lsls r1, r1, #0x02
	adds r2, r2, r1
	movs r0, #0x03
	lsls r0, r7
	ldr r1, [r2, #0x00]
	bics r1, r0
	adds r0, r5, #0x0
	lsls r0, r7
	orrs r1, r0
	str r1, [r2, #0x00]
	movs r0, #0x01
	bl sub_810AC60
	lsrs r0, r4, #0x10
	bl sub_810D098
_080FF242:
	lsrs r0, r4, #0x10
	bl sub_810A984
	ldr r0, _080FF270 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, _080FF274 @ =0x00000342
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x7F
	ands r0, r1
	bl sub_8109F4C
	cmp r0, #0x00
	bgt _080FF260
	b _080FF3FE
_080FF260:
	cmp r5, #0x01
	bgt _080FF278
	mov r4, r10
	ldrb r1, [r4, #0x10]
	b _080FF27C
	.byte 0x00, 0x00
_080FF26C: .4byte 0x000002BF
_080FF270: .4byte 0x03000FD8
_080FF274: .4byte 0x00000342
_080FF278:
	mov r0, r10
	ldrb r1, [r0, #0x11]
_080FF27C:
	mov r0, r9
	adds r0, #0xFC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r1, r0
	ble _080FF28A
	b _080FF3F4
_080FF28A:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsrs r1, r0, #0x0C
	mov r4, r8
	cmp r4, #0x02
	ble _080FF2B2
	cmp r4, #0x05
	bgt _080FF2A2
	movs r0, #0x02
	b _080FF2A4
_080FF2A2:
	movs r0, #0x04
_080FF2A4:
	ands r1, r0
	cmp r1, #0x00
	beq _080FF2AC
	b _080FF3F4
_080FF2AC:
	b _080FF2BE
_080FF2AE:
	adds r4, r2, #0x0
	b _080FF35C
_080FF2B2:
	movs r0, #0x01
	eors r1, r0
	ands r1, r0
	cmp r1, #0x00
	bne _080FF2BE
	b _080FF3F4
_080FF2BE:
	mov r0, r9
	movs r1, #0x02
	bl sub_810C414
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FF2CE
	b _080FF3D4
_080FF2CE:
	movs r4, #0x00
	movs r5, #0x00
	ldr r0, _080FF3E0 @ =0x0300034C
	mov r10, r0
	mov r7, r8
	adds r7, #0x03
	ldr r1, _080FF3E4 @ =0x03000FD8
	ldr r6, [r1, #0x00]
	ldr r2, _080FF3E8 @ =0x00000352
	adds r2, r2, r6
	mov r8, r2
_080FF2E4:
	lsls r1, r5, #0x02
	adds r0, r6, #0x0
	adds r0, #0x58
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _080FF356
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _080FF356
	mov r0, r8
	movs r1, #0x00
	ldsb r1, [r0, r1]
	adds r0, r2, #0x0
	adds r0, #0xF4
	ldrb r0, [r0, #0x00]
	cmp r1, r0
	beq _080FF2AE
	cmp r4, #0x00
	beq _080FF354
	ldr r1, [r2, #0x40]
	cmp r1, #0x00
	bge _080FF328
	adds r1, #0xFF
_080FF328:
	asrs r1, r1, #0x08
	adds r0, r2, #0x0
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r3, r1, r0
	ldr r1, [r4, #0x40]
	cmp r1, #0x00
	bge _080FF340
	adds r1, #0xFF
_080FF340:
	asrs r1, r1, #0x08
	adds r0, r4, #0x0
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r1, r1, r0
	cmp r3, r1
	bge _080FF356
_080FF354:
	adds r4, r2, #0x0
_080FF356:
	adds r5, #0x01
	cmp r5, #0x07
	ble _080FF2E4
_080FF35C:
	ldr r1, _080FF3E4 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	movs r2, #0xDE
	lsls r2, r2, #0x01
	adds r0, r0, r2
	adds r1, r4, #0x0
	adds r1, #0x08
	str r1, [r0, #0x00]
	mov r0, r9
	str r1, [r0, #0x34]
	adds r0, r4, #0x0
	adds r0, #0xF0
	ldr r1, [r0, #0x00]
	movs r0, #0x8C
	lsls r0, r0, #0x04
	add r0, r10
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	bl sub_810CF84
	bl sub_810CCF4
	adds r0, r4, #0x0
	movs r1, #0x0D
	bl sub_810A78C
	bl sub_810D468
	movs r0, #0x01
	movs r1, #0x00
	movs r2, #0x00
	bl sub_810D524
	movs r0, #0x05
	bl sub_81069B4
	movs r2, #0x88
	lsls r2, r2, #0x01
	add r2, r9
	movs r0, #0x1F
	ands r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x20
	negs r0, r0
	ands r0, r1
	orrs r0, r7
	strb r0, [r2, #0x00]
	ldr r1, _080FF3E4 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r2, _080FF3EC @ =0x000002BD
	adds r0, r0, r2
	movs r1, #0x02
	strb r1, [r0, #0x00]
	ldr r0, _080FF3F0 @ =0x080FFD21
	ldr r4, [sp, #0x000]
	str r0, [r4, #0x04]
_080FF3D4:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x77
	bl MusicPlayerPlaySfx
	b _080FF3FE
_080FF3E0: .4byte 0x0300034C
_080FF3E4: .4byte 0x03000FD8
_080FF3E8: .4byte 0x00000352
_080FF3EC: .4byte 0x000002BD
_080FF3F0: .4byte sub_80FFD20
_080FF3F4:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
_080FF3FE:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_80FF410
sub_80FF410:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	ldr r0, _080FF4F8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _080FF4FC @ =0x000002C1
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _080FF444
	ldr r0, _080FF500 @ =0x0300034C
	ldrh r1, [r0, #0x2A]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _080FF444
	ldr r0, _080FF504 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_080FF444:
	ldr r7, _080FF4F8 @ =0x03000FD8
	ldr r0, [r7, #0x00]
	ldr r6, [r0, #0x7C]
	bl sub_810D57C
	ldr r1, [r7, #0x00]
	ldr r2, _080FF508 @ =0x00000342
	mov r8, r2
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	ldr r3, _080FF50C @ =0x0000033E
	adds r1, r1, r3
	ldrb r1, [r1, #0x00]
	bl sub_8109E8C
	adds r4, r0, #0x0
	ldr r2, [r7, #0x00]
	mov r5, r8
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	movs r3, #0x7F
	adds r0, r3, #0x0
	ands r0, r1
	cmp r4, r0
	beq _080FF518
	adds r5, r6, #0x0
	adds r5, #0x08
	adds r2, r6, #0x0
	adds r2, #0x7F
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _080FF49E
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FF49E:
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	bne _080FF4B4
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_080FF4B4:
	movs r0, #0x00
	str r0, [r5, #0x2C]
	bl sub_810CCF4
	movs r0, #0x0F
	bl sub_810D1D8
	movs r0, #0x00
	movs r1, #0x00
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x00
	bl sub_810CB04
	ldr r0, [r7, #0x00]
	ldr r1, _080FF510 @ =0x00000349
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, [r7, #0x00]
	movs r2, #0x80
	negs r2, r2
	adds r1, r2, #0x0
	add r0, r8
	orrs r4, r1
	strb r4, [r0, #0x00]
	movs r0, #0x00
	bl sub_81069B4
	ldr r0, _080FF514 @ =0x080FE9A1
	mov r3, r9
	str r0, [r3, #0x04]
	b _080FFB64
_080FF4F8: .4byte 0x03000FD8
_080FF4FC: .4byte 0x000002C1
_080FF500: .4byte 0x0300034C
_080FF504: .4byte 0x0000015F
_080FF508: .4byte 0x00000342
_080FF50C: .4byte 0x0000033E
_080FF510: .4byte 0x00000349
_080FF514: .4byte sub_80FE9A0
_080FF518:
	ldr r4, _080FF5CC @ =0x00000345
	adds r0, r2, r4
	ldrb r0, [r0, #0x00]
	adds r4, r3, #0x0
	ands r4, r0
	ldr r5, _080FF5D0 @ =0x00000341
	adds r0, r2, r5
	ldrb r0, [r0, #0x00]
	subs r5, r0, #0x1
	ldr r2, _080FF5D4 @ =0x0300034C
	adds r0, r2, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	adds r7, r2, #0x0
	cmp r0, #0x00
	beq _080FF54C
	cmp r5, #0x00
	beq _080FF54A
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FF54A:
	subs r4, #0x01
_080FF54C:
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FF56A
	cmp r5, #0x00
	beq _080FF568
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_080FF568:
	adds r4, #0x01
_080FF56A:
	cmp r4, #0x00
	bge _080FF570
	adds r4, r5, #0x0
_080FF570:
	cmp r4, r5
	ble _080FF576
	movs r4, #0x00
_080FF576:
	ldr r5, _080FF5D8 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r2, #0xCB
	lsls r2, r2, #0x02
	adds r0, r1, r2
	adds r0, r0, r4
	ldrb r2, [r0, #0x00]
	ldr r0, _080FF5DC @ =0x00000349
	adds r1, r1, r0
	strb r2, [r1, #0x00]
	ldr r2, [r5, #0x00]
	adds r0, r2, r0
	ldrb r7, [r0, #0x00]
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r2, r2, r3
	lsls r0, r7, #0x04
	ldr r1, _080FF5E0 @ =0x083BBDD0
	adds r0, r0, r1
	str r0, [r2, #0x00]
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080FF606
	ldr r0, [r5, #0x00]
	movs r5, #0xB7
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	beq _080FF5E4
	cmp r0, #0x0B
	beq _080FF5F6
	movs r0, #0x00
	movs r1, #0x00
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x00
	b _080FF602
	.byte 0x00, 0x00
_080FF5CC: .4byte 0x00000345
_080FF5D0: .4byte 0x00000341
_080FF5D4: .4byte 0x0300034C
_080FF5D8: .4byte 0x03000FD8
_080FF5DC: .4byte 0x00000349
_080FF5E0: .4byte 0x083BBDD0
_080FF5E4:
	movs r0, #0x00
	movs r1, #0x02
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x02
	bl sub_810CB04
	b _080FF606
_080FF5F6:
	movs r0, #0x00
	movs r1, #0x01
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x01
_080FF602:
	bl sub_810CB04
_080FF606:
	ldr r5, _080FF6AC @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldr r1, _080FF6B0 @ =0x00000345
	adds r0, r0, r1
	ldrb r2, [r0, #0x00]
	cmp r4, r2
	beq _080FF652
	strb r4, [r0, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x01
	movs r3, #0x00
	bl sub_810A84C
	ldr r0, [r5, #0x00]
	movs r3, #0x9E
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x08]
	movs r0, #0x00
	strb r0, [r1, #0x1F]
	ldr r0, _080FF6B4 @ =0x083BBDD0
	lsls r1, r7, #0x04
	adds r0, #0x0C
	adds r1, r1, r0
	ldr r0, _080FF6B8 @ =0x0300034C
	movs r4, #0x8C
	lsls r4, r4, #0x04
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	bl sub_810D038
_080FF652:
	ldr r0, [r5, #0x00]
	ldr r1, _080FF6BC @ =0x00000342
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x7F
	ands r0, r1
	bl sub_8109F4C
	adds r1, r0, #0x0
	ldr r0, _080FF6C0 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	adds r0, #0x8A
	adds r0, r0, r7
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _080FF674
	b _080FFB64
_080FF674:
	cmp r1, #0x00
	bgt _080FF67A
	b _080FFB64
_080FF67A:
	movs r3, #0x00
	movs r4, #0x00
	mov r8, r5
_080FF680:
	mov r2, r8
	ldr r0, [r2, #0x00]
	lsls r1, r4, #0x02
	adds r0, #0x80
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	bne _080FF692
	b _080FF7F4
_080FF692:
	ldr r0, _080FF6B4 @ =0x083BBDD0
	lsls r1, r7, #0x04
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	subs r0, #0x01
	cmp r0, #0x0D
	bls _080FF6A2
	b _080FF7F4
_080FF6A2:
	lsls r0, r0, #0x02
	ldr r1, _080FF6C4 @ =0x080FF6C8
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_080FF6AC: .4byte 0x03000FD8
_080FF6B0: .4byte 0x00000345
_080FF6B4: .4byte 0x083BBDD0
_080FF6B8: .4byte 0x0300034C
_080FF6BC: .4byte 0x00000342
_080FF6C0: .4byte 0x03000FF4
_080FF6C4: .4byte 0x080FF6C8
	.byte 0x00, 0xF7, 0x0F, 0x08, 0x7C, 0xF7, 0x0F, 0x08, 0x24, 0xF7, 0x0F, 0x08, 0xF4, 0xF7, 0x0F, 0x08
	.byte 0xF4, 0xF7, 0x0F, 0x08, 0xF4, 0xF7, 0x0F, 0x08, 0xF4, 0xF7, 0x0F, 0x08, 0xF4, 0xF7, 0x0F, 0x08
	.byte 0xF4, 0xF7, 0x0F, 0x08, 0xF4, 0xF7, 0x0F, 0x08, 0x34, 0xF7, 0x0F, 0x08, 0x44, 0xF7, 0x0F, 0x08
	.byte 0xF2, 0xF7, 0x0F, 0x08, 0xF2, 0xF7, 0x0F, 0x08, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20
	.byte 0x08, 0x40, 0x02, 0x28, 0x72, 0xD1, 0x11, 0x1C, 0xF6, 0x31, 0x10, 0x1C, 0xF8, 0x30, 0x00, 0x25
	.byte 0x49, 0x5F, 0x00, 0x22, 0x80, 0x5E, 0x81, 0x42, 0x68, 0xDA, 0x66, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x06, 0x28, 0x60, 0xD1, 0x5E, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28, 0x58, 0xD1, 0x10, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28, 0x50, 0xD1, 0x11, 0x1C, 0xF6, 0x31, 0x10, 0x1C
	.byte 0xF8, 0x30, 0x00, 0x25, 0x49, 0x5F, 0x00, 0x25, 0x40, 0x5F, 0x81, 0x42, 0x45, 0xDB, 0x10, 0x1C
	.byte 0xFC, 0x30, 0x11, 0x1C, 0xFE, 0x31, 0x00, 0x25, 0x42, 0x5F, 0x00, 0x25, 0x48, 0x5F, 0x82, 0x42
	.byte 0x3C, 0xDA, 0x3A, 0xE0, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28
	.byte 0x34, 0xD1, 0x96, 0x21, 0x49, 0x00, 0x50, 0x18, 0x00, 0x78, 0x13, 0x28, 0x14, 0xD0, 0x14, 0x28
	.byte 0x19, 0xD0, 0x8F, 0x25, 0x6D, 0x00, 0x50, 0x19, 0x01, 0x88, 0xC0, 0x20, 0x00, 0x01, 0x08, 0x40
	.byte 0x00, 0x28, 0x1A, 0xD0, 0x90, 0x21, 0x49, 0x00, 0x50, 0x18, 0x00, 0x68, 0xE0, 0x21, 0x89, 0x02
	.byte 0x08, 0x40, 0x00, 0x28, 0x11, 0xD0, 0x0F, 0xE0, 0x8F, 0x25, 0x6D, 0x00, 0x50, 0x19, 0x01, 0x88
	.byte 0x80, 0x20, 0x00, 0x01, 0x05, 0xE0, 0x8F, 0x21, 0x49, 0x00, 0x50, 0x18, 0x01, 0x88, 0x80, 0x20
	.byte 0xC0, 0x00, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD1, 0x01, 0x23, 0x8F, 0x25, 0x6D, 0x00, 0x50, 0x19
	.byte 0x01, 0x88, 0x10, 0x48, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD0, 0x01, 0x23
_080FF7F4:
	adds r4, #0x01
	cmp r4, #0x01
	bgt _080FF7FC
	b _080FF680
_080FF7FC:
	cmp r3, #0x00
	bne _080FF802
	b _080FFB5A
_080FF802:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x77
	bl MusicPlayerPlaySfx
	ldr r0, _080FF830 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	cmp r0, #0x0D
	bls _080FF822
	b _080FFA68
_080FF822:
	lsls r0, r0, #0x02
	ldr r1, _080FF834 @ =0x080FF838
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0xAB, 0xF1, 0x00, 0x00
_080FF830: .4byte 0x03000FD8
_080FF834: .4byte 0x080FF838
	.byte 0x70, 0xF8, 0x0F, 0x08, 0x86, 0xF9, 0x0F, 0x08, 0xD0, 0xF8, 0x0F, 0x08, 0x68, 0xFA, 0x0F, 0x08
	.byte 0x68, 0xFA, 0x0F, 0x08, 0x68, 0xFA, 0x0F, 0x08, 0x68, 0xFA, 0x0F, 0x08, 0x68, 0xFA, 0x0F, 0x08
	.byte 0x68, 0xFA, 0x0F, 0x08, 0x68, 0xFA, 0x0F, 0x08, 0xF0, 0xF8, 0x0F, 0x08, 0x40, 0xF9, 0x0F, 0x08
	.byte 0x38, 0xFA, 0x0F, 0x08, 0x38, 0xFA, 0x0F, 0x08, 0x07, 0x48, 0x01, 0x68, 0xB7, 0x22, 0x92, 0x00
	.byte 0x88, 0x18, 0x00, 0x68, 0x40, 0x79, 0x00, 0x28, 0x0A, 0xD0, 0x34, 0x1C, 0x03, 0x4B, 0xC9, 0x18
	.byte 0x81, 0x20, 0x08, 0x70, 0xC7, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00
	.byte 0x30, 0x1C, 0x87, 0xF7, 0xBF, 0xFE, 0x02, 0x1C, 0x31, 0x1C, 0xF6, 0x31, 0x30, 0x1C, 0xF8, 0x30
	.byte 0x00, 0x24, 0x09, 0x5F, 0x00, 0x25, 0x40, 0x5F, 0x81, 0x42, 0x00, 0xDA, 0xAC, 0xE0, 0x00, 0x2A
	.byte 0x00, 0xD1, 0xA9, 0xE0, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x06, 0x28
	.byte 0x00, 0xD1, 0xA1, 0xE0, 0x14, 0x1C, 0xA0, 0xE0, 0x30, 0x1C, 0x87, 0xF7, 0xA3, 0xFE, 0x04, 0x1C
	.byte 0x08, 0x30, 0x70, 0x63, 0x02, 0x48, 0x00, 0x68, 0x02, 0x4B, 0xC0, 0x18, 0x03, 0x21, 0xB3, 0xE0
	.byte 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00, 0x30, 0x1C, 0x87, 0xF7, 0x93, 0xFE, 0x03, 0x1C
	.byte 0x30, 0x1C, 0xFC, 0x30, 0x32, 0x1C, 0xFE, 0x32, 0x00, 0x24, 0x01, 0x5F, 0x00, 0x25, 0x50, 0x5F
	.byte 0x81, 0x42, 0x08, 0xDB, 0x00, 0x2B, 0x06, 0xD0, 0x18, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20
	.byte 0x08, 0x40, 0x06, 0x28, 0x01, 0xD1, 0x34, 0x1C, 0x00, 0xE0, 0x1C, 0x1C, 0x20, 0x1C, 0x08, 0x30
	.byte 0x70, 0x63, 0x03, 0x48, 0x00, 0x68, 0x03, 0x49, 0x40, 0x18, 0x01, 0x21, 0x01, 0x70, 0x75, 0xE0
	.byte 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00, 0x30, 0x1C, 0x87, 0xF7, 0x6B, 0xFE, 0x03, 0x1C
	.byte 0x31, 0x1C, 0xF6, 0x31, 0x30, 0x1C, 0xF8, 0x30, 0x00, 0x24, 0x09, 0x5F, 0x00, 0x25, 0x40, 0x5F
	.byte 0x81, 0x42, 0x59, 0xDB, 0x30, 0x1C, 0xFC, 0x30, 0x32, 0x1C, 0xFE, 0x32, 0x00, 0x24, 0x01, 0x5F
	.byte 0x00, 0x25, 0x50, 0x5F, 0x81, 0x42, 0x4F, 0xDB, 0x00, 0x2B, 0x4D, 0xD0, 0x18, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x06, 0x28, 0x46, 0xD0, 0x1C, 0x1C, 0x45, 0xE0, 0x30, 0x1C
	.byte 0x87, 0xF7, 0x48, 0xFE, 0x02, 0x1C, 0x8F, 0x23, 0x5B, 0x00, 0xF0, 0x18, 0x01, 0x88, 0x07, 0x48
	.byte 0x08, 0x40, 0x00, 0x28, 0x08, 0xD1, 0x00, 0x2A, 0x06, 0xD0, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78
	.byte 0x06, 0x20, 0x08, 0x40, 0x06, 0x28, 0x03, 0xD1, 0x34, 0x1C, 0x02, 0xE0, 0xAB, 0xF1, 0x00, 0x00
	.byte 0x14, 0x1C, 0x96, 0x25, 0x6D, 0x00, 0x70, 0x19, 0x00, 0x78, 0x13, 0x28, 0x14, 0xD0, 0x14, 0x28
	.byte 0x19, 0xD0, 0x8F, 0x21, 0x49, 0x00, 0x70, 0x18, 0x01, 0x88, 0xC0, 0x20, 0x00, 0x01, 0x08, 0x40
	.byte 0x00, 0x28, 0x1A, 0xD0, 0x90, 0x22, 0x52, 0x00, 0xB0, 0x18, 0x00, 0x68, 0xE0, 0x21, 0x89, 0x02
	.byte 0x08, 0x40, 0x00, 0x28, 0x11, 0xD0, 0x0F, 0xE0, 0x8F, 0x23, 0x5B, 0x00, 0xF0, 0x18, 0x01, 0x88
	.byte 0x80, 0x20, 0x00, 0x01, 0x05, 0xE0, 0x8F, 0x25, 0x6D, 0x00, 0x70, 0x19, 0x01, 0x88, 0x80, 0x20
	.byte 0xC0, 0x00, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD1, 0x34, 0x1C, 0x06, 0x48, 0x00, 0x68, 0x06, 0x49
	.byte 0x40, 0x18, 0x01, 0x21, 0x01, 0x70, 0x20, 0x1C, 0x08, 0x30, 0x70, 0x63, 0x03, 0x48, 0x4A, 0x46
	.byte 0x50, 0x60, 0x23, 0xE0, 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00, 0x21, 0xFD, 0x0F, 0x08
	.byte 0x30, 0x1C, 0x87, 0xF7, 0xEF, 0xFD, 0x34, 0x1C, 0x30, 0x1C, 0x08, 0x30, 0x70, 0x63, 0x05, 0x48
	.byte 0x00, 0x68, 0x05, 0x4B, 0xC0, 0x18, 0x01, 0x21, 0x01, 0x70, 0x04, 0x48, 0x4D, 0x46, 0x68, 0x60
	.byte 0x0C, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00, 0x21, 0xFD, 0x0F, 0x08
_080FFA68:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
	b _080FFB64
	.byte 0x0D, 0xF0, 0xF8, 0xFC, 0x01, 0x20, 0x00, 0x21, 0x00, 0x22, 0x0D, 0xF0, 0x51, 0xFD, 0x0D, 0xF0
	.byte 0x37, 0xF9, 0x00, 0x2C, 0x5C, 0xD0, 0x0B, 0x48, 0x00, 0x68, 0x0B, 0x49, 0x40, 0x18, 0x01, 0x78
	.byte 0x80, 0x20, 0x08, 0x40, 0x00, 0x28, 0x15, 0xD0, 0x08, 0x49, 0x09, 0x48, 0x8C, 0x22, 0x12, 0x01
	.byte 0x80, 0x18, 0x00, 0x78, 0x80, 0x00, 0x40, 0x18, 0x00, 0x68, 0x80, 0x68, 0x0D, 0xF0, 0x68, 0xFA
	.byte 0x33, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xBD, 0x02, 0x00, 0x00, 0x00, 0xA6, 0x3B, 0x08
	.byte 0x4C, 0x03, 0x00, 0x03, 0x23, 0x1C, 0xEC, 0x33, 0x00, 0x25, 0x58, 0x5F, 0x00, 0x28, 0x15, 0xDA
	.byte 0x08, 0x4A, 0x09, 0x48, 0x8C, 0x21, 0x09, 0x01, 0x40, 0x18, 0x01, 0x78, 0x89, 0x00, 0x89, 0x18
	.byte 0x00, 0x22, 0x98, 0x5E, 0xC0, 0x43, 0x09, 0x68, 0x80, 0x00, 0x40, 0x18, 0x00, 0x68, 0x0D, 0xF0
	.byte 0x47, 0xFA, 0x12, 0xE0, 0x00, 0xA6, 0x3B, 0x08, 0x4C, 0x03, 0x00, 0x03, 0x20, 0x1C, 0xF0, 0x30
	.byte 0x01, 0x68, 0x0C, 0x48, 0x8C, 0x23, 0x1B, 0x01, 0xC0, 0x18, 0x00, 0x78, 0x09, 0x68, 0x80, 0x00
	.byte 0x40, 0x18, 0x00, 0x68, 0x00, 0x68, 0x0D, 0xF0, 0x33, 0xFA, 0x20, 0x1C, 0x7E, 0x30, 0x01, 0x78
	.byte 0x06, 0x20, 0x08, 0x40, 0x02, 0x28, 0x07, 0xD1, 0x20, 0x1C, 0x11, 0x21, 0x0A, 0xF0, 0x2C, 0xFE
	.byte 0x06, 0xE0, 0x00, 0x00, 0x4C, 0x03, 0x00, 0x03, 0x20, 0x1C, 0x0D, 0x21, 0x0A, 0xF0, 0x24, 0xFE
	.byte 0x07, 0x20, 0x06, 0xF0, 0x35, 0xFF, 0x88, 0x24, 0x64, 0x00, 0x30, 0x19, 0x01, 0x78, 0x1F, 0x22
	.byte 0x11, 0x43, 0x01, 0x70, 0x04, 0xE0
_080FFB5A:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
_080FFB64:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_80FFB70
sub_80FFB70:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	ldr r0, _080FFBD8 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r2, [r1, #0x7C]
	ldr r7, [r2, #0x34]
	movs r3, #0xD9
	lsls r3, r3, #0x02
	adds r1, r1, r3
	ldr r1, [r1, #0x00]
	ldr r4, [r1, #0x08]
	adds r3, r0, #0x0
	cmp r7, #0x00
	beq _080FFBE4
	ldr r0, [r2, #0x40]
	ldr r5, _080FFBDC @ =0xFFFFFC00
	adds r0, r0, r5
	str r0, [r4, #0x04]
	ldr r0, [r2, #0x44]
	str r0, [r4, #0x08]
	adds r0, r2, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	ldrb r0, [r4, #0x1B]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x1B]
	ldr r4, [r4, #0x00]
	ldr r0, [r3, #0x00]
	ldr r5, _080FFBE0 @ =0x000002BD
	adds r0, r0, r5
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FFBE4
	cmp r4, #0x00
	bne _080FFBC8
	b _080FFD16
_080FFBC8:
	movs r0, #0x80
	lsls r0, r0, #0x18
_080FFBCC:
	str r0, [r4, #0x04]
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _080FFBCC
	b _080FFD16
	.byte 0x00, 0x00
_080FFBD8: .4byte 0x03000FD8
_080FFBDC: .4byte 0xFFFFFC00
_080FFBE0: .4byte 0x000002BD
_080FFBE4:
	ldr r3, [r3, #0x00]
	ldr r1, _080FFC6C @ =0x000002BD
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x03
	beq _080FFCA4
	movs r5, #0x7F
	mov r12, r5
	mov r1, r12
	ands r1, r0
	mov r12, r1
	adds r5, r3, #0x0
	adds r5, #0x58
	movs r6, #0x08
	movs r3, #0x41
	negs r3, r3
	mov r8, r3
_080FFC06:
	ldr r3, [r5, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r2, [r0, #0x00]
	lsls r0, r2, #0x1D
	lsrs r0, r0, #0x1E
	cmp r0, r12
	bne _080FFC8E
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _080FFC8E
	adds r0, r3, #0x0
	adds r0, #0x08
	cmp r0, r7
	beq _080FFC8E
	movs r0, #0x06
	ands r0, r2
	cmp r0, #0x04
	bne _080FFC70
	adds r2, r3, #0x0
	adds r2, #0xE4
	ldr r0, [r2, #0x00]
	movs r1, #0x04
	ldsb r1, [r0, r1]
	lsls r1, r1, #0x08
	ldr r0, [r3, #0x40]
	adds r0, r0, r1
	str r0, [r4, #0x04]
	ldr r0, [r2, #0x00]
	movs r1, #0x05
	ldsb r1, [r0, r1]
	lsls r1, r1, #0x08
	ldr r0, [r3, #0x44]
	adds r0, r0, r1
	str r0, [r4, #0x08]
	ldr r0, [r2, #0x00]
	movs r1, #0x06
	ldsb r1, [r0, r1]
	lsls r1, r1, #0x08
	ldr r0, [r3, #0x48]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	ldrb r1, [r4, #0x1B]
	mov r0, r8
	ands r0, r1
	b _080FFC8A
_080FFC6C: .4byte 0x000002BD
_080FFC70:
	ldr r0, [r3, #0x40]
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r0, r1
	str r0, [r4, #0x04]
	ldr r0, [r3, #0x44]
	str r0, [r4, #0x08]
	movs r0, #0x80
	lsls r0, r0, #0x04
	str r0, [r4, #0x0C]
	ldrb r0, [r4, #0x1B]
	movs r1, #0x40
	orrs r0, r1
_080FFC8A:
	strb r0, [r4, #0x1B]
	ldr r4, [r4, #0x00]
_080FFC8E:
	adds r5, #0x04
	lsls r0, r6, #0x10
	ldr r3, _080FFCA0 @ =0xFFFF0000
	adds r0, r0, r3
	lsrs r6, r0, #0x10
	cmp r0, #0x00
	bne _080FFC06
	b _080FFD06
	.byte 0x00, 0x00
_080FFCA0: .4byte 0xFFFF0000
_080FFCA4:
	cmp r4, #0x00
	beq _080FFD16
	adds r2, r3, #0x0
	adds r2, #0x70
	ldr r1, [r3, #0x70]
	adds r0, r1, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1E
	cmp r0, #0x03
	bne _080FFCCC
	movs r5, #0x88
	lsls r5, r5, #0x01
	adds r0, r1, r5
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _080FFCD0
_080FFCCC:
	adds r2, r3, #0x0
	adds r2, #0x74
_080FFCD0:
	ldr r2, [r2, #0x00]
	adds r3, r2, #0x0
	adds r3, #0xE4
	ldr r0, [r3, #0x00]
	movs r1, #0x04
	ldsb r1, [r0, r1]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x40]
	adds r0, r0, r1
	str r0, [r4, #0x04]
	ldr r0, [r3, #0x00]
	movs r1, #0x05
	ldsb r1, [r0, r1]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x44]
	adds r0, r0, r1
	str r0, [r4, #0x08]
	ldr r0, [r2, #0x48]
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	ldrb r0, [r4, #0x1B]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x1B]
	ldr r4, [r4, #0x00]
_080FFD06:
	cmp r4, #0x00
	beq _080FFD16
	movs r0, #0x80
	lsls r0, r0, #0x18
_080FFD0E:
	str r0, [r4, #0x04]
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _080FFD0E
_080FFD16:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_80FFD20
sub_80FFD20:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	ldr r7, _080FFE14 @ =0x03000FD8
	ldr r1, [r7, #0x00]
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x80
	ldr r6, [r0, #0x00]
	cmp r6, #0x00
	beq _080FFD3E
	b _080FFEEE
_080FFD3E:
	adds r5, r1, #0x0
	adds r5, #0x58
	bl sub_807FA50
	ldr r1, [r7, #0x00]
	movs r4, #0xD9
	lsls r4, r4, #0x02
	adds r1, r1, r4
	str r0, [r1, #0x00]
	ldr r0, _080FFE18 @ =0x00007001
	movs r1, #0x16
	movs r2, #0x01
	movs r3, #0x01
	bl sub_8084338
	ldr r1, [r7, #0x00]
	adds r1, r1, r4
	ldr r2, [r1, #0x00]
	str r0, [r2, #0x04]
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x04]
	bl sub_807BC90
	ldr r1, [r7, #0x00]
	ldr r2, _080FFE1C @ =0x000002BD
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x03
	beq _080FFE20
	movs r7, #0x7F
	ands r7, r0
	adds r0, r1, r4
	ldr r0, [r0, #0x00]
	str r6, [r0, #0x08]
	movs r4, #0x07
_080FFD84:
	ldr r1, [r5, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1E
	cmp r0, r7
	bne _080FFDC6
	movs r2, #0x88
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _080FFDC6
	movs r0, #0x80
	lsls r0, r0, #0x18
	movs r1, #0x00
	movs r2, #0x00
	bl sub_807FABC
	adds r2, r0, #0x0
	ldr r0, _080FFE14 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r0, #0xD9
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, [r1, #0x00]
	str r2, [r0, #0x08]
_080FFDC6:
	ldr r1, [r5, #0x04]
	adds r0, r1, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1E
	cmp r0, r7
	bne _080FFE08
	movs r2, #0x88
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _080FFE08
	movs r0, #0x80
	lsls r0, r0, #0x18
	movs r1, #0x00
	movs r2, #0x00
	bl sub_807FABC
	adds r2, r0, #0x0
	ldr r0, _080FFE14 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r0, #0xD9
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, [r1, #0x00]
	str r2, [r0, #0x08]
_080FFE08:
	adds r5, #0x08
	subs r4, #0x02
	cmp r4, #0x00
	bge _080FFD84
	b _080FFE3C
	.byte 0x00, 0x00
_080FFE14: .4byte 0x03000FD8
_080FFE18: .4byte 0x00007001
_080FFE1C: .4byte 0x000002BD
_080FFE20:
	movs r0, #0x80
	lsls r0, r0, #0x18
	movs r1, #0x00
	movs r2, #0x00
	bl sub_807FABC
	adds r2, r0, #0x0
	str r6, [r2, #0x00]
	ldr r0, [r7, #0x00]
	movs r1, #0xD9
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r2, [r0, #0x08]
_080FFE3C:
	bl sub_80FFB70
	ldr r7, _080FFED8 @ =0x03000FD8
	ldr r2, [r7, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x00
	strh r0, [r1, #0x10]
	strh r0, [r1, #0x18]
	ldr r1, _080FFEDC @ =0x000002BD
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _080FFEE8
	ldr r0, [r2, #0x7C]
	bl sub_8087650
	adds r5, r0, #0x0
	cmp r5, #0x00
	beq _080FFED0
	ldr r0, _080FFEE0 @ =0x00007001
	ldr r1, [r7, #0x00]
	movs r6, #0x9E
	lsls r6, r6, #0x02
	adds r1, r1, r6
	ldr r1, [r1, #0x00]
	ldr r1, [r1, #0x08]
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r2, #0x02
	movs r3, #0x01
	bl sub_8084338
	adds r4, r0, #0x0
	bl sub_807BC90
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _080FFE94
	adds r0, #0xFF
_080FFE94:
	asrs r0, r0, #0x08
	adds r0, #0x20
	strh r0, [r4, #0x00]
	ldr r0, [r5, #0x44]
	cmp r0, #0x00
	bge _080FFEA2
	adds r0, #0xFF
_080FFEA2:
	asrs r0, r0, #0x08
	subs r0, #0x04
	strh r0, [r4, #0x02]
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x08]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x23
	strb r0, [r1, #0x00]
	ldr r1, [r7, #0x00]
	adds r0, r1, r6
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x08]
	ldrh r0, [r0, #0x2A]
	adds r0, #0x01
	strh r0, [r4, #0x2A]
	movs r2, #0xDA
	lsls r2, r2, #0x02
	adds r1, r1, r2
	str r4, [r1, #0x00]
_080FFED0:
	ldr r0, _080FFEE4 @ =0x08100791
	mov r1, r8
	str r0, [r1, #0x04]
	b _080FFEEE
_080FFED8: .4byte 0x03000FD8
_080FFEDC: .4byte 0x000002BD
_080FFEE0: .4byte 0x00007001
_080FFEE4: .4byte sub_8100790
_080FFEE8:
	ldr r0, _080FFEF8 @ =0x080FFEFD
	mov r2, r8
	str r0, [r2, #0x04]
_080FFEEE:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_080FFEF8: .4byte sub_80FFEFC
	thumb_func_start sub_80FFEFC
sub_80FFEFC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	ldr r4, _080FFF58 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldr r1, [r0, #0x7C]
	mov r8, r1
	ldr r7, [r1, #0x34]
	ldr r2, _080FFF5C @ =0x000002BD
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	mov r0, r8
	bl sub_810C414
	mov r3, r8
	ldr r0, [r3, #0x34]
	cmp r7, r0
	beq _08100006
	adds r7, r0, #0x0
	cmp r7, #0x00
	bne _080FFF68
	ldr r1, _080FFF60 @ =0x083BA614
	ldr r0, _080FFF64 @ =0x0300034C
	movs r6, #0x8C
	lsls r6, r6, #0x04
	adds r0, r0, r6
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	bl sub_810CF84
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r0, [r4, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r2, [r1, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	b _080FFFF6
_080FFF58: .4byte 0x03000FD8
_080FFF5C: .4byte 0x000002BD
_080FFF60: .4byte 0x083BA614
_080FFF64: .4byte 0x0300034C
_080FFF68:
	ldr r1, [r7, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r2, [r0, r3]
	cmp r2, #0x00
	bge _080FFFA4
	ldr r1, _080FFF9C @ =0x083BA600
	ldr r0, _080FFFA0 @ =0x0300034C
	movs r4, #0x8C
	lsls r4, r4, #0x04
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x01
	negs r0, r0
	cmp r2, r0
	beq _080FFF92
	adds r1, #0x04
_080FFF92:
	ldr r0, [r1, #0x00]
	bl sub_810CF84
	b _080FFFC2
	.byte 0x00, 0x00
_080FFF9C: .4byte 0x083BA600
_080FFFA0: .4byte 0x0300034C
_080FFFA4:
	adds r0, r1, #0x0
	adds r0, #0xF0
	ldr r1, [r0, #0x00]
	ldr r0, _080FFFDC @ =0x0300034C
	movs r6, #0x8C
	lsls r6, r6, #0x04
	adds r0, r0, r6
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	bl sub_810CF84
_080FFFC2:
	adds r0, r7, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _080FFFE0
	ldr r0, [r7, #0x28]
	movs r1, #0x11
	bl sub_810A78C
	b _080FFFE8
	.byte 0x00, 0x00
_080FFFDC: .4byte 0x0300034C
_080FFFE0:
	ldr r0, [r7, #0x28]
	movs r1, #0x0D
	bl sub_810A78C
_080FFFE8:
	ldr r0, _0810003C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
_080FFFF6:
	strb r0, [r1, #0x00]
	bl sub_80FFB70
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_08100006:
	cmp r7, #0x00
	bne _08100040
	mov r0, r8
	adds r0, #0x08
	ldr r1, [r0, #0x08]
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	adds r5, r0, #0x0
	cmp r1, #0x00
	bne _08100024
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08100024:
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	bne _08100070
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _08100070
_0810003C: .4byte 0x03000FD8
_08100040:
	mov r0, r8
	adds r0, #0x08
	ldr r1, [r0, #0x08]
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	adds r5, r0, #0x0
	cmp r1, #0x01
	bne _08100070
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100070
	adds r0, r5, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08100070:
	ldr r2, _081000AC @ =0x03000FD8
	ldr r4, [r2, #0x00]
	ldr r1, _081000B0 @ =0x000002BE
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	adds r6, r2, #0x0
	cmp r0, #0x00
	bne _08100086
	b _08100520
_08100086:
	cmp r7, #0x00
	bne _0810008C
	b _08100520
_0810008C:
	ldr r0, [r4, #0x7C]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	mvns r5, r0
	ldr r3, _081000B4 @ =0x00000346
	adds r0, r4, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	beq _081000EC
	cmp r0, #0x01
	bgt _081000B8
	cmp r0, #0x00
	beq _081000C0
	b _0810036E
	.byte 0x00, 0x00
_081000AC: .4byte 0x03000FD8
_081000B0: .4byte 0x000002BE
_081000B4: .4byte 0x00000346
_081000B8:
	cmp r0, #0x02
	bne _081000BE
	b _081001E8
_081000BE:
	b _0810036E
_081000C0:
	ldr r1, _081000E0 @ =0x0000034A
	adds r0, r4, r1
	adds r0, r0, r5
	ldr r2, _081000E4 @ =0x00000347
	adds r1, r4, r2
	ldrb r1, [r1, #0x00]
	strb r1, [r0, #0x00]
	ldr r1, [r6, #0x00]
	lsls r2, r5, #0x01
	adds r2, r2, r5
	movs r3, #0xB2
	lsls r3, r3, #0x02
	adds r0, r1, r3
	adds r0, r0, r2
	ldr r4, _081000E8 @ =0x000002C2
	b _08100358
_081000E0: .4byte 0x0000034A
_081000E4: .4byte 0x00000347
_081000E8: .4byte 0x000002C2
_081000EC:
	movs r1, #0xD2
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x01
	movs r2, #0xC0
	lsls r2, r2, #0x0A
	lsls r2, r0
	movs r3, #0xD3
	lsls r3, r3, #0x02
	adds r0, r4, r3
	adds r0, r0, r5
	strb r1, [r0, #0x00]
	ldr r0, _08100164 @ =0x03000FF4
	ldr r4, [r0, #0x00]
	lsls r0, r5, #0x04
	subs r0, r0, r5
	lsls r0, r0, #0x02
	adds r4, r4, r0
	mov r12, r4
	asrs r2, r2, #0x10
	ldr r1, [r4, #0x00]
	bics r1, r2
	ldr r3, [r6, #0x00]
	movs r4, #0xC6
	lsls r4, r4, #0x02
	ldr r0, [r4, r3]
	ands r0, r2
	orrs r1, r0
	mov r0, r12
	str r1, [r0, #0x00]
	lsls r2, r5, #0x01
	adds r2, r2, r5
	ldr r1, _08100168 @ =0x000002C9
	adds r0, r3, r1
	adds r0, r0, r2
	subs r4, #0x55
	adds r3, r3, r4
	ldrb r1, [r3, #0x00]
	strb r1, [r0, #0x00]
	ldr r0, [r6, #0x00]
	ldr r3, _0810016C @ =0x000002CF
	adds r1, r0, r3
	adds r1, r1, r2
	adds r4, #0x03
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r2, [r6, #0x00]
	ldr r1, _08100170 @ =0x000002BF
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsrs r0, r0, #0x06
	cmp r0, #0x01
	beq _0810018C
	cmp r0, #0x01
	bgt _08100174
	cmp r0, #0x00
	beq _0810017A
	b _0810036E
_08100164: .4byte 0x03000FF4
_08100168: .4byte 0x000002C9
_0810016C: .4byte 0x000002CF
_08100170: .4byte 0x000002BF
_08100174:
	cmp r0, #0x02
	beq _081001B8
	b _0810036E
_0810017A:
	ldrb r0, [r2, #0x0C]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r0, [r2, #0x0C]
	movs r1, #0x08
	orrs r0, r1
	b _081001A0
_0810018C:
	ldrb r1, [r2, #0x0C]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
_081001A0:
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r0, [r2, #0x0C]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r0, [r2, #0x0C]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x0C]
	b _0810036E
_081001B8:
	ldrb r1, [r2, #0x0C]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
	b _0810036E
_081001E8:
	ldr r3, [r7, #0x28]
	movs r2, #0x00
	mov r8, r2
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	cmp r0, #0x0D
	bls _08100200
	b _08100328
_08100200:
	lsls r0, r0, #0x02
	ldr r1, _0810020C @ =0x08100210
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_0810020C: .4byte 0x08100210
	.byte 0x48, 0x02, 0x10, 0x08, 0xAA, 0x02, 0x10, 0x08, 0x5E, 0x02, 0x10, 0x08, 0x28, 0x03, 0x10, 0x08
	.byte 0x28, 0x03, 0x10, 0x08, 0x28, 0x03, 0x10, 0x08, 0x28, 0x03, 0x10, 0x08, 0x28, 0x03, 0x10, 0x08
	.byte 0x28, 0x03, 0x10, 0x08, 0x28, 0x03, 0x10, 0x08, 0x6E, 0x02, 0x10, 0x08, 0x80, 0x02, 0x10, 0x08
	.byte 0x24, 0x03, 0x10, 0x08, 0x24, 0x03, 0x10, 0x08, 0x19, 0x1C, 0xF6, 0x31, 0x18, 0x1C, 0xF8, 0x30
	.byte 0x00, 0x22, 0x89, 0x5E, 0x00, 0x23, 0xC0, 0x5E, 0x81, 0x42, 0x65, 0xDA, 0x6D, 0xE0, 0x38, 0x1C
	.byte 0x76, 0x30, 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x06, 0x28, 0x5D, 0xD1, 0x65, 0xE0, 0x18, 0x1C
	.byte 0xFC, 0x30, 0x19, 0x1C, 0xFE, 0x31, 0x00, 0x24, 0x02, 0x5F, 0x00, 0x23, 0xC8, 0x5E, 0x11, 0xE0
	.byte 0x19, 0x1C, 0xF6, 0x31, 0x18, 0x1C, 0xF8, 0x30, 0x00, 0x24, 0x09, 0x5F, 0x00, 0x22, 0x80, 0x5E
	.byte 0x81, 0x42, 0x52, 0xDB, 0x18, 0x1C, 0xFC, 0x30, 0x19, 0x1C, 0xFE, 0x31, 0x00, 0x23, 0xC2, 0x5E
	.byte 0x00, 0x24, 0x08, 0x5F, 0x82, 0x42, 0x3F, 0xDA, 0x47, 0xE0, 0x96, 0x21, 0x49, 0x00, 0x58, 0x18
	.byte 0x00, 0x78, 0x13, 0x28, 0x14, 0xD0, 0x14, 0x28, 0x1E, 0xD0, 0x8F, 0x22, 0x52, 0x00, 0x98, 0x18
	.byte 0x01, 0x88, 0xC0, 0x20, 0x00, 0x01, 0x08, 0x40, 0x00, 0x28, 0x20, 0xD0, 0x90, 0x24, 0x64, 0x00
	.byte 0x18, 0x19, 0x00, 0x68, 0xE0, 0x21, 0x89, 0x02, 0x08, 0x40, 0x00, 0x28, 0x17, 0xD0, 0x14, 0xE0
	.byte 0x8F, 0x21, 0x49, 0x00, 0x58, 0x18, 0x01, 0x88, 0x80, 0x20, 0x00, 0x01, 0x08, 0x40, 0x00, 0x28
	.byte 0x0D, 0xD1, 0x01, 0x22, 0x90, 0x46, 0x0A, 0xE0, 0x8F, 0x24, 0x64, 0x00, 0x18, 0x19, 0x01, 0x88
	.byte 0x80, 0x20, 0xC0, 0x00, 0x08, 0x40, 0x00, 0x28, 0x01, 0xD1, 0x01, 0x20, 0x80, 0x46, 0x8F, 0x21
	.byte 0x49, 0x00, 0x58, 0x18, 0x01, 0x88, 0x02, 0x48, 0x08, 0x40, 0x00, 0x28, 0x04, 0xD0, 0x0C, 0xE0
	.byte 0xAB, 0xF1, 0x00, 0x00, 0x01, 0x22, 0x90, 0x46
_08100328:
	mov r3, r8
	cmp r3, #0x00
	bne _0810033A
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
	b _08100762
_0810033A:
	ldr r0, [r6, #0x00]
	ldr r4, _0810042C @ =0x0000034E
	adds r1, r0, r4
	adds r1, r1, r5
	ldr r2, _08100430 @ =0x00000349
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r1, [r6, #0x00]
	lsls r2, r5, #0x01
	adds r2, r2, r5
	ldr r3, _08100434 @ =0x000002CA
	adds r0, r1, r3
	adds r0, r0, r2
	subs r4, #0x8A
_08100358:
	adds r1, r1, r4
	ldrb r1, [r1, #0x00]
	strb r1, [r0, #0x00]
	ldr r0, [r6, #0x00]
	adds r3, #0x06
	adds r1, r0, r3
	adds r1, r1, r2
	adds r4, #0x03
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
_0810036E:
	adds r0, r7, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _0810038E
	ldr r0, [r6, #0x00]
	movs r1, #0xD4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	adds r0, r0, r5
	ldr r1, [r7, #0x28]
	adds r1, #0xF4
	ldrb r1, [r1, #0x00]
	strb r1, [r0, #0x00]
_0810038E:
	ldr r2, [r6, #0x00]
	ldr r3, _08100438 @ =0x00000346
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0810044C
	ldr r0, _0810043C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r4, _08100440 @ =0x00008E58
	adds r0, r0, r4
	ldr r1, _08100444 @ =0x08106EB1
	str r1, [r0, #0x00]
	ldr r0, _08100448 @ =0x08106EE9
	mov r1, r9
	str r0, [r1, #0x04]
	movs r4, #0x91
	lsls r4, r4, #0x01
	movs r3, #0x41
	negs r3, r3
	ldr r1, [r2, #0x58]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x5C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x60]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x64]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x68]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x6C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x70]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r0, [r0, #0x74]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	ands r3, r1
	strb r3, [r0, #0x00]
	ldr r1, [r6, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r1, r2
	b _081004E6
	.byte 0x00, 0x00
_0810042C: .4byte 0x0000034E
_08100430: .4byte 0x00000349
_08100434: .4byte 0x000002CA
_08100438: .4byte 0x00000346
_0810043C: .4byte 0x03000FDC
_08100440: .4byte 0x00008E58
_08100444: .4byte sub_8106EB0
_08100448: .4byte sub_8106EE8
_0810044C:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x60
	bl MusicPlayerPlaySfx
	ldr r0, _08100510 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r3, _08100514 @ =0x00008E58
	adds r0, r0, r3
	ldr r1, _08100518 @ =0x08106E1D
	str r1, [r0, #0x00]
	ldr r0, _0810051C @ =0x08106EE9
	mov r4, r9
	str r0, [r4, #0x04]
	movs r4, #0x91
	lsls r4, r4, #0x01
	movs r3, #0x41
	negs r3, r3
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x58]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x5C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x60]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x64]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x68]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x6C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r1, [r0, #0x70]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	ldr r0, [r0, #0x74]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	ands r3, r1
	strb r3, [r0, #0x00]
	ldr r1, [r6, #0x00]
	movs r0, #0xB0
	lsls r0, r0, #0x02
	adds r1, r1, r0
_081004E6:
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8109600
	bl sub_810D170
	bl sub_810CCC8
	bl sub_810CCB0
	bl sub_8083E1C
	b _08100762
	.byte 0x00, 0x00
_08100510: .4byte 0x03000FDC
_08100514: .4byte 0x00008E58
_08100518: .4byte sub_8106E1C
_0810051C: .4byte sub_8106EE8
_08100520:
	bl sub_810D57C
	movs r0, #0x00
	bl sub_8109F4C
	adds r2, r0, #0x0
	ldr r0, _081005AC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r3, _081005B0 @ =0x000002BF
	adds r0, r0, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08100540
	b _08100762
_08100540:
	cmp r2, #0x00
	blt _08100554
	ldr r0, _081005B4 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _08100554
	b _08100762
_08100554:
	adds r4, r5, #0x0
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100582
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100582
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08100582:
	movs r0, #0x00
	str r0, [r4, #0x2C]
	adds r4, #0x77
	ldrb r1, [r4, #0x00]
	movs r0, #0x08
	orrs r1, r0
	strb r1, [r4, #0x00]
	ldr r5, _081005AC @ =0x03000FD8
	ldr r2, [r5, #0x00]
	ldr r6, _081005B8 @ =0x00000346
	adds r0, r2, r6
	ldrb r3, [r0, #0x00]
	cmp r3, #0x01
	bne _081005A0
	b _081006AC
_081005A0:
	cmp r3, #0x01
	bgt _081005BC
	cmp r3, #0x00
	beq _081005C4
	b _08100742
	.byte 0x00, 0x00
_081005AC: .4byte 0x03000FD8
_081005B0: .4byte 0x000002BF
_081005B4: .4byte 0x0300034C
_081005B8: .4byte 0x00000346
_081005BC:
	cmp r3, #0x02
	bne _081005C2
	b _08100700
_081005C2:
	b _08100742
_081005C4:
	ldr r6, _08100618 @ =0x0000033F
	adds r0, r2, r6
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bls _08100634
	ldr r0, _0810061C @ =0x00000343
	adds r2, r2, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	bl sub_81069B4
	movs r0, #0x00
	bl sub_810AC60
	bl sub_810D00C
	bl sub_810D424
	ldr r1, [r5, #0x00]
	ldr r2, _08100620 @ =0x0000033E
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	movs r3, #0xC7
	lsls r3, r3, #0x02
	adds r1, r1, r3
	movs r2, #0x00
	bl sub_810D524
	ldr r0, _08100624 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r4, _08100628 @ =0x00008E58
	adds r0, r0, r4
	ldr r1, _0810062C @ =0x080FECE9
	str r1, [r0, #0x00]
	ldr r0, _08100630 @ =0x08106EE9
	mov r6, r9
	str r0, [r6, #0x04]
	b _08100742
	.byte 0x00, 0x00
_08100618: .4byte 0x0000033F
_0810061C: .4byte 0x00000343
_08100620: .4byte 0x0000033E
_08100624: .4byte 0x03000FDC
_08100628: .4byte 0x00008E58
_0810062C: .4byte sub_80FECE8
_08100630: .4byte sub_8106EE8
_08100634:
	movs r0, #0x09
	negs r0, r0
	ands r1, r0
	strb r1, [r4, #0x00]
	mov r0, r8
	str r3, [r0, #0x34]
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r0, [r5, #0x00]
	ldr r1, _08100690 @ =0x00000347
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r1, [r5, #0x00]
	ldr r2, _08100694 @ =0x00000342
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x80
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x00
	bl sub_81069B4
	bl sub_810D424
	ldr r1, [r5, #0x00]
	ldr r3, _08100698 @ =0x0000033E
	adds r0, r1, r3
	ldrb r0, [r0, #0x00]
	movs r4, #0xC7
	lsls r4, r4, #0x02
	adds r1, r1, r4
	movs r2, #0x00
	bl sub_810D524
	ldr r0, _0810069C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r6, _081006A0 @ =0x00008E58
	adds r0, r0, r6
	ldr r1, _081006A4 @ =0x080FE9A1
	str r1, [r0, #0x00]
	ldr r0, _081006A8 @ =0x08106EE9
	mov r1, r9
	str r0, [r1, #0x04]
	b _08100742
_08100690: .4byte 0x00000347
_08100694: .4byte 0x00000342
_08100698: .4byte 0x0000033E
_0810069C: .4byte 0x03000FDC
_081006A0: .4byte 0x00008E58
_081006A4: .4byte sub_80FE9A0
_081006A8: .4byte sub_8106EE8
_081006AC:
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x03
	bl sub_81069B4
	movs r0, #0x01
	bl sub_810AC60
	bl sub_810D424
	ldr r1, [r5, #0x00]
	ldr r4, _081006F0 @ =0x0000033E
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	movs r6, #0xC7
	lsls r6, r6, #0x02
	adds r1, r1, r6
	movs r2, #0x00
	bl sub_810D524
	bl sub_810D11C
	ldr r0, _081006F4 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _081006F8 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _081006FC @ =0x080FEF15
	b _0810073A
	.byte 0x00, 0x00
_081006F0: .4byte 0x0000033E
_081006F4: .4byte 0x03000FDC
_081006F8: .4byte 0x00008E58
_081006FC: .4byte sub_80FEF14
_08100700:
	ldr r3, _08100770 @ =0x00000345
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x06
	bl sub_81069B4
	movs r0, #0x02
	bl sub_810AC60
	bl sub_810D424
	ldr r1, [r5, #0x00]
	ldr r4, _08100774 @ =0x0000033E
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	movs r6, #0xC7
	lsls r6, r6, #0x02
	adds r1, r1, r6
	movs r2, #0x00
	bl sub_810D524
	ldr r0, _08100778 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _0810077C @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _08100780 @ =0x080FF411
_0810073A:
	str r1, [r0, #0x00]
	ldr r0, _08100784 @ =0x08106EE9
	mov r2, r9
	str r0, [r2, #0x04]
_08100742:
	ldr r0, _08100788 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r3, _0810078C @ =0x00000342
	adds r0, r0, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08100758
	bl sub_810B754
_08100758:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x61
	bl MusicPlayerPlaySfx
_08100762:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08100770: .4byte 0x00000345
_08100774: .4byte 0x0000033E
_08100778: .4byte 0x03000FDC
_0810077C: .4byte 0x00008E58
_08100780: .4byte sub_80FF410
_08100784: .4byte sub_8106EE8
_08100788: .4byte 0x03000FD8
_0810078C: .4byte 0x00000342
	thumb_func_start sub_8100790
sub_8100790:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	ldr r4, _081007F8 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldr r5, [r0, #0x7C]
	ldr r6, [r5, #0x34]
	ldr r1, _081007FC @ =0x000002BD
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_810C414
	ldr r0, [r5, #0x34]
	cmp r6, r0
	beq _08100880
	adds r6, r0, #0x0
	cmp r6, #0x00
	bne _08100808
	ldr r1, _08100800 @ =0x083BA614
	ldr r0, _08100804 @ =0x0300034C
	movs r2, #0x8C
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	bl sub_810CF84
	movs r0, #0x0F
	bl sub_810D1D8
	ldr r0, [r4, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r2, [r1, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100872
	bl sub_807FB64
	b _08100872
	.byte 0x00, 0x00
_081007F8: .4byte 0x03000FD8
_081007FC: .4byte 0x000002BD
_08100800: .4byte 0x083BA614
_08100804: .4byte 0x0300034C
_08100808:
	ldr r1, _081008B8 @ =0x083BA600
	ldr r0, _081008BC @ =0x0300034C
	movs r2, #0x8C
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x08]
	bl sub_810CF84
	ldr r0, [r6, #0x28]
	movs r1, #0x11
	bl sub_810A78C
	ldr r0, [r4, #0x00]
	ldr r1, [r0, #0x7C]
	adds r1, #0x7F
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100872
	bl sub_807BC90
	ldr r0, [r4, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	movs r1, #0x00
	strb r1, [r0, #0x00]
	ldr r2, [r4, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r1, [r0, #0x00]
	movs r4, #0x9E
	lsls r4, r4, #0x02
	adds r0, r2, r4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x08]
	ldrh r0, [r0, #0x2A]
	adds r0, #0x01
	strh r0, [r1, #0x2A]
_08100872:
	bl sub_80FFB70
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
_08100880:
	cmp r6, #0x00
	bne _081008C0
	adds r0, r5, #0x0
	adds r0, #0x08
	ldr r1, [r0, #0x08]
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	adds r4, r0, #0x0
	cmp r1, #0x00
	bne _0810089E
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_0810089E:
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0E
	bne _081008F0
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _081008F0
	.byte 0x00, 0x00
_081008B8: .4byte 0x083BA600
_081008BC: .4byte 0x0300034C
_081008C0:
	adds r0, r5, #0x0
	adds r0, #0x08
	ldr r1, [r0, #0x08]
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	adds r4, r0, #0x0
	cmp r1, #0x01
	bne _081008F0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _081008F0
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_081008F0:
	ldr r2, _081009C4 @ =0x03000FD8
	ldr r3, [r2, #0x00]
	ldr r1, _081009C8 @ =0x000002BE
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	adds r5, r2, #0x0
	cmp r0, #0x00
	bne _08100906
	b _08100AA8
_08100906:
	cmp r6, #0x00
	bne _0810090C
	b _08100AA8
_0810090C:
	ldr r0, [r3, #0x7C]
	adds r0, #0xEC
	movs r4, #0x00
	ldsh r2, [r0, r4]
	mvns r2, r2
	ldr r1, _081009CC @ =0x0000034E
	adds r0, r3, r1
	adds r0, r0, r2
	ldr r4, _081009D0 @ =0x00000349
	adds r1, r3, r4
	ldrb r1, [r1, #0x00]
	strb r1, [r0, #0x00]
	ldr r1, [r5, #0x00]
	lsls r3, r2, #0x01
	adds r3, r3, r2
	ldr r2, _081009D4 @ =0x000002CA
	adds r0, r1, r2
	adds r0, r0, r3
	subs r4, #0x85
	adds r1, r1, r4
	ldrb r1, [r1, #0x00]
	strb r1, [r0, #0x00]
	ldr r0, [r5, #0x00]
	adds r2, #0x06
	adds r1, r0, r2
	adds r1, r1, r3
	ldr r3, _081009D8 @ =0x000002C7
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	adds r4, #0xA4
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100960
	bl sub_807FB34
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	movs r1, #0x00
	str r1, [r0, #0x00]
_08100960:
	ldr r0, [r5, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x80
	ldr r3, [r1, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r4, #0x06
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08100990
	adds r1, r3, #0x0
	adds r1, #0xF6
	adds r0, r3, #0x0
	adds r0, #0xF8
	movs r3, #0x00
	ldsh r1, [r1, r3]
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r1, r0
	blt _081009DC
_08100990:
	cmp r2, #0x00
	beq _081009B6
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _081009B6
	adds r1, r2, #0x0
	adds r1, #0xF6
	adds r0, r2, #0x0
	adds r0, #0xF8
	movs r4, #0x00
	ldsh r1, [r1, r4]
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r1, r0
	blt _081009DC
_081009B6:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x47
	bl MusicPlayerPlaySfx
	b _08100B94
	.byte 0x00, 0x00
_081009C4: .4byte 0x03000FD8
_081009C8: .4byte 0x000002BE
_081009CC: .4byte 0x0000034E
_081009D0: .4byte 0x00000349
_081009D4: .4byte 0x000002CA
_081009D8: .4byte 0x000002C7
_081009DC:
	ldr r0, _08100A94 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r3, _08100A98 @ =0x00008E58
	adds r0, r0, r3
	ldr r1, _08100A9C @ =0x08106EB1
	str r1, [r0, #0x00]
	ldr r0, _08100AA0 @ =0x08106EE9
	str r0, [r7, #0x04]
	ldr r5, _08100AA4 @ =0x03000FD8
	movs r4, #0x91
	lsls r4, r4, #0x01
	movs r3, #0x41
	negs r3, r3
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x58]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x5C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x60]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x64]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x68]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x6C]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, [r0, #0x70]
	adds r1, r1, r4
	ldrb r2, [r1, #0x00]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x74]
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	ands r3, r1
	strb r3, [r0, #0x00]
	ldr r1, [r5, #0x00]
	movs r4, #0xB0
	lsls r4, r4, #0x02
	adds r1, r1, r4
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8109600
	bl sub_810D170
	bl sub_810CCC8
	bl sub_810CCB0
	bl sub_8083E1C
	b _08100B94
_08100A94: .4byte 0x03000FDC
_08100A98: .4byte 0x00008E58
_08100A9C: .4byte sub_8106EB0
_08100AA0: .4byte sub_8106EE8
_08100AA4: .4byte 0x03000FD8
_08100AA8:
	bl sub_810D57C
	movs r0, #0x00
	bl sub_8109F4C
	adds r2, r0, #0x0
	ldr r6, _08100B9C @ =0x03000FD8
	ldr r3, [r6, #0x00]
	ldr r1, _08100BA0 @ =0x000002BF
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08100B94
	cmp r2, #0x00
	blt _08100ADC
	ldr r0, _08100BA4 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08100B94
_08100ADC:
	movs r2, #0xDA
	lsls r2, r2, #0x02
	adds r0, r3, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100AF6
	bl sub_807FB34
	ldr r0, [r6, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r0, r0, r3
	str r5, [r0, #0x00]
_08100AF6:
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100B22
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100B22
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08100B22:
	movs r0, #0x00
	str r0, [r4, #0x2C]
	adds r2, r4, #0x0
	adds r2, #0x77
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r4, _08100B9C @ =0x03000FD8
	ldr r1, [r4, #0x00]
	ldr r0, _08100BA8 @ =0x00000345
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x80
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x06
	bl sub_81069B4
	movs r0, #0x02
	bl sub_810AC60
	bl sub_810D424
	ldr r1, [r4, #0x00]
	ldr r2, _08100BAC @ =0x0000033E
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	movs r3, #0xC7
	lsls r3, r3, #0x02
	adds r1, r1, r3
	movs r2, #0x00
	bl sub_810D524
	ldr r0, _08100BB0 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _08100BB4 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _08100BB8 @ =0x080FF411
	str r1, [r0, #0x00]
	ldr r0, _08100BBC @ =0x08106EE9
	str r0, [r7, #0x04]
	ldr r0, [r4, #0x00]
	ldr r2, _08100BC0 @ =0x00000342
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08100B8A
	bl sub_810B754
_08100B8A:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x61
	bl MusicPlayerPlaySfx
_08100B94:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08100B9C: .4byte 0x03000FD8
_08100BA0: .4byte 0x000002BF
_08100BA4: .4byte 0x0300034C
_08100BA8: .4byte 0x00000345
_08100BAC: .4byte 0x0000033E
_08100BB0: .4byte 0x03000FDC
_08100BB4: .4byte 0x00008E58
_08100BB8: .4byte sub_80FF410
_08100BBC: .4byte sub_8106EE8
_08100BC0: .4byte 0x00000342
	thumb_func_start sub_8100BC4
sub_8100BC4:
	push {r4, r5, r6, lr}
	movs r5, #0x00
	ldr r0, _08100CA4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r4, [r0, #0x78]
	cmp r4, #0x00
	beq _08100BF8
_08100BD2:
	adds r0, r4, #0x0
	adds r0, #0xB4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100BF2
	adds r0, r4, #0x0
	bl sub_807D77C
	adds r0, r4, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	movs r0, #0x01
	lsls r0, r1
	orrs r5, r0
_08100BF2:
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _08100BD2
_08100BF8:
	ldr r0, _08100CA4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r4, [r0, #0x78]
	cmp r4, #0x00
	beq _08100CD2
_08100C02:
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _08100CA8
	adds r0, r4, #0x0
	adds r0, #0x78
	ldrb r1, [r0, #0x00]
	movs r2, #0x10
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08100CCC
	ldr r0, [r4, #0x28]
	cmp r0, #0x00
	beq _08100C3C
	adds r0, r4, #0x0
	adds r0, #0x79
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08100C3C
	adds r0, r4, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100C3C
	adds r0, r4, #0x0
	bl sub_8085A6C
_08100C3C:
	ldr r1, [r4, #0x4C]
	adds r0, r4, #0x0
	bl _call_via_r1
	ldr r2, [r4, #0x4C]
	cmp r2, #0x00
	bne _08100CCC
	ldr r0, [r4, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08100C5E
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
_08100C5E:
	adds r3, r4, #0x0
	adds r3, #0x79
	ldrb r0, [r3, #0x00]
	movs r6, #0x21
	negs r6, r6
	adds r1, r6, #0x0
	ands r0, r1
	strb r0, [r3, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7A
	strh r2, [r0, #0x00]
	adds r0, #0x04
	strh r2, [r0, #0x00]
	adds r0, #0x02
	str r2, [r0, #0x00]
	adds r0, #0x04
	str r2, [r0, #0x00]
	adds r0, #0x04
	str r2, [r0, #0x00]
	adds r0, #0x04
	str r2, [r0, #0x00]
	adds r0, #0x22
	strh r2, [r0, #0x00]
	adds r0, #0x02
	strh r2, [r0, #0x00]
	adds r0, #0x02
	strh r2, [r0, #0x00]
	subs r0, #0x20
	strh r2, [r0, #0x00]
	adds r0, #0x02
	str r2, [r0, #0x00]
	adds r0, #0x04
	str r2, [r0, #0x00]
	b _08100CCC
	.byte 0x00, 0x00
_08100CA4: .4byte 0x03000FD8
_08100CA8:
	ldr r0, [r4, #0x28]
	cmp r0, #0x00
	beq _08100CCC
	adds r0, r4, #0x0
	adds r0, #0x79
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08100CCC
	adds r0, r4, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08100CCC
	adds r0, r4, #0x0
	bl sub_8085A6C
_08100CCC:
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _08100C02
_08100CD2:
	ldr r1, _08100D14 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r4, [r0, #0x78]
	adds r2, r1, #0x0
	cmp r4, #0x00
	beq _08100CFC
	movs r3, #0x01
_08100CE0:
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _08100CF6
	adds r0, r4, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r3, #0x0
	lsls r0, r1
	orrs r5, r0
_08100CF6:
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _08100CE0
_08100CFC:
	ldr r2, [r2, #0x00]
	lsls r3, r5, #0x04
	ldrb r1, [r2, #0x09]
	movs r0, #0x0F
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x09]
	adds r0, r5, #0x0
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08100D14: .4byte 0x03000FD8
	thumb_func_start sub_8100D18
sub_8100D18:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08100D2C
	b _08100E48
_08100D2C:
	ldr r6, _08100DCC @ =0x03000FD8
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08100D3C
	b _08100E48
_08100D3C:
	ldr r4, [r2, #0x7C]
	adds r5, r4, #0x0
	adds r5, #0x08
	ldr r0, [r5, #0x6C]
	ldr r1, [r0, #0x04]
	adds r0, r5, #0x0
	bl _call_via_r1
	adds r4, #0x7F
	ldrb r1, [r4, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	strb r0, [r4, #0x00]
	ldr r4, [r6, #0x00]
	ldr r1, _08100DD0 @ =0x00000346
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _08100DFC
	movs r2, #0xD2
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x03
	bl __udivsi3
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	adds r0, #0x01
	lsls r1, r0, #0x02
	orrs r0, r1
	movs r1, #0x0F
	ands r0, r1
	ldrb r2, [r4, #0x08]
	movs r1, #0x10
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r4, #0x08]
	ldr r4, [r5, #0x28]
	adds r0, r4, #0x0
	adds r0, #0xFC
	movs r5, #0x00
	ldsh r3, [r0, r5]
	ldr r2, [r6, #0x00]
	ldr r1, _08100DD4 @ =0x000002BF
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsrs r0, r0, #0x06
	cmp r0, #0x01
	bhi _08100DD8
	movs r5, #0xD2
	lsls r5, r5, #0x02
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	movs r5, #0xDC
	lsls r5, r5, #0x01
	adds r0, r2, r5
	ldr r2, [r0, #0x00]
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r2
	ldrb r0, [r0, #0x10]
	b _08100DF2
	.byte 0x00, 0x00
_08100DCC: .4byte 0x03000FD8
_08100DD0: .4byte 0x00000346
_08100DD4: .4byte 0x000002BF
_08100DD8:
	movs r1, #0xD2
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r5, #0xDC
	lsls r5, r5, #0x01
	adds r0, r2, r5
	ldr r2, [r0, #0x00]
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r2
	ldrb r0, [r0, #0x11]
_08100DF2:
	subs r1, r3, r0
	adds r0, r4, #0x0
	adds r0, #0xFC
	strh r1, [r0, #0x00]
	b _08100E3C
_08100DFC:
	ldr r1, _08100E54 @ =0x00000347
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x7F
	ands r1, r0
	adds r1, #0x01
	movs r7, #0x0F
	ands r1, r7
	ldrb r2, [r4, #0x08]
	movs r5, #0x10
	negs r5, r5
	adds r0, r5, #0x0
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x08]
	ldr r3, [r6, #0x00]
	ldr r0, [r3, #0x7C]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bne _08100E3C
	ldrb r2, [r3, #0x08]
	lsls r1, r2, #0x1C
	lsrs r1, r1, #0x1A
	ands r1, r7
	adds r0, r5, #0x0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x08]
_08100E3C:
	ldr r0, _08100E58 @ =0x08100E5D
	mov r5, r8
	str r0, [r5, #0x04]
	movs r0, #0x08
	bl sub_80F75B4
_08100E48:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08100E54: .4byte 0x00000347
_08100E58: .4byte sub_8100E5C
	thumb_func_start sub_8100E5C
sub_8100E5C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	bl sub_8100BC4
	mov r8, r0
	movs r0, #0x02
	mov r1, r8
	ands r0, r1
	cmp r0, #0x00
	bne _08100E84
	ldr r0, _08100F24 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
_08100E84:
	ldr r0, _08100F24 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r1, _08100F28 @ =0x000002BF
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08100E98
	b _08101138
_08100E98:
	movs r0, #0x04
	mov r1, r8
	ands r0, r1
	cmp r0, #0x00
	bne _08100EA4
	b _08101138
_08100EA4:
	movs r1, #0xD2
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0xFF
	beq _08100EB2
	b _08101138
_08100EB2:
	subs r1, #0x87
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08100ED8
	ldr r0, _08100F2C @ =0x0300034C
	ldrh r1, [r0, #0x2A]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08100ED8
	ldr r0, _08100F30 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08100ED8:
	ldr r7, _08100F24 @ =0x03000FD8
	ldr r2, [r7, #0x00]
	ldr r4, [r2, #0x70]
	cmp r4, #0x00
	beq _08100EF6
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	beq _08100EF6
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _08100F38
_08100EF6:
	ldr r0, _08100F24 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _08100F34 @ =0x000002C1
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08100F0A
	b _0810100E
_08100F0A:
	ldr r0, _08100F2C @ =0x0300034C
	ldrh r1, [r0, #0x2A]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0810100E
	ldr r0, _08100F30 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	b _0810100E
	.byte 0x00, 0x00
_08100F24: .4byte 0x03000FD8
_08100F28: .4byte 0x000002BF
_08100F2C: .4byte 0x0300034C
_08100F30: .4byte 0x0000015F
_08100F34: .4byte 0x000002C1
_08100F38:
	ldr r0, [r4, #0x54]
	cmp r0, #0x00
	bne _0810100E
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	bne _0810100E
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrh r1, [r5, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810100E
	ldr r0, _08100F7C @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r6, #0x01
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0810100E
	ldr r1, _08100F80 @ =0x000002F9
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	beq _08100FC4
	cmp r0, #0x02
	bgt _08100F84
	cmp r0, #0x01
	beq _08100F88
	b _0810100E
	.byte 0x00, 0x00
_08100F7C: .4byte 0x0300034C
_08100F80: .4byte 0x000002F9
_08100F84:
	cmp r0, #0x03
	bne _0810100E
_08100F88:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r1
	cmp r0, #0x00
	bne _0810100E
	ldr r0, _08100FC0 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x08]
	movs r0, #0x0F
	ands r0, r1
	cmp r0, #0x00
	bne _08100FB4
	movs r0, #0x10
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x08]
_08100FB4:
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_808C994
	b _0810100E
	.byte 0x00, 0x00
_08100FC0: .4byte 0x03000FD8
_08100FC4:
	ldr r0, _08101058 @ =0x03000FC0
	ldr r0, [r0, #0x00]
	movs r1, #0xE3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r2, #0x8C
	lsls r2, r2, #0x02
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0810100E
	ldrh r1, [r5, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _0810100E
	ldr r2, [r7, #0x00]
	ldrb r1, [r2, #0x08]
	movs r0, #0x0F
	ands r0, r1
	cmp r0, #0x00
	bne _08101002
	movs r0, #0x10
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x08]
_08101002:
	adds r0, r4, #0x0
	adds r0, #0xB0
	str r6, [r0, #0x00]
	subs r0, #0xA8
	bl sub_808CC08
_0810100E:
	ldr r7, _0810105C @ =0x03000FD8
	ldr r3, [r7, #0x00]
	ldr r4, [r3, #0x74]
	mov r12, r7
	cmp r4, #0x00
	beq _0810102E
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	beq _0810102E
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r2, #0x06
	ands r2, r1
	cmp r2, #0x02
	beq _0810106C
_0810102E:
	mov r1, r12
	ldr r0, [r1, #0x00]
	ldr r1, _08101060 @ =0x000002C1
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08101138
	ldr r0, _08101064 @ =0x0300034C
	ldrh r1, [r0, #0x2A]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08101138
	ldr r0, _08101068 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	b _08101138
_08101058: .4byte 0x03000FC0
_0810105C: .4byte 0x03000FD8
_08101060: .4byte 0x000002C1
_08101064: .4byte 0x0300034C
_08101068: .4byte 0x0000015F
_0810106C:
	ldr r0, [r4, #0x54]
	cmp r0, #0x00
	bne _08101138
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	bne _08101138
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r6, r4, r0
	ldrh r1, [r6, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _08101138
	ldr r0, _081010AC @ =0x0300034C
	ldrh r0, [r0, #0x3E]
	ands r2, r0
	cmp r2, #0x00
	beq _08101138
	ldr r1, _081010B0 @ =0x000002F9
	adds r0, r3, r1
	ldrb r5, [r0, #0x00]
	cmp r5, #0x02
	beq _081010EE
	cmp r5, #0x02
	bgt _081010B4
	cmp r5, #0x01
	beq _081010B8
	b _08101138
	.byte 0x00, 0x00
_081010AC: .4byte 0x0300034C
_081010B0: .4byte 0x000002F9
_081010B4:
	cmp r5, #0x03
	bne _08101138
_081010B8:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r1
	cmp r0, #0x00
	bne _08101138
	mov r0, r12
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x08]
	movs r0, #0x0F
	ands r0, r1
	cmp r0, #0x00
	bne _081010E4
	movs r0, #0x10
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x08]
_081010E4:
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_808C994
	b _08101138
_081010EE:
	ldr r0, _08101168 @ =0x03000FC0
	ldr r0, [r0, #0x00]
	movs r1, #0xE3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r2, #0x8C
	lsls r2, r2, #0x02
	movs r1, #0x00
	bl getFlag__11CommonEventPUiT1Us
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08101138
	ldrh r1, [r6, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _08101138
	ldr r2, [r7, #0x00]
	ldrb r1, [r2, #0x08]
	movs r0, #0x0F
	ands r0, r1
	cmp r0, #0x00
	bne _0810112C
	movs r0, #0x10
	negs r0, r0
	ands r0, r1
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x08]
_0810112C:
	adds r0, r4, #0x0
	adds r0, #0xB0
	str r5, [r0, #0x00]
	subs r0, #0xA8
	bl sub_808CC08
_08101138:
	mov r0, r8
	cmp r0, #0x00
	bne _0810117E
	ldr r3, _0810116C @ =0x03000FD8
	ldr r1, [r3, #0x00]
	ldr r0, _08101170 @ =0x000002BF
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r3, #0x00]
	ldr r1, _08101174 @ =0x000002D6
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _08101178
	mov r0, r9
	bl sub_810118C
	b _0810117E
	.byte 0x00, 0x00
_08101168: .4byte 0x03000FC0
_0810116C: .4byte 0x03000FD8
_08101170: .4byte 0x000002BF
_08101174: .4byte 0x000002D6
_08101178:
	mov r0, r9
	bl sub_810124C
_0810117E:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810118C
sub_810118C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r0, _081011C0 @ =0x0810118D
	str r0, [r4, #0x04]
	bl sub_810591C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0810123E
	ldr r2, _081011C4 @ =0x03000FD8
	ldr r3, [r2, #0x00]
	ldr r1, [r3, #0x7C]
	movs r0, #0x00
	strh r0, [r4, #0x12]
	ldr r5, _081011C8 @ =0x0000012B
	adds r0, r1, r5
	ldrb r1, [r0, #0x00]
	adds r5, r2, #0x0
	cmp r1, #0x05
	beq _081011D0
	cmp r1, #0x05
	bgt _081011CC
	cmp r1, #0x04
	beq _081011D0
	b _081011E0
	.byte 0x00, 0x00
_081011C0: .4byte sub_810118C
_081011C4: .4byte 0x03000FD8
_081011C8: .4byte 0x0000012B
_081011CC:
	cmp r1, #0x06
	bne _081011E0
_081011D0:
	ldr r1, _08101218 @ =0x000002D6
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	movs r1, #0x0A
	bl __divsi3
	strh r0, [r4, #0x12]
_081011E0:
	movs r1, #0x12
	ldsh r0, [r4, r1]
	cmp r0, #0x00
	bgt _081011EC
	movs r0, #0x01
	strh r0, [r4, #0x12]
_081011EC:
	movs r1, #0x00
	movs r0, #0x01
	strh r0, [r4, #0x18]
	ldr r0, [r5, #0x00]
	ldr r2, _08101218 @ =0x000002D6
	adds r0, r0, r2
	strh r1, [r0, #0x00]
	ldr r0, _0810121C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r5, _08101220 @ =0x00008E58
	adds r0, r0, r5
	ldr r1, _08101224 @ =0x0810124D
	str r1, [r0, #0x00]
	movs r1, #0x18
	ldsh r0, [r4, r1]
	cmp r0, #0x01
	beq _08101228
	movs r1, #0x0E
	cmp r0, #0x02
	bne _0810122A
	movs r1, #0x08
	b _0810122A
_08101218: .4byte 0x000002D6
_0810121C: .4byte 0x03000FDC
_08101220: .4byte 0x00008E58
_08101224: .4byte sub_810124C
_08101228:
	movs r1, #0x00
_0810122A:
	strh r1, [r4, #0x16]
	ldr r0, _08101244 @ =0x08107151
	str r0, [r4, #0x04]
	ldr r1, _08101248 @ =0x084FCE8C
	ldrh r0, [r4, #0x16]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	bl sub_8082898
_0810123E:
	pop {r4, r5}
	pop {r0}
	bx r0
_08101244: .4byte sub_8107150
_08101248: .4byte 0x084FCE8C
	thumb_func_start sub_810124C
sub_810124C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _08101288 @ =0x0810124D
	str r0, [r5, #0x04]
	bl sub_810591C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08101260
	b _08101362
_08101260:
	ldr r0, _0810128C @ =0x0810136D
	str r0, [r5, #0x04]
	ldr r0, _08101290 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r0, [r2, #0x7C]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	blt _08101294
	movs r0, #0x80
	lsls r0, r0, #0x02
	bl sub_80F7590
	movs r0, #0x80
	lsls r0, r0, #0x07
	bl sub_80F7538
	b _08101354
	.byte 0x00, 0x00
_08101288: .4byte sub_810124C
_0810128C: .4byte sub_810136C
_08101290: .4byte 0x03000FD8
_08101294:
	ldrb r1, [r2, #0x0B]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08101348
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r3, [r0, #0x00]
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	mov r12, r0
	movs r4, #0x00
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r2, #0x06
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _081012F6
	mov r0, r12
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _081012F6
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r3, r2
	ldrh r1, [r0, #0x00]
	movs r2, #0xC0
	lsls r2, r2, #0x02
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _081012F6
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _081012F6
	bl sub_807EF54
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
_081012F6:
	cmp r4, #0x00
	beq _08101328
	ldr r2, _0810131C @ =0x03000FD8
	ldr r0, [r2, #0x00]
	subs r1, r4, #0x1
	ldr r3, _08101320 @ =0x0000033F
	adds r0, r0, r3
	strb r1, [r0, #0x00]
	ldr r1, [r2, #0x00]
	negs r0, r4
	adds r0, #0x02
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r1, r1, r2
	strb r0, [r1, #0x00]
	ldr r0, _08101324 @ =0x081068A9
	str r0, [r5, #0x04]
	b _08101336
	.byte 0x00, 0x00
_0810131C: .4byte 0x03000FD8
_08101320: .4byte 0x0000033F
_08101324: .4byte sub_81068A8
_08101328:
	ldr r0, _08101344 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
_08101336:
	movs r0, #0x08
	bl sub_80F7590
	movs r0, #0x80
	bl sub_80F7538
	b _08101354
_08101344: .4byte 0x03000FD8
_08101348:
	movs r0, #0x08
	bl sub_80F7590
	movs r0, #0x80
	bl sub_80F7538
_08101354:
	ldr r0, _08101368 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0C]
_08101362:
	pop {r4, r5}
	pop {r0}
	bx r0
_08101368: .4byte 0x03000FD8
	thumb_func_start sub_810136C
sub_810136C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r5, _081013A0 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x7C]
	adds r1, #0xF4
	ldrb r1, [r1, #0x00]
	bl sub_80F8DA4
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08101466
	ldr r1, [r5, #0x00]
	ldrb r0, [r1, #0x04]
	cmp r0, #0x00
	beq _0810139A
	ldrb r0, [r1, #0x05]
	cmp r0, #0x00
	bne _081013A8
_0810139A:
	ldr r0, _081013A4 @ =0x08101471
	str r0, [r4, #0x04]
	b _08101466
_081013A0: .4byte 0x03000FD8
_081013A4: .4byte sub_8101470
_081013A8:
	ldr r0, _0810146C @ =0x08106D9D
	str r0, [r4, #0x04]
	movs r4, #0x00
	adds r3, r1, #0x0
	adds r3, #0x58
	movs r5, #0x06
_081013B4:
	ldr r2, [r3, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	adds r1, r5, #0x0
	ands r1, r0
	cmp r1, #0x06
	beq _081013D8
	cmp r1, #0x00
	beq _081013D8
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08101452
_081013D8:
	adds r4, #0x01
	ldr r2, [r3, #0x04]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	adds r1, r5, #0x0
	ands r1, r0
	cmp r1, #0x06
	beq _081013FE
	cmp r1, #0x00
	beq _081013FE
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08101452
_081013FE:
	adds r4, #0x01
	ldr r2, [r3, #0x08]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	adds r1, r5, #0x0
	ands r1, r0
	cmp r1, #0x06
	beq _08101424
	cmp r1, #0x00
	beq _08101424
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08101452
_08101424:
	adds r4, #0x01
	ldr r2, [r3, #0x0C]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	adds r1, r5, #0x0
	ands r1, r0
	cmp r1, #0x06
	beq _0810144A
	cmp r1, #0x00
	beq _0810144A
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08101452
_0810144A:
	adds r3, #0x10
	adds r4, #0x01
	cmp r4, #0x07
	ble _081013B4
_08101452:
	cmp r4, #0x08
	bne _0810145E
	movs r0, #0x80
	lsls r0, r0, #0x0D
	bl sub_80F7538
_0810145E:
	movs r0, #0x80
	lsls r0, r0, #0x13
	bl sub_80F7538
_08101466:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810146C: .4byte sub_8106D9C
	thumb_func_start sub_8101470
sub_8101470:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_810591C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08101512
	ldr r2, _081014D4 @ =0x03000FD8
	ldr r3, [r2, #0x00]
	ldrb r1, [r3, #0x0B]
	movs r0, #0x04
	ands r0, r1
	adds r5, r2, #0x0
	cmp r0, #0x00
	bne _08101512
	ldrb r1, [r3, #0x0C]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _081014E8
	ldrb r0, [r3, #0x05]
	cmp r0, #0x00
	bne _081014E8
	adds r0, r3, #0x0
	adds r0, #0x80
	ldr r1, [r0, #0x00]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r1, r1, r2
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	adds r0, r0, r2
	ldrh r1, [r1, #0x00]
	ldrh r0, [r0, #0x00]
	orrs r1, r0
	movs r2, #0xC0
	lsls r2, r2, #0x02
	adds r0, r2, #0x0
	ands r1, r0
	cmp r1, #0x00
	bne _081014E8
	ldr r0, _081014D8 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _081014DC @ =0x00008E58
	adds r0, r0, r1
	ldr r1, _081014E0 @ =0x08101471
	str r1, [r0, #0x00]
	ldr r0, _081014E4 @ =0x080FDA35
	b _08101510
	.byte 0x00, 0x00
_081014D4: .4byte 0x03000FD8
_081014D8: .4byte 0x03000FDC
_081014DC: .4byte 0x00008E58
_081014E0: .4byte sub_8101470
_081014E4: .4byte sub_80FDA34
_081014E8:
	ldr r0, [r5, #0x00]
	ldr r2, _08101518 @ =0x00000346
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _08101504
	movs r0, #0x00
	movs r1, #0x00
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x00
	bl sub_810CB04
_08101504:
	bl sub_810CCB0
	adds r0, r4, #0x0
	bl sub_80FCC78
	ldr r0, _0810151C @ =0x08101521
_08101510:
	str r0, [r4, #0x04]
_08101512:
	pop {r4, r5}
	pop {r0}
	bx r0
_08101518: .4byte 0x00000346
_0810151C: .4byte sub_8101520
	thumb_func_start sub_8101520
sub_8101520:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	ldr r3, _081015C0 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r4, r0
	ldr r6, _081015C4 @ =0x03000FF4
	lsls r0, r4, #0x04
	subs r0, r0, r4
	lsls r0, r0, #0x02
	ldr r1, [r6, #0x00]
	adds r5, r1, r0
	adds r0, r4, #0x6
	lsls r0, r0, #0x02
	adds r2, #0x58
	adds r2, r2, r0
	ldr r0, [r2, #0x00]
	adds r0, #0xF6
	ldrh r1, [r0, #0x00]
	strh r1, [r5, #0x0E]
	ldr r0, [r2, #0x00]
	adds r0, #0xFC
	ldrh r0, [r0, #0x00]
	strh r0, [r5, #0x14]
	lsls r1, r1, #0x10
	cmp r1, #0x00
	bne _08101564
	movs r0, #0x01
	strh r0, [r5, #0x0E]
_08101564:
	ldr r2, [r3, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081015A6
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r4, r0
	lsls r0, r4, #0x04
	subs r0, r0, r4
	lsls r0, r0, #0x02
	ldr r1, [r6, #0x00]
	adds r5, r1, r0
	adds r0, r4, #0x6
	lsls r0, r0, #0x02
	adds r1, r2, #0x0
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0xF6
	ldrh r2, [r0, #0x00]
	strh r2, [r5, #0x0E]
	ldr r0, [r1, #0x00]
	adds r0, #0xFC
	ldrh r0, [r0, #0x00]
	strh r0, [r5, #0x14]
	lsls r2, r2, #0x10
	cmp r2, #0x00
	bne _081015A6
	movs r0, #0x01
	strh r0, [r5, #0x0E]
_081015A6:
	ldr r3, [r3, #0x00]
	ldrb r2, [r3, #0x04]
	cmp r2, #0x00
	beq _081015B4
	ldrb r0, [r3, #0x05]
	cmp r0, #0x00
	bne _081015D0
_081015B4:
	ldr r1, _081015C8 @ =0x08106D21
	cmp r2, #0x00
	beq _081015D2
	ldr r1, _081015CC @ =0x08106D55
	b _081015D2
	.byte 0x00, 0x00
_081015C0: .4byte 0x03000FD8
_081015C4: .4byte 0x03000FF4
_081015C8: .4byte sub_8106D20
_081015CC: .4byte sub_8106D54
_081015D0:
	ldr r1, _081015E0 @ =0x08106C65
_081015D2:
	adds r0, r7, #0x0
	bl _call_via_r1
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081015E0: .4byte sub_8106C64
	thumb_func_start sub_81015E4
sub_81015E4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	str r0, [sp, #0x000]
	movs r0, #0x00
	mov r10, r0
	movs r1, #0x00
	str r1, [sp, #0x004]
	movs r2, #0x00
	str r2, [sp, #0x008]
	mov r9, r2
	ldr r1, _081016B8 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	adds r0, #0x84
	ldr r3, [r0, #0x00]
	adds r4, r1, #0x0
	cmp r3, #0x00
	beq _08101636
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08101636
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r3, r1
	mov r2, r9
	strh r2, [r0, #0x00]
	adds r1, #0x0E
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x004]
	ldr r2, _081016BC @ =0x0000012D
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	mov r9, r0
_08101636:
	ldr r0, [r4, #0x00]
	adds r0, #0x80
	ldr r3, [r0, #0x00]
	cmp r3, #0x00
	beq _0810166A
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _0810166A
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r1, r3, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	mov r10, r0
	ldr r2, _081016BC @ =0x0000012D
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x008]
_0810166A:
	ldr r0, [r4, #0x00]
	ldr r3, _081016C0 @ =0x000002BE
	adds r0, r0, r3
	ldrb r2, [r0, #0x00]
	movs r1, #0x39
	negs r1, r1
	ands r1, r2
	strb r1, [r0, #0x00]
	movs r1, #0x00
	mov r0, r10
	cmp r0, #0x0A
	bne _08101684
	movs r1, #0x01
_08101684:
	ldr r2, [sp, #0x004]
	cmp r2, #0x0A
	bne _0810168C
	adds r1, #0x01
_0810168C:
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r7, r0, #0x02
	movs r0, #0x00
	ldr r3, [sp, #0x008]
	cmp r3, #0x20
	bne _0810169C
	movs r0, #0x01
_0810169C:
	movs r2, #0x00
	mov r1, r9
	cmp r1, #0x20
	bne _081016A6
	movs r2, #0x01
_081016A6:
	adds r6, r0, #0x0
	orrs r6, r2
	movs r2, #0x00
	mov r8, r2
	ldr r0, [r4, #0x00]
	ldr r3, _081016C4 @ =0x000003A6
	adds r0, r0, r3
	b _08101760
	.byte 0x00, 0x00
_081016B8: .4byte 0x03000FD8
_081016BC: .4byte 0x0000012D
_081016C0: .4byte 0x000002BE
_081016C4: .4byte 0x000003A6
_081016C8:
	ldr r0, _08101868 @ =0x03000FDC
	ldr r2, [r0, #0x00]
	mov r4, r8
	lsls r1, r4, #0x01
	ldr r3, _0810186C @ =0x00008E3E
	adds r0, r2, r3
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x2C
	muls r1, r0
	ldr r0, _08101870 @ =0x08500A98
	adds r5, r1, r0
	ldr r4, _08101874 @ =0x00008E46
	adds r2, r2, r4
	add r2, r8
	ldrb r4, [r2, #0x00]
	cmp r4, #0x00
	ble _08101754
	negs r1, r4
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x00
	beq _08101726
	cmp r1, #0x03
	bge _08101716
	cmp r1, #0x02
	bge _0810170A
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	subs r4, #0x01
_0810170A:
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	subs r4, #0x01
_08101716:
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	subs r4, #0x01
	cmp r4, #0x00
	ble _08101754
_08101726:
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
	subs r4, #0x04
	cmp r4, #0x00
	bgt _08101726
_08101754:
	movs r0, #0x01
	add r8, r0
	ldr r0, _08101878 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _0810187C @ =0x000003A6
	adds r0, r0, r1
_08101760:
	ldrb r0, [r0, #0x00]
	cmp r8, r0
	blt _081016C8
	movs r2, #0x00
	mov r8, r2
_0810176A:
	ldr r0, _08101878 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	mov r3, r8
	lsls r1, r3, #0x02
	adds r0, r2, #0x0
	adds r0, #0x58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r3, r1, #0x0
	adds r3, #0xF0
	ldr r0, [r3, #0x00]
	cmp r0, #0x00
	beq _081017B4
	ldrh r0, [r0, #0x24]
	ldrh r4, [r2, #0x16]
	adds r0, r0, r4
	strh r0, [r2, #0x16]
	ldr r0, [r3, #0x00]
	ldrh r0, [r0, #0x26]
	ldrh r4, [r2, #0x18]
	adds r0, r0, r4
	strh r0, [r2, #0x18]
	movs r2, #0x91
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r1, [r0, #0x00]
	movs r4, #0xC0
	lsls r4, r4, #0x01
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _081017B4
	ldr r0, [r3, #0x00]
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
_081017B4:
	mov r1, r8
	adds r1, #0x01
	ldr r0, _08101878 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	lsls r1, r1, #0x02
	adds r0, r2, #0x0
	adds r0, #0x58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r3, r1, #0x0
	adds r3, #0xF0
	ldr r0, [r3, #0x00]
	cmp r0, #0x00
	beq _08101800
	ldrh r0, [r0, #0x24]
	ldrh r4, [r2, #0x16]
	adds r0, r0, r4
	strh r0, [r2, #0x16]
	ldr r0, [r3, #0x00]
	ldrh r0, [r0, #0x26]
	ldrh r4, [r2, #0x18]
	adds r0, r0, r4
	strh r0, [r2, #0x18]
	movs r2, #0x91
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r1, [r0, #0x00]
	movs r4, #0xC0
	lsls r4, r4, #0x01
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08101800
	ldr r0, [r3, #0x00]
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_8106954
_08101800:
	movs r0, #0x02
	add r8, r0
	mov r1, r8
	cmp r1, #0x05
	ble _0810176A
	movs r0, #0x00
	mov r2, r10
	cmp r2, #0x17
	bne _08101814
	movs r0, #0x01
_08101814:
	adds r4, r0, #0x0
	ldr r3, [sp, #0x004]
	cmp r3, #0x17
	bne _0810181E
	adds r4, #0x01
_0810181E:
	cmp r4, #0x00
	beq _08101860
	negs r1, r4
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x00
	beq _0810184A
	cmp r1, #0x03
	bge _08101840
	cmp r1, #0x02
	bge _0810183A
	bl sub_8106928
	subs r4, #0x01
_0810183A:
	bl sub_8106928
	subs r4, #0x01
_08101840:
	bl sub_8106928
	subs r4, #0x01
	cmp r4, #0x00
	beq _08101860
_0810184A:
	bl sub_8106928
	bl sub_8106928
	bl sub_8106928
	bl sub_8106928
	subs r4, #0x04
	cmp r4, #0x00
	bne _0810184A
_08101860:
	movs r4, #0x00
	mov r8, r4
	b _081018AA
	.byte 0x00, 0x00
_08101868: .4byte 0x03000FDC
_0810186C: .4byte 0x00008E3E
_08101870: .4byte 0x08500A98
_08101874: .4byte 0x00008E46
_08101878: .4byte 0x03000FD8
_0810187C: .4byte 0x000003A6
_08101880:
	ldr r0, _08101910 @ =0x03000FDC
	ldr r2, [r0, #0x00]
	mov r3, r8
	lsls r1, r3, #0x01
	ldr r4, _08101914 @ =0x00008E4E
	adds r0, r2, r4
	adds r0, r0, r1
	ldrh r3, [r0, #0x00]
	lsrs r0, r3, #0x07
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	movs r1, #0x7F
	ands r1, r3
	ldr r3, _08101918 @ =0x00008E4A
	adds r2, r2, r3
	add r2, r8
	ldrb r2, [r2, #0x00]
	bl sub_8122E30
	movs r4, #0x01
	add r8, r4
_081018AA:
	ldr r0, _0810191C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _08101920 @ =0x000002BE
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1D
	cmp r8, r0
	blt _08101880
	ldr r2, [sp, #0x008]
	cmp r2, #0x1A
	beq _081018CA
	ldr r4, _0810191C @ =0x03000FD8
	mov r3, r9
	cmp r3, #0x1A
	bne _081018D6
_081018CA:
	ldr r2, _0810191C @ =0x03000FD8
	ldr r1, [r2, #0x00]
	ldrh r0, [r1, #0x18]
	lsls r0, r0, #0x01
	strh r0, [r1, #0x18]
	adds r4, r2, #0x0
_081018D6:
	ldr r2, [r4, #0x00]
	ldr r4, _08101924 @ =0x000002C1
	adds r0, r2, r4
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _081018F8
	ldr r0, [sp, #0x008]
	cmp r0, #0x1B
	beq _081018F2
	mov r1, r9
	cmp r1, #0x1B
	bne _081018F8
_081018F2:
	ldrh r0, [r2, #0x16]
	lsls r0, r0, #0x01
	strh r0, [r2, #0x16]
_081018F8:
	ldr r0, _08101928 @ =0x081019A9
	ldr r2, [sp, #0x000]
	str r0, [r2, #0x04]
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08101910: .4byte 0x03000FDC
_08101914: .4byte 0x00008E4E
_08101918: .4byte 0x00008E4A
_0810191C: .4byte 0x03000FD8
_08101920: .4byte 0x000002BE
_08101924: .4byte 0x000002C1
_08101928: .4byte sub_81019A8
	thumb_func_start sub_810192C
sub_810192C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8100BC4
	adds r2, r0, #0x0
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	bne _0810194C
	ldr r0, _08101994 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0xFF
	strb r1, [r0, #0x00]
_0810194C:
	cmp r2, #0x00
	beq _0810199C
	ldr r1, _08101994 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	adds r3, r1, #0x0
	cmp r2, #0x00
	beq _08101972
	ldr r0, [r2, #0x54]
	cmp r0, #0x00
	bne _08101972
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r2, r0
	ldrh r1, [r2, #0x00]
	ldr r0, _08101998 @ =0x0000F3FF
	ands r0, r1
	strh r0, [r2, #0x00]
_08101972:
	ldr r0, [r3, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _081019A2
	ldr r0, [r2, #0x54]
	cmp r0, #0x00
	bne _081019A2
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r2, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _08101998 @ =0x0000F3FF
	ands r0, r1
	strh r0, [r2, #0x00]
	b _081019A2
	.byte 0x00, 0x00
_08101994: .4byte 0x03000FD8
_08101998: .4byte 0x0000F3FF
_0810199C:
	adds r0, r4, #0x0
	bl sub_81054D4
_081019A2:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81019A8
sub_81019A8:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r7, r0, #0x0
	ldr r0, _081019D8 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x03
	ands r1, r0
	cmp r1, #0x00
	beq _081019DC
	movs r1, #0x04
	ands r1, r0
	adds r0, r2, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	ldrh r0, [r0, #0x14]
	str r0, [sp, #0x000]
	b _081019DE
	.byte 0x00, 0x00
_081019D8: .4byte 0x03000FD8
_081019DC:
	str r1, [sp, #0x000]
_081019DE:
	movs r0, #0x04
	movs r1, #0x00
	movs r2, #0x20
	movs r3, #0xFF
	bl sub_807F708
	ldr r0, _08101A4C @ =0x084FB588
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r2, _08101A50 @ =0x089F808C
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	adds r1, r1, r2
	ldr r2, _08101A54 @ =0x06008000
	movs r3, #0xE4
	lsls r3, r3, #0x04
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	movs r0, #0x02
	bl sub_80827F0
	ldr r0, _08101A58 @ =0x00007002
	bl sub_8082AAC
	ldr r6, _08101A5C @ =0x00002003
	adds r0, r6, #0x0
	bl sub_8082AAC
	ldr r5, _08101A60 @ =0x00002050
	adds r0, r5, #0x0
	bl sub_8082AAC
	ldr r4, _08101A64 @ =0x0000401F
	adds r0, r4, #0x0
	bl sub_8082AAC
	adds r0, r6, #0x0
	bl sub_8082A6C
	adds r0, r5, #0x0
	bl sub_8082A6C
	adds r0, r4, #0x0
	bl sub_8082A6C
	movs r0, #0x0C
	strh r0, [r7, #0x10]
	ldr r0, _08101A68 @ =0x08106C11
	str r0, [r7, #0x04]
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08101A4C: .4byte 0x084FB588
_08101A50: .4byte 0x089F808C
_08101A54: .4byte 0x06008000
_08101A58: .4byte 0x00007002
_08101A5C: .4byte 0x00002003
_08101A60: .4byte 0x00002050
_08101A64: .4byte 0x0000401F
_08101A68: .4byte sub_8106C10
	thumb_func_start sub_8101A6C
sub_8101A6C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	str r0, [sp, #0x010]
	movs r6, #0x00
	ldr r5, _08101AE0 @ =0x03000FD8
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _08101AEA
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08101AEA
	ldr r0, [r4, #0x18]
	ldr r1, _08101AE4 @ =0xFFFFFD00
	adds r0, r0, r1
	str r0, [r4, #0x18]
	movs r3, #0x93
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	ldr r1, [r4, #0x18]
	cmp r1, r0
	bge _08101AE8
	ldr r0, [r5, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	adds r1, r4, #0x0
	adds r1, #0xD8
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r3, #0x80
	lsls r3, r3, #0x06
	adds r0, r0, r3
	str r0, [r4, #0x18]
	str r0, [r1, #0x00]
	b _08101AEA
	.byte 0x00, 0x00
_08101AE0: .4byte 0x03000FD8
_08101AE4: .4byte 0xFFFFFD00
_08101AE8:
	movs r6, #0x01
_08101AEA:
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _08101B52
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08101B52
	ldr r0, [r4, #0x18]
	ldr r1, _08101B4C @ =0xFFFFFD00
	adds r0, r0, r1
	str r0, [r4, #0x18]
	movs r3, #0x93
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	ldr r1, [r4, #0x18]
	cmp r1, r0
	bge _08101B50
	ldr r0, [r5, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	adds r1, r4, #0x0
	adds r1, #0xD8
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r3, #0x80
	lsls r3, r3, #0x06
	adds r0, r0, r3
	str r0, [r4, #0x18]
	str r0, [r1, #0x00]
	b _08101B52
	.byte 0x00, 0x00
_08101B4C: .4byte 0xFFFFFD00
_08101B50:
	movs r6, #0x01
_08101B52:
	cmp r6, #0x00
	beq _08101B58
	b _08101ECC
_08101B58:
	ldr r5, _08101BF4 @ =0x03000FD8
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08101C00
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r4, #0x06
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08101BAA
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r4, [sp, #0x004]
	ldr r1, _08101BF8 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08101BFC @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x90
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_08101BAA:
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08101C8E
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r4, [sp, #0x004]
	ldr r1, _08101BF8 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08101BFC @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	subs r3, #0xD0
	adds r2, r2, r3
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x90
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x0B
	bl sub_8084F28
	b _08101C8E
_08101BF4: .4byte 0x03000FD8
_08101BF8: .4byte 0x084FB588
_08101BFC: .4byte 0x089F808C
_08101C00:
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08101C50
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x06
	str r1, [sp, #0x004]
	ldr r1, _08101C48 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08101C4C @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x90
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
	b _08101C8E
_08101C48: .4byte 0x084FB588
_08101C4C: .4byte 0x089F808C
_08101C50:
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bne _08101C8E
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x06
	str r1, [sp, #0x004]
	ldr r1, _08101E1C @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08101E20 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	subs r3, #0xD0
	adds r2, r2, r3
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x90
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_08101C8E:
	movs r7, #0x03
	ldr r0, _08101E24 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _08101E28 @ =0x000002BE
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	beq _08101CB0
	lsls r0, r1, #0x1A
	lsrs r0, r0, #0x1D
	movs r1, #0x0B
	muls r0, r1
	adds r1, r0, #0x1
	asrs r0, r1, #0x03
	adds r7, r0, #0x2
_08101CB0:
	ldr r2, _08101E24 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	movs r3, #0x94
	lsls r3, r3, #0x02
	mov r8, r3
	add r0, r8
	ldr r0, [r0, #0x00]
	movs r1, #0x10
	mov r9, r1
	str r1, [sp, #0x000]
	subs r1, r7, #0x1
	str r1, [sp, #0x004]
	ldr r5, _08101E1C @ =0x084FB588
	adds r5, #0x40
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x02
	ldr r4, _08101E20 @ =0x089F808C
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	adds r1, r4, r1
	adds r1, #0x0E
	str r1, [sp, #0x008]
	movs r2, #0x80
	lsls r2, r2, #0x08
	str r2, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x0E
	movs r3, #0x05
	bl sub_8084F28
	ldr r3, _08101E24 @ =0x03000FD8
	ldr r0, [r3, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	adds r3, r7, #0x4
	mov r1, r9
	str r1, [sp, #0x000]
	movs r6, #0x01
	str r6, [sp, #0x004]
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	adds r1, r4, r1
	movs r2, #0xC7
	lsls r2, r2, #0x01
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x0E
	bl sub_8084F28
	ldr r2, _08101E24 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	adds r3, r7, #0x5
	mov r1, r9
	str r1, [sp, #0x000]
	str r6, [sp, #0x004]
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	adds r1, r4, r1
	movs r2, #0xE7
	lsls r2, r2, #0x01
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x0E
	bl sub_8084F28
	ldr r2, _08101E24 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	movs r3, #0x07
	mov r10, r3
	str r3, [sp, #0x000]
	movs r7, #0x04
	str r7, [sp, #0x004]
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r2, r2, r4
	mov r9, r2
	add r1, r9
	adds r1, #0x0E
	str r1, [sp, #0x008]
	movs r3, #0x80
	lsls r3, r3, #0x08
	str r3, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x0E
	movs r3, #0x0D
	bl sub_8084F28
	ldr r1, _08101E24 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	mov r2, r10
	str r2, [sp, #0x000]
	str r7, [sp, #0x004]
	ldrh r1, [r5, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	add r1, r9
	adds r1, #0x1C
	str r1, [sp, #0x008]
	movs r1, #0x90
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x15
	movs r3, #0x0D
	bl sub_8084F28
	ldr r3, _08101E24 @ =0x03000FD8
	ldr r0, [r3, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	movs r5, #0x06
	str r5, [sp, #0x000]
	movs r1, #0x0F
	str r1, [sp, #0x004]
	movs r1, #0x0B
	str r1, [sp, #0x008]
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x0F
	bl sub_8084578
	ldr r1, _08101E24 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	add r0, r8
	ldr r0, [r0, #0x00]
	movs r1, #0x02
	movs r2, #0x90
	bl sub_8085170
	ldr r2, _08101E24 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	adds r0, #0x80
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _08101E56
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08101E56
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08101E30
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _08101E2C @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _08101E3E
	.byte 0x00, 0x00
_08101E1C: .4byte 0x084FB588
_08101E20: .4byte 0x089F808C
_08101E24: .4byte 0x03000FD8
_08101E28: .4byte 0x000002BE
_08101E2C: .4byte 0x00002003
_08101E30:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _08101E90 @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_08101E3E:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_08101E56:
	ldr r0, _08101E94 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x84
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _08101EC2
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08101EC2
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08101E9C
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _08101E98 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _08101EAA
_08101E90: .4byte 0x00002050
_08101E94: .4byte 0x03000FD8
_08101E98: .4byte 0x00002003
_08101E9C:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _08101EDC @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_08101EAA:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_08101EC2:
	movs r0, #0x00
	ldr r3, [sp, #0x010]
	strh r0, [r3, #0x10]
	ldr r0, _08101EE0 @ =0x08101EE5
	str r0, [r3, #0x04]
_08101ECC:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08101EDC: .4byte 0x00002050
_08101EE0: .4byte sub_8101EE4
	thumb_func_start sub_8101EE4
sub_8101EE4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	str r0, [sp, #0x014]
	ldr r4, _08101FC0 @ =0x03000FD8
	ldr r2, [r4, #0x00]
	movs r1, #0xF8
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldr r7, [r0, #0x00]
	ldr r3, [sp, #0x014]
	movs r0, #0x10
	ldsh r5, [r3, r0]
	movs r0, #0x0B
	adds r1, r5, #0x0
	muls r1, r0
	adds r0, r1, #0x1
	cmp r0, #0x00
	bge _08101F12
	adds r0, #0x07
_08101F12:
	asrs r0, r0, #0x03
	mov r10, r0
	movs r1, #0x01
	str r1, [sp, #0x018]
	ldr r3, _08101FC4 @ =0x000002BE
	adds r0, r2, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	beq _08101F2E
	lsls r0, r1, #0x1A
	lsrs r0, r0, #0x1D
	str r0, [sp, #0x018]
_08101F2E:
	cmp r5, #0x00
	bne _08101F54
	ldr r0, _08101FC8 @ =0x03001034
	movs r2, #0x87
	lsls r2, r2, #0x05
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r1, r7, #0x0
	bl _call_via_r3
	ldr r0, _08101FCC @ =0x08105C11
	movs r1, #0x00
	bl sub_807FF70
	ldr r1, [r4, #0x00]
	movs r2, #0xDC
	lsls r2, r2, #0x02
	adds r1, r1, r2
	str r0, [r1, #0x00]
_08101F54:
	mov r3, r10
	lsls r3, r3, #0x04
	str r3, [sp, #0x01C]
	movs r0, #0x7F
	mov r9, r0
	ldr r1, _08101FD0 @ =0x03000C0C
	mov r8, r1
_08101F62:
	movs r4, #0x00
	ldr r0, _08101FC0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, _08101FC4 @ =0x000002BE
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	beq _08101FAE
	ldr r0, _08101FD4 @ =0x03000FDC
	ldr r2, [r0, #0x00]
	lsls r1, r5, #0x01
	ldr r3, _08101FD8 @ =0x00008E4E
	adds r0, r2, r3
	adds r0, r0, r1
	ldrh r4, [r0, #0x00]
	movs r0, #0x0B
	adds r3, r5, #0x0
	muls r3, r0
	adds r3, #0x01
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	ldr r0, _08101FDC @ =0x00008E4A
	adds r2, r2, r0
	adds r2, r2, r5
	ldrb r0, [r2, #0x00]
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	str r0, [sp, #0x00C]
	adds r0, r7, #0x0
	movs r1, #0x0F
	movs r2, #0x68
	bl sub_8083934
_08101FAE:
	asrs r0, r4, #0x07
	cmp r0, #0x02
	beq _08102004
	cmp r0, #0x02
	bgt _08101FE0
	cmp r0, #0x01
	beq _08101FEA
	b _0810205C
	.byte 0x00, 0x00
_08101FC0: .4byte 0x03000FD8
_08101FC4: .4byte 0x000002BE
_08101FC8: .4byte 0x03001034
_08101FCC: .4byte sub_8105C10
_08101FD0: .4byte 0x03000C0C
_08101FD4: .4byte 0x03000FDC
_08101FD8: .4byte 0x00008E4E
_08101FDC: .4byte 0x00008E4A
_08101FE0:
	cmp r0, #0x03
	beq _08102020
	cmp r0, #0x04
	beq _0810203C
	b _0810205C
_08101FEA:
	ldr r2, _08102000 @ =0x083BD844
	mov r1, r9
	ands r1, r4
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r2
	mov r2, r8
	ldrb r1, [r2, #0x00]
	ldr r0, [r0, #0x00]
	b _08102062
_08102000: .4byte 0x083BD844
_08102004:
	ldr r2, _0810201C @ =0x083BE67C
	mov r1, r9
	ands r1, r4
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r2
	mov r3, r8
	ldrb r1, [r3, #0x00]
	ldr r0, [r0, #0x00]
	b _08102062
	.byte 0x00, 0x00
_0810201C: .4byte 0x083BE67C
_08102020:
	ldr r2, _08102038 @ =0x083BCDC4
	mov r1, r9
	ands r1, r4
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r2
	mov r2, r8
	ldrb r1, [r2, #0x00]
	ldr r0, [r0, #0x00]
	b _08102062
	.byte 0x00, 0x00
_08102038: .4byte 0x083BCDC4
_0810203C:
	ldr r0, _08102058 @ =0x083BBDD0
	mov r3, r9
	ands r4, r3
	lsls r1, r4, #0x04
	adds r0, #0x0C
	adds r1, r1, r0
	mov r2, r8
	ldrb r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _08102068
	.byte 0x00, 0x00
_08102058: .4byte 0x083BBDD0
_0810205C:
	ldr r0, _081020E4 @ =0x083BA628
	mov r3, r8
	ldrb r1, [r3, #0x00]
_08102062:
	lsls r1, r1, #0x02
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
_08102068:
	ldr r0, [r0, #0x00]
	movs r6, #0x0B
	adds r3, r5, #0x0
	muls r3, r6
	adds r3, #0x01
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	movs r1, #0x0F
	movs r2, #0x08
	bl sub_8083860
	adds r5, #0x01
	ldr r0, [sp, #0x018]
	cmp r0, r5
	ble _0810209E
	add r0, sp, #0x010
	bl sub_8199470
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x8C
	bhi _0810209E
	b _08101F62
_0810209E:
	ldr r0, _081020E8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	ldr r2, [sp, #0x01C]
	mov r0, r10
	subs r3, r2, r0
	lsls r0, r3, #0x05
	adds r2, r7, r0
	adds r0, r5, #0x0
	muls r0, r6
	adds r1, r0, #0x0
	adds r1, #0x08
	cmp r1, #0x00
	bge _081020C2
	adds r1, #0x07
_081020C2:
	asrs r1, r1, #0x03
	mov r0, r10
	subs r1, r1, r0
	lsls r0, r1, #0x04
	subs r0, r0, r1
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	bl sub_80850F8
	ldr r1, [sp, #0x018]
	cmp r5, r1
	bge _081020EC
	ldr r2, [sp, #0x014]
	strh r5, [r2, #0x10]
	b _081020F2
	.byte 0x00, 0x00
_081020E4: .4byte 0x083BA628
_081020E8: .4byte 0x03000FD8
_081020EC:
	ldr r0, _08102104 @ =0x081023C9
	ldr r3, [sp, #0x014]
	str r0, [r3, #0x04]
_081020F2:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08102104: .4byte sub_81023C8
	thumb_func_start sub_8102108
sub_8102108:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	str r0, [sp, #0x000]
	mov r8, r1
	mov r9, r2
	mov r10, r3
	ldr r6, [sp, #0x044]
	ldr r0, _081021D0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x48
	ldr r1, _081021D4 @ =0x081021E5
	bl sub_807FFD8
	adds r5, r0, #0x0
	bl sub_807FB04
	adds r4, r0, #0x0
	mov r0, r8
	bl sub_8083F88
	adds r7, r0, #0x0
	mov r0, r9
	bl sub_8083F88
	ldr r1, [sp, #0x000]
	str r1, [r5, #0x08]
	str r4, [r5, #0x0C]
	mov r2, r10
	strh r2, [r5, #0x18]
	mov r1, r8
	strh r1, [r4, #0x16]
	str r7, [r4, #0x04]
	mov r2, r9
	str r2, [r4, #0x08]
	str r0, [r4, #0x0C]
	mov r0, sp
	ldrh r0, [r0, #0x24]
	strh r0, [r4, #0x10]
	mov r1, sp
	ldrh r1, [r1, #0x28]
	strh r1, [r5, #0x10]
	mov r2, sp
	ldrh r2, [r2, #0x2C]
	strh r2, [r4, #0x12]
	mov r0, sp
	ldrh r0, [r0, #0x30]
	strh r0, [r4, #0x14]
	ldr r1, _081021D8 @ =0x000001FF
	adds r3, r1, #0x0
	ldr r1, [sp, #0x034]
	ands r1, r3
	ldrh r2, [r4, #0x1A]
	ldr r0, _081021DC @ =0xFFFFF000
	ands r0, r2
	orrs r0, r1
	strh r0, [r4, #0x1A]
	movs r0, #0xFF
	ldr r2, [sp, #0x038]
	ands r2, r0
	strh r2, [r4, #0x18]
	ldr r2, [sp, #0x03C]
	ands r2, r3
	strh r2, [r5, #0x12]
	ldr r2, [sp, #0x040]
	ands r2, r0
	strh r2, [r5, #0x14]
	ldr r0, _081021E0 @ =0xFFFFFB2E
	cmp r6, r0
	bne _081021A6
	ldr r6, [sp, #0x034]
	subs r6, #0x08
_0810219E:
	asrs r7, r7, #0x04
	subs r6, #0x08
	cmp r7, #0x00
	bne _0810219E
_081021A6:
	ldr r1, _081021D8 @ =0x000001FF
	adds r0, r1, #0x0
	ands r6, r0
	movs r1, #0x00
	strh r6, [r5, #0x16]
	ldr r0, _081021D0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r0, r0, r2
	strh r1, [r0, #0x00]
	adds r0, r5, #0x0
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081021D0: .4byte 0x03000FD8
_081021D4: .4byte sub_81021E4
_081021D8: .4byte 0x000001FF
_081021DC: .4byte 0xFFFFF000
_081021E0: .4byte 0xFFFFFB2E
	thumb_func_start sub_81021E4
sub_81021E4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x024
	adds r6, r0, #0x0
	ldr r2, [r6, #0x08]
	ldr r5, [r6, #0x0C]
	movs r1, #0x16
	ldsh r0, [r5, r1]
	mov r10, r0
	ldr r3, [r5, #0x04]
	str r3, [sp, #0x000]
	ldr r0, [r5, #0x08]
	str r0, [sp, #0x004]
	ldr r7, [r5, #0x0C]
	ldrh r0, [r5, #0x10]
	ldr r1, _08102224 @ =0x00000FFF
	adds r3, r1, #0x0
	ands r3, r0
	str r3, [sp, #0x008]
	ldrh r0, [r6, #0x10]
	ands r1, r0
	str r1, [sp, #0x00C]
	movs r3, #0x18
	ldsh r1, [r6, r3]
	cmp r1, #0x00
	ble _08102228
	adds r0, r1, #0x0
	b _08102236
	.byte 0x00, 0x00
_08102224: .4byte 0x00000FFF
_08102228:
	movs r0, #0x02
	negs r0, r0
	ldr r3, _081022D8 @ =0x00999999
	mov r8, r3
	cmp r1, r0
	bne _08102238
	ldr r0, _081022DC @ =0x00009999
_08102236:
	mov r8, r0
_08102238:
	movs r1, #0x12
	ldsh r3, [r5, r1]
	movs r0, #0x14
	ldsh r4, [r5, r0]
	ldrh r0, [r5, #0x1A]
	lsls r0, r0, #0x14
	lsrs r0, r0, #0x14
	str r0, [sp, #0x010]
	movs r0, #0x18
	ldsh r1, [r5, r0]
	str r1, [sp, #0x014]
	movs r0, #0x12
	ldsh r1, [r6, r0]
	str r1, [sp, #0x018]
	movs r0, #0x14
	ldsh r1, [r6, r0]
	str r1, [sp, #0x01C]
	movs r0, #0x16
	ldsh r1, [r6, r0]
	str r1, [sp, #0x020]
	movs r0, #0x10
	ldsh r1, [r2, r0]
	mov r9, r1
	adds r0, r3, r4
	cmp r9, r0
	blt _0810226E
	b _08102390
_0810226E:
	cmp r3, r9
	bge _081022BC
	ldr r2, _081022E0 @ =0x03001038
	ldr r0, _081022E4 @ =0x0819832C
	ldr r1, _081022E8 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	mov r1, r9
	subs r0, r1, r3
	mov r3, r10
	muls r3, r0
	adds r0, r3, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	adds r4, r0, #0x0
	mov r1, r10
	subs r0, r1, r4
	bl sub_8083F88
	str r0, [sp, #0x000]
	ldr r2, [sp, #0x004]
	adds r0, r2, r4
	bl sub_8083F88
	adds r7, r0, #0x0
	cmp r7, r8
	ble _081022AA
	mov r7, r8
_081022AA:
	ldr r0, _081022EC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0xB5
	lsls r3, r3, #0x02
	adds r1, r0, r3
	ldrh r0, [r1, #0x00]
	cmp r0, r4
	beq _081022BC
	strh r4, [r1, #0x00]
_081022BC:
	ldr r0, [sp, #0x008]
	cmp r9, r0
	bge _081022F0
	ldrh r3, [r5, #0x10]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x1C
	movs r0, #0x01
	ands r3, r0
	ldr r0, [sp, #0x000]
	ldr r1, [sp, #0x010]
	ldr r2, [sp, #0x014]
	bl sub_810D274
	b _08102304
_081022D8: .4byte 0x00999999
_081022DC: .4byte 0x00009999
_081022E0: .4byte 0x03001038
_081022E4: .4byte 0x0819832C
_081022E8: .4byte 0x08198220
_081022EC: .4byte 0x03000FD8
_081022F0:
	ldrh r3, [r5, #0x10]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x1C
	movs r0, #0x01
	ands r3, r0
	ldr r0, [sp, #0x000]
	ldr r1, [sp, #0x010]
	ldr r2, [sp, #0x014]
	bl sub_810D34C
_08102304:
	ldr r1, [sp, #0x00C]
	cmp r9, r1
	bge _08102320
	ldrh r3, [r6, #0x10]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x1C
	movs r0, #0x01
	ands r3, r0
	adds r0, r7, #0x0
	ldr r1, [sp, #0x018]
	ldr r2, [sp, #0x01C]
	bl sub_810D2E0
	b _08102334
_08102320:
	ldrh r3, [r6, #0x10]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x1C
	movs r0, #0x01
	ands r3, r0
	adds r0, r7, #0x0
	ldr r1, [sp, #0x018]
	ldr r2, [sp, #0x01C]
	bl sub_810D3B8
_08102334:
	ldr r2, [sp, #0x008]
	cmp r9, r2
	bge _08102360
	ldr r1, [sp, #0x014]
	adds r1, #0x06
	movs r0, #0xFF
	ands r1, r0
	ldr r2, _08102358 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r2, r2, r3
	ldr r0, [r2, #0x00]
	strh r1, [r0, #0x00]
	mov r1, sp
	ldrh r1, [r1, #0x20]
	strh r1, [r0, #0x02]
	ldr r3, _0810235C @ =0x0000C0D4
	b _0810237C
_08102358: .4byte 0x0300034C
_0810235C: .4byte 0x0000C0D4
_08102360:
	ldr r1, [sp, #0x014]
	adds r1, #0x06
	movs r0, #0xFF
	ands r1, r0
	ldr r2, _08102388 @ =0x0300034C
	movs r0, #0x88
	lsls r0, r0, #0x04
	adds r2, r2, r0
	ldr r0, [r2, #0x00]
	strh r1, [r0, #0x00]
	mov r1, sp
	ldrh r1, [r1, #0x20]
	strh r1, [r0, #0x02]
	ldr r3, _0810238C @ =0x0000B0D4
_0810237C:
	adds r1, r3, #0x0
	strh r1, [r0, #0x04]
	adds r0, #0x08
	str r0, [r2, #0x00]
	b _081023B2
	.byte 0x00, 0x00
_08102388: .4byte 0x0300034C
_0810238C: .4byte 0x0000B0D4
_08102390:
	adds r0, r5, #0x0
	bl sub_807FA94
	ldr r0, [sp, #0x004]
	add r0, r10
	bl sub_8083F88
	adds r7, r0, #0x0
	cmp r7, r8
	ble _081023A6
	mov r7, r8
_081023A6:
	str r7, [r6, #0x0C]
	ldr r1, _081023C4 @ =0x08106BED
	str r1, [r6, #0x04]
	adds r0, r6, #0x0
	bl _call_via_r1
_081023B2:
	add sp, #0x024
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081023C4: .4byte sub_8106BEC
	thumb_func_start sub_81023C8
sub_81023C8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	str r0, [sp, #0x024]
	movs r7, #0x00
	ldr r1, _08102428 @ =0x03000FD8
	ldr r2, [r1, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r3, [r0, #0x00]
	adds r5, r1, #0x0
	cmp r3, #0x00
	bne _081023EA
	b _08102544
_081023EA:
	subs r0, #0x04
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r4, #0x06
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	beq _08102400
	b _08102538
_08102400:
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	beq _08102410
	b _08102538
_08102410:
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08102430
	ldr r0, _0810242C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	b _08102436
_08102428: .4byte 0x03000FD8
_0810242C: .4byte 0x03000FF4
_08102430:
	ldr r0, _08102494 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
_08102436:
	lsls r0, r0, #0x08
	lsrs r3, r0, #0x08
	ldr r4, _08102498 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrh r1, [r0, #0x16]
	movs r5, #0x01
	negs r5, r5
	movs r0, #0x00
	str r0, [sp, #0x000]
	movs r0, #0x5A
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r0, #0x14
	str r0, [sp, #0x00C]
	movs r2, #0x6C
	str r2, [sp, #0x010]
	movs r0, #0x2A
	str r0, [sp, #0x014]
	str r2, [sp, #0x018]
	movs r0, #0x40
	str r0, [sp, #0x01C]
	ldr r0, _0810249C @ =0xFFFFFB2E
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	adds r2, r3, #0x0
	adds r3, r5, #0x0
	bl sub_8102108
	ldr r2, [r4, #0x00]
	lsls r3, r7, #0x02
	movs r4, #0xE0
	lsls r4, r4, #0x02
	adds r1, r2, r4
	adds r1, r1, r3
	str r0, [r1, #0x00]
	adds r7, #0x01
	adds r2, #0x84
	ldr r0, [r2, #0x00]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, r5
	bne _081024A0
	ldr r0, _08102494 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	b _081024A6
_08102494: .4byte 0x03000FF4
_08102498: .4byte 0x03000FD8
_0810249C: .4byte 0xFFFFFB2E
_081024A0:
	ldr r0, _0810252C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
_081024A6:
	lsls r0, r0, #0x08
	lsrs r2, r0, #0x08
	ldr r5, _08102530 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldrh r1, [r0, #0x16]
	movs r3, #0x01
	negs r3, r3
	movs r4, #0x00
	str r4, [sp, #0x000]
	movs r4, #0x5A
	str r4, [sp, #0x004]
	str r4, [sp, #0x008]
	movs r0, #0x14
	mov r8, r0
	str r0, [sp, #0x00C]
	movs r0, #0x6C
	str r0, [sp, #0x010]
	str r4, [sp, #0x014]
	str r0, [sp, #0x018]
	movs r0, #0x70
	mov r10, r0
	str r0, [sp, #0x01C]
	ldr r0, _08102534 @ =0xFFFFFB2E
	mov r9, r0
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	bl sub_8102108
	ldr r3, [r5, #0x00]
	lsls r2, r7, #0x02
	movs r6, #0xE0
	lsls r6, r6, #0x02
	adds r1, r3, r6
	adds r1, r1, r2
	str r0, [r1, #0x00]
	adds r7, #0x01
	ldrh r1, [r3, #0x18]
	ldr r0, _0810252C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	adds r0, #0x88
	ldrh r2, [r0, #0x00]
	movs r3, #0x02
	negs r3, r3
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r4, [sp, #0x004]
	str r4, [sp, #0x008]
	mov r4, r8
	str r4, [sp, #0x00C]
	movs r0, #0xA4
	str r0, [sp, #0x010]
	movs r0, #0x6E
	str r0, [sp, #0x014]
	movs r0, #0xCC
	str r0, [sp, #0x018]
	mov r0, r10
	str r0, [sp, #0x01C]
	mov r4, r9
	str r4, [sp, #0x020]
	ldr r0, [sp, #0x024]
	bl sub_8102108
	ldr r1, [r5, #0x00]
	lsls r2, r7, #0x02
	adds r1, r1, r6
	b _081026AE
	.byte 0x00, 0x00
_0810252C: .4byte 0x03000FF4
_08102530: .4byte 0x03000FD8
_08102534: .4byte 0xFFFFFB2E
_08102538:
	ldr r1, [r5, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x84
	ldr r3, [r0, #0x00]
	cmp r3, #0x00
	bne _0810259C
_08102544:
	ldr r0, [r5, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08102564
	ldr r0, _08102560 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	b _0810256A
_08102560: .4byte 0x03000FF4
_08102564:
	ldr r0, _08102594 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
_0810256A:
	lsls r0, r0, #0x08
	lsrs r5, r0, #0x08
	ldr r4, _08102598 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrh r1, [r0, #0x16]
	movs r3, #0x01
	negs r3, r3
	movs r0, #0x00
	str r0, [sp, #0x000]
	movs r0, #0x28
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r0, #0x14
	str r0, [sp, #0x00C]
	movs r2, #0x6C
	str r2, [sp, #0x010]
	movs r0, #0x2A
	str r0, [sp, #0x014]
	str r2, [sp, #0x018]
	movs r0, #0x40
	b _0810264C
_08102594: .4byte 0x03000FF4
_08102598: .4byte 0x03000FD8
_0810259C:
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08102604
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r4, #0x00
	ldsh r1, [r0, r4]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _081025CC
	ldr r0, _081025C8 @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	b _081025D2
_081025C8: .4byte 0x03000FF4
_081025CC:
	ldr r0, _081025FC @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
_081025D2:
	lsls r0, r0, #0x08
	lsrs r5, r0, #0x08
	ldr r4, _08102600 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrh r1, [r0, #0x16]
	movs r3, #0x01
	negs r3, r3
	movs r0, #0x00
	str r0, [sp, #0x000]
	movs r0, #0x5A
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r0, #0x14
	str r0, [sp, #0x00C]
	movs r2, #0x6C
	str r2, [sp, #0x010]
	movs r0, #0x2A
	str r0, [sp, #0x014]
	str r2, [sp, #0x018]
	movs r0, #0x40
	b _0810264C
_081025FC: .4byte 0x03000FF4
_08102600: .4byte 0x03000FD8
_08102604:
	adds r0, r3, #0x0
	adds r0, #0xEC
	movs r4, #0x00
	ldsh r1, [r0, r4]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08102620
	ldr r0, _0810261C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x04]
	b _08102626
_0810261C: .4byte 0x03000FF4
_08102620:
	ldr r0, _081026CC @ =0x03000FF4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
_08102626:
	lsls r0, r0, #0x08
	lsrs r5, r0, #0x08
	ldr r4, _081026D0 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrh r1, [r0, #0x16]
	movs r3, #0x01
	negs r3, r3
	movs r0, #0x00
	str r0, [sp, #0x000]
	movs r2, #0x5A
	str r2, [sp, #0x004]
	str r2, [sp, #0x008]
	movs r0, #0x14
	str r0, [sp, #0x00C]
	movs r0, #0x6C
	str r0, [sp, #0x010]
	str r2, [sp, #0x014]
	str r0, [sp, #0x018]
	movs r0, #0x70
_0810264C:
	str r0, [sp, #0x01C]
	ldr r0, _081026D4 @ =0xFFFFFB2E
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	adds r2, r5, #0x0
	bl sub_8102108
	ldr r1, [r4, #0x00]
	lsls r2, r7, #0x02
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r1, r1, r3
	adds r1, r1, r2
	str r0, [r1, #0x00]
	adds r7, #0x01
	ldr r4, _081026D0 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	ldrh r1, [r0, #0x18]
	ldr r0, _081026CC @ =0x03000FF4
	ldr r0, [r0, #0x00]
	adds r0, #0x88
	ldrh r2, [r0, #0x00]
	movs r3, #0x02
	negs r3, r3
	movs r0, #0x00
	str r0, [sp, #0x000]
	movs r0, #0x3C
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r0, #0x14
	str r0, [sp, #0x00C]
	movs r0, #0xA4
	str r0, [sp, #0x010]
	movs r0, #0x6E
	str r0, [sp, #0x014]
	movs r0, #0xCC
	str r0, [sp, #0x018]
	movs r0, #0x70
	str r0, [sp, #0x01C]
	ldr r0, _081026D4 @ =0xFFFFFB2E
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	bl sub_8102108
	ldr r1, [r4, #0x00]
	lsls r2, r7, #0x02
	movs r4, #0xE0
	lsls r4, r4, #0x02
	adds r1, r1, r4
_081026AE:
	adds r1, r1, r2
	str r0, [r1, #0x00]
	movs r0, #0x00
	ldr r1, [sp, #0x024]
	strh r0, [r1, #0x10]
	ldr r0, _081026D8 @ =0x08102789
	str r0, [r1, #0x04]
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081026CC: .4byte 0x03000FF4
_081026D0: .4byte 0x03000FD8
_081026D4: .4byte 0xFFFFFB2E
_081026D8: .4byte sub_8102788
	thumb_func_start sub_81026DC
sub_81026DC:
	push {r4, lr}
	adds r4, r0, #0x0
	cmp r4, #0x00
	beq _0810277E
	adds r2, r4, #0x0
	adds r2, #0x7E
	ldrb r1, [r2, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _0810277E
	ldr r0, _08102740 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x08]
	lsls r1, r0, #0x1C
	lsrs r0, r1, #0x1C
	movs r3, #0x03
	ands r3, r0
	cmp r3, #0x00
	bne _08102710
	lsrs r3, r1, #0x1E
	movs r0, #0x03
	ands r3, r0
	cmp r3, #0x00
	bne _08102710
	movs r3, #0x01
_08102710:
	cmp r4, #0x00
	beq _0810276E
	ldrb r1, [r2, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _0810276E
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08102748
	adds r0, r4, #0x0
	adds r0, #0x08
	adds r1, r3, #0x0
	ldr r2, _08102744 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _08102756
	.byte 0x00, 0x00
_08102740: .4byte 0x03000FD8
_08102744: .4byte 0x00002003
_08102748:
	adds r0, r4, #0x0
	adds r0, #0x08
	adds r1, r3, #0x0
	ldr r2, _08102784 @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_08102756:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_0810276E:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
_0810277E:
	pop {r4}
	pop {r0}
	bx r0
_08102784: .4byte 0x00002050
	thumb_func_start sub_8102788
sub_8102788:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x010
	adds r6, r0, #0x0
	ldr r5, _081028A8 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810279E
	b _081028B4
_0810279E:
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r4, #0x06
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08102800
	movs r1, #0x10
	ldsh r0, [r6, r1]
	cmp r0, #0x5A
	bne _08102800
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x79
	bl MusicPlayerPlaySfx
	ldr r0, [r5, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	bl sub_81026DC
	ldr r0, [r5, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r4, [sp, #0x004]
	ldr r1, _081028AC @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _081028B0 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_08102800:
	ldr r4, _081028A8 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r5, #0x06
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08102860
	movs r3, #0x10
	ldsh r0, [r6, r3]
	cmp r0, #0x5A
	beq _08102822
	b _0810297C
_08102822:
	adds r0, r2, #0x0
	bl sub_81026DC
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r1, _081028AC @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _081028B0 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r2, r2, r3
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x0B
	bl sub_8084F28
_08102860:
	movs r1, #0x10
	ldsh r0, [r6, r1]
	cmp r0, #0x5A
	beq _0810286A
	b _0810297C
_0810286A:
	ldr r0, [r4, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x04
	str r1, [sp, #0x004]
	ldr r1, _081028AC @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _081028B0 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r2, r2, r1
	movs r3, #0x87
	lsls r3, r3, #0x02
	adds r2, r2, r3
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x15
	movs r3, #0x0D
	bl sub_8084F28
	b _0810297C
	.byte 0x00, 0x00
_081028A8: .4byte 0x03000FD8
_081028AC: .4byte 0x084FB588
_081028B0: .4byte 0x089F808C
_081028B4:
	movs r1, #0x10
	ldsh r0, [r6, r1]
	cmp r0, #0x28
	bne _08102938
	movs r4, #0x01
	negs r4, r4
	movs r0, #0x79
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
	ldr r0, [r5, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	bl sub_81026DC
	ldr r0, [r5, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, r4
	bne _081028FC
	ldr r0, _081028F4 @ =0x084FB588
	adds r0, #0x40
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r1, _081028F8 @ =0x089F808C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _08102910
	.byte 0x00, 0x00
_081028F4: .4byte 0x084FB588
_081028F8: .4byte 0x089F808C
_081028FC:
	ldr r0, _08102AA0 @ =0x084FB588
	adds r0, #0x40
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r1, _08102AA4 @ =0x089F808C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r1, r1, r3
_08102910:
	adds r2, r0, r1
	ldr r0, _08102AA8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x06
	str r1, [sp, #0x004]
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_08102938:
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x3C
	bne _0810297C
	ldr r0, _08102AA8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x04
	str r1, [sp, #0x004]
	ldr r1, _08102AA0 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08102AA4 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r2, r2, r1
	movs r1, #0x87
	lsls r1, r1, #0x02
	adds r2, r2, r1
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x15
	movs r3, #0x0D
	bl sub_8084F28
_0810297C:
	ldrh r3, [r6, #0x10]
	movs r0, #0x10
	ldsh r2, [r6, r0]
	cmp r2, #0x6D
	ble _08102988
	b _08102B86
_08102988:
	ldr r0, _08102AAC @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08102996
	b _08102B80
_08102996:
	ldr r4, _08102AA8 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _081029A6
	b _08102AB0
_081029A6:
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r3, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r5, #0x06
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _081029F8
	cmp r2, #0x59
	bgt _081029F8
	adds r0, r3, #0x0
	bl sub_81026DC
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r1, _08102AA0 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08102AA4 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_081029F8:
	ldr r4, _08102AA8 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r5, #0x06
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08102A58
	movs r3, #0x10
	ldsh r0, [r6, r3]
	cmp r0, #0x59
	ble _08102A1A
	b _08102B6C
_08102A1A:
	adds r0, r2, #0x0
	bl sub_81026DC
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r1, _08102AA0 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08102AA4 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r2, r2, r3
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x0B
	bl sub_8084F28
_08102A58:
	movs r1, #0x10
	ldsh r0, [r6, r1]
	cmp r0, #0x59
	ble _08102A62
	b _08102B6C
_08102A62:
	ldr r0, [r4, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x04
	str r1, [sp, #0x004]
	ldr r1, _08102AA0 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08102AA4 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r2, r2, r1
	movs r3, #0x87
	lsls r3, r3, #0x02
	adds r2, r2, r3
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x15
	movs r3, #0x0D
	bl sub_8084F28
	b _08102B6C
	.byte 0x00, 0x00
_08102AA0: .4byte 0x084FB588
_08102AA4: .4byte 0x089F808C
_08102AA8: .4byte 0x03000FD8
_08102AAC: .4byte 0x0300034C
_08102AB0:
	cmp r2, #0x27
	bgt _08102B28
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	bl sub_81026DC
	ldr r0, [r4, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08102AEC
	ldr r0, _08102AE4 @ =0x084FB588
	adds r0, #0x40
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r1, _08102AE8 @ =0x089F808C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _08102B00
	.byte 0x00, 0x00
_08102AE4: .4byte 0x084FB588
_08102AE8: .4byte 0x089F808C
_08102AEC:
	ldr r0, _08102B74 @ =0x084FB588
	adds r0, #0x40
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r1, _08102B78 @ =0x089F808C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r1, r1, r3
_08102B00:
	adds r2, r0, r1
	ldr r0, _08102B7C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x06
	str r1, [sp, #0x004]
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x07
	movs r3, #0x05
	bl sub_8084F28
_08102B28:
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x3B
	bgt _08102B6C
	ldr r0, _08102B7C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	movs r1, #0x07
	str r1, [sp, #0x000]
	movs r1, #0x04
	str r1, [sp, #0x004]
	ldr r1, _08102B74 @ =0x084FB588
	adds r1, #0x40
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08102B78 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r2, r2, r1
	movs r1, #0x87
	lsls r1, r1, #0x02
	adds r2, r2, r1
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x15
	movs r3, #0x0D
	bl sub_8084F28
_08102B6C:
	movs r0, #0x6E
	strh r0, [r6, #0x10]
	b _08102C7E
	.byte 0x00, 0x00
_08102B74: .4byte 0x084FB588
_08102B78: .4byte 0x089F808C
_08102B7C: .4byte 0x03000FD8
_08102B80:
	adds r0, r3, #0x1
	strh r0, [r6, #0x10]
	b _08102C7E
_08102B86:
	movs r0, #0x79
	bl MusicPlayerStopSfx
	ldr r0, _08102C88 @ =0x0300034C
	ldrh r0, [r0, #0x3E]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	bne _08102C7E
	ldr r4, _08102C8C @ =0x03000FF4
	ldr r0, [r4, #0x00]
	adds r2, r0, #0x0
	adds r2, #0x88
	ldr r1, _08102C90 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldrh r0, [r0, #0x18]
	ldrh r3, [r2, #0x00]
	adds r0, r0, r3
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldr r3, _08102C94 @ =0x0000270F
	adds r5, r1, #0x0
	cmp r0, r3
	bls _08102BBC
	strh r3, [r2, #0x00]
_08102BBC:
	ldr r0, _08102C98 @ =0x08102CA5
	mov r12, r0
	adds r7, r4, #0x0
	ldr r4, [r5, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _08102C1C
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08102C1C
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r0, r0
	lsls r1, r0, #0x04
	subs r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, [r7, #0x00]
	adds r3, r0, r1
	ldr r2, [r3, #0x04]
	lsls r0, r2, #0x08
	lsrs r0, r0, #0x08
	ldrh r4, [r4, #0x16]
	adds r0, r0, r4
	ldr r1, _08102C9C @ =0x00FFFFFF
	ands r0, r1
	movs r4, #0xFF
	lsls r4, r4, #0x18
	adds r1, r4, #0x0
	ands r1, r2
	orrs r1, r0
	str r1, [r3, #0x04]
	lsls r0, r1, #0x08
	lsrs r0, r0, #0x08
	ldr r2, _08102CA0 @ =0x000F423F
	cmp r0, r2
	bls _08102C1C
	adds r0, r4, #0x0
	ands r0, r1
	orrs r0, r2
	str r0, [r3, #0x04]
_08102C1C:
	ldr r4, [r5, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _08102C76
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08102C76
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	mvns r0, r0
	lsls r1, r0, #0x04
	subs r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, [r7, #0x00]
	adds r3, r0, r1
	ldr r2, [r3, #0x04]
	lsls r0, r2, #0x08
	lsrs r0, r0, #0x08
	ldrh r4, [r4, #0x16]
	adds r0, r0, r4
	ldr r1, _08102C9C @ =0x00FFFFFF
	ands r0, r1
	movs r4, #0xFF
	lsls r4, r4, #0x18
	adds r1, r4, #0x0
	ands r1, r2
	orrs r1, r0
	str r1, [r3, #0x04]
	lsls r0, r1, #0x08
	lsrs r0, r0, #0x08
	ldr r2, _08102CA0 @ =0x000F423F
	cmp r0, r2
	bls _08102C76
	adds r0, r4, #0x0
	ands r0, r1
	orrs r0, r2
	str r0, [r3, #0x04]
_08102C76:
	movs r0, #0x00
	strh r0, [r6, #0x10]
	mov r3, r12
	str r3, [r6, #0x04]
_08102C7E:
	add sp, #0x010
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08102C88: .4byte 0x0300034C
_08102C8C: .4byte 0x03000FF4
_08102C90: .4byte 0x03000FD8
_08102C94: .4byte 0x0000270F
_08102C98: .4byte sub_8102CA4
_08102C9C: .4byte 0x00FFFFFF
_08102CA0: .4byte 0x000F423F
	thumb_func_start sub_8102CA4
sub_8102CA4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	str r0, [sp, #0x008]
	movs r4, #0x00
	ldr r7, _08102E7C @ =0x03000FD8
	mov r8, r4
_08102CB8:
	ldr r5, [r7, #0x00]
	lsls r1, r4, #0x02
	adds r0, r5, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	cmp r0, #0x00
	bne _08102CCC
	b _08102E8C
_08102CCC:
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r0, r0
	mov r9, r0
	ldr r1, _08102E80 @ =0x03000FF4
	lsls r0, r0, #0x04
	mov r2, r9
	subs r0, r0, r2
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x00]
	adds r3, r1, r0
	adds r0, r3, #0x0
	adds r0, #0x30
	ldrb r1, [r0, #0x00]
	cmp r1, #0x62
	ble _08102CF0
	b _08102E8C
_08102CF0:
	lsls r2, r2, #0x03
	add r2, r9
	lsls r0, r2, #0x05
	adds r2, r2, r0
	lsls r2, r2, #0x02
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x02
	ldr r1, _08102E84 @ =0x083BAEAC
	adds r0, r0, r1
	adds r2, r2, r0
	subs r2, #0x0C
	ldr r1, [r3, #0x04]
	lsls r1, r1, #0x08
	lsrs r1, r1, #0x08
	ldrh r3, [r2, #0x06]
	ldrb r0, [r2, #0x08]
	lsls r0, r0, #0x10
	orrs r0, r3
	cmp r1, r0
	bcs _08102D1C
	b _08102E8C
_08102D1C:
	movs r6, #0x94
	lsls r6, r6, #0x02
	adds r0, r5, r6
	ldr r0, [r0, #0x00]
	movs r5, #0x1E
	str r5, [sp, #0x000]
	movs r4, #0x14
	str r4, [sp, #0x004]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084E98
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	str r5, [sp, #0x000]
	str r4, [sp, #0x004]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084E98
	ldr r0, [r7, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08102D68
	bl sub_807FB34
	ldr r0, [r7, #0x00]
	movs r2, #0xDA
	lsls r2, r2, #0x02
	adds r0, r0, r2
	mov r1, r8
	str r1, [r0, #0x00]
_08102D68:
	ldr r0, [r7, #0x00]
	movs r2, #0xDB
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08102D86
	bl sub_807FB34
	ldr r0, [r7, #0x00]
	movs r1, #0xDB
	lsls r1, r1, #0x02
	adds r0, r0, r1
	mov r2, r8
	str r2, [r0, #0x00]
_08102D86:
	ldr r0, [r7, #0x00]
	movs r1, #0xDC
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102D9A
	mov r2, r8
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102D9A:
	ldr r0, [r7, #0x00]
	movs r1, #0xDF
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08102DB8
	bl sub_807C298
	ldr r0, [r7, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x02
	adds r0, r0, r2
	mov r1, r8
	str r1, [r0, #0x00]
_08102DB8:
	ldr r0, [r7, #0x00]
	movs r2, #0xDE
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08102DD6
	bl sub_807C298
	ldr r0, [r7, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x02
	adds r0, r0, r1
	mov r2, r8
	str r2, [r0, #0x00]
_08102DD6:
	ldr r0, [r7, #0x00]
	movs r1, #0xDD
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102DEA
	mov r2, r8
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102DEA:
	movs r4, #0x00
	mov r0, r10
	ldr r5, [r0, #0x10]
	ldr r6, _08102E88 @ =0x08102EB1
	ldr r3, _08102E7C @ =0x03000FD8
	movs r2, #0x00
	ldr r0, [r3, #0x00]
	movs r1, #0xE0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E08
	str r4, [r1, #0x04]
	str r4, [r0, #0x00]
_08102E08:
	ldr r0, [r3, #0x00]
	movs r1, #0xE1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E1A
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102E1A:
	ldr r0, [r3, #0x00]
	movs r1, #0xE2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E2C
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102E2C:
	ldr r0, [r3, #0x00]
	movs r1, #0xE3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E3E
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102E3E:
	ldr r0, [r3, #0x00]
	movs r1, #0xE4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E50
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102E50:
	ldr r0, [r3, #0x00]
	movs r1, #0xE5
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08102E62
	str r2, [r1, #0x04]
	str r2, [r0, #0x00]
_08102E62:
	ldrb r0, [r5, #0x12]
	movs r2, #0x11
	negs r2, r2
	adds r1, r2, #0x0
	ands r0, r1
	strb r0, [r5, #0x12]
	mov r1, r9
	ldr r0, [sp, #0x008]
	strh r1, [r0, #0x12]
	mov r2, r10
	str r2, [r0, #0x0C]
	str r6, [r0, #0x04]
	b _08102E9A
_08102E7C: .4byte 0x03000FD8
_08102E80: .4byte 0x03000FF4
_08102E84: .4byte 0x083BAEAC
_08102E88: .4byte sub_8102EB0
_08102E8C:
	adds r4, #0x01
	cmp r4, #0x01
	bgt _08102E94
	b _08102CB8
_08102E94:
	ldr r0, _08102EAC @ =0x081054D5
	ldr r1, [sp, #0x008]
	str r0, [r1, #0x04]
_08102E9A:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08102EAC: .4byte sub_81054D4
	thumb_func_start sub_8102EB0
sub_8102EB0:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x008
	adds r6, r0, #0x0
	ldr r4, _08102F38 @ =0x00007003
	adds r0, r4, #0x0
	bl sub_8082AAC
	adds r0, r4, #0x0
	bl sub_8082A6C
	adds r4, #0x01
	adds r0, r4, #0x0
	bl sub_8082AAC
	adds r0, r4, #0x0
	bl sub_8082A6C
	ldr r0, _08102F3C @ =0x084FB588
	mov r8, r0
	ldrh r0, [r0, #0x02]
	lsls r0, r0, #0x02
	ldr r5, _08102F40 @ =0x089F808C
	adds r0, r0, r5
	ldr r1, [r0, #0x00]
	adds r1, r1, r5
	ldr r2, _08102F44 @ =0x06008000
	movs r3, #0x92
	lsls r3, r3, #0x04
	movs r4, #0x00
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	movs r0, #0x02
	bl sub_80827F0
	ldr r0, _08102F48 @ =0x0300034C
	movs r1, #0x8C
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	adds r0, #0x02
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x00]
	adds r1, r1, r5
	ldr r2, _08102F4C @ =0x06008920
	movs r3, #0xA4
	lsls r3, r3, #0x03
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	movs r0, #0x02
	bl sub_80827F0
	strh r4, [r6, #0x10]
	movs r0, #0x03
	strh r0, [r6, #0x18]
	ldr r0, _08102F50 @ =0x08106BB1
	str r0, [r6, #0x04]
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08102F38: .4byte 0x00007003
_08102F3C: .4byte 0x084FB588
_08102F40: .4byte 0x089F808C
_08102F44: .4byte 0x06008000
_08102F48: .4byte 0x0300034C
_08102F4C: .4byte 0x06008920
_08102F50: .4byte sub_8106BB0
	thumb_func_start sub_8102F54
sub_8102F54:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	str r0, [sp, #0x020]
	ldr r7, [r0, #0x0C]
	movs r1, #0x12
	ldsh r0, [r0, r1]
	str r0, [sp, #0x024]
	ldr r6, _08103084 @ =0x03000FD8
	ldr r0, [r6, #0x00]
	movs r4, #0x93
	lsls r4, r4, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	adds r5, r0, #0x0
	lsls r5, r5, #0x10
	asrs r5, r5, #0x08
	movs r2, #0xF0
	lsls r2, r2, #0x07
	adds r5, r5, r2
	ldr r0, [r7, #0x18]
	subs r5, r5, r0
	ldr r0, [r6, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	adds r4, r0, #0x0
	lsls r4, r4, #0x10
	asrs r4, r4, #0x08
	movs r3, #0xA0
	lsls r3, r3, #0x08
	adds r4, r4, r3
	ldr r0, [r7, #0x1C]
	subs r4, r4, r0
	ldr r0, [r7, #0x20]
	movs r6, #0xE0
	lsls r6, r6, #0x06
	subs r6, r6, r0
	movs r0, #0x1A
	add r0, sp
	mov r8, r0
	add r1, sp, #0x01C
	mov r9, r1
	str r4, [sp, #0x000]
	str r6, [sp, #0x004]
	movs r2, #0xF0
	lsls r2, r2, #0x05
	adds r0, r6, r2
	str r0, [sp, #0x008]
	movs r0, #0xA0
	lsls r0, r0, #0x04
	str r0, [sp, #0x00C]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x010]
	movs r0, #0x00
	str r0, [sp, #0x014]
	add r0, sp, #0x018
	mov r1, r8
	mov r2, r9
	adds r3, r5, #0x0
	bl sub_808552C
	adds r1, r7, #0x0
	adds r1, #0xA4
	str r0, [r1, #0x00]
	add r0, sp, #0x018
	ldrh r0, [r0, #0x00]
	adds r1, #0x12
	strh r0, [r1, #0x00]
	mov r3, r8
	ldrh r1, [r3, #0x00]
	adds r0, r7, #0x0
	adds r0, #0xB8
	strh r1, [r0, #0x00]
	mov r1, r9
	ldrh r0, [r1, #0x00]
	adds r1, r7, #0x0
	adds r1, #0xBA
	strh r0, [r1, #0x00]
	subs r1, #0x2E
	ldr r0, [r7, #0x18]
	adds r5, r5, r0
	str r5, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r7, #0x1C]
	adds r4, r4, r0
	str r4, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r7, #0x20]
	adds r6, r6, r0
	str r6, [r1, #0x00]
	adds r2, r7, #0x0
	adds r2, #0x81
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	strb r0, [r2, #0x1F]
	cmp r7, #0x00
	beq _081030B2
	adds r0, r7, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _081030B2
	adds r0, r7, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _0810308C
	adds r0, r7, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _08103088 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _0810309A
_08103084: .4byte 0x03000FD8
_08103088: .4byte 0x00002003
_0810308C:
	adds r0, r7, #0x0
	adds r0, #0x08
	movs r1, #0x00
	ldr r2, _0810324C @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_0810309A:
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r7, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_081030B2:
	ldr r0, _08103250 @ =0x08103529
	ldr r3, [sp, #0x020]
	str r0, [r3, #0x04]
	ldr r1, _08103254 @ =0x03000FF4
	ldr r2, [sp, #0x024]
	lsls r0, r2, #0x04
	subs r0, r0, r2
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x00]
	adds r1, r1, r0
	mov r12, r1
	mov r0, r12
	adds r0, #0x30
	ldrb r0, [r0, #0x00]
	mov r10, r0
	mov r3, r10
	adds r3, #0x01
	movs r5, #0x00
	movs r7, #0x00
	movs r0, #0x00
	mov r8, r0
	mov r9, r0
	movs r6, #0x00
	movs r4, #0x00
	cmp r6, r3
	bge _081031CC
	ldr r2, _08103258 @ =0x083BAEAC
	ldr r1, [sp, #0x024]
	lsls r0, r1, #0x03
	adds r0, r0, r1
	lsls r1, r0, #0x05
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r0, r2
	negs r1, r3
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x00
	beq _08103158
	cmp r1, #0x03
	bge _08103138
	cmp r1, #0x02
	bge _0810311C
	ldrb r5, [r2, #0x00]
	ldrb r4, [r2, #0x01]
	ldrb r7, [r2, #0x02]
	ldrb r3, [r2, #0x05]
	mov r8, r3
	ldrb r0, [r2, #0x03]
	mov r9, r0
	ldrb r6, [r2, #0x04]
	adds r2, #0x0C
	mov r3, r10
_0810311C:
	ldrb r1, [r2, #0x00]
	adds r5, r5, r1
	ldrb r1, [r2, #0x01]
	adds r4, r4, r1
	ldrb r1, [r2, #0x02]
	adds r7, r7, r1
	ldrb r1, [r2, #0x05]
	add r8, r1
	ldrb r1, [r2, #0x03]
	add r9, r1
	ldrb r0, [r2, #0x04]
	adds r6, r6, r0
	adds r2, #0x0C
	subs r3, #0x01
_08103138:
	ldrb r1, [r2, #0x00]
	adds r5, r5, r1
	ldrb r1, [r2, #0x01]
	adds r4, r4, r1
	ldrb r1, [r2, #0x02]
	adds r7, r7, r1
	ldrb r1, [r2, #0x05]
	add r8, r1
	ldrb r1, [r2, #0x03]
	add r9, r1
	ldrb r0, [r2, #0x04]
	adds r6, r6, r0
	adds r2, #0x0C
	subs r3, #0x01
	cmp r3, #0x00
	beq _081031CC
_08103158:
	ldrb r1, [r2, #0x00]
	adds r5, r5, r1
	ldrb r1, [r2, #0x01]
	adds r4, r4, r1
	ldrb r1, [r2, #0x02]
	adds r7, r7, r1
	ldrb r1, [r2, #0x05]
	add r8, r1
	ldrb r1, [r2, #0x03]
	add r9, r1
	ldrb r0, [r2, #0x04]
	adds r6, r6, r0
	adds r0, r2, #0x0
	adds r0, #0x0C
	ldrb r1, [r2, #0x0C]
	adds r5, r5, r1
	ldrb r1, [r0, #0x01]
	adds r4, r4, r1
	ldrb r1, [r0, #0x02]
	adds r7, r7, r1
	ldrb r1, [r0, #0x05]
	add r8, r1
	ldrb r1, [r0, #0x03]
	add r9, r1
	ldrb r0, [r0, #0x04]
	adds r6, r6, r0
	adds r0, r2, #0x0
	adds r0, #0x18
	ldrb r1, [r2, #0x18]
	adds r5, r5, r1
	ldrb r1, [r0, #0x01]
	adds r4, r4, r1
	ldrb r1, [r0, #0x02]
	adds r7, r7, r1
	ldrb r1, [r0, #0x05]
	add r8, r1
	ldrb r1, [r0, #0x03]
	add r9, r1
	ldrb r0, [r0, #0x04]
	adds r6, r6, r0
	adds r0, r2, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	adds r5, r5, r1
	ldrb r1, [r0, #0x01]
	adds r4, r4, r1
	ldrb r1, [r0, #0x02]
	adds r7, r7, r1
	ldrb r1, [r0, #0x05]
	add r8, r1
	ldrb r1, [r0, #0x03]
	add r9, r1
	ldrb r0, [r0, #0x04]
	adds r6, r6, r0
	adds r2, #0x30
	subs r3, #0x04
	cmp r3, #0x00
	bne _08103158
_081031CC:
	ldr r2, _0810325C @ =0x03000FDC
	ldr r1, [r2, #0x00]
	ldr r3, _08103260 @ =0x00008E28
	adds r0, r1, r3
	strh r5, [r0, #0x00]
	ldr r2, _08103264 @ =0x00008E2A
	adds r0, r1, r2
	strh r4, [r0, #0x00]
	adds r3, #0x04
	adds r0, r1, r3
	strh r7, [r0, #0x00]
	adds r2, #0x04
	adds r0, r1, r2
	mov r3, r8
	strh r3, [r0, #0x00]
	adds r2, #0x02
	adds r0, r1, r2
	mov r3, r9
	strh r3, [r0, #0x00]
	adds r2, #0x02
	adds r0, r1, r2
	strh r6, [r0, #0x00]
	mov r3, r12
	ldrh r2, [r3, #0x10]
	ldr r3, _08103268 @ =0x00008E10
	adds r0, r1, r3
	strh r2, [r0, #0x00]
	mov r0, r12
	ldrh r2, [r0, #0x16]
	adds r3, #0x02
	adds r0, r1, r3
	strh r2, [r0, #0x00]
	mov r0, r12
	ldrh r2, [r0, #0x1A]
	adds r3, #0x02
	adds r0, r1, r3
	strh r2, [r0, #0x00]
	mov r0, r12
	ldrh r2, [r0, #0x22]
	adds r3, #0x02
	adds r0, r1, r3
	strh r2, [r0, #0x00]
	mov r0, r12
	ldrh r2, [r0, #0x1E]
	adds r3, #0x02
	adds r0, r1, r3
	strh r2, [r0, #0x00]
	mov r2, r12
	ldrh r0, [r2, #0x26]
	adds r3, #0x02
	adds r1, r1, r3
	strh r0, [r1, #0x00]
	mov r0, sp
	ldrh r1, [r0, #0x24]
	ldr r0, [sp, #0x020]
	strh r1, [r0, #0x18]
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810324C: .4byte 0x00002050
_08103250: .4byte sub_8103528
_08103254: .4byte 0x03000FF4
_08103258: .4byte 0x083BAEAC
_0810325C: .4byte 0x03000FDC
_08103260: .4byte 0x00008E28
_08103264: .4byte 0x00008E2A
_08103268: .4byte 0x00008E10
	thumb_func_start sub_810326C
sub_810326C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	ldrh r1, [r5, #0x10]
	movs r2, #0x10
	ldsh r0, [r5, r2]
	cmp r0, #0x00
	bne _08103284
	movs r3, #0x16
	ldsh r0, [r5, r3]
	movs r4, #0x12
	ldsh r1, [r5, r4]
	b _08103334
_08103284:
	subs r0, r1, #0x1
	movs r6, #0x00
	strh r0, [r5, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _08103350
	ldr r0, _081032F8 @ =0x03000FD8
	ldr r4, [r0, #0x00]
	ldrb r2, [r4, #0x07]
	lsls r3, r2, #0x1B
	lsrs r1, r3, #0x1B
	subs r1, #0x01
	movs r0, #0x1F
	ands r1, r0
	movs r0, #0x20
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x07]
	lsrs r4, r3, #0x1B
	ldr r3, _081032FC @ =0x0300034C
	ldr r1, _08103300 @ =0x00000888
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x0A
	lsls r1, r4, #0x05
	adds r2, r3, #0x0
	adds r2, #0x80
	adds r1, r1, r2
	adds r0, r0, r1
	ldrh r1, [r0, #0x06]
	movs r1, #0x40
	strh r1, [r0, #0x06]
	ldrh r2, [r0, #0x0E]
	strh r6, [r0, #0x0E]
	ldrh r2, [r0, #0x16]
	strh r6, [r0, #0x16]
	ldrh r2, [r0, #0x1E]
	strh r1, [r0, #0x1E]
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r0, r3, r2
	ldr r2, [r0, #0x00]
	movs r1, #0xC9
	lsls r1, r1, #0x02
	adds r0, r1, #0x0
	strh r0, [r2, #0x08]
	strh r0, [r2, #0x00]
	movs r1, #0x16
	ldsh r0, [r5, r1]
	cmp r0, #0x08
	bgt _08103308
	lsls r0, r4, #0x09
	ldr r4, _08103304 @ =0xFFFF8048
	b _0810330C
	.byte 0x00, 0x00
_081032F8: .4byte 0x03000FD8
_081032FC: .4byte 0x0300034C
_08103300: .4byte 0x00000888
_08103304: .4byte 0xFFFF8048
_08103308:
	lsls r0, r4, #0x09
	ldr r4, _08103344 @ =0xFFFF8058
_0810330C:
	adds r1, r4, #0x0
	orrs r0, r1
	strh r0, [r2, #0x0A]
	strh r0, [r2, #0x02]
	ldr r1, _08103348 @ =0x0000B390
	adds r0, r1, #0x0
	strh r0, [r2, #0x04]
	ldr r4, _0810334C @ =0x0000B3A0
	adds r0, r4, #0x0
	strh r0, [r2, #0x0C]
	movs r0, #0x88
	lsls r0, r0, #0x04
	adds r1, r3, r0
	adds r0, r2, #0x0
	adds r0, #0x10
	str r0, [r1, #0x00]
	movs r1, #0x16
	ldsh r0, [r5, r1]
	movs r2, #0x12
	ldsh r1, [r5, r2]
_08103334:
	adds r1, #0x08
	movs r3, #0x14
	ldsh r2, [r5, r3]
	subs r2, #0x08
	movs r3, #0x00
	bl sub_810D3B8
	b _0810335E
_08103344: .4byte 0xFFFF8058
_08103348: .4byte 0x0000B390
_0810334C: .4byte 0x0000B3A0
_08103350:
	movs r0, #0xC0
	strh r0, [r5, #0x10]
	ldr r1, _08103364 @ =0x08103369
	str r1, [r5, #0x04]
	adds r0, r5, #0x0
	bl _call_via_r1
_0810335E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08103364: .4byte sub_8103368
	thumb_func_start sub_8103368
sub_8103368:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	ldrh r0, [r5, #0x10]
	subs r0, #0x13
	movs r6, #0x00
	strh r0, [r5, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _081033A0
	ldr r0, [r5, #0x08]
	strh r0, [r5, #0x16]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x10
	bne _0810338C
	ldrh r0, [r5, #0x12]
	adds r0, #0x04
	strh r0, [r5, #0x12]
_0810338C:
	strh r6, [r5, #0x10]
	ldr r1, _0810339C @ =0x08106B91
	str r1, [r5, #0x04]
	adds r0, r5, #0x0
	bl _call_via_r1
	b _08103500
	.byte 0x00, 0x00
_0810339C: .4byte sub_8106B90
_081033A0:
	ldr r0, _08103428 @ =0x03000FD8
	ldr r4, [r0, #0x00]
	ldrb r2, [r4, #0x07]
	lsls r3, r2, #0x1B
	lsrs r1, r3, #0x1B
	subs r1, #0x01
	movs r0, #0x1F
	ands r1, r0
	movs r0, #0x20
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x07]
	lsrs r7, r3, #0x1B
	ldr r2, _0810342C @ =0x0300034C
	ldr r1, _08103430 @ =0x00000888
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x0A
	lsls r1, r7, #0x05
	adds r2, #0x80
	adds r1, r1, r2
	adds r0, r0, r1
	ldrh r1, [r5, #0x10]
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r2, r3, #0x0
	subs r1, r2, r1
	ldrh r3, [r0, #0x06]
	strh r1, [r0, #0x06]
	ldrh r1, [r0, #0x0E]
	strh r6, [r0, #0x0E]
	ldrh r1, [r0, #0x16]
	strh r6, [r0, #0x16]
	ldrh r1, [r5, #0x10]
	subs r2, r2, r1
	ldrh r1, [r0, #0x1E]
	strh r2, [r0, #0x1E]
	movs r6, #0x12
	ldsh r4, [r5, r6]
	movs r1, #0x16
	ldsh r0, [r5, r1]
	cmp r0, #0x08
	bgt _08103440
	ldr r2, _08103434 @ =0x03001038
	ldr r0, _08103438 @ =0x0819832C
	ldr r1, _0810343C @ =0x08198220
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	movs r0, #0x68
	subs r0, r0, r4
	movs r2, #0x10
	ldsh r1, [r5, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x80
	lsls r2, r2, #0x01
	subs r2, r2, r1
	lsls r1, r2, #0x01
	adds r1, r1, r2
	lsls r1, r1, #0x08
	bl _call_via_r3
	adds r4, r4, r0
	b _08103474
_08103428: .4byte 0x03000FD8
_0810342C: .4byte 0x0300034C
_08103430: .4byte 0x00000888
_08103434: .4byte 0x03001038
_08103438: .4byte 0x0819832C
_0810343C: .4byte 0x08198220
_08103440:
	ldr r2, _08103508 @ =0x03001038
	ldr r0, _0810350C @ =0x0819832C
	ldr r1, _08103510 @ =0x08198220
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	movs r0, #0x78
	subs r0, r0, r4
	movs r6, #0x10
	ldsh r1, [r5, r6]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x80
	lsls r2, r2, #0x01
	subs r2, r2, r1
	lsls r1, r2, #0x01
	adds r1, r1, r2
	lsls r1, r1, #0x08
	bl _call_via_r3
	adds r4, r4, r0
	movs r1, #0x16
	ldsh r0, [r5, r1]
	cmp r0, #0x09
	bne _08103474
	adds r4, #0x04
_08103474:
	ldr r2, _08103508 @ =0x03001038
	ldr r0, _0810350C @ =0x0819832C
	ldr r1, _08103510 @ =0x08198220
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	movs r2, #0x14
	ldsh r1, [r5, r2]
	movs r0, #0x44
	subs r0, r0, r1
	movs r6, #0x10
	ldsh r1, [r5, r6]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x80
	lsls r2, r2, #0x01
	subs r2, r2, r1
	lsls r1, r2, #0x01
	adds r1, r1, r2
	lsls r1, r1, #0x08
	bl _call_via_r3
	movs r2, #0x14
	ldsh r1, [r5, r2]
	adds r1, r1, r0
	ldr r3, _08103514 @ =0x0300034C
	movs r6, #0x88
	lsls r6, r6, #0x04
	adds r3, r3, r6
	ldr r2, [r3, #0x00]
	subs r1, #0x20
	movs r0, #0xFF
	ands r1, r0
	movs r6, #0xC0
	lsls r6, r6, #0x02
	adds r0, r6, #0x0
	orrs r1, r0
	strh r1, [r2, #0x08]
	strh r1, [r2, #0x00]
	adds r0, r4, #0x0
	subs r0, #0x20
	ldr r4, _08103518 @ =0x000001FF
	adds r1, r4, #0x0
	ands r0, r1
	lsls r1, r7, #0x09
	orrs r0, r1
	ldr r6, _0810351C @ =0xFFFF8000
	adds r1, r6, #0x0
	orrs r0, r1
	strh r0, [r2, #0x0A]
	strh r0, [r2, #0x02]
	ldr r1, _08103520 @ =0x0000B390
	adds r0, r1, #0x0
	strh r0, [r2, #0x04]
	ldr r4, _08103524 @ =0x0000B3A0
	adds r0, r4, #0x0
	strh r0, [r2, #0x0C]
	adds r2, #0x10
	str r2, [r3, #0x00]
	movs r6, #0x16
	ldsh r0, [r5, r6]
	movs r2, #0x12
	ldsh r1, [r5, r2]
	adds r1, #0x08
	movs r3, #0x14
	ldsh r2, [r5, r3]
	subs r2, #0x08
	movs r3, #0x00
	bl sub_810D3B8
_08103500:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08103508: .4byte 0x03001038
_0810350C: .4byte 0x0819832C
_08103510: .4byte 0x08198220
_08103514: .4byte 0x0300034C
_08103518: .4byte 0x000001FF
_0810351C: .4byte 0xFFFF8000
_08103520: .4byte 0x0000B390
_08103524: .4byte 0x0000B3A0
	thumb_func_start sub_8103528
sub_8103528:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	ldr r6, [r0, #0x0C]
	adds r2, r6, #0x0
	adds r2, #0xBA
	adds r0, r6, #0x0
	adds r0, #0xA4
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	adds r0, r6, #0x0
	adds r0, #0xB6
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r6, #0x18]
	adds r0, r0, r1
	str r0, [r6, #0x18]
	adds r0, r6, #0x0
	adds r0, #0xB8
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r6, #0x1C]
	adds r0, r0, r1
	str r0, [r6, #0x1C]
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r6, #0x20]
	adds r1, r0, r1
	str r1, [r6, #0x20]
	movs r3, #0x00
	ldsh r0, [r2, r3]
	cmp r0, #0x00
	ble _08103572
	b _0810369E
_08103572:
	subs r2, #0x26
	ldr r0, [r2, #0x00]
	cmp r0, r1
	bge _0810357C
	b _0810369E
_0810357C:
	adds r0, r6, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	str r0, [r6, #0x18]
	adds r0, r6, #0x0
	adds r0, #0x90
	ldr r0, [r0, #0x00]
	str r0, [r6, #0x1C]
	ldr r0, [r2, #0x00]
	str r0, [r6, #0x20]
	adds r4, r6, #0x0
	adds r4, #0xEC
	cmp r6, #0x00
	beq _081035EE
	adds r0, r6, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _081035EE
	movs r0, #0x00
	ldsh r1, [r4, r0]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _081035C8
	adds r0, r6, #0x0
	adds r0, #0x08
	movs r1, #0x04
	ldr r2, _081035C4 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _081035D6
	.byte 0x00, 0x00
_081035C4: .4byte 0x00002003
_081035C8:
	adds r0, r6, #0x0
	adds r0, #0x08
	movs r1, #0x04
	ldr r2, _081036A8 @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_081035D6:
	ldr r2, [r6, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r6, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_081035EE:
	ldr r2, [r6, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081036AC @ =0x00007003
	movs r1, #0x00
	ldsh r2, [r4, r1]
	mvns r2, r2
	negs r1, r2
	orrs r1, r2
	lsrs r1, r1, #0x1F
	movs r2, #0x00
	movs r3, #0x01
	bl sub_8084338
	adds r5, r0, #0x0
	ldr r7, _081036B0 @ =0x03000FD8
	ldr r0, [r7, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r0, r0, r3
	str r5, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_807BC90
	movs r4, #0x78
	strh r4, [r5, #0x00]
	movs r0, #0x1C
	strh r0, [r5, #0x02]
	ldr r0, _081036B4 @ =0x00007004
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x01
	bl sub_8084338
	adds r5, r0, #0x0
	ldr r0, [r7, #0x00]
	movs r1, #0xDB
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r5, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_807BC90
	strh r4, [r5, #0x00]
	movs r0, #0x40
	strh r0, [r5, #0x02]
	ldrb r0, [r5, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r5, #0x12]
	adds r0, r6, #0x0
	adds r0, #0xF5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r6, r0, #0x0
	ldr r0, [r7, #0x00]
	adds r0, #0x48
	ldr r1, _081036B8 @ =0x0810326D
	bl sub_807FFD8
	adds r5, r0, #0x0
	strh r4, [r5, #0x12]
	cmp r6, #0x09
	bgt _0810367E
	movs r0, #0x74
	strh r0, [r5, #0x12]
_0810367E:
	movs r0, #0x3A
	strh r0, [r5, #0x14]
	adds r0, r6, #0x0
	bl sub_8083F88
	strh r0, [r5, #0x16]
	movs r0, #0x00
	strh r0, [r5, #0x10]
	ldr r0, [r7, #0x00]
	movs r3, #0xDC
	lsls r3, r3, #0x02
	adds r0, r0, r3
	str r5, [r0, #0x00]
	ldr r0, _081036BC @ =0x081036C1
	mov r1, r8
	str r0, [r1, #0x04]
_0810369E:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081036A8: .4byte 0x00002050
_081036AC: .4byte 0x00007003
_081036B0: .4byte 0x03000FD8
_081036B4: .4byte 0x00007004
_081036B8: .4byte sub_810326C
_081036BC: .4byte sub_81036C0
	thumb_func_start sub_81036C0
sub_81036C0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldrh r1, [r6, #0x10]
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	beq _081036DE
	subs r0, r1, #0x1
	strh r0, [r6, #0x10]
	b _0810387C
_081036DE:
	movs r4, #0x12
	ldsh r3, [r6, r4]
	str r3, [sp, #0x000]
	ldr r1, _08103814 @ =0x03000FF4
	lsls r0, r3, #0x04
	subs r0, r0, r3
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x00]
	adds r1, r1, r0
	str r1, [sp, #0x004]
	adds r0, r1, #0x0
	adds r0, #0x30
	ldrb r3, [r0, #0x00]
	ldr r7, [sp, #0x000]
	lsls r1, r7, #0x03
	adds r1, r1, r7
	lsls r0, r1, #0x05
	adds r1, r1, r0
	lsls r1, r1, #0x02
	lsls r0, r3, #0x01
	adds r0, r0, r3
	lsls r0, r0, #0x02
	ldr r2, _08103818 @ =0x083BAEAC
	adds r0, r0, r2
	adds r5, r1, r0
	adds r4, r5, #0x0
	subs r4, #0x0C
	str r3, [sp, #0x008]
	ldr r2, _0810381C @ =0x03000FDC
	ldr r0, [r2, #0x00]
	ldr r3, _08103820 @ =0x00008E10
	adds r1, r0, r3
	ldrh r3, [r1, #0x00]
	ldr r7, _08103824 @ =0x00008E12
	adds r1, r0, r7
	ldrh r7, [r1, #0x00]
	ldr r1, _08103828 @ =0x00008E14
	ldrh r1, [r1, r0]
	mov r12, r1
	ldr r1, _0810382C @ =0x00008E16
	ldrh r1, [r1, r0]
	mov r8, r1
	ldr r1, _08103830 @ =0x00008E18
	ldrh r1, [r1, r0]
	mov r9, r1
	ldr r1, _08103834 @ =0x00008E1A
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	mov r10, r0
	ldrh r1, [r4, #0x06]
	ldrb r0, [r4, #0x08]
	lsls r4, r0, #0x10
	orrs r4, r1
	ldr r1, [sp, #0x004]
	ldr r0, [r1, #0x04]
	lsls r0, r0, #0x08
	lsrs r0, r0, #0x08
	cmp r4, r0
	bhi _081037B0
	ldr r0, [sp, #0x008]
	cmp r0, #0x01
	beq _0810376A
	adds r0, r5, #0x0
	subs r0, #0x18
	ldrh r1, [r0, #0x06]
	ldrb r0, [r0, #0x08]
	lsls r0, r0, #0x10
	orrs r0, r1
	cmp r0, r4
	bhi _081037B0
_0810376A:
	adds r4, r5, #0x0
	ldr r1, [sp, #0x008]
	adds r1, #0x01
	str r1, [sp, #0x008]
	ldrb r0, [r4, #0x00]
	adds r3, r3, r0
	ldrb r0, [r4, #0x01]
	adds r7, r7, r0
	ldrb r0, [r4, #0x02]
	add r12, r0
	ldrb r0, [r4, #0x05]
	add r8, r0
	ldrb r0, [r4, #0x03]
	add r9, r0
	ldrb r0, [r4, #0x04]
	add r10, r0
	ldr r0, _08103838 @ =0x000003E7
	cmp r3, r0
	ble _08103792
	adds r3, r0, #0x0
_08103792:
	cmp r7, r0
	ble _08103798
	adds r7, r0, #0x0
_08103798:
	cmp r12, r0
	ble _0810379E
	mov r12, r0
_0810379E:
	cmp r8, r0
	ble _081037A4
	mov r8, r0
_081037A4:
	cmp r9, r0
	ble _081037AA
	mov r9, r0
_081037AA:
	cmp r10, r0
	ble _081037B0
	mov r10, r0
_081037B0:
	ldr r0, [sp, #0x004]
	adds r0, #0x30
	mov r4, sp
	ldrb r4, [r4, #0x08]
	strb r4, [r0, #0x00]
	ldr r0, [r2, #0x00]
	ldr r2, _0810383C @ =0x00008E1C
	adds r1, r0, r2
	strh r3, [r1, #0x00]
	ldr r3, _08103840 @ =0x00008E1E
	adds r1, r0, r3
	strh r7, [r1, #0x00]
	ldr r4, _08103844 @ =0x00008E20
	adds r1, r0, r4
	mov r7, r12
	strh r7, [r1, #0x00]
	adds r2, #0x06
	adds r1, r0, r2
	mov r3, r8
	strh r3, [r1, #0x00]
	adds r4, #0x04
	adds r1, r0, r4
	mov r7, r9
	strh r7, [r1, #0x00]
	ldr r1, _08103848 @ =0x00008E26
	adds r0, r0, r1
	mov r2, r10
	strh r2, [r0, #0x00]
	ldr r0, _0810384C @ =0x081069D5
	ldr r1, _08103850 @ =0x03000FD8
	ldr r1, [r1, #0x00]
	movs r3, #0xDB
	lsls r3, r3, #0x02
	adds r1, r1, r3
	ldr r1, [r1, #0x00]
	bl sub_807FF48
	adds r1, r0, #0x0
	movs r0, #0x46
	strh r0, [r1, #0x10]
	ldr r4, [sp, #0x000]
	cmp r4, #0x00
	beq _08103854
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x7B
	bl MusicPlayerPlaySfx
	b _0810385E
	.byte 0x00, 0x00
_08103814: .4byte 0x03000FF4
_08103818: .4byte 0x083BAEAC
_0810381C: .4byte 0x03000FDC
_08103820: .4byte 0x00008E10
_08103824: .4byte 0x00008E12
_08103828: .4byte 0x00008E14
_0810382C: .4byte 0x00008E16
_08103830: .4byte 0x00008E18
_08103834: .4byte 0x00008E1A
_08103838: .4byte 0x000003E7
_0810383C: .4byte 0x00008E1C
_08103840: .4byte 0x00008E1E
_08103844: .4byte 0x00008E20
_08103848: .4byte 0x00008E26
_0810384C: .4byte sub_81069D4
_08103850: .4byte 0x03000FD8
_08103854:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x7A
	bl MusicPlayerPlaySfx
_0810385E:
	ldr r0, _0810388C @ =0x08104FED
	movs r1, #0x00
	bl sub_807FF48
	adds r1, r0, #0x0
	ldrh r0, [r6, #0x12]
	strh r0, [r1, #0x12]
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x0C]
	movs r0, #0x1E
	strh r0, [r1, #0x10]
	movs r0, #0x96
	strh r0, [r6, #0x10]
	ldr r0, _08103890 @ =0x08103895
	str r0, [r6, #0x04]
_0810387C:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810388C: .4byte sub_8104FEC
_08103890: .4byte sub_8103894
	thumb_func_start sub_8103894
sub_8103894:
	push {lr}
	adds r2, r0, #0x0
	ldrh r1, [r2, #0x10]
	movs r3, #0x10
	ldsh r0, [r2, r3]
	cmp r0, #0x00
	ble _081038A8
	subs r0, r1, #0x1
	strh r0, [r2, #0x10]
	b _081038EE
_081038A8:
	movs r0, #0x40
	strh r0, [r2, #0x10]
	ldr r1, [r2, #0x0C]
	ldr r0, [r1, #0x18]
	ldr r3, _081038F4 @ =0xFFFFFD00
	adds r0, r0, r3
	str r0, [r1, #0x18]
	ldr r0, _081038F8 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, #0x03
	strh r0, [r1, #0x00]
	movs r1, #0xDC
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r1, #0x12]
	subs r0, #0x03
	strh r0, [r1, #0x12]
	movs r1, #0xDB
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, #0x03
	strh r0, [r1, #0x00]
	ldrh r0, [r2, #0x10]
	subs r0, #0x03
	strh r0, [r2, #0x10]
	ldr r0, _081038FC @ =0x08103901
	str r0, [r2, #0x04]
_081038EE:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081038F4: .4byte 0xFFFFFD00
_081038F8: .4byte 0x03000FD8
_081038FC: .4byte sub_8103900
	thumb_func_start sub_8103900
sub_8103900:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x038
	str r0, [sp, #0x024]
	ldr r4, [r0, #0x0C]
	ldr r0, [r4, #0x18]
	ldr r1, _08103A08 @ =0xFFFFFD00
	adds r0, r0, r1
	str r0, [r4, #0x18]
	ldr r2, _08103A0C @ =0x03000FD8
	mov r8, r2
	ldr r2, [r2, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x02
	adds r7, r2, r3
	ldr r1, [r7, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, #0x03
	movs r3, #0x00
	mov r9, r3
	strh r0, [r1, #0x00]
	movs r0, #0xDC
	lsls r0, r0, #0x02
	adds r6, r2, r0
	ldr r1, [r6, #0x00]
	ldrh r0, [r1, #0x12]
	subs r0, #0x03
	strh r0, [r1, #0x12]
	movs r1, #0xDB
	lsls r1, r1, #0x02
	adds r5, r2, r1
	ldr r1, [r5, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, #0x03
	strh r0, [r1, #0x00]
	ldr r3, _08103A10 @ =0x0200001C
	ldrh r0, [r3, #0x00]
	adds r0, #0x03
	strh r0, [r3, #0x00]
	ldr r2, [sp, #0x024]
	ldrh r0, [r2, #0x10]
	subs r0, #0x03
	strh r0, [r2, #0x10]
	movs r1, #0x10
	ldsh r0, [r2, r1]
	adds r2, r0, #0x0
	subs r2, #0x18
	cmp r2, #0x00
	ble _0810396A
	b _08103B3C
_0810396A:
	cmp r2, #0x00
	beq _0810399C
	lsls r1, r2, #0x08
	ldr r0, [r4, #0x18]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	ldr r1, [r7, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, r0, r2
	strh r0, [r1, #0x00]
	ldr r1, [r6, #0x00]
	ldrh r0, [r1, #0x12]
	subs r0, r0, r2
	strh r0, [r1, #0x12]
	ldr r1, [r5, #0x00]
	ldrh r0, [r1, #0x00]
	subs r0, r0, r2
	strh r0, [r1, #0x00]
	ldrh r0, [r3, #0x00]
	adds r0, r0, r2
	strh r0, [r3, #0x00]
	ldr r1, [sp, #0x024]
	ldrh r0, [r1, #0x10]
	subs r0, r0, r2
	strh r0, [r1, #0x10]
_0810399C:
	mov r0, r9
	ldr r2, [sp, #0x024]
	strh r0, [r2, #0x10]
	strh r0, [r3, #0x00]
	mov r1, r8
	ldr r0, [r1, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	movs r5, #0x0E
	str r5, [sp, #0x000]
	movs r6, #0x0D
	str r6, [sp, #0x004]
	movs r1, #0x01
	movs r2, #0x08
	movs r3, #0x04
	bl sub_8084E98
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08103A1C
	mov r1, r8
	ldr r0, [r1, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	str r5, [sp, #0x000]
	str r6, [sp, #0x004]
	ldr r1, _08103A14 @ =0x084FB588
	adds r1, #0x48
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08103A18 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x03
	movs r3, #0x04
	bl sub_8084F28
	b _08103A4E
	.byte 0x00, 0x00
_08103A08: .4byte 0xFFFFFD00
_08103A0C: .4byte 0x03000FD8
_08103A10: .4byte 0x0200001C
_08103A14: .4byte 0x084FB588
_08103A18: .4byte 0x089F808C
_08103A1C:
	mov r3, r8
	ldr r0, [r3, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r5, [sp, #0x000]
	str r6, [sp, #0x004]
	ldr r1, _08103B4C @ =0x084FB588
	adds r1, #0x4A
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08103B50 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x03
	movs r3, #0x04
	bl sub_8084F28
_08103A4E:
	movs r7, #0x00
	movs r2, #0x2A
	str r2, [sp, #0x028]
	movs r3, #0x28
	str r3, [sp, #0x02C]
	movs r0, #0x5D
	str r0, [sp, #0x030]
	movs r1, #0x20
	str r1, [sp, #0x034]
_08103A60:
	ldr r3, _08103B54 @ =0x03000FDC
	ldr r2, [r3, #0x00]
	lsls r3, r7, #0x01
	ldr r1, _08103B58 @ =0x00008E1C
	adds r0, r2, r1
	adds r0, r0, r3
	ldrh r1, [r0, #0x00]
	ldr r0, _08103B5C @ =0x00008E10
	adds r2, r2, r0
	adds r2, r2, r3
	ldrh r2, [r2, #0x00]
	subs r1, r1, r2
	ldr r3, [sp, #0x034]
	str r3, [sp, #0x000]
	ldr r0, [sp, #0x030]
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r3, #0x0C
	str r3, [sp, #0x00C]
	movs r0, #0xC0
	str r0, [sp, #0x010]
	ldr r3, [sp, #0x02C]
	str r3, [sp, #0x014]
	movs r0, #0xA8
	str r0, [sp, #0x018]
	ldr r3, [sp, #0x028]
	str r3, [sp, #0x01C]
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	ldr r3, _08103B60 @ =0x00000999
	bl sub_8102108
	ldr r1, _08103B64 @ =0x03000FD8
	mov r10, r1
	ldr r1, [r1, #0x00]
	lsls r2, r7, #0x02
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r1, r1, r3
	adds r1, r1, r2
	str r0, [r1, #0x00]
	ldr r0, [sp, #0x028]
	adds r0, #0x10
	mov r9, r0
	ldr r1, [sp, #0x02C]
	adds r1, #0x10
	mov r8, r1
	ldr r5, [sp, #0x030]
	adds r5, #0x0C
	ldr r6, [sp, #0x034]
	adds r6, #0x0C
	adds r4, r7, #0x1
	ldr r3, _08103B54 @ =0x03000FDC
	ldr r2, [r3, #0x00]
	lsls r3, r4, #0x01
	ldr r1, _08103B58 @ =0x00008E1C
	adds r0, r2, r1
	adds r0, r0, r3
	ldrh r1, [r0, #0x00]
	ldr r0, _08103B5C @ =0x00008E10
	adds r2, r2, r0
	adds r2, r2, r3
	ldrh r2, [r2, #0x00]
	subs r1, r1, r2
	str r6, [sp, #0x000]
	str r5, [sp, #0x004]
	str r5, [sp, #0x008]
	movs r3, #0x0C
	str r3, [sp, #0x00C]
	movs r0, #0xC0
	str r0, [sp, #0x010]
	mov r3, r8
	str r3, [sp, #0x014]
	movs r0, #0xA8
	str r0, [sp, #0x018]
	mov r3, r9
	str r3, [sp, #0x01C]
	str r0, [sp, #0x020]
	ldr r0, [sp, #0x024]
	ldr r3, _08103B60 @ =0x00000999
	bl sub_8102108
	mov r2, r10
	ldr r1, [r2, #0x00]
	lsls r4, r4, #0x02
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r1, r1, r3
	adds r1, r1, r4
	str r0, [r1, #0x00]
	ldr r0, [sp, #0x028]
	adds r0, #0x20
	str r0, [sp, #0x028]
	ldr r1, [sp, #0x02C]
	adds r1, #0x20
	str r1, [sp, #0x02C]
	ldr r2, [sp, #0x030]
	adds r2, #0x18
	str r2, [sp, #0x030]
	ldr r3, [sp, #0x034]
	adds r3, #0x18
	str r3, [sp, #0x034]
	adds r7, #0x02
	cmp r7, #0x05
	ble _08103A60
	movs r0, #0x00
	ldr r1, [sp, #0x024]
	strh r0, [r1, #0x10]
	ldr r0, _08103B68 @ =0x08106B0D
	str r0, [r1, #0x04]
_08103B3C:
	add sp, #0x038
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08103B4C: .4byte 0x084FB588
_08103B50: .4byte 0x089F808C
_08103B54: .4byte 0x03000FDC
_08103B58: .4byte 0x00008E1C
_08103B5C: .4byte 0x00008E10
_08103B60: .4byte 0x00000999
_08103B64: .4byte 0x03000FD8
_08103B68: .4byte sub_8106B0C
	thumb_func_start sub_8103B6C
sub_8103B6C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	mov r8, r0
	ldr r0, _08103B90 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08103B94
	mov r2, r8
	str r0, [r2, #0x04]
	b _08103D46
_08103B90: .4byte 0x03000FD8
_08103B94:
	mov r3, r8
	ldr r1, [r3, #0x08]
	movs r4, #0x00
	ldsh r0, [r1, r4]
	subs r7, r0, #0x4
	ldr r0, _08103D58 @ =0x000001FF
	ands r7, r0
	movs r0, #0x02
	ldsh r2, [r1, r0]
	movs r4, #0x14
	ldsh r0, [r3, r4]
	subs r2, r2, r0
	movs r0, #0x12
	negs r0, r0
	adds r0, r0, r2
	mov r10, r0
	adds r1, #0x21
	ldrb r0, [r1, #0x00]
	cmp r0, #0x04
	bne _08103BC0
	subs r2, #0x0E
	mov r10, r2
_08103BC0:
	ldr r0, _08103D5C @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	ldr r1, _08103D60 @ =0x0819832C
	ldr r0, _08103D64 @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
	ldr r2, _08103D68 @ =0x03001038
	ldr r0, [r2, #0x00]
	adds r2, r0, r1
	movs r0, #0x00
	movs r1, #0x06
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r3, r8
	movs r4, #0x14
	ldsh r0, [r3, r4]
	adds r0, r0, r1
	movs r3, #0xFF
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x00]
	strh r7, [r5, #0x02]
	ldr r2, _08103D70 @ =0x0000B0A5
	strh r2, [r5, #0x04]
	adds r5, #0x08
	ldr r4, _08103D68 @ =0x03001038
	ldr r0, [r4, #0x00]
	mov r1, r9
	adds r2, r0, r1
	mov r0, r10
	movs r1, #0x06
	str r3, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r4, #0x14
	ldsh r0, [r2, r4]
	adds r0, r0, r1
	ldr r3, [sp, #0x004]
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x00]
	strh r7, [r5, #0x02]
	ldr r2, _08103D70 @ =0x0000B0A5
	strh r2, [r5, #0x04]
	adds r5, #0x08
	mov r4, r10
	lsls r6, r4, #0x01
	ldr r1, _08103D68 @ =0x03001038
	ldr r0, [r1, #0x00]
	mov r4, r9
	adds r2, r0, r4
	adds r0, r6, #0x0
	movs r1, #0x06
	str r3, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r4, #0x14
	ldsh r0, [r2, r4]
	adds r0, r0, r1
	ldr r3, [sp, #0x004]
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x00]
	strh r7, [r5, #0x02]
	ldr r2, _08103D70 @ =0x0000B0A5
	strh r2, [r5, #0x04]
	adds r5, #0x08
	add r6, r10
	movs r3, #0x03
	str r3, [sp, #0x000]
_08103C62:
	ldr r4, _08103D68 @ =0x03001038
	ldr r0, [r4, #0x00]
	mov r1, r9
	adds r2, r0, r1
	adds r0, r6, #0x0
	movs r1, #0x06
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r3, #0x14
	ldsh r0, [r2, r3]
	adds r0, r0, r1
	movs r3, #0xFF
	ands r0, r3
	ldr r4, _08103D6C @ =0xFFFF8000
	orrs r0, r4
	strh r0, [r5, #0x00]
	strh r7, [r5, #0x02]
	ldr r0, _08103D70 @ =0x0000B0A5
	strh r0, [r5, #0x04]
	adds r1, r5, #0x0
	adds r1, #0x08
	str r1, [sp, #0x008]
	add r6, r10
	ldr r2, _08103D68 @ =0x03001038
	ldr r0, [r2, #0x00]
	mov r4, r9
	adds r2, r0, r4
	adds r0, r6, #0x0
	movs r1, #0x06
	str r3, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r4, #0x14
	ldsh r0, [r2, r4]
	adds r0, r0, r1
	ldr r3, [sp, #0x004]
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x08]
	ldr r2, [sp, #0x008]
	strh r7, [r2, #0x02]
	ldr r4, _08103D70 @ =0x0000B0A5
	strh r4, [r2, #0x04]
	adds r0, r5, #0x0
	adds r0, #0x10
	str r0, [sp, #0x008]
	add r6, r10
	ldr r1, _08103D68 @ =0x03001038
	ldr r0, [r1, #0x00]
	mov r4, r9
	adds r2, r0, r4
	adds r0, r6, #0x0
	movs r1, #0x06
	str r3, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r4, #0x14
	ldsh r0, [r2, r4]
	adds r0, r0, r1
	ldr r3, [sp, #0x004]
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x10]
	ldr r2, [sp, #0x008]
	strh r7, [r2, #0x02]
	ldr r4, _08103D70 @ =0x0000B0A5
	strh r4, [r2, #0x04]
	adds r0, r5, #0x0
	adds r0, #0x18
	str r0, [sp, #0x008]
	add r6, r10
	ldr r1, _08103D68 @ =0x03001038
	ldr r0, [r1, #0x00]
	mov r4, r9
	adds r2, r0, r4
	adds r0, r6, #0x0
	movs r1, #0x06
	str r3, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r4, #0x14
	ldsh r0, [r2, r4]
	adds r0, r0, r1
	ldr r3, [sp, #0x004]
	ands r0, r3
	ldr r1, _08103D6C @ =0xFFFF8000
	orrs r0, r1
	strh r0, [r5, #0x18]
	ldr r2, [sp, #0x008]
	strh r7, [r2, #0x02]
	ldr r3, _08103D70 @ =0x0000B0A5
	strh r3, [r2, #0x04]
	adds r5, #0x20
	add r6, r10
	ldr r4, [sp, #0x000]
	subs r4, #0x04
	str r4, [sp, #0x000]
	cmp r4, #0x00
	bge _08103C62
	ldr r0, _08103D5C @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r0, r1
	str r5, [r0, #0x00]
_08103D46:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08103D58: .4byte 0x000001FF
_08103D5C: .4byte 0x0300034C
_08103D60: .4byte 0x0819832C
_08103D64: .4byte 0x08198220
_08103D68: .4byte 0x03001038
_08103D6C: .4byte 0xFFFF8000
_08103D70: .4byte 0x0000B0A5
	thumb_func_start sub_8103D74
sub_8103D74:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r7, r0, #0x0
	movs r5, #0x00
	ldr r0, _08103E98 @ =0x084FB5D4
	mov r9, r0
	movs r6, #0x05
	ldr r4, _08103E9C @ =0x089F808C
	mov r8, r4
_08103D8E:
	ldr r1, _08103EA0 @ =0x03000FD8
	mov r10, r1
	ldr r2, [r1, #0x00]
	lsls r1, r5, #0x02
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x0C]
	movs r3, #0x10
	ldsh r1, [r0, r3]
	movs r3, #0x10
	ldsh r0, [r7, r3]
	adds r0, #0x01
	cmp r1, r0
	bne _08103DDE
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x06
	str r1, [sp, #0x000]
	movs r1, #0x02
	str r1, [sp, #0x004]
	mov r2, r9
	ldrh r1, [r2, #0x00]
	lsls r1, r1, #0x02
	add r1, r8
	ldr r1, [r1, #0x00]
	adds r1, r1, r4
	str r1, [sp, #0x008]
	movs r1, #0x82
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x00
	movs r2, #0x0C
	adds r3, r6, #0x0
	bl sub_8084F28
_08103DDE:
	adds r3, r6, #0x2
	mov r12, r3
	adds r4, #0x80
	adds r1, r5, #0x1
	mov r0, r10
	ldr r2, [r0, #0x00]
	lsls r1, r1, #0x02
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x0C]
	movs r3, #0x10
	ldsh r1, [r0, r3]
	movs r3, #0x10
	ldsh r0, [r7, r3]
	adds r0, #0x01
	cmp r1, r0
	bne _08103E34
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x06
	str r1, [sp, #0x000]
	movs r1, #0x02
	str r1, [sp, #0x004]
	mov r2, r9
	ldrh r1, [r2, #0x00]
	lsls r1, r1, #0x02
	add r1, r8
	ldr r1, [r1, #0x00]
	adds r1, r1, r4
	str r1, [sp, #0x008]
	movs r1, #0x82
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x00
	movs r2, #0x0C
	mov r3, r12
	bl sub_8084F28
_08103E34:
	adds r6, #0x04
	adds r4, #0x80
	adds r5, #0x02
	cmp r5, #0x05
	ble _08103D8E
	ldrh r0, [r7, #0x10]
	movs r3, #0x10
	ldsh r1, [r7, r3]
	cmp r1, #0x5B
	bgt _08103EAC
	adds r0, #0x01
	strh r0, [r7, #0x10]
	ldr r0, _08103EA4 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08103E5A
	b _081040C2
_08103E5A:
	movs r0, #0x5C
	strh r0, [r7, #0x10]
	mov r1, r10
	ldr r0, [r1, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x06
	str r1, [sp, #0x000]
	movs r1, #0x0C
	str r1, [sp, #0x004]
	ldr r1, _08103EA8 @ =0x084FB588
	adds r1, #0x4C
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08103E9C @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x82
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x00
	movs r2, #0x0C
	movs r3, #0x05
	bl sub_8084F28
	b _081040C2
	.byte 0x00, 0x00
_08103E98: .4byte 0x084FB5D4
_08103E9C: .4byte 0x089F808C
_08103EA0: .4byte 0x03000FD8
_08103EA4: .4byte 0x0300034C
_08103EA8: .4byte 0x084FB588
_08103EAC:
	cmp r1, #0x5C
	bne _08103EDC
	movs r0, #0x36
	bl MusicPlayerStopSfx
	ldr r0, _08103ED8 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08103EC4
	b _081040C2
_08103EC4:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x79
	bl MusicPlayerPlaySfx
	ldrh r0, [r7, #0x10]
	adds r0, #0x01
	strh r0, [r7, #0x10]
	b _081040C2
	.byte 0x00, 0x00
_08103ED8: .4byte 0x0300034C
_08103EDC:
	cmp r1, #0xA4
	bgt _08103EFC
	adds r0, #0x01
	strh r0, [r7, #0x10]
	ldr r0, _08103EF8 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08103EF2
	b _081040C2
_08103EF2:
	movs r0, #0xA5
	strh r0, [r7, #0x10]
	b _081040C2
_08103EF8: .4byte 0x0300034C
_08103EFC:
	movs r3, #0x12
	ldsh r1, [r7, r3]
	ldr r2, _08104068 @ =0x03000FF4
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r0, _0810406C @ =0x03000FDC
	ldr r1, [r0, #0x00]
	ldr r3, _08104070 @ =0x00008E1C
	adds r0, r1, r3
	ldrh r0, [r0, #0x00]
	movs r3, #0x00
	mov r8, r3
	strh r0, [r2, #0x10]
	ldr r3, _08104074 @ =0x00008E1E
	adds r0, r1, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x16]
	adds r3, #0x02
	adds r0, r1, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x1A]
	adds r3, #0x02
	adds r0, r1, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x22]
	adds r3, #0x02
	adds r0, r1, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x1E]
	ldr r0, _08104078 @ =0x00008E26
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	strh r0, [r2, #0x26]
	mov r5, r10
	ldr r0, [r5, #0x00]
	movs r6, #0x93
	lsls r6, r6, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	adds r4, r0, #0x0
	lsls r4, r4, #0x10
	asrs r4, r4, #0x10
	movs r1, #0x82
	lsls r1, r1, #0x01
	adds r4, r4, r1
	ldr r0, [r5, #0x00]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	adds r3, r0, #0x0
	lsls r3, r3, #0x10
	asrs r3, r3, #0x10
	adds r3, #0xA0
	ldr r1, _0810407C @ =0x0000401F
	movs r0, #0x84
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	movs r0, #0x00
	adds r2, r4, #0x0
	bl sub_807BF34
	adds r4, r0, #0x0
	ldr r0, [r5, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x02
	adds r0, r0, r2
	str r4, [r0, #0x00]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	strb r0, [r2, #0x1F]
	movs r3, #0x76
	adds r3, r3, r4
	mov r9, r3
	ldrb r0, [r3, #0x00]
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x06
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r0, [r5, #0x00]
	mov r2, r8
	str r2, [r0, #0x7C]
	adds r0, r0, r6
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r1, #0x70
	subs r2, r1, r0
	ldr r0, [r4, #0x38]
	cmp r0, #0x00
	bge _08103FF0
	adds r0, #0xFF
_08103FF0:
	asrs r3, r0, #0x08
	ldr r0, [r4, #0x3C]
	cmp r0, #0x00
	bge _08103FFA
	adds r0, #0xFF
_08103FFA:
	asrs r1, r0, #0x08
	ldr r0, _08104080 @ =0x00007003
	str r0, [sp, #0x000]
	adds r0, r3, #0x0
	movs r3, #0x03
	bl sub_810A648
	mov r3, r10
	ldr r0, [r3, #0x00]
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r1, [r1, #0x00]
	movs r4, #0x1C
	ldr r5, [r1, #0x08]
	adds r0, #0x48
	ldr r1, _08104084 @ =0x08103B6D
	bl sub_807FFD8
	strh r4, [r0, #0x14]
	str r5, [r0, #0x08]
	mov r3, r9
	ldrb r0, [r3, #0x00]
	movs r1, #0x06
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r4, [r7, #0x0C]
	movs r0, #0x79
	bl MusicPlayerStopSfx
	cmp r4, #0x00
	beq _081040B2
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _081040B2
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _0810408C
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x05
	ldr r2, _08104088 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _0810409A
_08104068: .4byte 0x03000FF4
_0810406C: .4byte 0x03000FDC
_08104070: .4byte 0x00008E1C
_08104074: .4byte 0x00008E1E
_08104078: .4byte 0x00008E26
_0810407C: .4byte 0x0000401F
_08104080: .4byte 0x00007003
_08104084: .4byte sub_8103B6C
_08104088: .4byte 0x00002003
_0810408C:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x05
	ldr r2, _081040D4 @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_0810409A:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_081040B2:
	ldr r0, _081040D8 @ =0x081040DD
	str r0, [r7, #0x04]
	movs r0, #0xB1
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_081040C2:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081040D4: .4byte 0x00002050
_081040D8: .4byte sub_81040DC
	thumb_func_start sub_81040DC
sub_81040DC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x010
	mov r8, r0
	ldr r7, _08104174 @ =0x03000FD8
	ldr r1, [r7, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r4, [r0, #0x00]
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r5, [r0, #0x00]
	ldr r0, [r4, #0x10]
	ldr r2, _08104178 @ =0xFFFFFF00
	adds r0, r0, r2
	str r0, [r4, #0x10]
	str r0, [r5, #0x10]
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _0810410C
	adds r0, #0xFF
_0810410C:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	movs r6, #0x00
	str r6, [sp, #0x008]
	str r6, [sp, #0x00C]
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	add r2, sp, #0x008
	add r3, sp, #0x00C
	str r6, [sp, #0x000]
	add r1, sp, #0x004
	bl sub_8082C58
	ldr r0, [sp, #0x004]
	cmp r0, #0xD0
	bgt _08104166
	ldr r0, [r7, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r2, #0xD0
	lsls r2, r2, #0x08
	adds r0, r0, r2
	str r0, [r4, #0x10]
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r7, #0x00]
	ldr r1, _0810417C @ =0x00000342
	adds r0, r0, r1
	strb r6, [r0, #0x00]
	ldr r0, _08104180 @ =0x08106AC9
	mov r2, r8
	str r0, [r2, #0x04]
_08104166:
	add sp, #0x010
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08104174: .4byte 0x03000FD8
_08104178: .4byte 0xFFFFFF00
_0810417C: .4byte 0x00000342
_08104180: .4byte sub_8106AC8
	thumb_func_start sub_8104184
sub_8104184:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r10, r0
	ldr r0, _081042B8 @ =0x03000FD8
	mov r9, r0
	ldr r0, [r0, #0x00]
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r6, [r1, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r1, [r1, #0x00]
	mov r8, r1
	ldr r1, _081042BC @ =0x00000342
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	movs r5, #0x7F
	ands r5, r0
	ldr r0, _081042C0 @ =0x0300034C
	adds r4, r0, #0x0
	adds r4, #0x42
	ldrh r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _081041D0
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
	subs r5, #0x01
_081041D0:
	ldrh r1, [r4, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _081041E6
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x5F
	bl MusicPlayerPlaySfx
	adds r5, #0x01
_081041E6:
	cmp r5, #0x00
	bge _08104220
	movs r5, #0x05
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _081041F4
	adds r0, #0xFF
_081041F4:
	asrs r7, r0, #0x08
	ldr r4, [r6, #0x3C]
	cmp r4, #0x00
	bge _081041FE
	adds r4, #0xFF
_081041FE:
	asrs r4, r4, #0x08
	mov r2, r9
	ldr r0, [r2, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r2, #0x20
	subs r2, r2, r0
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_810D228
_08104220:
	cmp r5, #0x05
	ble _0810425A
	movs r5, #0x00
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _0810422E
	adds r0, #0xFF
_0810422E:
	asrs r7, r0, #0x08
	ldr r4, [r6, #0x3C]
	cmp r4, #0x00
	bge _08104238
	adds r4, #0xFF
_08104238:
	asrs r4, r4, #0x08
	ldr r0, _081042B8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r2, #0x70
	subs r2, r2, r0
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_810D228
_0810425A:
	ldr r1, _081042B8 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r2, _081042BC @ =0x00000342
	adds r0, r0, r2
	ldrb r2, [r0, #0x00]
	cmp r5, r2
	beq _081042A6
	strb r5, [r0, #0x00]
	ldr r0, [r1, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	lsls r1, r5, #0x04
	adds r1, #0x30
	adds r0, r0, r1
	movs r1, #0xA0
	subs r2, r1, r0
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _0810428E
	adds r0, #0xFF
_0810428E:
	asrs r3, r0, #0x08
	ldr r1, [r6, #0x3C]
	cmp r1, #0x00
	bge _08104298
	adds r1, #0xFF
_08104298:
	asrs r1, r1, #0x08
	ldr r0, _081042C4 @ =0x00007001
	str r0, [sp, #0x000]
	adds r0, r3, #0x0
	movs r3, #0x05
	bl sub_810A648
_081042A6:
	ldr r2, _081042C0 @ =0x0300034C
	ldrh r1, [r2, #0x3E]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _081042C8
	mov r0, r8
	movs r1, #0x01
	b _081042D4
_081042B8: .4byte 0x03000FD8
_081042BC: .4byte 0x00000342
_081042C0: .4byte 0x0300034C
_081042C4: .4byte 0x00007001
_081042C8:
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _081042DE
	mov r0, r8
	movs r1, #0x02
_081042D4:
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _081042F8
_081042DE:
	adds r0, r2, #0x0
	adds r0, #0x40
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x00
	beq _081042F8
	mov r0, r8
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_081042F8:
	ldr r0, _08104348 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08104338
	mov r2, r8
	ldr r0, [r2, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810431C
	mov r0, r8
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_0810431C:
	adds r0, r6, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x60
	bl MusicPlayerPlaySfx
	ldr r0, _0810434C @ =0x08104801
	mov r1, r10
	str r0, [r1, #0x04]
_08104338:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08104348: .4byte 0x0300034C
_0810434C: .4byte sub_8104800
	thumb_func_start sub_8104350
sub_8104350:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x170
	mov r9, r0
	str r1, [sp, #0x14C]
	ldr r6, [sp, #0x190]
	ldr r4, [sp, #0x194]
	lsls r0, r6, #0x01
	adds r2, r0, r2
	ldrh r2, [r2, #0x00]
	str r2, [sp, #0x150]
	adds r0, r0, r3
	ldrh r7, [r0, #0x00]
	movs r0, #0x00
	mov r8, r0
	ldr r1, _08104394 @ =0x08200F7C
	movs r2, #0xA0
	lsls r2, r2, #0x01
	mov r0, sp
	bl memcpy
	cmp r4, #0x00
	bne _081043CC
	cmp r6, #0x05
	bhi _08104430
	lsls r0, r6, #0x02
	ldr r1, _08104398 @ =0x0810439C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_08104394: .4byte 0x08200F7C
_08104398: .4byte 0x0810439C
	.byte 0xB4, 0x43, 0x10, 0x08, 0x1C, 0x44, 0x10, 0x08, 0xBA, 0x43, 0x10, 0x08, 0xC4, 0x43, 0x10, 0x08
	.byte 0x1C, 0x44, 0x10, 0x08, 0x28, 0x44, 0x10, 0x08, 0xA6, 0x25, 0x6D, 0x00, 0x1F, 0xE0, 0x01, 0x48
	.byte 0x36, 0xE0, 0x00, 0x00, 0x33, 0x01, 0x00, 0x00, 0x00, 0x49, 0x24, 0xE0, 0x33, 0x01, 0x00, 0x00
_081043CC:
	cmp r6, #0x05
	bhi _08104430
	lsls r0, r6, #0x02
	ldr r1, _081043DC @ =0x081043E0
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_081043DC: .4byte 0x081043E0
	.byte 0xF8, 0x43, 0x10, 0x08, 0x1C, 0x44, 0x10, 0x08, 0x08, 0x44, 0x10, 0x08, 0x10, 0x44, 0x10, 0x08
	.byte 0x1C, 0x44, 0x10, 0x08, 0x28, 0x44, 0x10, 0x08, 0x01, 0x4D, 0x02, 0x49, 0x55, 0x91, 0x17, 0xE0
	.byte 0x19, 0x01, 0x00, 0x00, 0x33, 0x01, 0x00, 0x00, 0x00, 0x48, 0x0F, 0xE0, 0x33, 0x01, 0x00, 0x00
	.byte 0x01, 0x49, 0x55, 0x91, 0x0D, 0x1C, 0x0B, 0xE0, 0x19, 0x01, 0x00, 0x00, 0x01, 0x4A, 0x55, 0x92
	.byte 0x15, 0x1C, 0x05, 0xE0, 0x33, 0x01, 0x00, 0x00, 0xA6, 0x20, 0x40, 0x00, 0x55, 0x90, 0x05, 0x1C
_08104430:
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, sp
	mov r10, r1
	adds r0, r7, #0x0
	bl __floatsidf
	str r0, [sp, #0x158]
	str r1, [sp, #0x15C]
	ldr r3, _08104770 @ =0x00000000
	ldr r2, _0810476C @ =0x3FE80000
	bl __muldf3
	ldr r2, _08104774 @ =0x40700000
	ldr r3, _08104778 @ =0x00000000
	bl __muldf3
	bl __fixdfsi
	adds r4, r0, #0x0
	ldr r2, [sp, #0x14C]
	adds r0, r2, r7
	muls r0, r5
	bl __floatsidf
	str r0, [sp, #0x160]
	str r1, [sp, #0x164]
	ldr r2, _0810477C @ =0x3FD00000
	ldr r3, _08104780 @ =0x00000000
	bl __muldf3
	bl __fixdfsi
	adds r4, r4, r0
	mov r0, r10
	str r4, [r0, #0x00]
	ldr r5, _08104784 @ =0x3FE00000
	ldr r6, _08104788 @ =0x00000000
	ldr r0, [sp, #0x158]
	ldr r1, [sp, #0x15C]
	adds r3, r6, #0x0
	adds r2, r5, #0x0
	bl __muldf3
	ldr r2, _08104774 @ =0x40700000
	ldr r3, _08104778 @ =0x00000000
	bl __muldf3
	bl __fixdfsi
	adds r4, r0, #0x0
	ldr r0, [sp, #0x160]
	ldr r1, [sp, #0x164]
	adds r3, r6, #0x0
	adds r2, r5, #0x0
	bl __muldf3
	bl __fixdfsi
	adds r4, r4, r0
	mov r1, r10
	str r4, [r1, #0x04]
	ldr r0, [sp, #0x158]
	ldr r1, [sp, #0x15C]
	ldr r2, _0810477C @ =0x3FD00000
	ldr r3, _08104780 @ =0x00000000
	bl __muldf3
	ldr r2, _08104774 @ =0x40700000
	ldr r3, _08104778 @ =0x00000000
	bl __muldf3
	bl __fixdfsi
	adds r4, r0, #0x0
	ldr r0, [sp, #0x160]
	ldr r1, [sp, #0x164]
	ldr r3, _08104770 @ =0x00000000
	ldr r2, _0810476C @ =0x3FE80000
	bl __muldf3
	bl __fixdfsi
	adds r4, r4, r0
	mov r2, r10
	str r4, [r2, #0x08]
	movs r7, #0x00
	ldr r0, [sp, #0x150]
	lsls r1, r0, #0x08
	add r0, sp, #0x140
	ldr r0, [r0, #0x00]
	ldr r2, [sp, #0x14C]
	lsls r3, r2, #0x08
	cmp r1, r0
	blt _08104500
	adds r2, r1, #0x0
	mov r1, r10
_081044F2:
	adds r1, #0x04
	adds r7, #0x01
	cmp r7, #0x02
	bgt _08104500
	ldr r0, [r1, #0x00]
	cmp r2, r0
	bge _081044F2
_08104500:
	adds r0, r3, #0x0
	movs r1, #0x05
	bl __divsi3
	cmp r0, #0xFF
	bgt _08104510
	movs r0, #0x80
	lsls r0, r0, #0x01
_08104510:
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _0810451A
	adds r0, #0xFF
_0810451A:
	asrs r0, r0, #0x08
	str r0, [sp, #0x154]
	cmp r7, #0x01
	bne _08104536
	ldr r2, _0810478C @ =0xFFFFFF00
	adds r0, r0, r2
	lsls r0, r0, #0x01
	movs r1, #0x03
	bl __divsi3
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r0, r1
	str r1, [sp, #0x154]
_08104536:
	cmp r7, #0x02
	bne _0810454E
	ldr r2, [sp, #0x154]
	ldr r1, _0810478C @ =0xFFFFFF00
	adds r0, r2, r1
	movs r1, #0x03
	bl __divsi3
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r2, r0, r2
	str r2, [sp, #0x154]
_0810454E:
	cmp r7, #0x03
	bne _08104558
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x154]
_08104558:
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r1, r0, #0x02
	adds r1, r1, r0
	mov r10, r1
	lsls r1, r7, #0x02
	str r1, [sp, #0x168]
	mov r5, r9
	mov r2, r10
	lsls r1, r2, #0x02
	ldr r2, [sp, #0x168]
	adds r0, r2, r7
	lsls r0, r0, #0x04
	movs r2, #0x04
	add r0, sp
	adds r6, r1, r0
	ldr r0, [r6, #0x00]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _0810458E
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_0810458E:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	mov r1, r9
	strb r0, [r1, #0x00]
	ldrb r4, [r1, #0x00]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r4, r0
	bgt _081045AE
	cmp r4, #0x05
	bls _081045C6
_081045AE:
	movs r1, #0x01
	add r8, r1
	cmp r4, r0
	ble _081045BA
	mov r1, r9
	strb r0, [r1, #0x00]
_081045BA:
	mov r1, r9
	ldrb r0, [r1, #0x00]
	cmp r0, #0x05
	bls _081045C6
	movs r0, #0x05
	strb r0, [r1, #0x00]
_081045C6:
	adds r5, #0x01
	adds r6, #0x04
	subs r2, #0x01
	cmp r2, #0x00
	blt _0810465A
_081045D0:
	ldr r0, [r6, #0x00]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _081045DE
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_081045DE:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	strb r0, [r5, #0x00]
	ldrb r4, [r5, #0x00]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r4, r0
	bgt _081045FC
	cmp r4, #0x05
	bls _08104610
_081045FC:
	movs r1, #0x01
	add r8, r1
	cmp r4, r0
	ble _08104606
	strb r0, [r5, #0x00]
_08104606:
	ldrb r0, [r5, #0x00]
	cmp r0, #0x05
	bls _08104610
	movs r0, #0x05
	strb r0, [r5, #0x00]
_08104610:
	ldr r0, [r6, #0x04]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _0810461E
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_0810461E:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	strb r0, [r5, #0x01]
	ldrb r4, [r5, #0x01]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r4, r0
	bgt _0810463C
	cmp r4, #0x05
	bls _08104650
_0810463C:
	movs r1, #0x01
	add r8, r1
	cmp r4, r0
	ble _08104646
	strb r0, [r5, #0x01]
_08104646:
	ldrb r0, [r5, #0x01]
	cmp r0, #0x05
	bls _08104650
	movs r0, #0x05
	strb r0, [r5, #0x01]
_08104650:
	adds r5, #0x02
	adds r6, #0x08
	subs r2, #0x02
	cmp r2, #0x00
	bge _081045D0
_0810465A:
	mov r4, r10
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r1, r0, #0x02
	adds r1, r1, r0
	mov r10, r1
	cmp r4, r10
	bne _08104684
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r1, r0, #0x02
	adds r1, r1, r0
	mov r10, r1
_08104684:
	mov r4, r9
	adds r4, #0x05
	mov r2, r10
	lsls r1, r2, #0x02
	ldr r2, [sp, #0x168]
	adds r0, r2, r7
	lsls r0, r0, #0x04
	movs r2, #0x04
	add r0, sp
	adds r6, r1, r0
	ldr r0, [r6, #0x00]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _081046A6
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_081046A6:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	mov r1, r9
	strb r0, [r1, #0x05]
	ldrb r5, [r1, #0x05]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r5, r0
	bgt _081046C6
	cmp r5, #0x05
	bls _081046DE
_081046C6:
	movs r1, #0x01
	add r8, r1
	cmp r5, r0
	ble _081046D2
	mov r1, r9
	strb r0, [r1, #0x05]
_081046D2:
	mov r1, r9
	ldrb r0, [r1, #0x05]
	cmp r0, #0x05
	bls _081046DE
	movs r0, #0x05
	strb r0, [r1, #0x05]
_081046DE:
	adds r4, #0x01
	adds r6, #0x04
	subs r2, #0x01
	cmp r2, #0x00
	blt _0810479C
_081046E8:
	ldr r0, [r6, #0x00]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _081046F6
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_081046F6:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	strb r0, [r4, #0x00]
	ldrb r5, [r4, #0x00]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r5, r0
	bgt _08104714
	cmp r5, #0x05
	bls _08104728
_08104714:
	movs r1, #0x01
	add r8, r1
	cmp r5, r0
	ble _0810471E
	strb r0, [r4, #0x00]
_0810471E:
	ldrb r0, [r4, #0x00]
	cmp r0, #0x05
	bls _08104728
	movs r0, #0x05
	strb r0, [r4, #0x00]
_08104728:
	ldr r0, [r6, #0x04]
	ldr r1, [sp, #0x154]
	muls r0, r1
	cmp r0, #0x00
	bge _08104736
	ldr r1, _08104790 @ =0x000003FF
	adds r0, r0, r1
_08104736:
	asrs r0, r0, #0x0A
	adds r0, #0x01
	strb r0, [r4, #0x01]
	ldrb r5, [r4, #0x01]
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	str r2, [sp, #0x16C]
	bl __divsi3
	adds r0, #0x03
	ldr r2, [sp, #0x16C]
	cmp r5, r0
	bgt _08104754
	cmp r5, #0x05
	bls _08104768
_08104754:
	movs r1, #0x01
	add r8, r1
	cmp r5, r0
	ble _0810475E
	strb r0, [r4, #0x01]
_0810475E:
	ldrb r0, [r4, #0x01]
	cmp r0, #0x05
	bls _08104768
	movs r0, #0x05
	strb r0, [r4, #0x01]
_08104768:
	adds r4, #0x02
	b _08104794
_0810476C: .4byte 0x3FE80000
_08104770: .4byte 0x00000000
_08104774: .4byte 0x40700000
_08104778: .4byte 0x00000000
_0810477C: .4byte 0x3FD00000
_08104780: .4byte 0x00000000
_08104784: .4byte 0x3FE00000
_08104788: .4byte 0x00000000
_0810478C: .4byte 0xFFFFFF00
_08104790: .4byte 0x000003FF
_08104794:
	adds r6, #0x08
	subs r2, #0x02
	cmp r2, #0x00
	bge _081046E8
_0810479C:
	mov r2, r8
	cmp r2, #0x03
	ble _081047EE
	lsrs r0, r2, #0x1F
	add r0, r8
	asrs r0, r0, #0x01
	mov r8, r0
	cmp r0, #0x00
	ble _081047EE
	ldr r0, [sp, #0x14C]
	movs r1, #0x0A
	bl __divsi3
	adds r5, r0, #0x3
_081047B8:
	movs r7, #0x00
	mov r4, r8
	subs r4, #0x01
_081047BE:
	adds r7, #0x01
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x0A
	bl sub_81DD77C
	adds r2, r0, #0x0
	mov r0, r9
	adds r1, r0, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x05
	beq _081047DC
	cmp r0, r5
	bne _081047E4
_081047DC:
	ldrb r0, [r1, #0x00]
	lsrs r0, r0, #0x01
	strb r0, [r1, #0x00]
	movs r7, #0x64
_081047E4:
	cmp r7, #0x1F
	ble _081047BE
	mov r8, r4
	cmp r4, #0x00
	bgt _081047B8
_081047EE:
	add sp, #0x170
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8104800
sub_8104800:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r6, r0, #0x0
	ldr r0, _08104880 @ =0x03000FD8
	ldr r4, [r0, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	ldr r0, [r0, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08104874
	movs r2, #0x12
	ldsh r5, [r6, r2]
	ldr r1, _08104884 @ =0x03000FF4
	lsls r0, r5, #0x04
	subs r0, r0, r5
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x00]
	adds r1, r1, r0
	ldr r0, _08104888 @ =0x03000FDC
	ldr r3, [r0, #0x00]
	ldr r7, _0810488C @ =0x00008E34
	adds r0, r3, r7
	adds r1, #0x30
	ldrb r1, [r1, #0x00]
	subs r7, #0x18
	adds r2, r3, r7
	adds r7, #0x0C
	adds r3, r3, r7
	ldr r7, _08104890 @ =0x00000342
	adds r4, r4, r7
	ldrb r4, [r4, #0x00]
	str r4, [sp, #0x000]
	str r5, [sp, #0x004]
	bl sub_8104350
	mov r0, r8
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	strh r0, [r6, #0x10]
	ldr r0, _08104894 @ =0x08104981
	str r0, [r6, #0x04]
	ldr r0, _08104898 @ =0x00000123
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08104874:
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08104880: .4byte 0x03000FD8
_08104884: .4byte 0x03000FF4
_08104888: .4byte 0x03000FDC
_0810488C: .4byte 0x00008E34
_08104890: .4byte 0x00000342
_08104894: .4byte sub_8104980
_08104898: .4byte 0x00000123
	thumb_func_start sub_810489C
sub_810489C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	mov r8, r0
	adds r5, r1, #0x0
	ldrh r0, [r0, #0x10]
	ldr r7, _081048EC @ =0x000007FF
	ands r7, r0
	lsls r0, r0, #0x10
	asrs r6, r0, #0x1B
	cmp r7, #0x00
	bne _081048D4
	adds r6, #0x01
	cmp r6, #0x0A
	bne _081048C0
	movs r6, #0x00
_081048C0:
	ldr r0, _081048F0 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _081048F4 @ =0x00008E34
	adds r0, r0, r1
	adds r0, r0, r6
	ldrb r0, [r0, #0x00]
	bl sub_8083F88
	mov r2, r8
	strh r0, [r2, #0x16]
_081048D4:
	adds r7, #0x01
	cmp r7, r5
	bne _081048DC
	movs r7, #0x00
_081048DC:
	cmp r6, #0x00
	beq _081048FC
	ldr r0, _081048F0 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	adds r0, r0, r6
	ldr r3, _081048F8 @ =0x00008E33
	adds r0, r0, r3
	b _08104904
_081048EC: .4byte 0x000007FF
_081048F0: .4byte 0x03000FDC
_081048F4: .4byte 0x00008E34
_081048F8: .4byte 0x00008E33
_081048FC:
	ldr r0, _08104964 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _08104968 @ =0x00008E3D
	adds r0, r0, r1
_08104904:
	ldrb r0, [r0, #0x00]
	bl sub_8083F88
	mov r9, r0
	ldr r0, _0810496C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, _08104970 @ =0x00000342
	adds r0, r0, r2
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x04
	adds r4, #0x28
	ldr r2, _08104974 @ =0x03001038
	ldr r0, _08104978 @ =0x0819832C
	ldr r1, _0810497C @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	lsls r0, r7, #0x06
	adds r1, r5, #0x0
	bl _call_via_r2
	adds r5, r0, #0x0
	mov r3, r8
	movs r1, #0x16
	ldsh r0, [r3, r1]
	movs r1, #0xB8
	bl sub_810D260
	adds r2, r0, #0x0
	mov r3, r8
	movs r1, #0x16
	ldsh r0, [r3, r1]
	str r5, [sp, #0x000]
	mov r1, r9
	adds r3, r4, #0x0
	bl sub_8109FEC
	lsls r0, r6, #0x0B
	orrs r7, r0
	adds r0, r7, #0x0
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08104964: .4byte 0x03000FDC
_08104968: .4byte 0x00008E3D
_0810496C: .4byte 0x03000FD8
_08104970: .4byte 0x00000342
_08104974: .4byte 0x03001038
_08104978: .4byte 0x0819832C
_0810497C: .4byte 0x08198220
	thumb_func_start sub_8104980
sub_8104980:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	movs r1, #0x03
	bl sub_810489C
	strh r0, [r4, #0x10]
	ldr r0, _081049B8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	ldr r0, _081049BC @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r2, #0x01
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _081049C4
	strh r2, [r4, #0x14]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x60
	bl MusicPlayerPlaySfx
	ldr r0, _081049C0 @ =0x08106A89
	str r0, [r4, #0x04]
	b _081049F2
_081049B8: .4byte 0x03000FD8
_081049BC: .4byte 0x0300034C
_081049C0: .4byte sub_8106A88
_081049C4:
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _081049F2
	adds r0, r5, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x0B
	bl sub_8082E1C
	ldr r0, [r5, #0x08]
	adds r0, #0x20
	movs r1, #0xF0
	strb r1, [r0, #0x00]
	subs r1, #0xF1
	movs r0, #0x61
	bl MusicPlayerPlaySfx
	ldr r0, _081049F8 @ =0x08106AC9
	str r0, [r4, #0x04]
	ldr r0, _081049FC @ =0x00000123
	bl MusicPlayerStopSfx
_081049F2:
	pop {r4, r5}
	pop {r0}
	bx r0
_081049F8: .4byte sub_8106AC8
_081049FC: .4byte 0x00000123
	thumb_func_start sub_8104A00
sub_8104A00:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	ldr r0, _08104A70 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _08104A74 @ =0x00000342
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x04
	adds r6, r0, #0x0
	adds r6, #0x28
	movs r0, #0x16
	ldsh r4, [r5, r0]
	adds r0, r4, #0x0
	movs r1, #0xB8
	bl sub_810D260
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	adds r2, r6, #0x0
	movs r3, #0x00
	bl sub_810D34C
	ldrh r0, [r5, #0x10]
	adds r0, #0x01
	movs r7, #0x00
	strh r0, [r5, #0x10]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x09
	ble _08104A68
	ldr r0, _08104A78 @ =0x00007003
	movs r1, #0x08
	movs r2, #0x00
	movs r3, #0x01
	bl sub_8084338
	adds r4, r0, #0x0
	bl sub_807BC90
	movs r0, #0xB8
	strh r0, [r4, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x0A
	strh r0, [r4, #0x02]
	strh r7, [r4, #0x0E]
	str r4, [r5, #0x08]
	strh r7, [r5, #0x10]
	ldr r0, _08104A7C @ =0x08106A31
	str r0, [r5, #0x04]
	ldr r0, _08104A80 @ =0x00000123
	bl MusicPlayerStopSfx
_08104A68:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08104A70: .4byte 0x03000FD8
_08104A74: .4byte 0x00000342
_08104A78: .4byte 0x00007003
_08104A7C: .4byte sub_8106A30
_08104A80: .4byte 0x00000123
	thumb_func_start sub_8104A84
sub_8104A84:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x024
	adds r5, r0, #0x0
	ldr r0, _08104B20 @ =0x03000FD8
	mov r9, r0
	ldr r0, [r0, #0x00]
	ldr r1, _08104B24 @ =0x00000342
	adds r0, r0, r1
	ldrb r6, [r0, #0x00]
	lsls r7, r6, #0x01
	adds r0, r7, #0x5
	lsls r0, r0, #0x03
	mov r8, r0
	movs r2, #0x16
	ldsh r4, [r5, r2]
	adds r0, r4, #0x0
	movs r1, #0xB8
	bl sub_810D260
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	mov r2, r8
	movs r3, #0x00
	bl sub_810D34C
	ldrh r0, [r5, #0x10]
	adds r0, #0x01
	movs r3, #0x00
	strh r0, [r5, #0x10]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x09
	bgt _08104ACE
	b _08104C54
_08104ACE:
	ldrh r0, [r5, #0x16]
	movs r2, #0x0F
	ands r2, r0
	lsls r0, r0, #0x10
	asrs r0, r0, #0x14
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r1, r1, #0x01
	adds r2, r2, r1
	strh r2, [r5, #0x16]
	mov r1, r9
	ldr r0, [r1, #0x00]
	lsls r1, r6, #0x02
	movs r2, #0xE0
	lsls r2, r2, #0x02
	adds r0, r0, r2
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r3, [r0, #0x04]
	movs r2, #0x16
	ldsh r0, [r5, r2]
	mov r12, r0
	ldr r0, _08104B28 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r2, _08104B2C @ =0x00008E1C
	adds r0, r0, r2
	adds r0, r0, r7
	ldrh r2, [r0, #0x00]
	str r3, [sp, #0x000]
	str r3, [sp, #0x004]
	movs r0, #0x20
	str r0, [sp, #0x008]
	movs r0, #0x0C
	str r0, [sp, #0x00C]
	movs r3, #0x16
	ldsh r0, [r5, r3]
	adds r4, r1, #0x0
	cmp r0, #0x09
	bgt _08104B30
	movs r0, #0xBC
	b _08104B32
_08104B20: .4byte 0x03000FD8
_08104B24: .4byte 0x00000342
_08104B28: .4byte 0x03000FDC
_08104B2C: .4byte 0x00008E1C
_08104B30:
	movs r0, #0xC0
_08104B32:
	str r0, [sp, #0x010]
	mov r0, r8
	str r0, [sp, #0x014]
	movs r1, #0xA8
	str r1, [sp, #0x018]
	lsls r0, r6, #0x04
	adds r0, #0x2A
	str r0, [sp, #0x01C]
	str r1, [sp, #0x020]
	adds r0, r5, #0x0
	mov r1, r12
	ldr r3, _08104B80 @ =0x00000999
	bl sub_8102108
	ldr r1, _08104B84 @ =0x03000FD8
	ldr r2, [r1, #0x00]
	movs r3, #0xE0
	lsls r3, r3, #0x02
	adds r1, r2, r3
	adds r1, r1, r4
	str r0, [r1, #0x00]
	ldr r3, _08104B88 @ =0x03000FF4
	movs r0, #0x12
	ldsh r1, [r5, r0]
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	ldr r1, [r3, #0x00]
	adds r3, r1, r0
	ldr r1, _08104B8C @ =0x00000342
	adds r2, r2, r1
	ldrb r0, [r2, #0x00]
	cmp r0, #0x05
	bhi _08104C4C
	lsls r0, r0, #0x02
	ldr r1, _08104B90 @ =0x08104B94
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_08104B80: .4byte 0x00000999
_08104B84: .4byte 0x03000FD8
_08104B88: .4byte 0x03000FF4
_08104B8C: .4byte 0x00000342
_08104B90: .4byte 0x08104B94
	.byte 0xAC, 0x4B, 0x10, 0x08, 0xC8, 0x4B, 0x10, 0x08, 0xE4, 0x4B, 0x10, 0x08, 0x00, 0x4C, 0x10, 0x08
	.byte 0x1C, 0x4C, 0x10, 0x08, 0x38, 0x4C, 0x10, 0x08, 0xE8, 0x8A, 0x1A, 0x8A, 0x80, 0x18, 0x18, 0x82
	.byte 0x00, 0x04, 0x00, 0x0C, 0x02, 0x49, 0x88, 0x42, 0x46, 0xD9, 0x19, 0x82, 0x44, 0xE0, 0x00, 0x00
	.byte 0xE7, 0x03, 0x00, 0x00, 0xE8, 0x8A, 0xD9, 0x8A, 0x40, 0x18, 0xD8, 0x82, 0x00, 0x04, 0x00, 0x0C
	.byte 0x02, 0x49, 0x88, 0x42, 0x38, 0xD9, 0xD9, 0x82, 0x36, 0xE0, 0x00, 0x00, 0xE7, 0x03, 0x00, 0x00
	.byte 0xE8, 0x8A, 0x5A, 0x8B, 0x80, 0x18, 0x58, 0x83, 0x00, 0x04, 0x00, 0x0C, 0x02, 0x49, 0x88, 0x42
	.byte 0x2A, 0xD9, 0x59, 0x83, 0x28, 0xE0, 0x00, 0x00, 0xE7, 0x03, 0x00, 0x00, 0xE8, 0x8A, 0x59, 0x8C
	.byte 0x40, 0x18, 0x58, 0x84, 0x00, 0x04, 0x00, 0x0C, 0x02, 0x49, 0x88, 0x42, 0x1C, 0xD9, 0x59, 0x84
	.byte 0x1A, 0xE0, 0x00, 0x00, 0xE7, 0x03, 0x00, 0x00, 0xE8, 0x8A, 0xDA, 0x8B, 0x80, 0x18, 0xD8, 0x83
	.byte 0x00, 0x04, 0x00, 0x0C, 0x02, 0x49, 0x88, 0x42, 0x0E, 0xD9, 0xD9, 0x83, 0x0C, 0xE0, 0x00, 0x00
	.byte 0xE7, 0x03, 0x00, 0x00, 0xE8, 0x8A, 0xD9, 0x8C, 0x40, 0x18, 0xD8, 0x84, 0x00, 0x04, 0x00, 0x0C
	.byte 0x07, 0x49, 0x88, 0x42, 0x00, 0xD9, 0xD9, 0x84
_08104C4C:
	movs r0, #0x01
	strh r0, [r5, #0x10]
	ldr r0, _08104C68 @ =0x08104C6D
	str r0, [r5, #0x04]
_08104C54:
	add sp, #0x024
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0xE7, 0x03, 0x00, 0x00
_08104C68: .4byte sub_8104C6C
	thumb_func_start sub_8104C6C
sub_8104C6C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	movs r1, #0x10
	ldsh r0, [r5, r1]
	cmp r0, #0x2B
	bgt _08104C8E
	cmp r0, #0x20
	bne _08104C86
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x79
	bl MusicPlayerPlaySfx
_08104C86:
	ldrh r0, [r5, #0x10]
	adds r0, #0x01
	strh r0, [r5, #0x10]
	b _08104D06
_08104C8E:
	movs r0, #0x79
	bl MusicPlayerStopSfx
	ldr r4, [r5, #0x0C]
	cmp r4, #0x00
	beq _08104CF2
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08104CF2
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08104CCC
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x06
	ldr r2, _08104CC8 @ =0x00002003
	movs r3, #0x00
	bl sub_8082E1C
	b _08104CDA
_08104CC8: .4byte 0x00002003
_08104CCC:
	adds r0, r4, #0x0
	adds r0, #0x08
	movs r1, #0x06
	ldr r2, _08104D0C @ =0x00002050
	movs r3, #0x00
	bl sub_8082E1C
_08104CDA:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
_08104CF2:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08104D10 @ =0x08106A11
	str r0, [r5, #0x04]
_08104D06:
	pop {r4, r5}
	pop {r0}
	bx r0
_08104D0C: .4byte 0x00002050
_08104D10: .4byte sub_8106A10
	thumb_func_start sub_8104D14
sub_8104D14:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	ldr r0, _08104D90 @ =0x0300034C
	ldrh r0, [r0, #0x3E]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	bne _08104DAC
	movs r1, #0x12
	ldsh r0, [r5, r1]
	ldr r2, _08104D94 @ =0x03000FF4
	lsls r1, r0, #0x04
	subs r1, r1, r0
	lsls r1, r1, #0x02
	ldr r4, [r2, #0x00]
	adds r4, r4, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	bl sub_81230D0
	ldr r6, [r5, #0x0C]
	adds r4, #0x30
	ldrb r0, [r4, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xF5
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	bl sub_8102CA4
	ldr r1, [r5, #0x04]
	ldr r0, _08104D98 @ =0x081054D5
	cmp r1, r0
	beq _08104DAC
	ldr r0, [r5, #0x0C]
	cmp r0, r6
	beq _08104DA8
	ldr r4, _08104D9C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	adds r0, #0x4C
	ldr r1, _08104DA0 @ =0x08104F11
	bl sub_807FFD8
	str r6, [r0, #0x0C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x01
	bl sub_807F6EC
	ldr r0, [r4, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	movs r1, #0x20
	strh r1, [r2, #0x34]
	ldr r0, [r0, #0x00]
	adds r0, #0x4A
	movs r1, #0x0C
	strh r1, [r0, #0x00]
	ldr r0, _08104DA4 @ =0x08106BB1
	b _08104DAA
_08104D90: .4byte 0x0300034C
_08104D94: .4byte 0x03000FF4
_08104D98: .4byte sub_81054D4
_08104D9C: .4byte 0x03000FD8
_08104DA0: .4byte sub_8104F10
_08104DA4: .4byte sub_8106BB0
_08104DA8:
	ldr r0, _08104DB4 @ =0x08102F55
_08104DAA:
	str r0, [r5, #0x04]
_08104DAC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08104DB4: .4byte sub_8102F54
	thumb_func_start sub_8104DB8
sub_8104DB8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r6, r0, #0x0
	ldr r1, _08104E48 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	movs r7, #0x94
	lsls r7, r7, #0x02
	adds r0, r0, r7
	ldr r0, [r0, #0x00]
	movs r1, #0x1E
	mov r10, r1
	str r1, [sp, #0x000]
	movs r1, #0x02
	mov r9, r1
	str r1, [sp, #0x004]
	ldr r4, _08104E4C @ =0x084FB588
	adds r4, #0x4E
	ldrh r1, [r4, #0x00]
	lsls r1, r1, #0x02
	ldr r5, _08104E50 @ =0x089F808C
	adds r1, r1, r5
	ldr r1, [r1, #0x00]
	adds r1, r1, r5
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	mov r8, r1
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084F28
	ldr r1, _08104E48 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	adds r0, r0, r7
	ldr r0, [r0, #0x00]
	mov r1, r10
	str r1, [sp, #0x000]
	mov r1, r9
	str r1, [sp, #0x004]
	ldrh r1, [r4, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r5
	ldr r1, [r1, #0x00]
	adds r1, r1, r5
	str r1, [sp, #0x008]
	mov r1, r8
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x12
	bl sub_8084F28
	movs r0, #0x00
	strh r0, [r6, #0x12]
	strh r0, [r6, #0x10]
	ldr r0, _08104E54 @ =0x08104E59
	str r0, [r6, #0x04]
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08104E48: .4byte 0x03000FD8
_08104E4C: .4byte 0x084FB588
_08104E50: .4byte 0x089F808C
_08104E54: .4byte sub_8104E58
	thumb_func_start sub_8104E58
sub_8104E58:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r7, r0, #0x0
	ldrh r0, [r7, #0x10]
	adds r0, #0x01
	strh r0, [r7, #0x10]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x0C
	ble _08104EF4
	movs r0, #0x00
	strh r0, [r7, #0x10]
	ldrh r0, [r7, #0x12]
	movs r1, #0x01
	eors r0, r1
	strh r0, [r7, #0x12]
	ldr r1, _08104F04 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	movs r3, #0x94
	lsls r3, r3, #0x02
	mov r10, r3
	add r0, r10
	ldr r0, [r0, #0x00]
	movs r1, #0x1E
	mov r9, r1
	str r1, [sp, #0x000]
	movs r3, #0x02
	mov r8, r3
	str r3, [sp, #0x004]
	ldr r4, _08104F08 @ =0x084FB588
	adds r4, #0x4E
	ldrh r1, [r4, #0x00]
	lsls r1, r1, #0x02
	ldr r5, _08104F0C @ =0x089F808C
	adds r1, r1, r5
	movs r3, #0x12
	ldsh r2, [r7, r3]
	lsls r2, r2, #0x02
	adds r2, r2, r5
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r6, #0x80
	lsls r6, r6, #0x08
	str r6, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084F28
	ldr r1, _08104F04 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	add r0, r10
	ldr r0, [r0, #0x00]
	mov r3, r9
	str r3, [sp, #0x000]
	mov r1, r8
	str r1, [sp, #0x004]
	ldrh r1, [r4, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r5
	movs r3, #0x12
	ldsh r2, [r7, r3]
	lsls r2, r2, #0x02
	adds r2, r2, r5
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	str r6, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x12
	bl sub_8084F28
_08104EF4:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08104F04: .4byte 0x03000FD8
_08104F08: .4byte 0x084FB588
_08104F0C: .4byte 0x089F808C
	thumb_func_start sub_8104F10
sub_8104F10:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	mov r10, r0
	ldr r4, [r0, #0x0C]
	mov r5, sp
	adds r5, #0x0E
	add r6, sp, #0x010
	movs r0, #0xD8
	adds r0, r0, r4
	mov r9, r0
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x18]
	subs r3, r3, r0
	movs r1, #0xDC
	adds r1, r1, r4
	mov r8, r1
	ldr r0, [r1, #0x00]
	ldr r1, [r4, #0x1C]
	subs r0, r0, r1
	str r0, [sp, #0x000]
	adds r7, r4, #0x0
	adds r7, #0xE0
	ldr r0, [r7, #0x00]
	ldr r1, [r4, #0x20]
	subs r0, r0, r1
	str r0, [sp, #0x004]
	movs r0, #0x80
	lsls r0, r0, #0x03
	str r0, [sp, #0x008]
	add r0, sp, #0x00C
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_8087968
	movs r1, #0x90
	lsls r1, r1, #0x03
	cmp r0, r1
	ble _08104F86
	add r0, sp, #0x00C
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	movs r0, #0x00
	ldsh r1, [r5, r0]
	ldr r0, [r4, #0x1C]
	adds r0, r0, r1
	str r0, [r4, #0x1C]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	ldr r0, [r4, #0x20]
	adds r0, r0, r1
	str r0, [r4, #0x20]
	b _08104FDA
_08104F86:
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x10]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x1F]
	mov r1, r9
	ldr r0, [r1, #0x00]
	str r0, [r4, #0x18]
	mov r2, r8
	ldr r0, [r2, #0x00]
	str r0, [r4, #0x1C]
	ldr r0, [r7, #0x00]
	str r0, [r4, #0x20]
	movs r0, #0x00
	mov r1, r10
	str r0, [r1, #0x04]
_08104FDA:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8104FEC
sub_8104FEC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r8, r0
	ldrh r1, [r0, #0x10]
	movs r2, #0x10
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	ble _0810500A
	subs r0, r1, #0x1
	mov r3, r8
	strh r0, [r3, #0x10]
	b _081050D2
_0810500A:
	mov r1, r8
	movs r2, #0x12
	ldsh r0, [r1, r2]
	ldr r2, _081050E0 @ =0x03000FF4
	lsls r1, r0, #0x04
	subs r1, r1, r0
	lsls r1, r1, #0x02
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	adds r0, #0x30
	ldrb r0, [r0, #0x00]
	bl sub_8083F88
	adds r6, r0, #0x0
	ldr r0, _081050E4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0xDC
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r1, [r0, #0x00]
	str r6, [r1, #0x08]
	ldr r1, [r0, #0x00]
	movs r0, #0x1E
	strh r0, [r1, #0x10]
	ldr r0, _081050E8 @ =0x03001034
	mov r9, r0
	ldr r5, _081050EC @ =0x06010000
	ldr r1, _081050F0 @ =0x06017200
	movs r2, #0x80
	lsls r2, r2, #0x03
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	bl _call_via_r3
	ldr r1, _081050F4 @ =0x08198154
	ldr r0, _081050F8 @ =0x081980D8
	subs r7, r1, r0
	mov r1, r9
	ldr r3, [r1, #0x00]
	adds r3, r3, r7
	movs r2, #0x0F
	mov r10, r2
	adds r4, r6, #0x0
	ands r4, r2
	lsls r4, r4, #0x01
	adds r0, r4, #0x0
	adds r0, #0x49
	lsls r0, r0, #0x05
	adds r0, r0, r5
	ldr r1, _081050FC @ =0x000072C0
	adds r1, r5, r1
	movs r2, #0x20
	bl _call_via_r3
	mov r0, r9
	ldr r3, [r0, #0x00]
	adds r3, r3, r7
	adds r4, #0x4A
	lsls r4, r4, #0x05
	adds r4, r4, r5
	ldr r0, _08105100 @ =0x00007340
	adds r5, r5, r0
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r2, #0x20
	bl _call_via_r3
	lsrs r6, r6, #0x04
	cmp r6, #0x00
	beq _081050CC
	mov r1, r9
	ldr r3, [r1, #0x00]
	adds r3, r3, r7
	mov r2, r10
	ands r6, r2
	lsls r4, r6, #0x01
	adds r0, r4, #0x0
	adds r0, #0x49
	lsls r0, r0, #0x05
	ldr r1, _081050EC @ =0x06010000
	adds r0, r0, r1
	ldr r1, _08105104 @ =0x060174A0
	movs r2, #0x20
	bl _call_via_r3
	mov r2, r9
	ldr r3, [r2, #0x00]
	adds r3, r3, r7
	adds r4, #0x4A
	lsls r4, r4, #0x05
	ldr r0, _081050EC @ =0x06010000
	adds r4, r4, r0
	ldr r1, _08105108 @ =0x06017520
	adds r0, r4, #0x0
	movs r2, #0x20
	bl _call_via_r3
_081050CC:
	ldr r0, _0810510C @ =0x08105111
	mov r1, r8
	str r0, [r1, #0x04]
_081050D2:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081050E0: .4byte 0x03000FF4
_081050E4: .4byte 0x03000FD8
_081050E8: .4byte 0x03001034
_081050EC: .4byte 0x06010000
_081050F0: .4byte 0x06017200
_081050F4: .4byte 0x08198154
_081050F8: .4byte 0x081980D8
_081050FC: .4byte 0x000072C0
_08105100: .4byte 0x00007340
_08105104: .4byte 0x060174A0
_08105108: .4byte 0x06017520
_0810510C: .4byte sub_8105110
	thumb_func_start sub_8105110
sub_8105110:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	str r0, [sp, #0x010]
	ldr r0, _0810517C @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xDC
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r3, #0x10
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	ble _08105134
	b _081053A8
_08105134:
	ldr r1, [sp, #0x010]
	ldr r0, [r1, #0x0C]
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08105188
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x0E
	str r1, [sp, #0x000]
	movs r1, #0x0D
	str r1, [sp, #0x004]
	ldr r1, _08105180 @ =0x084FB588
	adds r1, #0x48
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08105184 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x08
	movs r3, #0x04
	bl sub_8084F28
	b _081051BA
	.byte 0x00, 0x00
_0810517C: .4byte 0x03000FD8
_08105180: .4byte 0x084FB588
_08105184: .4byte 0x089F808C
_08105188:
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	movs r1, #0x0E
	str r1, [sp, #0x000]
	movs r1, #0x0D
	str r1, [sp, #0x004]
	ldr r1, _081053B8 @ =0x084FB588
	adds r1, #0x4A
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _081053BC @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x01
	movs r2, #0x08
	movs r3, #0x04
	bl sub_8084F28
_081051BA:
	ldr r6, _081053C0 @ =0x03000FD8
	ldr r0, [r6, #0x00]
	movs r5, #0x93
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	adds r4, r0, #0x0
	lsls r4, r4, #0x10
	asrs r4, r4, #0x10
	adds r4, #0x78
	ldr r0, [r6, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	adds r3, r0, #0x0
	lsls r3, r3, #0x10
	asrs r3, r3, #0x10
	adds r3, #0xA0
	ldr r1, _081053C4 @ =0x00007003
	movs r0, #0x50
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	movs r0, #0x00
	adds r2, r4, #0x0
	bl sub_807BF34
	adds r4, r0, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x1F]
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	strb r0, [r2, #0x1F]
	adds r5, r4, #0x0
	adds r5, #0x9C
	movs r1, #0x30
	str r1, [r5, #0x00]
	ldr r6, _081053C8 @ =0x08198584
	movs r2, #0x00
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	bge _08105248
	adds r0, #0x3F
_08105248:
	asrs r0, r0, #0x06
	muls r1, r0
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldr r7, _081053CC @ =0x08198504
	movs r3, #0x00
	ldsh r1, [r7, r3]
	cmp r1, #0x00
	bge _0810525E
	adds r1, #0x3F
_0810525E:
	asrs r1, r1, #0x06
	ldr r0, [r5, #0x00]
	muls r1, r0
	ldr r0, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	bl sub_807FA50
	str r0, [r4, #0x04]
	ldr r1, [r4, #0x08]
	str r1, [r0, #0x04]
	adds r1, r4, #0x0
	adds r1, #0x0C
	str r1, [r0, #0x08]
	str r5, [sp, #0x014]
	ldr r1, _081053D0 @ =0x0819832C
	ldr r0, _081053D4 @ =0x08198220
	subs r1, r1, r0
	mov r10, r1
	ldr r0, _081053D8 @ =0x03001038
	ldr r2, [r0, #0x00]
	add r2, r10
	movs r0, #0x80
	lsls r0, r0, #0x01
	movs r1, #0x0C
	bl _call_via_r2
	movs r1, #0xFF
	ands r1, r0
	lsls r3, r1, #0x01
	ldr r1, _081053C8 @ =0x08198584
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bge _081052A8
	adds r0, #0x3F
_081052A8:
	asrs r0, r0, #0x06
	ldr r1, [sp, #0x014]
	ldr r2, [r1, #0x00]
	adds r1, r0, #0x0
	muls r1, r2
	ldr r0, [r4, #0x38]
	adds r5, r0, r1
	ldr r1, [r4, #0x3C]
	adds r0, r3, r7
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _081052C4
	adds r0, #0x3F
_081052C4:
	asrs r0, r0, #0x06
	muls r0, r2
	ldr r2, [r4, #0x40]
	adds r2, r2, r0
	adds r0, r5, #0x0
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	movs r6, #0x02
_081052DA:
	ldr r0, _081053D8 @ =0x03001038
	mov r9, r0
	ldr r2, [r0, #0x00]
	add r2, r10
	lsls r0, r6, #0x08
	movs r1, #0x0C
	bl _call_via_r2
	movs r1, #0xFF
	mov r8, r1
	ands r0, r1
	lsls r3, r0, #0x01
	ldr r2, _081053C8 @ =0x08198584
	adds r0, r3, r2
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08105300
	adds r0, #0x3F
_08105300:
	asrs r0, r0, #0x06
	ldr r1, [sp, #0x014]
	ldr r2, [r1, #0x00]
	adds r1, r0, #0x0
	muls r1, r2
	ldr r0, [r4, #0x38]
	adds r5, r0, r1
	ldr r1, [r4, #0x3C]
	ldr r7, _081053CC @ =0x08198504
	adds r0, r3, r7
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _0810531E
	adds r0, #0x3F
_0810531E:
	asrs r0, r0, #0x06
	muls r0, r2
	ldr r2, [r4, #0x40]
	adds r2, r2, r0
	adds r0, r5, #0x0
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	adds r0, r6, #0x1
	mov r1, r9
	ldr r2, [r1, #0x00]
	add r2, r10
	lsls r0, r0, #0x08
	movs r1, #0x0C
	bl _call_via_r2
	mov r2, r8
	ands r0, r2
	lsls r3, r0, #0x01
	ldr r1, _081053C8 @ =0x08198584
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bge _08105356
	adds r0, #0x3F
_08105356:
	asrs r0, r0, #0x06
	ldr r1, [sp, #0x014]
	ldr r2, [r1, #0x00]
	adds r1, r0, #0x0
	muls r1, r2
	ldr r0, [r4, #0x38]
	adds r5, r0, r1
	ldr r1, [r4, #0x3C]
	adds r0, r3, r7
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _08105372
	adds r0, #0x3F
_08105372:
	asrs r0, r0, #0x06
	muls r0, r2
	ldr r2, [r4, #0x40]
	adds r2, r2, r0
	adds r0, r5, #0x0
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	adds r6, #0x02
	cmp r6, #0x0B
	ble _081052DA
	ldr r0, _081053C0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r4, [r0, #0x00]
	ldr r0, _081053DC @ =0x081053E1
	ldr r2, [sp, #0x010]
	str r0, [r2, #0x04]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x3E
	bl MusicPlayerPlaySfx
_081053A8:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081053B8: .4byte 0x084FB588
_081053BC: .4byte 0x089F808C
_081053C0: .4byte 0x03000FD8
_081053C4: .4byte 0x00007003
_081053C8: .4byte 0x08198584
_081053CC: .4byte 0x08198504
_081053D0: .4byte 0x0819832C
_081053D4: .4byte 0x08198220
_081053D8: .4byte 0x03001038
_081053DC: .4byte sub_81053E0
	thumb_func_start sub_81053E0
sub_81053E0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	str r0, [sp, #0x000]
	ldr r0, _081054BC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	mov r1, r8
	adds r1, #0x9C
	ldr r0, [r1, #0x00]
	adds r0, #0x06
	str r0, [r1, #0x00]
	mov r5, r8
	adds r5, #0x0C
	movs r6, #0x00
	ldr r2, _081054C0 @ =0x0819832C
	str r1, [sp, #0x004]
	adds r7, r1, #0x0
	ldr r0, _081054C4 @ =0x08198220
	subs r2, r2, r0
	mov r10, r2
_08105418:
	ldr r0, _081054C8 @ =0x03001038
	ldr r2, [r0, #0x00]
	add r2, r10
	lsls r0, r6, #0x08
	movs r1, #0x0C
	bl _call_via_r2
	adds r4, r0, #0x0
	ldr r2, _081054BC @ =0x03000FD8
	mov r9, r2
	ldr r0, [r2, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	lsls r0, r0, #0x10
	asrs r0, r0, #0x08
	movs r2, #0xF0
	lsls r2, r2, #0x07
	adds r3, r0, r2
	ldr r1, _081054CC @ =0x08198584
	movs r0, #0xFF
	ands r0, r4
	lsls r2, r0, #0x01
	adds r1, r2, r1
	movs r0, #0x00
	ldsh r1, [r1, r0]
	cmp r1, #0x00
	bge _08105458
	adds r1, #0x3F
_08105458:
	asrs r1, r1, #0x06
	ldr r0, [r7, #0x00]
	muls r0, r1
	adds r0, r3, r0
	str r0, [r5, #0x04]
	ldr r0, _081054D0 @ =0x08198504
	adds r0, r2, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08105470
	adds r0, #0x3F
_08105470:
	asrs r1, r0, #0x06
	ldr r0, [r7, #0x00]
	muls r0, r1
	movs r2, #0xA0
	lsls r2, r2, #0x07
	adds r0, r0, r2
	str r0, [r5, #0x0C]
	ldr r5, [r5, #0x00]
	adds r6, #0x01
	cmp r6, #0x0B
	ble _08105418
	ldr r1, [sp, #0x004]
	ldr r0, [r1, #0x00]
	cmp r0, #0x9F
	ble _081054AA
	mov r0, r8
	bl sub_807C298
	mov r2, r9
	ldr r0, [r2, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0x00
	str r1, [r0, #0x00]
	movs r0, #0x28
	ldr r2, [sp, #0x000]
	strh r0, [r2, #0x10]
	str r1, [r2, #0x04]
_081054AA:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081054BC: .4byte 0x03000FD8
_081054C0: .4byte 0x0819832C
_081054C4: .4byte 0x08198220
_081054C8: .4byte 0x03001038
_081054CC: .4byte 0x08198584
_081054D0: .4byte 0x08198504
	thumb_func_start sub_81054D4
sub_81054D4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	str r0, [sp, #0x000]
	ldr r1, _08105668 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	ldr r5, _0810566C @ =0x03000FF4
	ldr r1, [r5, #0x00]
	subs r4, r1, r0
	adds r3, r4, #0x0
	subs r3, #0x3C
	movs r7, #0x7E
	ldrb r1, [r7, r2]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r7, r2]
	adds r0, r4, #0x0
	subs r0, #0x0C
	ldrb r0, [r0, #0x00]
	adds r1, r2, #0x0
	adds r1, #0xF5
	strb r0, [r1, #0x00]
	ldrh r0, [r3, #0x0E]
	movs r1, #0x01
	cmp r0, #0x00
	beq _08105528
	adds r1, r0, #0x0
_08105528:
	adds r0, r2, #0x0
	adds r0, #0xF6
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x12]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x20]
	movs r5, #0x83
	lsls r5, r5, #0x01
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x1C]
	movs r7, #0x81
	lsls r7, r7, #0x01
	mov r10, r7
	mov r5, r10
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x24]
	adds r7, #0x02
	mov r9, r7
	mov r5, r9
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x28]
	adds r7, #0x04
	mov r8, r7
	mov r5, r8
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x14]
	adds r0, r2, #0x0
	adds r0, #0xFC
	strh r1, [r0, #0x00]
	ldrh r0, [r3, #0x18]
	adds r1, r2, #0x0
	adds r1, #0xFE
	strh r0, [r1, #0x00]
	subs r0, r4, #0x7
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r7, #0x23
	adds r1, r2, r7
	strb r0, [r1, #0x00]
	subs r0, r4, #0x5
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	movs r6, #0x96
	lsls r6, r6, #0x01
	adds r1, r2, r6
	strb r0, [r1, #0x00]
	subs r0, r4, #0x4
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	ldr r5, _08105670 @ =0x0000012D
	adds r1, r2, r5
	strb r0, [r1, #0x00]
	ldr r1, _08105668 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _08105648
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	ldr r7, _0810566C @ =0x03000FF4
	ldr r1, [r7, #0x00]
	subs r4, r1, r0
	adds r3, r4, #0x0
	subs r3, #0x3C
	movs r0, #0x7E
	adds r0, r0, r2
	mov r12, r0
	ldrb r1, [r0, #0x00]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	mov r7, r12
	strb r0, [r7, #0x00]
	adds r0, r4, #0x0
	subs r0, #0x0C
	ldrb r0, [r0, #0x00]
	adds r1, r2, #0x0
	adds r1, #0xF5
	strb r0, [r1, #0x00]
	ldrh r0, [r3, #0x0E]
	movs r1, #0x01
	cmp r0, #0x00
	beq _081055EA
	adds r1, r0, #0x0
_081055EA:
	adds r0, r2, #0x0
	adds r0, #0xF6
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x12]
	adds r0, #0x02
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x20]
	movs r7, #0x83
	lsls r7, r7, #0x01
	adds r0, r2, r7
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x1C]
	mov r7, r10
	adds r0, r2, r7
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x24]
	mov r7, r9
	adds r0, r2, r7
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x28]
	mov r7, r8
	adds r0, r2, r7
	strh r1, [r0, #0x00]
	ldrh r1, [r3, #0x14]
	adds r0, r2, #0x0
	adds r0, #0xFC
	strh r1, [r0, #0x00]
	ldrh r0, [r3, #0x18]
	adds r1, r2, #0x0
	adds r1, #0xFE
	strh r0, [r1, #0x00]
	subs r0, r4, #0x7
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	ldr r3, _08105674 @ =0x0000012B
	adds r1, r2, r3
	strb r0, [r1, #0x00]
	subs r0, r4, #0x5
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r2, r6
	strb r0, [r1, #0x00]
	subs r0, r4, #0x4
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r2, r5
	strb r0, [r1, #0x00]
_08105648:
	movs r0, #0x10
	bl sub_80F7538
	movs r0, #0x01
	ldr r5, [sp, #0x000]
	strh r0, [r5, #0x10]
	ldr r0, _08105678 @ =0x0810567D
	str r0, [r5, #0x04]
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08105668: .4byte 0x03000FD8
_0810566C: .4byte 0x03000FF4
_08105670: .4byte 0x0000012D
_08105674: .4byte 0x0000012B
_08105678: .4byte sub_810567C
	thumb_func_start sub_810567C
sub_810567C:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	ldrh r1, [r6, #0x10]
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	beq _08105690
	subs r0, r1, #0x1
	strh r0, [r6, #0x10]
	b _0810577C
_08105690:
	ldr r4, _081056D4 @ =0x03000FD8
	ldr r2, [r4, #0x00]
	ldr r1, _081056D8 @ =0x000002BF
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _0810577C
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	bl sub_8116620
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810577C
	ldr r1, [r4, #0x00]
	ldrb r0, [r1, #0x04]
	cmp r0, #0x00
	bne _081056DC
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _081056DC
	bl sub_8106724
	b _0810577C
	.byte 0x00, 0x00
_081056D4: .4byte 0x03000FD8
_081056D8: .4byte 0x000002BF
_081056DC:
	ldr r5, _08105784 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldr r1, _08105788 @ =0x000002BF
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810577C
	movs r0, #0x01
	bl MusicPlayerStopBgm
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r3, r0
	ldr r7, _0810578C @ =0x03000FF4
	lsls r0, r3, #0x04
	subs r0, r0, r3
	lsls r0, r0, #0x02
	ldr r1, [r7, #0x00]
	adds r4, r1, r0
	adds r0, r3, #0x6
	lsls r0, r0, #0x02
	adds r2, #0x58
	adds r2, r2, r0
	ldr r0, [r2, #0x00]
	adds r0, #0xF6
	ldrh r1, [r0, #0x00]
	strh r1, [r4, #0x0E]
	ldr r0, [r2, #0x00]
	adds r0, #0xFC
	ldrh r0, [r0, #0x00]
	strh r0, [r4, #0x14]
	lsls r1, r1, #0x10
	cmp r1, #0x00
	bne _08105732
	movs r0, #0x01
	strh r0, [r4, #0x0E]
_08105732:
	ldr r2, [r5, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08105774
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	mvns r3, r0
	lsls r0, r3, #0x04
	subs r0, r0, r3
	lsls r0, r0, #0x02
	ldr r1, [r7, #0x00]
	adds r4, r1, r0
	adds r0, r3, #0x6
	lsls r0, r0, #0x02
	adds r1, r2, #0x0
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0xF6
	ldrh r2, [r0, #0x00]
	strh r2, [r4, #0x0E]
	ldr r0, [r1, #0x00]
	adds r0, #0xFC
	ldrh r0, [r0, #0x00]
	strh r0, [r4, #0x14]
	lsls r2, r2, #0x10
	cmp r2, #0x00
	bne _08105774
	movs r0, #0x01
	strh r0, [r4, #0x0E]
_08105774:
	bl stopGameBoyPlayerSerial__Fv
	movs r0, #0x00
	str r0, [r6, #0x04]
_0810577C:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08105784: .4byte 0x03000FD8
_08105788: .4byte 0x000002BF
_0810578C: .4byte 0x03000FF4
	thumb_func_start sub_8105790
sub_8105790:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	ldr r0, _081057DC @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r3, #0xA4
	lsls r3, r3, #0x02
	adds r1, r2, r3
	ldr r1, [r1, #0x00]
	adds r6, r0, #0x0
	cmp r1, #0x00
	beq _081057B0
	movs r5, #0xE9
	lsls r5, r5, #0x02
	adds r1, r2, r5
	movs r0, #0x00
	strb r0, [r1, #0x00]
_081057B0:
	ldr r0, [r6, #0x00]
	movs r1, #0xE6
	lsls r1, r1, #0x02
	adds r5, r0, r1
	ldr r1, _081057E0 @ =0x083BA948
	lsls r2, r4, #0x01
	adds r0, r2, r4
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r3, [r0, #0x00]
	adds r7, r1, #0x0
	cmp r3, #0x00
	beq _081057E8
	ldr r0, _081057E4 @ =0x0300034C
	movs r1, #0x8C
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	b _081057EA
_081057DC: .4byte 0x03000FD8
_081057E0: .4byte 0x083BA948
_081057E4: .4byte 0x0300034C
_081057E8:
	movs r0, #0x00
_081057EA:
	str r0, [r5, #0x00]
	ldr r0, [r6, #0x00]
	movs r5, #0xE7
	lsls r5, r5, #0x02
	adds r3, r0, r5
	adds r0, r2, r4
	lsls r0, r0, #0x02
	adds r1, r7, #0x4
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08105818
	ldr r0, _08105814 @ =0x0300034C
	movs r5, #0x8C
	lsls r5, r5, #0x04
	adds r0, r0, r5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _0810581A
_08105814: .4byte 0x0300034C
_08105818:
	movs r0, #0x00
_0810581A:
	str r0, [r3, #0x00]
	ldr r0, [r6, #0x00]
	movs r1, #0xE8
	lsls r1, r1, #0x02
	adds r3, r0, r1
	adds r0, r2, r4
	lsls r0, r0, #0x02
	adds r1, r7, #0x0
	adds r1, #0x08
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _0810584C
	ldr r0, _08105848 @ =0x0300034C
	movs r2, #0x8C
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _0810584E
	.byte 0x00, 0x00
_08105848: .4byte 0x0300034C
_0810584C:
	movs r0, #0x00
_0810584E:
	str r0, [r3, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8105858
sub_8105858:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	ldr r5, _08105888 @ =0x03000FD8
	movs r0, #0xE9
	lsls r0, r0, #0x02
	mov r12, r0
	mov r8, r5
	movs r7, #0xE6
	lsls r7, r7, #0x02
	movs r6, #0x00
_0810586E:
	ldr r0, [r5, #0x00]
	mov r1, r12
	adds r3, r0, r1
	ldrb r2, [r3, #0x00]
	lsls r1, r2, #0x02
	adds r0, r0, r7
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	cmp r2, #0x02
	bne _0810588C
	strb r6, [r3, #0x00]
	b _08105890
	.byte 0x00, 0x00
_08105888: .4byte 0x03000FD8
_0810588C:
	adds r0, r2, #0x1
	strb r0, [r3, #0x00]
_08105890:
	cmp r4, #0x00
	beq _0810586E
	mov r2, r8
	ldr r1, [r2, #0x00]
	movs r3, #0xE9
	lsls r3, r3, #0x02
	adds r0, r1, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0810590C
	ldr r2, _081058EC @ =0x0000033E
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bhi _081058CA
	ldr r1, _081058F0 @ =0x083BA8FC
	ldr r0, _081058F4 @ =0x0300034C
	movs r3, #0x8C
	lsls r3, r3, #0x04
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	lsls r2, r0, #0x02
	adds r1, r2, r1
	ldr r0, [r1, #0x00]
	cmp r4, r0
	bne _081058CA
	ldr r0, _081058F8 @ =0x083BA910
	adds r0, r2, r0
	ldr r4, [r0, #0x00]
_081058CA:
	mov r0, r8
	ldr r2, [r0, #0x00]
	ldr r0, [r2, #0x7C]
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bne _08105900
	ldr r1, _081058FC @ =0x000003A5
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x20]
	b _0810590C
_081058EC: .4byte 0x0000033E
_081058F0: .4byte 0x083BA8FC
_081058F4: .4byte 0x0300034C
_081058F8: .4byte 0x083BA910
_081058FC: .4byte 0x000003A5
_08105900:
	ldr r3, _08105918 @ =0x000003A5
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x00]
_0810590C:
	adds r0, r4, #0x0
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08105918: .4byte 0x000003A5
	thumb_func_start sub_810591C
sub_810591C:
	push {r4, r5, r6, r7, lr}
	ldr r0, _08105944 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x40]
	cmp r0, #0x00
	bne _08105940
	ldr r0, [r1, #0x44]
	cmp r0, #0x00
	bne _08105940
	ldrb r2, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	beq _08105948
	movs r0, #0x03
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x0B]
_08105940:
	movs r0, #0x00
	b _081059CE
_08105944: .4byte 0x03000FD8
_08105948:
	movs r7, #0x00
	adds r3, r1, #0x0
	adds r3, #0x58
	ldr r5, _081059D4 @ =0x00000111
	movs r6, #0x01
_08105952:
	ldr r2, [r3, #0x00]
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r4, #0x38
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	ldr r2, [r3, #0x04]
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	ldr r2, [r3, #0x08]
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	ldr r2, [r3, #0x0C]
	adds r0, r2, r5
	ldrb r1, [r0, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08105940
	adds r3, #0x10
	adds r7, #0x04
	cmp r7, #0x07
	ble _08105952
	movs r0, #0x01
_081059CE:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_081059D4: .4byte 0x00000111
	thumb_func_start sub_81059D8
sub_81059D8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r9, r0
	str r1, [sp, #0x000]
	movs r7, #0x00
	ldr r0, _08105A44 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r2, _08105A48 @ =0x000002BE
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x1A
	lsrs r1, r1, #0x1D
	cmp r7, r1
	bge _08105A76
	ldr r0, _08105A4C @ =0x03000FDC
	ldr r1, [r0, #0x00]
	ldr r2, _08105A50 @ =0x00008E4E
	adds r1, r1, r2
	ldrh r1, [r1, #0x00]
	mov r10, r0
	cmp r1, r9
	bgt _08105A76
	ldr r4, _08105A54 @ =0x00008E4A
	movs r3, #0x00
_08105A10:
	mov r0, r10
	ldr r1, [r0, #0x00]
	ldr r0, _08105A50 @ =0x00008E4E
	adds r2, r1, r0
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	cmp r0, r9
	bne _08105A58
	adds r1, r1, r4
	adds r1, r1, r7
	ldrb r0, [r1, #0x00]
	ldr r2, [sp, #0x000]
	adds r0, r0, r2
	strb r0, [r1, #0x00]
	mov r1, r10
	ldr r0, [r1, #0x00]
	adds r0, r0, r4
	adds r1, r0, r7
	ldrb r0, [r1, #0x00]
	cmp r0, #0x09
	bhi _08105A3C
	b _08105BF0
_08105A3C:
	movs r0, #0x09
	strb r0, [r1, #0x00]
	b _08105BF0
	.byte 0x00, 0x00
_08105A44: .4byte 0x03000FD8
_08105A48: .4byte 0x000002BE
_08105A4C: .4byte 0x03000FDC
_08105A50: .4byte 0x00008E4E
_08105A54: .4byte 0x00008E4A
_08105A58:
	adds r3, #0x02
	adds r7, #0x01
	ldr r1, _08105B18 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r1, _08105B1C @ =0x000002BE
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1D
	cmp r7, r0
	bge _08105A76
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	cmp r0, r9
	ble _08105A10
_08105A76:
	ldr r2, _08105B18 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r1, _08105B1C @ =0x000002BE
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r1, r0, #0x1A
	lsrs r0, r1, #0x1D
	cmp r0, #0x03
	bls _08105A8A
	b _08105BF0
_08105A8A:
	adds r4, r0, #0x0
	ldr r2, _08105B20 @ =0x03000FDC
	mov r10, r2
	cmp r4, r7
	bgt _08105A96
	b _08105BB0
_08105A96:
	mov r6, r10
	ldr r0, _08105B24 @ =0x00008E4A
	mov r8, r0
	lsls r3, r4, #0x01
	subs r5, r3, #0x2
	ldr r1, _08105B28 @ =0x00008E4E
	mov r12, r1
	subs r1, r7, r4
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x00
	beq _08105B2C
	cmp r1, #0x03
	bge _08105AF8
	cmp r1, #0x02
	bge _08105AD4
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	add r0, r12
	adds r1, r0, r3
	adds r0, r0, r5
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r5, r3, #0x4
	adds r4, r2, #0x0
_08105AD4:
	mov r2, r10
	ldr r0, [r2, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	mov r1, r10
	ldr r0, [r1, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r5
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r5, #0x02
	adds r4, r2, #0x0
_08105AF8:
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r5
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r5, #0x02
	b _08105BAA
_08105B18: .4byte 0x03000FD8
_08105B1C: .4byte 0x000002BE
_08105B20: .4byte 0x03000FDC
_08105B24: .4byte 0x00008E4A
_08105B28: .4byte 0x00008E4E
_08105B2C:
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r5
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r3, r5, #0x2
	adds r4, r2, #0x0
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r3, r5, #0x4
	adds r4, r2, #0x0
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r3, r5, #0x6
	adds r4, r2, #0x0
	ldr r0, [r6, #0x00]
	add r0, r8
	adds r1, r0, r4
	subs r2, r4, #0x1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	strb r0, [r1, #0x00]
	ldr r0, [r6, #0x00]
	lsls r1, r4, #0x01
	add r0, r12
	adds r1, r0, r1
	adds r0, r0, r3
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	subs r5, #0x08
_08105BAA:
	adds r4, r2, #0x0
	cmp r4, r7
	bgt _08105B2C
_08105BB0:
	mov r2, r10
	ldr r0, [r2, #0x00]
	ldr r1, _08105C00 @ =0x00008E4A
	adds r0, r0, r1
	adds r0, r0, r4
	mov r2, sp
	ldrb r2, [r2, #0x00]
	strb r2, [r0, #0x00]
	mov r1, r10
	ldr r0, [r1, #0x00]
	lsls r1, r4, #0x01
	ldr r2, _08105C04 @ =0x00008E4E
	adds r0, r0, r2
	adds r0, r0, r1
	mov r1, r9
	strh r1, [r0, #0x00]
	ldr r0, _08105C08 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r1, _08105C0C @ =0x000002BE
	adds r2, r2, r1
	ldrb r3, [r2, #0x00]
	lsls r1, r3, #0x1A
	lsrs r1, r1, #0x1D
	adds r1, #0x01
	movs r0, #0x07
	ands r1, r0
	lsls r1, r1, #0x03
	movs r0, #0x39
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
_08105BF0:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08105C00: .4byte 0x00008E4A
_08105C04: .4byte 0x00008E4E
_08105C08: .4byte 0x03000FD8
_08105C0C: .4byte 0x000002BE
	thumb_func_start sub_8105C10
sub_8105C10:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	ldr r1, _08105C68 @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r0, r1, r2
	ldr r2, [r0, #0x00]
	ldr r0, _08105C6C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r4, _08105C70 @ =0x000002BE
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1A
	lsrs r5, r0, #0x1D
	movs r4, #0x00
	mov r9, r1
	cmp r4, r5
	bge _08105CF6
	movs r6, #0x7F
	ldr r7, _08105C74 @ =0x03000FDC
	mov r8, r7
	ldr r0, _08105C78 @ =0x083BE67C
	mov r12, r0
	ldr r1, _08105C7C @ =0x083BBDD0
	mov r10, r1
_08105C48:
	mov r7, r8
	ldr r0, [r7, #0x00]
	lsls r1, r4, #0x01
	ldr r7, _08105C80 @ =0x00008E4E
	adds r0, r0, r7
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	lsrs r0, r1, #0x07
	cmp r0, #0x02
	beq _08105C92
	cmp r0, #0x02
	bgt _08105C84
	cmp r0, #0x01
	beq _08105C8E
	b _08105CBA
	.byte 0x00, 0x00
_08105C68: .4byte 0x0300034C
_08105C6C: .4byte 0x03000FD8
_08105C70: .4byte 0x000002BE
_08105C74: .4byte 0x03000FDC
_08105C78: .4byte 0x083BE67C
_08105C7C: .4byte 0x083BBDD0
_08105C80: .4byte 0x00008E4E
_08105C84:
	cmp r0, #0x03
	beq _08105CA6
	cmp r0, #0x04
	beq _08105CB0
	b _08105CBA
_08105C8E:
	movs r3, #0x0C
	b _08105CBA
_08105C92:
	adds r0, r6, #0x0
	ands r0, r1
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r1, r1, #0x02
	add r1, r12
	ldrb r0, [r1, #0x11]
	adds r3, r0, #0x0
	adds r3, #0x0C
	b _08105CBA
_08105CA6:
	adds r0, r6, #0x0
	ands r0, r1
	adds r3, r0, #0x0
	adds r3, #0x08
	b _08105CBA
_08105CB0:
	adds r0, r6, #0x0
	ands r0, r1
	lsls r0, r0, #0x04
	add r0, r10
	ldrb r3, [r0, #0x02]
_08105CBA:
	movs r0, #0x0B
	muls r0, r4
	adds r0, #0x32
	movs r1, #0xFF
	ands r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x02
	movs r0, #0x77
	strh r0, [r2, #0x00]
	adds r2, #0x02
	adds r1, r3, #0x0
	adds r1, #0xA8
	movs r0, #0x00
	cmp r3, #0x05
	beq _08105CE4
	cmp r3, #0x07
	beq _08105CE4
	cmp r3, #0x08
	beq _08105CE4
	cmp r3, #0x09
	bne _08105CE6
_08105CE4:
	movs r0, #0x01
_08105CE6:
	adds r0, #0x0B
	lsls r0, r0, #0x0C
	orrs r1, r0
	strh r1, [r2, #0x00]
	adds r2, #0x04
	adds r4, #0x01
	cmp r4, r5
	blt _08105C48
_08105CF6:
	movs r0, #0x88
	lsls r0, r0, #0x04
	add r0, r9
	str r2, [r0, #0x00]
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8105D0C
sub_8105D0C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r7, r0, #0x0
	ldrh r1, [r7, #0x10]
	movs r2, #0x10
	ldsh r0, [r7, r2]
	cmp r0, #0x00
	beq _08105D26
	subs r0, r1, #0x1
	strh r0, [r7, #0x10]
	b _08105DDA
_08105D26:
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08105DDA
	ldr r0, _08105DE8 @ =0x03000FD8
	mov r9, r0
	ldr r1, [r0, #0x00]
	ldr r2, _08105DEC @ =0x0000033F
	mov r8, r2
	adds r0, r1, r2
	ldrb r2, [r0, #0x00]
	adds r0, r2, #0x6
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r6, [r1, #0x00]
	adds r5, r6, #0x0
	adds r5, #0x08
	ldr r3, _08105DF0 @ =0x00002038
	cmp r2, #0x00
	beq _08105D54
	adds r3, #0x2F
_08105D54:
	adds r0, r5, #0x0
	movs r1, #0x00
	adds r2, r3, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08105DF4 @ =0x00008004
	movs r1, #0x03
	movs r2, #0x02
	movs r3, #0x00
	bl sub_8084338
	adds r4, r0, #0x0
	str r4, [r7, #0x08]
	bl sub_807BC90
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _08105D7C
	adds r0, #0xFF
_08105D7C:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x00]
	ldr r1, [r5, #0x3C]
	ldr r0, [r5, #0x40]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _08105D8C
	adds r0, #0xFF
_08105D8C:
	asrs r1, r0, #0x08
	adds r0, r6, #0x0
	adds r0, #0xCC
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r6, #0x0
	adds r1, #0xCD
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	strh r0, [r4, #0x02]
	ldrb r1, [r4, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r4, #0x12]
	ldr r0, _08105DF8 @ =0x083B950C
	ldrb r0, [r0, #0x03]
	strh r0, [r7, #0x10]
	ldr r0, _08105DFC @ =0x08105E01
	str r0, [r7, #0x04]
	mov r1, r9
	ldr r0, [r1, #0x00]
	add r0, r8
	ldrb r0, [r0, #0x00]
	movs r2, #0xEF
	cmp r0, #0x00
	beq _08105DD0
	movs r2, #0xFD
_08105DD0:
	movs r1, #0x01
	negs r1, r1
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
_08105DDA:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08105DE8: .4byte 0x03000FD8
_08105DEC: .4byte 0x0000033F
_08105DF0: .4byte 0x00002038
_08105DF4: .4byte 0x00008004
_08105DF8: .4byte 0x083B950C
_08105DFC: .4byte sub_8105E00
	thumb_func_start sub_8105E00
sub_8105E00:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08105E14
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _08105E58
_08105E14:
	ldr r0, [r4, #0x08]
	bl sub_807FB64
	ldr r0, _08105E60 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r2, [r0, #0x00]
	adds r0, r2, #0x6
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	movs r1, #0x04
	cmp r2, #0x00
	beq _08105E3A
	movs r1, #0x01
_08105E3A:
	ldr r3, _08105E64 @ =0x00002001
	cmp r2, #0x00
	beq _08105E42
	adds r3, #0x4D
_08105E42:
	adds r2, r3, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x10
	strh r0, [r4, #0x10]
	ldr r1, _08105E68 @ =0x08105E6D
	str r1, [r4, #0x04]
	adds r0, r4, #0x0
	bl _call_via_r1
_08105E58:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08105E60: .4byte 0x03000FD8
_08105E64: .4byte 0x00002001
_08105E68: .4byte sub_8105E6C
	thumb_func_start sub_8105E6C
sub_8105E6C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r7, r0, #0x0
	ldrh r0, [r7, #0x10]
	movs r1, #0x10
	ldsh r2, [r7, r1]
	cmp r2, #0x00
	beq _08105E86
	subs r0, #0x01
	strh r0, [r7, #0x10]
	b _08105F10
_08105E86:
	ldr r0, _08105F1C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x02
	adds r0, r1, r3
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r6, [r1, #0x00]
	adds r4, r6, #0x0
	adds r4, #0x08
	ldr r5, [r7, #0x08]
	movs r0, #0x01
	negs r0, r0
	mov r8, r0
	str r2, [sp, #0x000]
	adds r0, r5, #0x0
	movs r1, #0x01
	mov r2, r8
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	adds r0, r5, #0x0
	bl sub_807BC90
	ldr r0, [r4, #0x38]
	cmp r0, #0x00
	bge _08105EC4
	adds r0, #0xFF
_08105EC4:
	asrs r0, r0, #0x08
	strh r0, [r5, #0x00]
	ldr r1, [r4, #0x3C]
	ldr r0, [r4, #0x40]
	subs r1, r1, r0
	cmp r1, #0x00
	bge _08105ED4
	adds r1, #0xFF
_08105ED4:
	asrs r1, r1, #0x08
	adds r0, r6, #0x0
	adds r0, #0xCC
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r6, #0x0
	adds r1, #0xCD
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	strh r0, [r5, #0x02]
	ldrb r1, [r5, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r5, #0x12]
	ldr r0, _08105F20 @ =0x083B950C
	ldrb r0, [r0, #0x01]
	strh r0, [r7, #0x10]
	ldr r0, _08105F24 @ =0x08106875
	str r0, [r7, #0x04]
	movs r0, #0x29
	mov r1, r8
	bl MusicPlayerPlaySfx
_08105F10:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08105F1C: .4byte 0x03000FD8
_08105F20: .4byte 0x083B950C
_08105F24: .4byte sub_8106874
	thumb_func_start sub_8105F28
sub_8105F28:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r6, r0, #0x0
	ldrh r0, [r6, #0x10]
	movs r2, #0x10
	ldsh r1, [r6, r2]
	mov r8, r1
	cmp r1, #0x00
	beq _08105F48
	subs r0, #0x01
	strh r0, [r6, #0x10]
	b _08105FFC
_08105F48:
	ldr r0, _0810600C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r2, _08106010 @ =0x0000033F
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r7, [r1, #0x00]
	adds r5, r7, #0x0
	adds r5, #0x08
	ldr r4, [r6, #0x08]
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	mov r10, r1
	mov r1, r10
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, _08106014 @ =0x00002088
	adds r0, r4, #0x0
	bl sub_807FB78
	movs r2, #0x01
	negs r2, r2
	mov r9, r2
	mov r0, r8
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	adds r0, r4, #0x0
	bl sub_807BC90
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _08105FAC
	adds r0, #0xFF
_08105FAC:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x00]
	ldr r1, [r5, #0x3C]
	ldr r0, [r5, #0x40]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _08105FBC
	adds r0, #0xFF
_08105FBC:
	asrs r1, r0, #0x08
	adds r0, r7, #0x0
	adds r0, #0xCC
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r7, #0x0
	adds r1, #0xCD
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	strh r0, [r4, #0x02]
	ldrb r1, [r4, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	mov r1, r10
	orrs r0, r1
	strb r0, [r4, #0x12]
	ldr r0, _08106018 @ =0x00000155
	mov r1, r9
	bl MusicPlayerPlaySfx
	movs r0, #0x40
	strh r0, [r6, #0x10]
	ldr r1, _0810601C @ =0x08106841
	str r1, [r6, #0x04]
	adds r0, r6, #0x0
	bl _call_via_r1
_08105FFC:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810600C: .4byte 0x03000FD8
_08106010: .4byte 0x0000033F
_08106014: .4byte 0x00002088
_08106018: .4byte 0x00000155
_0810601C: .4byte sub_8106840
	thumb_func_start sub_8106020
sub_8106020:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r7, r0, #0x0
	ldrh r0, [r7, #0x10]
	movs r2, #0x10
	ldsh r1, [r7, r2]
	mov r8, r1
	cmp r1, #0x00
	beq _0810603E
	subs r0, #0x01
	strh r0, [r7, #0x10]
	b _081060D2
_0810603E:
	ldr r0, _081060E0 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r6, [r1, #0x00]
	adds r5, r6, #0x0
	adds r5, #0x08
	ldr r4, [r7, #0x08]
	ldr r1, _081060E4 @ =0x00008004
	adds r0, r4, #0x0
	bl sub_807FB78
	movs r0, #0x01
	negs r0, r0
	mov r9, r0
	mov r1, r8
	str r1, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x00
	mov r2, r9
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	adds r0, r4, #0x0
	bl sub_807BC90
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _08106086
	adds r0, #0xFF
_08106086:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x00]
	ldr r1, [r5, #0x3C]
	ldr r0, [r5, #0x40]
	subs r1, r1, r0
	cmp r1, #0x00
	bge _08106096
	adds r1, #0xFF
_08106096:
	asrs r1, r1, #0x08
	adds r0, r6, #0x0
	adds r0, #0xCC
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r6, #0x0
	adds r1, #0xCD
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	strh r0, [r4, #0x02]
	ldrb r1, [r4, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r4, #0x12]
	ldr r0, _081060E8 @ =0x083B950C
	ldrb r0, [r0, #0x00]
	strh r0, [r7, #0x10]
	ldr r0, _081060EC @ =0x081060F1
	str r0, [r7, #0x04]
	movs r0, #0x28
	mov r1, r9
	bl MusicPlayerPlaySfx
_081060D2:
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081060E0: .4byte 0x03000FD8
_081060E4: .4byte 0x00008004
_081060E8: .4byte 0x083B950C
_081060EC: .4byte sub_81060F0
	thumb_func_start sub_81060F0
sub_81060F0:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08106104
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _08106164
_08106104:
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r7, _0810616C @ =0x03000FD8
	ldr r1, [r7, #0x00]
	movs r6, #0xD0
	lsls r6, r6, #0x02
	adds r0, r1, r6
	ldrb r2, [r0, #0x00]
	adds r0, r2, #0x6
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x08
	ldr r3, _08106170 @ =0x00002038
	cmp r2, #0x00
	beq _0810612C
	adds r3, #0x2F
_0810612C:
	adds r0, r5, #0x0
	movs r1, #0x03
	adds r2, r3, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08106174 @ =0x08106179
	str r0, [r4, #0x04]
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	ldrb r0, [r0, #0x00]
	movs r2, #0xE9
	cmp r0, #0x00
	beq _0810615A
	adds r2, #0x19
_0810615A:
	movs r1, #0x01
	negs r1, r1
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
_08106164:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810616C: .4byte 0x03000FD8
_08106170: .4byte 0x00002038
_08106174: .4byte sub_8106178
	thumb_func_start sub_8106178
sub_8106178:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r5, _08106204 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r2, [r0, #0x00]
	adds r0, r2, #0x6
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x08
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081061FC
	adds r0, r2, #0x0
	movs r1, #0x04
	cmp r0, #0x00
	beq _081061AC
	movs r1, #0x01
_081061AC:
	ldr r2, _08106208 @ =0x00002001
	cmp r0, #0x00
	beq _081061B4
	adds r2, #0x4D
_081061B4:
	adds r0, r4, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r5, #0x00]
	ldr r2, _0810620C @ =0x0000033F
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x08
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08106210 @ =0x08106791
	str r0, [r6, #0x04]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x53
	bl MusicPlayerPlaySfx
_081061FC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106204: .4byte 0x03000FD8
_08106208: .4byte 0x00002001
_0810620C: .4byte 0x0000033F
_08106210: .4byte sub_8106790
	thumb_func_start sub_8106214
sub_8106214:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldrh r1, [r6, #0x10]
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	beq _08106228
	subs r0, r1, #0x1
	strh r0, [r6, #0x10]
	b _0810627C
_08106228:
	ldr r5, _08106284 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	ldr r2, _08106288 @ =0x0000033F
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	movs r4, #0x01
	negs r4, r4
	adds r1, r4, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r5, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	adds r1, r4, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, _0810628C @ =0x0810136D
	str r0, [r6, #0x04]
_0810627C:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106284: .4byte 0x03000FD8
_08106288: .4byte 0x0000033F
_0810628C: .4byte sub_810136C
	thumb_func_start sub_8106290
sub_8106290:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	ldrh r1, [r6, #0x10]
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	beq _081062A6
	subs r0, r1, #0x1
	strh r0, [r6, #0x10]
	b _08106396
_081062A6:
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106396
	movs r4, #0x00
	ldr r5, _08106368 @ =0x03000FD8
_081062B4:
	ldr r0, [r5, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r1, r4, #0x18
	lsrs r1, r1, #0x18
	movs r2, #0x00
	bl sub_8115048
	adds r1, r4, #0x1
	ldr r0, [r5, #0x00]
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	movs r2, #0x00
	bl sub_8115048
	adds r1, r4, #0x2
	ldr r0, [r5, #0x00]
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	movs r2, #0x00
	bl sub_8115048
	adds r1, r4, #0x3
	ldr r0, [r5, #0x00]
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	movs r2, #0x00
	bl sub_8115048
	adds r4, #0x04
	cmp r4, #0x07
	ble _081062B4
	ldr r0, _0810636C @ =0x00007009
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x01
	bl sub_8084338
	adds r4, r0, #0x0
	ldr r5, _08106368 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r4, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_807BC90
	movs r1, #0x00
	movs r0, #0x78
	strh r0, [r4, #0x00]
	ldr r0, _08106370 @ =0x0000FFF0
	strh r0, [r4, #0x02]
	strh r1, [r4, #0x0E]
	ldrb r0, [r4, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r4, #0x12]
	ldr r1, [r5, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x10]
	ldrh r2, [r0, #0x14]
	ldrh r3, [r4, #0x14]
	adds r1, #0x84
	ldr r1, [r1, #0x00]
	cmp r1, #0x00
	beq _08106374
	ldr r0, [r1, #0x10]
	ldrh r0, [r0, #0x14]
	orrs r0, r2
	orrs r0, r3
	mvns r0, r0
	b _08106378
	.byte 0x00, 0x00
_08106368: .4byte 0x03000FD8
_0810636C: .4byte 0x00007009
_08106370: .4byte 0x0000FFF0
_08106374:
	orrs r2, r3
	mvns r0, r2
_08106378:
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x000]
	movs r0, #0x04
	movs r1, #0x00
	movs r2, #0x40
	ldr r3, _081063A0 @ =0x0000FFFF
	bl sub_807F708
	bl sub_810CAD0
	movs r0, #0x10
	strh r0, [r6, #0x10]
	ldr r0, _081063A4 @ =0x081066DD
	str r0, [r6, #0x04]
_08106396:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081063A0: .4byte 0x0000FFFF
_081063A4: .4byte sub_81066DC
	thumb_func_start sub_81063A8
sub_81063A8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _081063BC
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _081063FE
_081063BC:
	ldr r0, _08106404 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r3, [r0, #0x00]
	ldrh r0, [r3, #0x02]
	adds r0, #0x10
	strh r0, [r3, #0x02]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x5F
	ble _081063FE
	movs r2, #0x60
	strh r2, [r3, #0x02]
	ldrb r1, [r3, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	movs r1, #0x07
	negs r1, r1
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x12]
	strh r2, [r4, #0x10]
	ldr r0, _08106408 @ =0x0810640D
	str r0, [r4, #0x04]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8B
	bl MusicPlayerPlaySfx
_081063FE:
	pop {r4}
	pop {r0}
	bx r0
_08106404: .4byte 0x03000FD8
_08106408: .4byte sub_810640C
	thumb_func_start sub_810640C
sub_810640C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x014
	adds r6, r0, #0x0
	ldrh r0, [r6, #0x10]
	movs r2, #0x10
	ldsh r1, [r6, r2]
	mov r8, r1
	cmp r1, #0x00
	beq _0810642A
	subs r0, #0x01
	strh r0, [r6, #0x10]
	b _081064C8
_0810642A:
	ldr r0, _081064D8 @ =0x03000FD8
	ldr r5, [r0, #0x00]
	movs r1, #0x00
	adds r0, r5, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810644E
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	negs r0, r0
	lsrs r1, r0, #0x1F
_0810644E:
	lsls r0, r1, #0x02
	adds r1, r5, #0x0
	adds r1, #0x80
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r2, r0, #0x0
	adds r2, #0x08
	ldr r0, _081064DC @ =0x03000FDC
	mov r9, r0
	ldr r3, [r0, #0x00]
	ldr r1, [r2, #0x38]
	cmp r1, #0x00
	bge _0810646A
	adds r1, #0xFF
_0810646A:
	asrs r1, r1, #0x08
	ldr r7, _081064E0 @ =0x00008E10
	adds r0, r3, r7
	strh r1, [r0, #0x00]
	ldr r1, [r2, #0x3C]
	ldr r0, [r2, #0x40]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _0810647E
	adds r0, #0xFF
_0810647E:
	asrs r0, r0, #0x08
	subs r0, #0x08
	ldr r2, _081064E4 @ =0x00008E12
	adds r1, r3, r2
	strh r0, [r1, #0x00]
	ldr r0, _081064E8 @ =0x00008E14
	adds r1, r3, r0
	movs r0, #0xF0
	strh r0, [r1, #0x00]
	ldr r4, _081064EC @ =0x082010BC
	movs r0, #0x44
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	movs r1, #0xB4
	lsls r1, r1, #0x01
	str r1, [sp, #0x000]
	mov r2, r9
	ldr r1, [r2, #0x00]
	adds r1, r1, r7
	str r1, [sp, #0x004]
	mov r1, r8
	str r1, [sp, #0x008]
	movs r1, #0x37
	str r1, [sp, #0x00C]
	ldr r1, _081064F0 @ =0x08106565
	str r1, [sp, #0x010]
	movs r1, #0x07
	adds r2, r4, #0x0
	movs r3, #0x0F
	bl __4WIPEUcPcUcUsPUsiiPFPs_v
	str r0, [r5, #0x00]
	ldr r0, _081064F4 @ =0x08106689
	str r0, [r6, #0x04]
_081064C8:
	add sp, #0x014
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081064D8: .4byte 0x03000FD8
_081064DC: .4byte 0x03000FDC
_081064E0: .4byte 0x00008E10
_081064E4: .4byte 0x00008E12
_081064E8: .4byte 0x00008E14
_081064EC: .4byte 0x082010BC
_081064F0: .4byte sub_8106564
_081064F4: .4byte sub_8106688
	thumb_func_start sub_81064F8
sub_81064F8:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r0, _08106530 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	ldr r0, [r3, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x40
	ldrh r0, [r1, #0x00]
	subs r2, r0, #0x1
	movs r5, #0x18
	ldsh r0, [r4, r5]
	cmp r0, #0x00
	bge _08106514
	adds r0, #0xFF
_08106514:
	asrs r0, r0, #0x08
	subs r0, r2, r0
	strh r0, [r1, #0x00]
	ldrh r0, [r4, #0x18]
	adds r0, #0x19
	strh r0, [r4, #0x18]
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08106534
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _0810655A
_08106530: .4byte 0x03000FD8
_08106534:
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r0, r3, r5
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	movs r2, #0xE8
	cmp r0, #0x00
	beq _08106548
	movs r2, #0xFA
_08106548:
	movs r1, #0x01
	negs r1, r1
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
	movs r0, #0x28
	strh r0, [r4, #0x10]
	ldr r0, _08106560 @ =0x08106651
	str r0, [r4, #0x04]
_0810655A:
	pop {r4, r5}
	pop {r0}
	bx r0
_08106560: .4byte sub_8106650
	thumb_func_start sub_8106564
sub_8106564:
	push {r4, r5, lr}
	ldr r0, _081065B4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x44
	movs r1, #0x00
	strh r1, [r0, #0x00]
	ldr r4, _081065B8 @ =0x03001034
	ldr r1, _081065BC @ =0x02000080
	movs r5, #0x80
	lsls r5, r5, #0x02
	ldr r3, [r4, #0x00]
	movs r0, #0x00
	adds r2, r5, #0x0
	bl _call_via_r3
	ldr r1, _081065C0 @ =0x02000280
	ldr r3, [r4, #0x00]
	movs r0, #0x00
	adds r2, r5, #0x0
	bl _call_via_r3
	ldr r1, _081065C4 @ =0x0300034C
	ldr r0, _081065C8 @ =0x0000FFFF
	strh r0, [r1, #0x00]
	movs r0, #0x01
	negs r0, r0
	strh r0, [r1, #0x02]
	ldr r0, _081065CC @ =0x081065D1
	movs r1, #0x00
	bl sub_807FF48
	movs r1, #0x20
	strh r1, [r0, #0x10]
	pop {r4, r5}
	pop {r0}
	bx r0
_081065B4: .4byte 0x03000FD8
_081065B8: .4byte 0x03001034
_081065BC: .4byte 0x02000080
_081065C0: .4byte 0x02000280
_081065C4: .4byte 0x0300034C
_081065C8: .4byte 0x0000FFFF
_081065CC: .4byte sub_81065D0
	thumb_func_start sub_81065D0
sub_81065D0:
	push {r4, lr}
	adds r3, r0, #0x0
	ldrh r0, [r3, #0x10]
	movs r1, #0x10
	ldsh r4, [r3, r1]
	cmp r4, #0x00
	beq _081065E4
	subs r0, #0x01
	strh r0, [r3, #0x10]
	b _081065F8
_081065E4:
	ldr r0, _08106600 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, _08106604 @ =0x000002BF
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	str r4, [r3, #0x04]
_081065F8:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106600: .4byte 0x03000FD8
_08106604: .4byte 0x000002BF
	thumb_func_start sub_8106608
sub_8106608:
	push {r4, r5, lr}
	adds r2, r0, #0x0
	ldr r0, _0810664C @ =0x03000FD8
	ldr r4, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x40
	ldrh r0, [r1, #0x00]
	subs r3, r0, #0x1
	movs r5, #0x18
	ldsh r0, [r2, r5]
	cmp r0, #0x00
	bge _08106624
	adds r0, #0xFF
_08106624:
	asrs r0, r0, #0x08
	subs r0, r3, r0
	movs r3, #0x00
	strh r0, [r1, #0x00]
	ldrh r0, [r2, #0x18]
	adds r0, #0x19
	strh r0, [r2, #0x18]
	ldr r0, [r4, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x40
	movs r4, #0x00
	ldsh r0, [r1, r4]
	cmp r0, #0x00
	bgt _08106644
	strh r3, [r1, #0x00]
	str r3, [r2, #0x04]
_08106644:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810664C: .4byte 0x03000FD8
	thumb_func_start sub_8106650
sub_8106650:
	push {lr}
	adds r2, r0, #0x0
	movs r1, #0x10
	ldsh r0, [r2, r1]
	cmp r0, #0x00
	beq _08106678
	ldr r0, _08106674 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x00]
	adds r1, #0x40
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	ldrh r0, [r2, #0x10]
	subs r0, #0x01
	strh r0, [r2, #0x10]
	b _0810667E
	.byte 0x00, 0x00
_08106674: .4byte 0x03000FD8
_08106678:
	strh r0, [r2, #0x18]
	ldr r0, _08106684 @ =0x08106609
	str r0, [r2, #0x04]
_0810667E:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106684: .4byte sub_8106608
	thumb_func_start sub_8106688
sub_8106688:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, _081066C4 @ =0x0200000C
	ldrh r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x10
	ldr r1, _081066C8 @ =0x0200001E
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	strh r0, [r2, #0x00]
	ldr r2, _081066CC @ =0x03001034
	ldr r0, _081066D0 @ =0x11111111
	ldr r1, _081066D4 @ =0x06008000
	ldr r3, [r2, #0x00]
	movs r2, #0x20
	bl _call_via_r3
	movs r1, #0x00
	movs r0, #0x40
	strh r0, [r4, #0x10]
	strh r1, [r4, #0x18]
	ldr r0, _081066D8 @ =0x081064F9
	str r0, [r4, #0x04]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081066C4: .4byte 0x0200000C
_081066C8: .4byte 0x0200001E
_081066CC: .4byte 0x03001034
_081066D0: .4byte 0x11111111
_081066D4: .4byte 0x06008000
_081066D8: .4byte sub_81064F8
	thumb_func_start sub_81066DC
sub_81066DC:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _081066F0
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _08106714
_081066F0:
	ldr r0, _0810671C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0x9F
	lsls r2, r2, #0x02
	adds r0, r1, r2
	adds r2, #0x04
	adds r1, r1, r2
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	bne _08106714
	bl sub_807F6D0
	movs r0, #0x20
	strh r0, [r4, #0x10]
	ldr r0, _08106720 @ =0x081063A9
	str r0, [r4, #0x04]
_08106714:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810671C: .4byte 0x03000FD8
_08106720: .4byte sub_81063A8
	thumb_func_start sub_8106724
sub_8106724:
	push {r4, lr}
	ldr r0, _08106774 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r0, #0xB0
	lsls r0, r0, #0x02
	adds r2, r1, r0
	ldrb r0, [r2, #0x00]
	movs r3, #0x20
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r0, _08106778 @ =0x000002BF
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	orrs r0, r3
	strb r0, [r1, #0x00]
	ldr r4, _0810677C @ =0x00007009
	adds r0, r4, #0x0
	bl sub_8082AAC
	adds r0, r4, #0x0
	bl sub_8082A6C
	ldr r3, _08106780 @ =0x03001034
	ldr r0, _08106784 @ =0x80008000
	ldr r1, _08106788 @ =0x0600F800
	movs r2, #0xA0
	lsls r2, r2, #0x03
	ldr r3, [r3, #0x00]
	bl _call_via_r3
	ldr r0, _0810678C @ =0x08106291
	movs r1, #0x00
	bl sub_807FF48
	movs r1, #0x00
	strh r1, [r0, #0x10]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106774: .4byte 0x03000FD8
_08106778: .4byte 0x000002BF
_0810677C: .4byte 0x00007009
_08106780: .4byte 0x03001034
_08106784: .4byte 0x80008000
_08106788: .4byte 0x0600F800
_0810678C: .4byte sub_8106290
	thumb_func_start sub_8106790
sub_8106790:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, _081067C8 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r3, _081067CC @ =0x0000033F
	adds r0, r1, r3
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x10]
	ldrb r1, [r0, #0x12]
	movs r3, #0x08
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _081067C2
	strh r3, [r2, #0x10]
	ldr r1, _081067D0 @ =0x08106215
	str r1, [r2, #0x04]
	adds r0, r2, #0x0
	bl _call_via_r1
_081067C2:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081067C8: .4byte 0x03000FD8
_081067CC: .4byte 0x0000033F
_081067D0: .4byte sub_8106214
	thumb_func_start sub_81067D4
sub_81067D4:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldrh r1, [r6, #0x10]
	movs r2, #0x10
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	beq _081067E8
	subs r0, r1, #0x1
	strh r0, [r6, #0x10]
	b _0810682E
_081067E8:
	ldr r5, _08106834 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	ldr r4, _08106838 @ =0x0000033F
	adds r0, r1, r4
	ldrb r0, [r0, #0x00]
	adds r0, #0x06
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x20
	strh r0, [r6, #0x10]
	ldr r1, _0810683C @ =0x08106021
	str r1, [r6, #0x04]
	adds r0, r6, #0x0
	bl _call_via_r1
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	movs r2, #0xF3
	cmp r0, #0x00
	beq _08106824
	adds r2, #0x10
_08106824:
	movs r1, #0x01
	negs r1, r1
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
_0810682E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08106834: .4byte 0x03000FD8
_08106838: .4byte 0x0000033F
_0810683C: .4byte sub_8106020
	thumb_func_start sub_8106840
sub_8106840:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08106854
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _08106868
_08106854:
	ldr r0, [r4, #0x08]
	bl sub_807FB64
	movs r0, #0x20
	strh r0, [r4, #0x10]
	ldr r1, _08106870 @ =0x081067D5
	str r1, [r4, #0x04]
	adds r0, r4, #0x0
	bl _call_via_r1
_08106868:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106870: .4byte sub_81067D4
	thumb_func_start sub_8106874
sub_8106874:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08106888
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _0810689C
_08106888:
	ldr r0, [r4, #0x08]
	bl sub_807FB64
	movs r0, #0x10
	strh r0, [r4, #0x10]
	ldr r1, _081068A4 @ =0x08105F29
	str r1, [r4, #0x04]
	adds r0, r4, #0x0
	bl _call_via_r1
_0810689C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081068A4: .4byte sub_8105F28
	thumb_func_start sub_81068A8
sub_81068A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	ldr r0, _08106914 @ =0x00002038
	mov r8, r0
	bl sub_8082AAC
	ldr r7, _08106918 @ =0x00002067
	adds r0, r7, #0x0
	bl sub_8082AAC
	ldr r6, _0810691C @ =0x03000FD8
	ldr r0, [r6, #0x00]
	movs r5, #0xD0
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldrb r0, [r0, #0x00]
	ldr r1, _08106920 @ =0x00002001
	cmp r0, #0x00
	beq _081068D4
	adds r1, #0x4D
_081068D4:
	adds r0, r1, #0x0
	bl sub_8082AAC
	mov r0, r8
	bl sub_8082A6C
	adds r0, r7, #0x0
	bl sub_8082A6C
	ldr r0, [r6, #0x00]
	adds r0, r0, r5
	ldrb r0, [r0, #0x00]
	ldr r1, _08106920 @ =0x00002001
	cmp r0, #0x00
	beq _081068F4
	adds r1, #0x4D
_081068F4:
	adds r0, r1, #0x0
	bl sub_8082A6C
	movs r0, #0x04
	strh r0, [r4, #0x10]
	ldr r1, _08106924 @ =0x08105D0D
	str r1, [r4, #0x04]
	adds r0, r4, #0x0
	bl _call_via_r1
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106914: .4byte 0x00002038
_08106918: .4byte 0x00002067
_0810691C: .4byte 0x03000FD8
_08106920: .4byte 0x00002001
_08106924: .4byte sub_8105D0C
	thumb_func_start sub_8106928
sub_8106928:
	push {lr}
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	adds r2, r0, #0x0
	mvns r0, r2
	lsrs r1, r0, #0x1F
	cmp r2, #0x5B
	ble _08106942
	adds r1, #0x01
_08106942:
	cmp r2, #0x61
	ble _08106948
	adds r1, #0x01
_08106948:
	movs r0, #0x80
	lsls r0, r0, #0x02
	bl sub_81059D8
	pop {r0}
	bx r0
	thumb_func_start sub_8106954
sub_8106954:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	cmp r5, #0x00
	beq _0810698C
	cmp r2, #0x00
	bne _0810697E
	adds r0, #0x2A
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1B
	lsrs r4, r4, #0x1B
	adds r4, r4, r1
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x1F
	bl sub_81DD77C
	cmp r4, r0
	ble _0810698C
	ldrh r0, [r5, #0x2A]
	b _08106980
_0810697E:
	ldrh r0, [r5, #0x28]
_08106980:
	lsrs r0, r0, #0x05
	cmp r0, #0x00
	beq _0810698C
	movs r1, #0x01
	bl sub_81059D8
_0810698C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8106994
sub_8106994:
	push {lr}
	ldr r1, _081069AC @ =0x03000FD8
	ldr r1, [r1, #0x00]
	ldr r0, [r0, #0x6C]
	ldrb r0, [r0, #0x0A]
	ldr r2, _081069B0 @ =0x000002F9
	adds r1, r1, r2
	strb r0, [r1, #0x00]
	bl sub_810CA30
	pop {r0}
	bx r0
_081069AC: .4byte 0x03000FD8
_081069B0: .4byte 0x000002F9
	thumb_func_start sub_81069B4
sub_81069B4:
	ldr r2, _081069CC @ =0x03000FD8
	ldr r1, [r2, #0x00]
	ldr r3, _081069D0 @ =0x000003A5
	adds r1, r1, r3
	strb r0, [r1, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x0B]
	bx lr
	.byte 0x00, 0x00
_081069CC: .4byte 0x03000FD8
_081069D0: .4byte 0x000003A5
	thumb_func_start sub_81069D4
sub_81069D4:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r4, [r3, #0x08]
	ldrh r1, [r3, #0x10]
	movs r2, #0x10
	ldsh r0, [r3, r2]
	cmp r0, #0x00
	ble _081069EA
	subs r0, r1, #0x1
	strh r0, [r3, #0x10]
	b _08106A08
_081069EA:
	ldrb r1, [r4, #0x12]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	movs r2, #0x00
	movs r1, #0x78
	strh r1, [r4, #0x00]
	movs r1, #0x40
	strh r1, [r4, #0x02]
	subs r1, #0x47
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r4, #0x12]
	str r2, [r3, #0x04]
_08106A08:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8106A10
sub_8106A10:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, [r2, #0x0C]
	ldr r0, [r0, #0x10]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08106A26
	ldr r0, _08106A2C @ =0x08104D15
	str r0, [r2, #0x04]
_08106A26:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106A2C: .4byte sub_8104D14
	thumb_func_start sub_8106A30
sub_8106A30:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r0, _08106A7C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r1, _08106A80 @ =0x00000342
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x04
	adds r4, #0x28
	movs r0, #0x16
	ldsh r5, [r6, r0]
	adds r0, r5, #0x0
	movs r1, #0xB8
	bl sub_810D260
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sub_810D34C
	ldr r2, [r6, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08106A74
	adds r0, r2, #0x0
	bl sub_807FB34
	movs r0, #0x00
	strh r0, [r6, #0x10]
	ldr r0, _08106A84 @ =0x08107249
	str r0, [r6, #0x04]
_08106A74:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106A7C: .4byte 0x03000FD8
_08106A80: .4byte 0x00000342
_08106A84: .4byte sub_8107248
	thumb_func_start sub_8106A88
sub_8106A88:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x14
	ldsh r0, [r4, r1]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	adds r0, r4, #0x0
	bl sub_810489C
	strh r0, [r4, #0x10]
	ldr r2, _08106AC0 @ =0x000007FF
	ands r2, r0
	cmp r2, #0x00
	bne _08106AB8
	ldrh r0, [r4, #0x14]
	adds r1, r0, #0x1
	strh r1, [r4, #0x14]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x07
	ble _08106AB8
	strh r2, [r4, #0x10]
	ldr r0, _08106AC4 @ =0x08104A01
	str r0, [r4, #0x04]
_08106AB8:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106AC0: .4byte 0x000007FF
_08106AC4: .4byte sub_8104A00
	thumb_func_start sub_8106AC8
sub_8106AC8:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _08106B04 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08106AFC
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, _08106B08 @ =0x08104185
	str r0, [r5, #0x04]
_08106AFC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106B04: .4byte 0x03000FD8
_08106B08: .4byte sub_8104184
	thumb_func_start sub_8106B0C
sub_8106B0C:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r5, r0, #0x0
	ldr r1, _08106B78 @ =0x0200001C
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r4, _08106B7C @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x06
	str r1, [sp, #0x000]
	movs r1, #0x0C
	str r1, [sp, #0x004]
	ldr r1, _08106B80 @ =0x084FB588
	adds r1, #0x4C
	ldrh r1, [r1, #0x00]
	lsls r1, r1, #0x02
	ldr r2, _08106B84 @ =0x089F808C
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	adds r1, r1, r2
	str r1, [sp, #0x008]
	movs r1, #0x92
	lsls r1, r1, #0x08
	str r1, [sp, #0x00C]
	movs r1, #0x00
	movs r2, #0x0C
	movs r3, #0x05
	bl sub_8084F28
	ldr r0, [r4, #0x00]
	adds r0, #0x4C
	ldr r1, _08106B88 @ =0x08104DB9
	bl sub_807FFD8
	ldr r1, [r4, #0x00]
	movs r2, #0xDD
	lsls r2, r2, #0x02
	adds r1, r1, r2
	str r0, [r1, #0x00]
	ldr r0, _08106B8C @ =0x08103D75
	str r0, [r5, #0x04]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x36
	bl MusicPlayerPlaySfx
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_08106B78: .4byte 0x0200001C
_08106B7C: .4byte 0x03000FD8
_08106B80: .4byte 0x084FB588
_08106B84: .4byte 0x089F808C
_08106B88: .4byte sub_8104DB8
_08106B8C: .4byte sub_8103D74
	thumb_func_start sub_8106B90
sub_8106B90:
	push {r4, lr}
	movs r1, #0x16
	ldsh r3, [r0, r1]
	movs r2, #0x12
	ldsh r1, [r0, r2]
	adds r1, #0x08
	movs r4, #0x14
	ldsh r2, [r0, r4]
	subs r2, #0x08
	adds r0, r3, #0x0
	movs r3, #0x00
	bl sub_810D3B8
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_8106BB0
sub_8106BB0:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106BD8
	ldr r0, _08106BE0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x4C
	ldr r1, _08106BE4 @ =0x081071F1
	bl sub_807FFD8
	movs r2, #0x12
	ldsh r1, [r4, r2]
	strh r1, [r0, #0x12]
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x0C]
	ldr r0, _08106BE8 @ =0x08102F55
	str r0, [r4, #0x04]
_08106BD8:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106BE0: .4byte 0x03000FD8
_08106BE4: .4byte sub_81071F0
_08106BE8: .4byte sub_8102F54
	thumb_func_start sub_8106BEC
sub_8106BEC:
	push {r4, lr}
	ldr r4, [r0, #0x0C]
	movs r2, #0x12
	ldsh r1, [r0, r2]
	movs r3, #0x14
	ldsh r2, [r0, r3]
	ldrh r3, [r0, #0x10]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x1C
	movs r0, #0x01
	ands r3, r0
	adds r0, r4, #0x0
	bl sub_810D3B8
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8106C10
sub_8106C10:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	ble _08106C26
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	b _08106C54
_08106C26:
	bl sub_8082B00
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08106C54
	ldr r0, _08106C5C @ =0x00007002
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084338
	movs r2, #0x01
	negs r2, r2
	str r5, [sp, #0x000]
	movs r1, #0x00
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	bl sub_807F6D0
	ldr r0, _08106C60 @ =0x08101A6D
	str r0, [r4, #0x04]
_08106C54:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08106C5C: .4byte 0x00007002
_08106C60: .4byte sub_8101A6C
	thumb_func_start sub_8106C64
sub_8106C64:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	ldr r6, _08106D18 @ =0x03000FD8
	ldr r1, [r6, #0x00]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldr r3, [r1, #0x00]
	ldrb r2, [r3, #0x05]
	movs r1, #0x04
	negs r1, r1
	ands r1, r2
	movs r2, #0x01
	orrs r1, r2
	strb r1, [r3, #0x05]
	ldr r1, _08106D1C @ =0x081072A9
	mov r8, r1
	movs r5, #0x91
	lsls r5, r5, #0x01
	movs r4, #0x41
	negs r4, r4
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x58]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x5C]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x60]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x64]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x68]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x6C]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r2, [r1, #0x70]
	adds r2, r2, r5
	ldrb r3, [r2, #0x00]
	adds r1, r4, #0x0
	ands r1, r3
	strb r1, [r2, #0x00]
	ldr r1, [r6, #0x00]
	ldr r1, [r1, #0x74]
	adds r1, r1, r5
	ldrb r2, [r1, #0x00]
	ands r4, r2
	strb r4, [r1, #0x00]
	mov r2, r8
	str r2, [r0, #0x04]
	movs r0, #0x80
	lsls r0, r0, #0x16
	bl sub_80F7538
	bl sub_8081E74
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08106D18: .4byte 0x03000FD8
_08106D1C: .4byte sub_81072A8
	thumb_func_start sub_8106D20
sub_8106D20:
	push {lr}
	ldr r1, _08106D4C @ =0x03000FD8
	ldr r1, [r1, #0x00]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldr r3, [r1, #0x00]
	ldrb r2, [r3, #0x05]
	movs r1, #0x04
	negs r1, r1
	ands r1, r2
	movs r2, #0x02
	orrs r1, r2
	strb r1, [r3, #0x05]
	ldr r1, _08106D50 @ =0x081054D5
	str r1, [r0, #0x04]
	movs r0, #0x80
	lsls r0, r0, #0x0E
	bl sub_80F7538
	pop {r0}
	bx r0
_08106D4C: .4byte 0x03000FD8
_08106D50: .4byte sub_81054D4
	thumb_func_start sub_8106D54
sub_8106D54:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _08106D94 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x05]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x05]
	bl sub_810CAD0
	bl sub_810C950
	movs r2, #0x01
	negs r2, r2
	movs r0, #0x01
	movs r1, #0x0B
	bl MusicPlayerPlayBgm
	ldr r0, _08106D98 @ =0x081015E5
	str r0, [r4, #0x04]
	movs r0, #0x80
	lsls r0, r0, #0x0F
	bl sub_80F7538
	pop {r4}
	pop {r0}
	bx r0
_08106D94: .4byte 0x03000FD8
_08106D98: .4byte sub_81015E4
	thumb_func_start sub_8106D9C
sub_8106D9C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_810591C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08106DDA
	ldr r0, _08106DE0 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r1, _08106DE4 @ =0x000002BF
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _08106DDA
	ldr r1, _08106DE8 @ =0x00000346
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _08106DD6
	movs r0, #0x00
	movs r1, #0x00
	bl sub_810CB04
	movs r0, #0x01
	movs r1, #0x00
	bl sub_810CB04
_08106DD6:
	ldr r0, _08106DEC @ =0x080FCC79
	str r0, [r4, #0x04]
_08106DDA:
	pop {r4}
	pop {r0}
	bx r0
_08106DE0: .4byte 0x03000FD8
_08106DE4: .4byte 0x000002BF
_08106DE8: .4byte 0x00000346
_08106DEC: .4byte sub_80FCC78
	thumb_func_start sub_8106DF0
sub_8106DF0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r0, [r4, #0x10]
	subs r0, #0x01
	strh r0, [r4, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _08106E12
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106E12
	bl sub_810CA30
	ldr r0, _08106E18 @ =0x08100E5D
	str r0, [r4, #0x04]
_08106E12:
	pop {r4}
	pop {r0}
	bx r0
_08106E18: .4byte sub_8100E5C
	thumb_func_start sub_8106E1C
sub_8106E1C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _08106E50 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08106E48
	ldr r4, [r1, #0x7C]
	bl nullsub_4
	adds r4, #0x08
	adds r0, r4, #0x0
	bl sub_8081E2C
	ldr r0, _08106E54 @ =0x08100D19
	str r0, [r5, #0x04]
	movs r0, #0x04
	bl sub_80F75D8
_08106E48:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106E50: .4byte 0x03000FD8
_08106E54: .4byte sub_8100D18
	thumb_func_start sub_8106E58
sub_8106E58:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106E9E
	ldr r5, _08106EA4 @ =0x03000FD8
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _08106E9E
	ldr r0, [r2, #0x7C]
	adds r0, #0x08
	bl sub_8095584
	ldr r0, [r5, #0x00]
	ldr r4, _08106EA8 @ =0x00000349
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	movs r1, #0x01
	negs r1, r1
	bl sub_80F7068
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	ldr r0, _08106EAC @ =0x08100E5D
	str r0, [r6, #0x04]
	movs r0, #0x08
	bl sub_80F75B4
_08106E9E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08106EA4: .4byte 0x03000FD8
_08106EA8: .4byte 0x00000349
_08106EAC: .4byte sub_8100E5C
	thumb_func_start sub_8106EB0
sub_8106EB0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _08106EE0 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08106ED8
	adds r2, #0x39
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	bl sub_8081EAC
	ldr r0, _08106EE4 @ =0x08106E59
	str r0, [r4, #0x04]
	movs r0, #0x04
	bl sub_80F75D8
_08106ED8:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106EE0: .4byte 0x03000FD8
_08106EE4: .4byte sub_8106E58
	thumb_func_start sub_8106EE8
sub_8106EE8:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _08106F28 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xD9
	lsls r1, r1, #0x02
	adds r4, r0, r1
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x08]
	cmp r0, #0x00
	beq _08106F06
_08106EFE:
	bl sub_807FA94
	cmp r0, #0x00
	bne _08106EFE
_08106F06:
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x04]
	bl sub_807FB34
	ldr r1, [r4, #0x00]
	movs r0, #0x00
	str r0, [r1, #0x04]
	str r0, [r4, #0x00]
	ldr r0, _08106F2C @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _08106F30 @ =0x00008E58
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x04]
	pop {r4, r5}
	pop {r0}
	bx r0
_08106F28: .4byte 0x03000FD8
_08106F2C: .4byte 0x03000FDC
_08106F30: .4byte 0x00008E58
	thumb_func_start sub_8106F34
sub_8106F34:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106F78
	ldr r0, _08106F80 @ =0x08106D9D
	str r0, [r4, #0x04]
	movs r0, #0x80
	lsls r0, r0, #0x01
	bl sub_80F75D8
	ldr r4, _08106F84 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	ldr r2, [r1, #0x7C]
	adds r1, r2, #0x0
	adds r1, #0xF4
	ldrb r1, [r1, #0x00]
	adds r2, #0xE8
	ldr r2, [r2, #0x00]
	bl sub_80F8E80
	ldr r1, [r4, #0x00]
	ldr r0, _08106F88 @ =0x000002BF
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x04
	orrs r0, r2
	strb r0, [r1, #0x00]
_08106F78:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08106F80: .4byte sub_8106D9C
_08106F84: .4byte 0x03000FD8
_08106F88: .4byte 0x000002BF
	thumb_func_start sub_8106F8C
sub_8106F8C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r4, _08106FF4 @ =0x03000FD8
	ldr r2, [r4, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	movs r1, #0x01
	eors r1, r0
	lsls r1, r1, #0x02
	adds r2, #0x80
	adds r2, r2, r1
	ldr r0, [r2, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x08
	adds r0, r5, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08106FEE
	ldr r1, [r4, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldrb r2, [r0, #0x00]
	movs r0, #0x04
	ands r0, r2
	adds r1, #0x80
	adds r1, r1, r0
	ldr r4, [r1, #0x00]
	adds r4, #0x08
	adds r0, r5, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x09
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08106FF8 @ =0x080FD961
	str r0, [r6, #0x04]
_08106FEE:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08106FF4: .4byte 0x03000FD8
_08106FF8: .4byte sub_80FD960
	thumb_func_start sub_8106FFC
sub_8106FFC:
	push {lr}
	adds r3, r0, #0x0
	ldr r0, _08107038 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	movs r1, #0x01
	eors r1, r0
	lsls r1, r1, #0x02
	adds r2, #0x80
	adds r2, r2, r1
	ldr r0, [r2, #0x00]
	ldr r0, [r0, #0x10]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08107032
	ldr r1, _0810703C @ =0x080FD6D5
	str r1, [r3, #0x04]
	adds r0, r3, #0x0
	bl _call_via_r1
_08107032:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107038: .4byte 0x03000FD8
_0810703C: .4byte sub_80FD6D4
	thumb_func_start sub_8107040
sub_8107040:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, _08107058 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x7C]
	adds r0, #0x08
	ldr r1, [r0, #0x4C]
	cmp r1, #0x00
	beq _0810705C
	bl _call_via_r1
	b _0810706E
_08107058: .4byte 0x03000FD8
_0810705C:
	ldr r0, _08107074 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _08107078 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	str r1, [r2, #0x04]
	adds r0, r2, #0x0
	bl _call_via_r1
_0810706E:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107074: .4byte 0x03000FDC
_08107078: .4byte 0x00008E58
	thumb_func_start sub_810707C
sub_810707C:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, _081070AC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x7C]
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _081070A8
	ldr r0, _081070B0 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _081070B4 @ =0x00008E58
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	str r1, [r2, #0x04]
	adds r0, r2, #0x0
	bl _call_via_r1
_081070A8:
	pop {r0}
	bx r0
_081070AC: .4byte 0x03000FD8
_081070B0: .4byte 0x03000FDC
_081070B4: .4byte 0x00008E58
	thumb_func_start sub_81070B8
sub_81070B8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _081070D8 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r3, [r1, #0x7C]
	ldrb r2, [r1, #0x0B]
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	beq _081070DC
	movs r0, #0x03
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x0B]
	b _0810710E
	.byte 0x00, 0x00
_081070D8: .4byte 0x03000FD8
_081070DC:
	adds r0, r3, #0x0
	adds r0, #0xF6
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _08107100
	adds r0, r3, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	bne _0810710E
	ldr r0, _081070FC @ =0x080FD44D
	b _0810710C
	.byte 0x00, 0x00
_081070FC: .4byte sub_80FD44C
_08107100:
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810710E
	ldr r0, _08107114 @ =0x0810124D
_0810710C:
	str r0, [r4, #0x04]
_0810710E:
	pop {r4}
	pop {r0}
	bx r0
_08107114: .4byte sub_810124C
	thumb_func_start sub_8107118
sub_8107118:
	push {lr}
	adds r3, r0, #0x0
	ldr r0, _08107134 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08107138
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	b _08107144
_08107134: .4byte 0x03000FD8
_08107138:
	ldr r0, _08107148 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _0810714C @ =0x00008E58
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x04]
_08107144:
	pop {r0}
	bx r0
_08107148: .4byte 0x03000FDC
_0810714C: .4byte 0x00008E58
	thumb_func_start sub_8107150
sub_8107150:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081071A4
	ldr r0, _081071AC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, [r0, #0x7C]
	ldr r1, _081071B0 @ =0x084FCE8C
	ldrh r0, [r6, #0x16]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r5, [r0, #0x00]
	ldr r1, [r2, #0x18]
	cmp r1, #0x00
	bge _08107178
	adds r1, #0xFF
_08107178:
	asrs r1, r1, #0x08
	ldr r0, [r2, #0x1C]
	cmp r0, #0x00
	bge _08107182
	adds r0, #0xFF
_08107182:
	asrs r0, r0, #0x08
	adds r4, r0, #0x2
	ldr r3, [r2, #0x20]
	cmp r3, #0x00
	bge _0810718E
	adds r3, #0xFF
_0810718E:
	asrs r3, r3, #0x08
	subs r3, #0x02
	adds r0, r2, #0x0
	adds r0, #0x08
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r2, r4, #0x0
	bl sub_80DF024
	ldr r0, _081071B4 @ =0x080FD245
	str r0, [r6, #0x04]
_081071A4:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081071AC: .4byte 0x03000FD8
_081071B0: .4byte 0x084FCE8C
_081071B4: .4byte sub_80FD244
	thumb_func_start sub_81071B8
sub_81071B8:
	push {lr}
	adds r2, r0, #0x0
	movs r1, #0x18
	ldsh r0, [r2, r1]
	cmp r0, #0x01
	beq _081071CE
	movs r1, #0x0E
	cmp r0, #0x02
	bne _081071D0
	movs r1, #0x08
	b _081071D0
_081071CE:
	movs r1, #0x00
_081071D0:
	strh r1, [r2, #0x16]
	ldr r0, _081071E8 @ =0x08107151
	str r0, [r2, #0x04]
	ldr r1, _081071EC @ =0x084FCE8C
	ldrh r0, [r2, #0x16]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	bl sub_8082898
	pop {r0}
	bx r0
_081071E8: .4byte sub_8107150
_081071EC: .4byte 0x084FCE8C
	thumb_func_start sub_81071F0
sub_81071F0:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, _08107240 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	bl sub_8116620
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	beq _08107238
	ldr r4, [r5, #0x0C]
	bl sub_810CAD0
	adds r0, r4, #0x0
	bl sub_8087650
	cmp r0, #0x00
	beq _08107230
	ldr r0, [r0, #0x10]
	ldrh r0, [r0, #0x14]
	str r0, [sp, #0x000]
	movs r0, #0x04
	movs r1, #0x00
	movs r2, #0x20
	movs r3, #0x00
	bl sub_807F708
_08107230:
	movs r0, #0x0C
	strh r0, [r5, #0x10]
	ldr r0, _08107244 @ =0x08107361
	str r0, [r5, #0x04]
_08107238:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08107240: .4byte 0x03000FD8
_08107244: .4byte sub_8107360
	thumb_func_start sub_8107248
sub_8107248:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	ldr r7, _08107298 @ =0x03000FD8
	ldr r0, [r7, #0x00]
	ldr r1, _0810729C @ =0x00000342
	adds r0, r0, r1
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x04
	adds r4, #0x28
	movs r0, #0x16
	ldsh r5, [r6, r0]
	adds r0, r5, #0x0
	movs r1, #0xB8
	bl sub_810D260
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sub_810D34C
	ldrh r0, [r6, #0x10]
	adds r0, #0x01
	strh r0, [r6, #0x10]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x09
	ble _08107292
	ldr r0, [r7, #0x00]
	adds r0, #0x4C
	ldr r1, _081072A0 @ =0x081072DD
	bl sub_807FFD8
	movs r0, #0x00
	strh r0, [r6, #0x10]
	ldr r0, _081072A4 @ =0x08104A85
	str r0, [r6, #0x04]
_08107292:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08107298: .4byte 0x03000FD8
_0810729C: .4byte 0x00000342
_081072A0: .4byte sub_81072DC
_081072A4: .4byte sub_8104A84
	thumb_func_start sub_81072A8
sub_81072A8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _081072D4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _081072CC
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081072CC
	bl sub_8087360
	ldr r0, _081072D8 @ =0x0810192D
	str r0, [r4, #0x04]
_081072CC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081072D4: .4byte 0x03000FD8
_081072D8: .4byte sub_810192C
	thumb_func_start sub_81072DC
sub_81072DC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x010
	adds r6, r0, #0x0
	ldr r0, _08107358 @ =0x03000FD8
	mov r8, r0
	ldr r2, [r0, #0x00]
	movs r7, #0xDF
	lsls r7, r7, #0x02
	adds r0, r2, r7
	ldr r4, [r0, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	movs r3, #0xC0
	lsls r3, r3, #0x02
	adds r0, r0, r3
	str r0, [r4, #0x10]
	str r0, [r1, #0x10]
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08107310
	adds r0, #0xFF
_08107310:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	movs r5, #0x00
	str r5, [sp, #0x008]
	str r5, [sp, #0x00C]
	movs r1, #0x93
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	add r2, sp, #0x008
	add r3, sp, #0x00C
	str r5, [sp, #0x000]
	add r1, sp, #0x004
	bl sub_8082C58
	ldr r1, [sp, #0x004]
	ldr r0, _0810735C @ =0x00000103
	cmp r1, r0
	ble _0810734A
	bl sub_810D170
	adds r0, r4, #0x0
	bl sub_807C298
	mov r3, r8
	ldr r0, [r3, #0x00]
	adds r0, r0, r7
	str r5, [r0, #0x00]
	str r5, [r6, #0x04]
_0810734A:
	add sp, #0x010
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107358: .4byte 0x03000FD8
_0810735C: .4byte 0x00000103
	thumb_func_start sub_8107360
sub_8107360:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	movs r0, #0x10
	ldsh r5, [r4, r0]
	cmp r5, #0x00
	beq _08107374
	ldrh r0, [r4, #0x10]
	subs r0, #0x01
	strh r0, [r4, #0x10]
	b _0810737A
_08107374:
	bl sub_807F6D0
	str r5, [r4, #0x04]
_0810737A:
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_8107380
sub_8107380:
	push {r4, r5, r6, lr}
	ldr r0, _081073F0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x58
	movs r6, #0x06
_0810738C:
	ldr r4, [r5, #0x00]
	cmp r4, #0x00
	beq _08107438
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _08107438
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r2, [r0, #0x00]
	subs r1, #0x1E
	adds r0, r1, #0x0
	ands r0, r2
	cmp r0, #0x00
	beq _081073F4
	ldr r0, [r4, #0x00]
	cmp r4, r0
	bne _081073C6
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r1, [r4, #0x10]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	beq _081073D6
_081073C6:
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r4, r2
	str r0, [r1, #0x00]
_081073D6:
	adds r0, r4, #0x0
	bl sub_81074EC
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08107438
	b _08107422
	.byte 0x00, 0x00
_081073F0: .4byte 0x03000FD8
_081073F4:
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08107438
	movs r0, #0x01
	ands r0, r2
	cmp r0, #0x00
	beq _08107414
	adds r0, r4, #0x0
	bl sub_8107670
	b _08107422
_08107414:
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	beq _08107422
	adds r0, r4, #0x0
	bl sub_810776C
_08107422:
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	movs r0, #0xFC
	ands r0, r1
	cmp r0, #0x00
	beq _08107438
	adds r0, r4, #0x0
	bl sub_810787C
_08107438:
	adds r5, #0x04
	subs r6, #0x01
	cmp r6, #0x00
	bgt _0810738C
	adds r6, r5, #0x0
	ldr r4, [r5, #0x00]
	cmp r4, #0x00
	beq _08107494
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08107494
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08107494
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x03
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _08107482
	adds r0, r4, #0x0
	bl sub_8107A5C
	b _08107494
_08107482:
	movs r2, #0x80
	lsls r2, r2, #0x04
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _08107494
	adds r0, r4, #0x0
	bl sub_8107BA4
_08107494:
	ldr r4, [r6, #0x04]
	cmp r4, #0x00
	beq _081074E6
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _081074E6
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _081074E6
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x03
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _081074D4
	adds r0, r4, #0x0
	bl sub_8107A5C
	b _081074E6
_081074D4:
	movs r2, #0x80
	lsls r2, r2, #0x04
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _081074E6
	adds r0, r4, #0x0
	bl sub_8107BA4
_081074E6:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_81074EC
sub_81074EC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r12, r0
	movs r3, #0x93
	lsls r3, r3, #0x01
	add r3, r12
	ldrh r0, [r3, #0x00]
	subs r0, #0x01
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0810752E
	movs r2, #0x94
	lsls r2, r2, #0x01
	add r2, r12
	ldrb r0, [r2, #0x00]
	adds r0, #0x01
	strb r0, [r2, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	lsls r0, r0, #0x01
	adds r0, #0x02
	strh r0, [r3, #0x00]
	movs r0, #0x00
	ldsb r0, [r2, r0]
	cmp r0, #0x07
	ble _0810752E
	movs r0, #0x00
	strb r0, [r2, #0x00]
_0810752E:
	mov r0, r12
	ldr r0, [r0, #0x10]
	mov r10, r0
	ldr r0, [r0, #0x34]
	cmp r0, #0x00
	bne _0810753C
	b _08107646
_0810753C:
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	beq _08107544
	b _08107646
_08107544:
	mov r2, r10
	ldrb r1, [r2, #0x12]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	bne _08107646
	ldr r0, _08107654 @ =0x03000D74
	ldr r1, [r0, #0x00]
	ldr r6, [r1, #0x38]
	ldr r7, [r6, #0x10]
	ldr r2, _08107658 @ =0x082010C4
	movs r0, #0x94
	lsls r0, r0, #0x01
	add r0, r12
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r2
	ldrb r5, [r0, #0x00]
	ldr r0, [r7, #0x10]
	str r0, [r1, #0x38]
	ldrb r0, [r1, #0x02]
	adds r0, #0x02
	strb r0, [r1, #0x02]
	strh r3, [r7, #0x06]
	strh r3, [r6, #0x06]
	mov r4, r12
	adds r4, #0xE4
	ldr r0, [r4, #0x00]
	movs r1, #0x05
	ldsb r1, [r0, r1]
	mov r3, r10
	ldrh r3, [r3, #0x02]
	adds r1, r1, r3
	ldrb r0, [r0, #0x06]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	subs r1, r1, r0
	ldr r2, _0810765C @ =0x082010D2
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	movs r3, #0xFF
	ands r0, r3
	strh r0, [r6, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x04
	ldsb r1, [r0, r1]
	mov r0, r10
	ldrh r0, [r0, #0x00]
	adds r1, r1, r0
	ldr r2, _08107660 @ =0x082010CC
	mov r8, r2
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	ldr r3, _08107664 @ =0x000001FF
	mov r9, r3
	mov r1, r9
	ands r0, r1
	strh r0, [r6, #0x02]
	ldr r0, _08107668 @ =0x0000B89B
	strh r0, [r6, #0x04]
	ldr r0, [r4, #0x00]
	movs r1, #0x05
	ldsb r1, [r0, r1]
	mov r2, r10
	ldrh r2, [r2, #0x02]
	adds r1, r1, r2
	ldrb r0, [r0, #0x06]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	subs r1, r1, r0
	movs r2, #0x01
	eors r2, r5
	ldr r0, _0810765C @ =0x082010D2
	adds r3, r2, r0
	movs r0, #0x00
	ldsb r0, [r3, r0]
	adds r0, r0, r1
	movs r1, #0xFF
	ands r0, r1
	strh r0, [r7, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x04
	ldsb r1, [r0, r1]
	mov r3, r10
	ldrh r3, [r3, #0x00]
	adds r1, r1, r3
	add r2, r8
	movs r0, #0x00
	ldsb r0, [r2, r0]
	adds r0, r0, r1
	mov r1, r9
	ands r0, r1
	strh r0, [r7, #0x02]
	ldr r0, _0810766C @ =0x0000B89C
	strh r0, [r7, #0x04]
	movs r4, #0x8C
	lsls r4, r4, #0x01
	add r4, r12
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _0810762A
	mov r0, r12
	adds r0, #0x08
	bl sub_8086E8C
	str r0, [r4, #0x00]
_0810762A:
	ldr r1, [r6, #0x0C]
	ldr r0, [r7, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r7, #0x10]
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x0C]
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x34]
	str r0, [r7, #0x10]
	ldr r0, [r0, #0x0C]
	str r0, [r6, #0x0C]
	str r6, [r0, #0x10]
	ldr r0, [r7, #0x10]
	str r7, [r0, #0x0C]
_08107646:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08107654: .4byte 0x03000D74
_08107658: .4byte 0x082010C4
_0810765C: .4byte 0x082010D2
_08107660: .4byte 0x082010CC
_08107664: .4byte 0x000001FF
_08107668: .4byte 0x0000B89B
_0810766C: .4byte 0x0000B89C
	thumb_func_start sub_8107670
sub_8107670:
	push {r4, r5, r6, lr}
	mov r12, r0
	movs r2, #0x93
	lsls r2, r2, #0x01
	add r2, r12
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081076A2
	movs r1, #0x94
	lsls r1, r1, #0x01
	add r1, r12
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	movs r0, #0x0C
	strh r0, [r2, #0x00]
	movs r0, #0x00
	ldsb r0, [r1, r0]
	cmp r0, #0x07
	ble _081076A2
	movs r0, #0x00
	strb r0, [r1, #0x00]
_081076A2:
	mov r0, r12
	ldr r6, [r0, #0x10]
	ldr r0, [r6, #0x34]
	cmp r0, #0x00
	beq _0810775E
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	bne _0810775E
	ldrb r1, [r6, #0x12]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	cmp r2, #0x00
	bne _0810775E
	ldr r0, _08107700 @ =0x03000D74
	ldr r1, [r0, #0x00]
	ldr r4, [r1, #0x38]
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x38]
	ldrb r0, [r1, #0x02]
	adds r0, #0x01
	strb r0, [r1, #0x02]
	strh r2, [r4, #0x06]
	movs r2, #0x02
	ldsh r1, [r6, r2]
	mov r3, r12
	adds r3, #0xE4
	ldr r2, [r3, #0x00]
	movs r0, #0x05
	ldsb r0, [r2, r0]
	adds r1, r1, r0
	movs r0, #0x06
	ldsb r0, [r2, r0]
	subs r1, r1, r0
	adds r5, r1, #0x0
	subs r5, #0x08
	movs r2, #0x94
	lsls r2, r2, #0x01
	add r2, r12
	movs r0, #0x00
	ldsb r0, [r2, r0]
	cmp r0, #0x04
	bgt _08107704
	subs r1, r5, r0
	b _0810770E
	.byte 0x00, 0x00
_08107700: .4byte 0x03000D74
_08107704:
	adds r0, r1, #0x0
	subs r0, #0x10
	movs r1, #0x00
	ldsb r1, [r2, r1]
	adds r1, r0, r1
_0810770E:
	movs r0, #0xFF
	ands r1, r0
	strh r1, [r4, #0x00]
	ldr r0, [r3, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrh r6, [r6, #0x00]
	adds r0, r0, r6
	subs r0, #0x03
	ldr r2, _08107764 @ =0x000001FF
	adds r1, r2, #0x0
	ands r0, r1
	strh r0, [r4, #0x02]
	ldr r0, _08107768 @ =0x0000B899
	strh r0, [r4, #0x04]
	movs r5, #0x8C
	lsls r5, r5, #0x01
	add r5, r12
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08107744
	mov r0, r12
	adds r0, #0x08
	bl sub_8086E8C
	str r0, [r5, #0x00]
_08107744:
	ldr r1, [r4, #0x0C]
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x0C]
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x34]
	str r0, [r4, #0x10]
	ldr r1, [r0, #0x0C]
	str r1, [r4, #0x0C]
	str r4, [r0, #0x0C]
	str r4, [r1, #0x10]
_0810775E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08107764: .4byte 0x000001FF
_08107768: .4byte 0x0000B899
	thumb_func_start sub_810776C
sub_810776C:
	push {r4, r5, r6, lr}
	mov r12, r0
	movs r2, #0x93
	lsls r2, r2, #0x01
	add r2, r12
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081077B4
	movs r1, #0x94
	lsls r1, r1, #0x01
	add r1, r12
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x02
	beq _0810779A
	cmp r0, #0x06
	bne _0810779E
_0810779A:
	movs r0, #0x06
	b _081077A0
_0810779E:
	movs r0, #0x0C
_081077A0:
	strh r0, [r2, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x01
	add r1, r12
	movs r0, #0x00
	ldsb r0, [r1, r0]
	cmp r0, #0x07
	ble _081077B4
	movs r0, #0x00
	strb r0, [r1, #0x00]
_081077B4:
	mov r0, r12
	ldr r6, [r0, #0x10]
	ldr r0, [r6, #0x34]
	cmp r0, #0x00
	beq _0810786E
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	bne _0810786E
	ldrb r1, [r6, #0x12]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	cmp r2, #0x00
	bne _0810786E
	ldr r0, _08107810 @ =0x03000D74
	ldr r1, [r0, #0x00]
	ldr r4, [r1, #0x38]
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x38]
	ldrb r0, [r1, #0x02]
	adds r0, #0x01
	strb r0, [r1, #0x02]
	strh r2, [r4, #0x06]
	movs r2, #0x02
	ldsh r1, [r6, r2]
	mov r3, r12
	adds r3, #0xE4
	ldr r2, [r3, #0x00]
	movs r0, #0x05
	ldsb r0, [r2, r0]
	adds r1, r1, r0
	movs r0, #0x06
	ldsb r0, [r2, r0]
	subs r1, r1, r0
	adds r5, r1, #0x0
	subs r5, #0x08
	movs r2, #0x94
	lsls r2, r2, #0x01
	add r2, r12
	movs r0, #0x00
	ldsb r0, [r2, r0]
	cmp r0, #0x04
	bgt _08107814
	subs r1, r5, r0
	b _0810781E
_08107810: .4byte 0x03000D74
_08107814:
	adds r0, r1, #0x0
	subs r0, #0x10
	movs r1, #0x00
	ldsb r1, [r2, r1]
	adds r1, r0, r1
_0810781E:
	movs r0, #0xFF
	ands r1, r0
	strh r1, [r4, #0x00]
	ldr r0, [r3, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrh r6, [r6, #0x00]
	adds r0, r0, r6
	subs r0, #0x03
	ldr r2, _08107874 @ =0x000001FF
	adds r1, r2, #0x0
	ands r0, r1
	strh r0, [r4, #0x02]
	ldr r0, _08107878 @ =0x0000B89A
	strh r0, [r4, #0x04]
	movs r5, #0x8C
	lsls r5, r5, #0x01
	add r5, r12
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08107854
	mov r0, r12
	adds r0, #0x08
	bl sub_8086E8C
	str r0, [r5, #0x00]
_08107854:
	ldr r1, [r4, #0x0C]
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x0C]
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x34]
	str r0, [r4, #0x10]
	ldr r1, [r0, #0x0C]
	str r1, [r4, #0x0C]
	str r4, [r0, #0x0C]
	str r4, [r1, #0x10]
_0810786E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08107874: .4byte 0x000001FF
_08107878: .4byte 0x0000B89A
	thumb_func_start sub_810787C
sub_810787C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r12, r0
	ldr r0, _08107988 @ =0x00000129
	add r0, r12
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	ldr r2, _0810798C @ =0x03000FD8
	ldr r4, [r2, #0x00]
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	mov r9, r2
	cmp r0, #0x00
	bne _081078F4
	movs r2, #0xAC
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x3F
	ands r0, r1
	cmp r0, #0x20
	bne _081078F4
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r1, [r0, #0x00]
	movs r0, #0xFC
	ands r0, r1
	lsrs r4, r0, #0x02
	movs r2, #0x01
_081078CC:
	lsls r0, r3, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r0, r0, r1
	lsrs r3, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x05
	ble _081078DE
	movs r3, #0x00
_081078DE:
	lsls r1, r3, #0x10
	asrs r1, r1, #0x10
	adds r0, r4, #0x0
	asrs r0, r1
	eors r0, r2
	ands r0, r2
	cmp r0, #0x00
	bne _081078CC
	ldr r0, _08107988 @ =0x00000129
	add r0, r12
	strb r3, [r0, #0x00]
_081078F4:
	lsls r4, r3, #0x10
	asrs r2, r4, #0x10
	mov r8, r2
	cmp r2, #0x00
	bge _08107900
	b _08107A44
_08107900:
	mov r0, r12
	ldr r7, [r0, #0x10]
	ldr r0, [r7, #0x34]
	cmp r0, #0x00
	bne _0810790C
	b _08107A44
_0810790C:
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	beq _08107914
	b _08107A44
_08107914:
	ldrb r1, [r7, #0x12]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	cmp r2, #0x00
	beq _08107924
	b _08107A44
_08107924:
	ldr r0, _08107990 @ =0x03000D74
	ldr r1, [r0, #0x00]
	ldr r6, [r1, #0x38]
	ldr r5, [r6, #0x10]
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x38]
	ldrb r0, [r1, #0x02]
	adds r0, #0x02
	strb r0, [r1, #0x02]
	strh r2, [r5, #0x06]
	strh r2, [r6, #0x06]
	mov r2, r12
	adds r2, #0xE4
	ldr r0, [r2, #0x00]
	ldrb r0, [r0, #0x0C]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrh r1, [r7, #0x02]
	adds r0, r0, r1
	subs r0, #0x0C
	movs r1, #0xFF
	ands r0, r1
	strh r0, [r6, #0x00]
	ldr r0, [r2, #0x00]
	ldrb r0, [r0, #0x0B]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrh r1, [r7, #0x00]
	adds r0, r0, r1
	subs r0, #0x08
	ldr r1, _08107994 @ =0x000001FF
	mov r10, r1
	mov r1, r10
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x07
	mov r10, r1
	mov r1, r10
	orrs r0, r1
	strh r0, [r6, #0x02]
	asrs r0, r4, #0x11
	lsls r0, r0, #0x02
	adds r0, #0x89
	mov r1, r8
	cmp r1, #0x03
	ble _08107998
	movs r1, #0xC8
	lsls r1, r1, #0x08
	b _0810799C
	.byte 0x00, 0x00
_08107988: .4byte 0x00000129
_0810798C: .4byte 0x03000FD8
_08107990: .4byte 0x03000D74
_08107994: .4byte 0x000001FF
_08107998:
	movs r1, #0xB8
	lsls r1, r1, #0x08
_0810799C:
	orrs r1, r0
	strh r1, [r6, #0x04]
	lsls r0, r3, #0x10
	asrs r3, r0, #0x10
	movs r0, #0x01
	ands r3, r0
	movs r4, #0x00
	mov r1, r9
	ldr r0, [r1, #0x00]
	movs r1, #0xAC
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x3F
	ands r0, r1
	cmp r0, #0x1F
	bhi _081079C0
	movs r4, #0x01
_081079C0:
	movs r1, #0x02
	ldsh r0, [r7, r1]
	ldr r1, [r2, #0x00]
	ldrb r1, [r1, #0x0C]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	adds r0, r0, r1
	adds r1, r0, #0x0
	subs r1, #0x0C
	lsls r0, r3, #0x10
	adds r3, r0, #0x0
	cmp r3, #0x00
	beq _081079DE
	lsls r0, r4, #0x01
	b _081079E2
_081079DE:
	lsls r0, r4, #0x01
	negs r0, r0
_081079E2:
	adds r1, r1, r0
	movs r0, #0xFF
	ands r1, r0
	movs r0, #0x80
	lsls r0, r0, #0x08
	orrs r1, r0
	strh r1, [r5, #0x00]
	ldr r0, [r2, #0x00]
	ldrb r0, [r0, #0x0B]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrh r7, [r7, #0x00]
	adds r0, r0, r7
	adds r0, #0x08
	ldr r2, _08107A54 @ =0x000001FF
	adds r1, r2, #0x0
	ands r0, r1
	strh r0, [r5, #0x02]
	asrs r0, r3, #0x0F
	adds r0, #0x95
	ldr r2, _08107A58 @ =0xFFFFB800
	adds r1, r2, #0x0
	orrs r0, r1
	strh r0, [r5, #0x04]
	movs r4, #0x8C
	lsls r4, r4, #0x01
	add r4, r12
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _08107A28
	mov r0, r12
	adds r0, #0x08
	bl sub_8086E8C
	str r0, [r4, #0x00]
_08107A28:
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r5, #0x10]
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x0C]
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x34]
	str r0, [r5, #0x10]
	ldr r0, [r0, #0x0C]
	str r0, [r6, #0x0C]
	str r6, [r0, #0x10]
	ldr r0, [r5, #0x10]
	str r5, [r0, #0x0C]
_08107A44:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107A54: .4byte 0x000001FF
_08107A58: .4byte 0xFFFFB800
	thumb_func_start sub_8107A5C
sub_8107A5C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	movs r0, #0x93
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08107A9E
	movs r3, #0x94
	lsls r3, r3, #0x01
	adds r1, r4, r3
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x09
	ble _08107A8E
	movs r0, #0x00
	strb r0, [r1, #0x00]
_08107A8E:
	ldr r0, _08107B88 @ =0x082010E2
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	adds r1, r1, r0
	movs r0, #0x00
	ldsb r0, [r1, r0]
	strh r0, [r2, #0x00]
_08107A9E:
	ldr r7, [r4, #0x10]
	ldr r0, [r7, #0x34]
	cmp r0, #0x00
	beq _08107B7C
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	bne _08107B7C
	ldrb r1, [r7, #0x12]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08107B7C
	movs r0, #0x00
	mov r12, r0
	ldrh r1, [r7, #0x14]
	movs r0, #0x01
	ands r0, r1
	ldr r5, _08107B8C @ =0x03000D74
	ldr r2, _08107B90 @ =0x082010D8
	mov r8, r2
	cmp r0, #0x00
	bne _08107AEA
	movs r2, #0x01
_08107ACC:
	mov r3, r12
	lsls r0, r3, #0x10
	movs r3, #0x80
	lsls r3, r3, #0x09
	adds r0, r0, r3
	lsrs r3, r0, #0x10
	mov r12, r3
	asrs r3, r0, #0x10
	cmp r3, #0x0F
	bgt _08107AEA
	adds r0, r1, #0x0
	asrs r0, r3
	ands r0, r2
	cmp r0, #0x00
	beq _08107ACC
_08107AEA:
	ldr r3, [r5, #0x00]
	ldr r5, [r3, #0x38]
	movs r0, #0x00
	ldsh r6, [r7, r0]
	movs r1, #0x02
	ldsh r2, [r7, r1]
	movs r1, #0x94
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	add r0, r8
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r2, r2, r0
	ldr r4, [r5, #0x10]
	ldr r0, [r4, #0x10]
	str r0, [r3, #0x38]
	ldrb r0, [r3, #0x02]
	adds r0, #0x02
	movs r1, #0x00
	strb r0, [r3, #0x02]
	strh r1, [r4, #0x06]
	strh r1, [r5, #0x06]
	movs r0, #0xFF
	ands r2, r0
	strh r2, [r5, #0x00]
	adds r0, r6, #0x0
	subs r0, #0x0C
	ldr r3, _08107B94 @ =0x000001FF
	mov r8, r3
	mov r1, r8
	ands r0, r1
	movs r3, #0x80
	lsls r3, r3, #0x07
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r5, #0x02]
	mov r0, r12
	lsls r3, r0, #0x10
	asrs r3, r3, #0x04
	ldr r0, _08107B98 @ =0x000008BA
	adds r1, r0, #0x0
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r5, #0x04]
	ldr r1, _08107B9C @ =0xFFFF8000
	adds r0, r1, #0x0
	orrs r2, r0
	strh r2, [r4, #0x00]
	adds r6, #0x04
	mov r2, r8
	ands r6, r2
	strh r6, [r4, #0x02]
	ldr r1, _08107BA0 @ =0x000008BE
	adds r0, r1, #0x0
	orrs r3, r0
	strh r3, [r4, #0x04]
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x0C]
	ldr r0, [r7, #0x34]
	str r0, [r4, #0x10]
	ldr r0, [r0, #0x0C]
	str r0, [r5, #0x0C]
	str r5, [r0, #0x10]
	ldr r0, [r4, #0x10]
	str r4, [r0, #0x0C]
_08107B7C:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107B88: .4byte 0x082010E2
_08107B8C: .4byte 0x03000D74
_08107B90: .4byte 0x082010D8
_08107B94: .4byte 0x000001FF
_08107B98: .4byte 0x000008BA
_08107B9C: .4byte 0xFFFF8000
_08107BA0: .4byte 0x000008BE
	thumb_func_start sub_8107BA4
sub_8107BA4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	mov r9, r0
	movs r1, #0x93
	lsls r1, r1, #0x01
	add r1, r9
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08107BE0
	movs r0, #0x05
	strh r0, [r1, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x01
	add r1, r9
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x19
	ble _08107BE0
	movs r0, #0x00
	strb r0, [r1, #0x00]
_08107BE0:
	mov r0, r9
	ldr r0, [r0, #0x10]
	mov r8, r0
	ldr r0, [r0, #0x34]
	cmp r0, #0x00
	bne _08107BEE
	b _08107D1E
_08107BEE:
	ldrh r0, [r0, #0x06]
	cmp r0, #0x00
	beq _08107BF6
	b _08107D1E
_08107BF6:
	mov r2, r8
	ldrb r1, [r2, #0x12]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _08107C04
	b _08107D1E
_08107C04:
	movs r3, #0x00
	mov r10, r3
	ldrh r1, [r2, #0x14]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08107C34
	adds r2, r1, #0x0
	movs r3, #0x01
_08107C16:
	mov r1, r10
	lsls r0, r1, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r0, r0, r1
	lsrs r1, r0, #0x10
	mov r10, r1
	asrs r1, r0, #0x10
	cmp r1, #0x0F
	bgt _08107C34
	adds r0, r2, #0x0
	asrs r0, r1
	ands r0, r3
	cmp r0, #0x00
	beq _08107C16
_08107C34:
	ldr r2, _08107D30 @ =0x03000D74
	ldr r0, [r2, #0x00]
	ldr r5, [r0, #0x38]
	adds r7, r5, #0x0
	mov r3, r8
	movs r0, #0x00
	ldsh r3, [r3, r0]
	str r3, [sp, #0x000]
	mov r1, r8
	movs r2, #0x02
	ldsh r1, [r1, r2]
	str r1, [sp, #0x004]
	movs r6, #0x00
_08107C4E:
	movs r0, #0x94
	lsls r0, r0, #0x01
	add r0, r9
	movs r4, #0x00
	ldsb r4, [r0, r4]
	ldr r3, _08107D34 @ =0x082010EC
	adds r0, r6, r3
	movs r1, #0x00
	ldsb r1, [r0, r1]
	cmp r4, r1
	blt _08107CF4
	ldr r0, _08107D38 @ =0x082010F1
	adds r0, r6, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r4, r0
	bgt _08107CF4
	subs r4, r4, r1
	ldr r0, _08107D3C @ =0x08201100
	adds r0, r6, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r4, r0
	movs r1, #0x0A
	bl __modsi3
	ldr r1, _08107D40 @ =0x082010FB
	adds r1, r6, r1
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	ldr r2, [sp, #0x004]
	adds r1, r1, r2
	subs r1, r1, r4
	movs r2, #0xFF
	ands r1, r2
	strh r1, [r5, #0x00]
	ldr r1, _08107D44 @ =0x082010F6
	adds r1, r6, r1
	movs r3, #0x00
	ldsb r3, [r1, r3]
	ldr r1, [sp, #0x000]
	adds r3, r3, r1
	ldr r1, _08107D48 @ =0x0820110F
	adds r1, r0, r1
	movs r2, #0x00
	ldsb r2, [r1, r2]
	adds r2, r2, r3
	ldr r3, _08107D4C @ =0x000001FF
	adds r1, r3, #0x0
	ands r2, r1
	ldr r1, _08107D50 @ =0x08201119
	adds r1, r0, r1
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x0C
	orrs r2, r1
	strh r2, [r5, #0x02]
	mov r2, r10
	lsls r1, r2, #0x10
	asrs r1, r1, #0x04
	movs r3, #0x80
	lsls r3, r3, #0x04
	orrs r1, r3
	ldr r2, _08107D54 @ =0x08201105
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, #0xB8
	orrs r1, r0
	strh r1, [r5, #0x04]
	ldr r0, _08107D30 @ =0x03000D74
	ldr r1, [r0, #0x00]
	ldrb r0, [r1, #0x02]
	adds r0, #0x01
	strb r0, [r1, #0x02]
	movs r1, #0x00
	strh r1, [r5, #0x06]
	ldr r5, [r5, #0x10]
_08107CF4:
	adds r6, #0x01
	cmp r6, #0x04
	ble _08107C4E
	ldr r2, _08107D30 @ =0x03000D74
	ldr r0, [r2, #0x00]
	str r5, [r0, #0x38]
	ldr r5, [r5, #0x0C]
	ldr r1, [r7, #0x0C]
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x10]
	ldr r1, [r5, #0x10]
	ldr r0, [r7, #0x0C]
	str r0, [r1, #0x0C]
	mov r3, r8
	ldr r0, [r3, #0x34]
	str r0, [r5, #0x10]
	ldr r0, [r0, #0x0C]
	str r0, [r7, #0x0C]
	str r7, [r0, #0x10]
	ldr r0, [r5, #0x10]
	str r5, [r0, #0x0C]
_08107D1E:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107D30: .4byte 0x03000D74
_08107D34: .4byte 0x082010EC
_08107D38: .4byte 0x082010F1
_08107D3C: .4byte 0x08201100
_08107D40: .4byte 0x082010FB
_08107D44: .4byte 0x082010F6
_08107D48: .4byte 0x0820110F
_08107D4C: .4byte 0x000001FF
_08107D50: .4byte 0x08201119
_08107D54: .4byte 0x08201105
	thumb_func_start sub_8107D58
sub_8107D58:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08107D6E
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8107F84
	b _08107E64
_08107D6E:
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08107D80
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108084
	b _08107E64
_08107D80:
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	beq _08107D96
	lsls r1, r2, #0x10
	lsrs r1, r1, #0x10
	adds r0, r4, #0x0
	adds r2, r3, #0x0
	bl sub_810857C
	b _08107E64
_08107D96:
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x00
	beq _08107DAC
	lsls r1, r2, #0x10
	lsrs r1, r1, #0x10
	adds r0, r4, #0x0
	adds r2, r3, #0x0
	bl sub_81087F0
	b _08107E64
_08107DAC:
	movs r0, #0x30
	ands r0, r1
	cmp r0, #0x00
	beq _08107DC2
	lsls r1, r2, #0x10
	lsrs r1, r1, #0x10
	adds r0, r4, #0x0
	adds r2, r3, #0x0
	bl sub_81086B4
	b _08107E64
_08107DC2:
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08107DD6
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108180
	b _08107E64
_08107DD6:
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08107DEA
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_810835C
	b _08107E64
_08107DEA:
	movs r0, #0x80
	lsls r0, r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	beq _08107DFE
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_81083EC
	b _08107E64
_08107DFE:
	movs r0, #0x80
	lsls r0, r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08107E12
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_81084B4
	b _08107E64
_08107E12:
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r1
	cmp r0, #0x00
	beq _08107E26
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108E3C
	b _08107E64
_08107E26:
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	beq _08107E3A
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108DE4
	b _08107E64
_08107E3A:
	movs r0, #0x80
	lsls r0, r0, #0x07
	ands r0, r1
	cmp r0, #0x00
	beq _08107E4E
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108D8C
	b _08107E64
_08107E4E:
	movs r0, #0x80
	lsls r0, r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08107E5C
	movs r0, #0x00
	b _08107E64
_08107E5C:
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8108D2C
_08107E64:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8107E6C
sub_8107E6C:
	push {r4, r5, r6, lr}
	mov r6, r9
	mov r5, r8
	push {r5, r6}
	movs r2, #0x85
	lsls r2, r2, #0x01
	adds r3, r0, r2
	ldrh r3, [r3, #0x00]
	adds r2, r1, r2
	strh r3, [r2, #0x00]
	movs r2, #0x86
	lsls r2, r2, #0x01
	adds r3, r0, r2
	ldrh r3, [r3, #0x00]
	adds r2, r1, r2
	strh r3, [r2, #0x00]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r3, r0, r2
	ldrh r3, [r3, #0x00]
	adds r2, r1, r2
	strh r3, [r2, #0x00]
	movs r6, #0x90
	lsls r6, r6, #0x01
	adds r2, r0, r6
	mov r9, r2
	ldrb r5, [r2, #0x00]
	lsls r3, r5, #0x1D
	adds r6, r1, r6
	lsrs r3, r3, #0x1D
	ldrb r4, [r6, #0x00]
	movs r2, #0x08
	negs r2, r2
	ands r2, r4
	orrs r2, r3
	movs r3, #0x38
	ands r3, r5
	movs r4, #0x39
	negs r4, r4
	ands r2, r4
	orrs r2, r3
	strb r2, [r6, #0x00]
	mov r3, r9
	ldrh r2, [r3, #0x00]
	movs r3, #0xE0
	lsls r3, r3, #0x01
	ands r3, r2
	ldrh r4, [r6, #0x00]
	ldr r2, _08107F74 @ =0xFFFFFE3F
	ands r2, r4
	orrs r2, r3
	strh r2, [r6, #0x00]
	ldr r5, _08107F78 @ =0x00000121
	adds r2, r0, r5
	ldrb r2, [r2, #0x00]
	mov r8, r2
	adds r5, r1, r5
	movs r3, #0x0E
	mov r4, r8
	ands r3, r4
	ldrb r4, [r5, #0x00]
	movs r2, #0x0F
	negs r2, r2
	ands r2, r4
	orrs r2, r3
	movs r3, #0x70
	mov r4, r8
	ands r3, r4
	movs r4, #0x71
	negs r4, r4
	ands r2, r4
	orrs r2, r3
	strb r2, [r5, #0x00]
	mov r2, r9
	ldr r4, [r2, #0x00]
	movs r2, #0xE0
	lsls r2, r2, #0x0A
	ands r4, r2
	ldr r2, [r6, #0x00]
	ldr r3, _08107F7C @ =0xFFFC7FFF
	ands r2, r3
	orrs r2, r4
	str r2, [r6, #0x00]
	movs r5, #0x91
	lsls r5, r5, #0x01
	adds r2, r0, r5
	ldrb r6, [r2, #0x00]
	adds r5, r1, r5
	movs r3, #0x1C
	ands r3, r6
	ldrb r4, [r5, #0x00]
	movs r2, #0x1D
	negs r2, r2
	ands r2, r4
	orrs r2, r3
	movs r3, #0x20
	ands r3, r6
	movs r4, #0x21
	negs r4, r4
	ands r2, r4
	orrs r2, r3
	strb r2, [r5, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x01
	adds r3, r0, r2
	ldrh r3, [r3, #0x00]
	adds r2, r1, r2
	strh r3, [r2, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r3, r0, r2
	ldrb r3, [r3, #0x00]
	adds r2, r1, r2
	strb r3, [r2, #0x00]
	ldr r2, _08107F80 @ =0x00000129
	adds r3, r0, r2
	ldrb r3, [r3, #0x00]
	adds r2, r1, r2
	strb r3, [r2, #0x00]
	movs r2, #0x95
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	adds r1, r1, r2
	strb r0, [r1, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08107F74: .4byte 0xFFFFFE3F
_08107F78: .4byte 0x00000121
_08107F7C: .4byte 0xFFFC7FFF
_08107F80: .4byte 0x00000129
	thumb_func_start sub_8107F84
sub_8107F84:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08107FDE
	adds r1, r5, #0x0
	adds r1, #0xEC
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	bge _08107FE2
	ldr r0, _08107FC8 @ =0x03000FF4
	ldr r2, [r0, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
	mvns r1, r1
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	adds r2, #0x37
	ldrb r0, [r2, #0x00]
	cmp r0, #0x0F
	beq _08107FCC
	cmp r0, #0x11
	bne _08107FCE
	subs r6, #0x3C
	b _08107FCE
_08107FC8: .4byte 0x03000FF4
_08107FCC:
	subs r6, #0x1E
_08107FCE:
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r6, r0
	bge _0810804C
_08107FDE:
	movs r0, #0x00
	b _08108074
_08107FE2:
	ldr r2, _0810807C @ =0x08201123
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x1C]
	lsrs r0, r0, #0x02
	movs r1, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r0, r0, r1
	cmp r0, #0x64
	beq _08107FDE
	cmp r0, #0x00
	beq _08108026
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r6, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	cmp r4, r0
	bge _08108022
	movs r1, #0x00
_08108022:
	cmp r1, #0x00
	beq _08107FDE
_08108026:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810804C
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r0, r5, r2
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	movs r0, #0x93
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x01
	strh r0, [r1, #0x00]
_0810804C:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _08108080 @ =0x0000FFFC
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
_08108074:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0810807C: .4byte 0x08201123
_08108080: .4byte 0x0000FFFC
	thumb_func_start sub_8108084
sub_8108084:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _081080DE
	adds r1, r5, #0x0
	adds r1, #0xEC
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	bge _081080E2
	ldr r0, _081080C8 @ =0x03000FF4
	ldr r2, [r0, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
	mvns r1, r1
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	adds r2, #0x37
	ldrb r0, [r2, #0x00]
	cmp r0, #0x0F
	beq _081080CC
	cmp r0, #0x11
	bne _081080CE
	subs r6, #0x3C
	b _081080CE
_081080C8: .4byte 0x03000FF4
_081080CC:
	subs r6, #0x1E
_081080CE:
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r6, r0
	bge _0810814C
_081080DE:
	movs r0, #0x00
	b _08108170
_081080E2:
	ldr r2, _08108178 @ =0x08201123
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x1C]
	lsrs r0, r0, #0x02
	movs r1, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r0, r0, r1
	cmp r0, #0x64
	beq _081080DE
	cmp r0, #0x00
	beq _08108126
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r6, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	cmp r4, r0
	bge _08108122
	movs r1, #0x00
_08108122:
	cmp r1, #0x00
	beq _081080DE
_08108126:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810814C
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r0, r5, r2
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	movs r0, #0x93
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x01
	strh r0, [r1, #0x00]
_0810814C:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _0810817C @ =0x0000FFFC
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
_08108170:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08108178: .4byte 0x08201123
_0810817C: .4byte 0x0000FFFC
	thumb_func_start sub_8108180
sub_8108180:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r6, r0, #0x0
	mov r9, r1
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _0810825E
	adds r1, r6, #0x0
	adds r1, #0xEC
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	bge _08108268
	ldr r0, _081081D8 @ =0x03000FF4
	ldr r2, [r0, #0x00]
	movs r3, #0x00
	ldsh r1, [r1, r3]
	mvns r1, r1
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	adds r2, #0x37
	ldrb r1, [r2, #0x00]
	ldr r0, _081081DC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	cmp r1, #0x10
	beq _081081E0
	movs r2, #0x00
	mov r8, r2
	cmp r1, #0x12
	bne _081081E4
	movs r3, #0x3C
	mov r8, r3
	b _081081E4
	.byte 0x00, 0x00
_081081D8: .4byte 0x03000FF4
_081081DC: .4byte 0x03000FD8
_081081E0:
	movs r1, #0x1E
	mov r8, r1
_081081E4:
	ldr r0, [r0, #0x7C]
	movs r2, #0x84
	lsls r2, r2, #0x01
	adds r0, r0, r2
	movs r3, #0x00
	ldsh r1, [r0, r3]
	adds r0, r6, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x08
	bl __divsi3
	movs r7, #0x64
	mov r3, r9
	subs r5, r7, r3
	muls r0, r5
	cmp r0, #0x00
	bge _0810820A
	adds r0, #0xFF
_0810820A:
	asrs r5, r0, #0x08
	mov r0, r8
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r7, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_81DD77C
	cmp r5, r0
	ble _0810822C
	movs r2, #0x00
	b _08108244
_0810822C:
	mov r0, r8
	subs r4, r7, r0
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_81DD77C
	movs r2, #0x02
	cmp r5, r0
	ble _08108244
	movs r2, #0x01
_08108244:
	ldr r1, _08108264 @ =0x00000121
	adds r3, r6, r1
	lsls r2, r2, #0x04
	ldrb r1, [r3, #0x00]
	movs r0, #0x71
	negs r0, r0
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
	movs r1, #0x70
	ands r0, r1
	cmp r0, #0x00
	bne _08108332
_0810825E:
	movs r0, #0x00
	b _08108348
	.byte 0x00, 0x00
_08108264: .4byte 0x00000121
_08108268:
	ldr r2, _08108290 @ =0x083BA960
	adds r0, r6, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x1C]
	lsrs r0, r0, #0x04
	movs r1, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r4, r0, r1
	cmp r4, #0x64
	beq _081082B0
	cmp r4, #0x00
	bne _08108294
	movs r2, #0x02
	b _081082CC
	.byte 0x00, 0x00
_08108290: .4byte 0x083BA960
_08108294:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl __divsi3
	mov r2, r9
	subs r5, r2, r0
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r5, r0
	bge _081082B4
_081082B0:
	movs r2, #0x00
	b _081082CC
_081082B4:
	mov r3, r9
	subs r5, r3, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r2, #0x02
	cmp r5, r0
	bge _081082CC
	movs r2, #0x01
_081082CC:
	ldr r0, _08108354 @ =0x00000121
	adds r3, r6, r0
	lsls r2, r2, #0x04
	ldrb r1, [r3, #0x00]
	movs r0, #0x71
	negs r0, r0
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
	movs r1, #0x70
	ands r0, r1
	cmp r0, #0x00
	beq _0810825E
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r6, r2
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	movs r3, #0x93
	lsls r3, r3, #0x01
	adds r1, r6, r3
	movs r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r2, #0x40
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108332
	subs r3, #0x04
	adds r4, r6, r3
	ldrb r1, [r4, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108332
	adds r0, r6, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r6, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_08108332:
	movs r3, #0x8F
	lsls r3, r3, #0x01
	adds r2, r6, r3
	ldrh r0, [r2, #0x00]
	ldr r1, _08108358 @ =0x0000FCFF
	ands r1, r0
	subs r3, #0x1E
	adds r0, r3, #0x0
	orrs r1, r0
	strh r1, [r2, #0x00]
	movs r0, #0x01
_08108348:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08108354: .4byte 0x00000121
_08108358: .4byte 0x0000FCFF
	thumb_func_start sub_810835C
sub_810835C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r3, r1, #0x0
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _081083E4
	ldr r0, _0810839C @ =0x03000FF4
	ldr r2, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r4, #0x00
	ldsh r1, [r0, r4]
	mvns r1, r1
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	adds r2, #0x37
	ldrb r0, [r2, #0x00]
	cmp r0, #0x10
	beq _081083A0
	cmp r0, #0x12
	bne _081083A2
	subs r3, #0x3C
	b _081083A2
	.byte 0x00, 0x00
_0810839C: .4byte 0x03000FF4
_081083A0:
	subs r3, #0x1E
_081083A2:
	lsrs r4, r3, #0x1F
	adds r4, r3, r4
	asrs r4, r4, #0x01
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r4, r0
	blt _081083E4
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x02
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	ldr r4, _081083E0 @ =0x00000121
	adds r2, r5, r4
	ldrb r1, [r2, #0x00]
	movs r0, #0x71
	negs r0, r0
	ands r0, r1
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	b _081083E6
_081083E0: .4byte 0x00000121
_081083E4:
	movs r0, #0x00
_081083E6:
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start sub_81083EC
sub_81083EC:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldrh r1, [r6, #0x00]
	movs r7, #0x80
	lsls r7, r7, #0x03
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108416
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r4, r0
	bge _0810841A
_08108416:
	movs r0, #0x00
	b _081084A8
_0810841A:
	ldrh r0, [r6, #0x00]
	ldr r1, _0810847C @ =0x0000F3FF
	ands r1, r0
	strh r1, [r6, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _08108480
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r4, r5, r1
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08108454
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_08108454:
	movs r0, #0x94
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x01
	adds r2, r5, r1
	movs r1, #0x01
	movs r0, #0x01
	strh r0, [r2, #0x00]
	movs r2, #0x95
	lsls r2, r2, #0x01
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	ldrh r1, [r6, #0x00]
	adds r0, r7, #0x0
	orrs r0, r1
	strh r0, [r6, #0x00]
	b _08108492
_0810847C: .4byte 0x0000F3FF
_08108480:
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x13
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bhi _081084A6
_08108492:
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r0, [r2, #0x00]
	ldr r1, _081084B0 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x0A
	orrs r0, r1
	str r0, [r2, #0x00]
_081084A6:
	movs r0, #0x01
_081084A8:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081084B0: .4byte 0xFFFC7FFF
	thumb_func_start sub_81084B4
sub_81084B4:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldrh r1, [r6, #0x00]
	movs r7, #0x80
	lsls r7, r7, #0x04
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _081084DE
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r4, r0
	bge _081084E2
_081084DE:
	movs r0, #0x00
	b _08108570
_081084E2:
	ldrh r0, [r6, #0x00]
	ldr r1, _08108544 @ =0x0000F3FF
	ands r1, r0
	strh r1, [r6, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x03
	ands r0, r1
	cmp r0, #0x00
	bne _08108548
	movs r1, #0x91
	lsls r1, r1, #0x01
	adds r4, r5, r1
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _0810851C
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_0810851C:
	movs r0, #0x94
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	movs r1, #0x93
	lsls r1, r1, #0x01
	adds r2, r5, r1
	movs r1, #0x01
	movs r0, #0x01
	strh r0, [r2, #0x00]
	movs r2, #0x95
	lsls r2, r2, #0x01
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	ldrh r1, [r6, #0x00]
	adds r0, r7, #0x0
	orrs r0, r1
	strh r0, [r6, #0x00]
	b _0810855A
_08108544: .4byte 0x0000F3FF
_08108548:
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	subs r0, #0x13
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bhi _0810856E
_0810855A:
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r0, [r2, #0x00]
	ldr r1, _08108578 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x0A
	orrs r0, r1
	str r0, [r2, #0x00]
_0810856E:
	movs r0, #0x01
_08108570:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08108578: .4byte 0xFFFC7FFF
	thumb_func_start sub_810857C
sub_810857C:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r6, r2, #0x0
	lsls r1, r1, #0x10
	lsrs r7, r1, #0x10
	cmp r7, #0xFF
	bhi _08108638
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _081085A8
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r6, r0
	bge _0810861A
_081085A4:
	movs r0, #0x00
	b _081086A4
_081085A8:
	ldr r2, _0810862C @ =0x08201127
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x1C]
	movs r0, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r0, r0, r1
	cmp r0, #0x64
	beq _081085A4
	cmp r0, #0x00
	beq _081085EA
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r6, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	cmp r4, r0
	bge _081085E6
	movs r1, #0x00
_081085E6:
	cmp r1, #0x00
	beq _081085A4
_081085EA:
	movs r2, #0x91
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08108612
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_08108612:
	ldr r0, _08108630 @ =0x00000129
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_0810861A:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r0, [r2, #0x00]
	ldr r1, _08108634 @ =0x0000FFF3
	ands r1, r0
	movs r0, #0x08
	b _08108682
	.byte 0x00, 0x00
_0810862C: .4byte 0x08201127
_08108630: .4byte 0x00000129
_08108634: .4byte 0x0000FFF3
_08108638:
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	blt _08108674
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _0810866C
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_0810866C:
	ldr r0, _081086AC @ =0x00000129
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_08108674:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r0, [r2, #0x00]
	ldr r1, _081086B0 @ =0x0000FFF3
	ands r1, r0
	movs r0, #0x04
_08108682:
	orrs r1, r0
	strh r1, [r2, #0x00]
	movs r2, #0x85
	lsls r2, r2, #0x01
	adds r0, r5, r2
	strh r7, [r0, #0x00]
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x39
	negs r0, r0
	ands r0, r1
	movs r1, #0x28
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
_081086A4:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081086AC: .4byte 0x00000129
_081086B0: .4byte 0x0000FFF3
	thumb_func_start sub_81086B4
sub_81086B4:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r6, r2, #0x0
	lsls r1, r1, #0x10
	lsrs r7, r1, #0x10
	cmp r7, #0xFF
	bhi _08108770
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _081086E0
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r6, r0
	bge _08108752
_081086DC:
	movs r0, #0x00
	b _081087DC
_081086E0:
	ldr r2, _08108764 @ =0x08201127
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x1C]
	movs r0, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r0, r0, r1
	cmp r0, #0x64
	beq _081086DC
	cmp r0, #0x00
	beq _08108722
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r6, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	cmp r4, r0
	bge _0810871E
	movs r1, #0x00
_0810871E:
	cmp r1, #0x00
	beq _081086DC
_08108722:
	movs r2, #0x91
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _0810874A
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r3, #0x8C
	lsls r3, r3, #0x01
	adds r1, r5, r3
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_0810874A:
	ldr r0, _08108768 @ =0x00000129
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_08108752:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r0, [r2, #0x00]
	ldr r1, _0810876C @ =0x0000FFCF
	ands r1, r0
	movs r0, #0x20
	b _081087BA
	.byte 0x00, 0x00
_08108764: .4byte 0x08201127
_08108768: .4byte 0x00000129
_0810876C: .4byte 0x0000FFCF
_08108770:
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	blt _081087AC
	movs r3, #0x91
	lsls r3, r3, #0x01
	adds r4, r5, r3
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _081087A4
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_081087A4:
	ldr r3, _081087E4 @ =0x00000129
	adds r1, r5, r3
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_081087AC:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrh r0, [r2, #0x00]
	ldr r1, _081087E8 @ =0x0000FFCF
	ands r1, r0
	movs r0, #0x10
_081087BA:
	orrs r1, r0
	strh r1, [r2, #0x00]
	movs r1, #0x86
	lsls r1, r1, #0x01
	adds r0, r5, r1
	strh r7, [r0, #0x00]
	movs r3, #0x90
	lsls r3, r3, #0x01
	adds r2, r5, r3
	ldrh r1, [r2, #0x00]
	ldr r0, _081087EC @ =0xFFFFFE3F
	ands r0, r1
	adds r3, #0x20
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x01
_081087DC:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081087E4: .4byte 0x00000129
_081087E8: .4byte 0x0000FFCF
_081087EC: .4byte 0xFFFFFE3F
	thumb_func_start sub_81087F0
sub_81087F0:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r6, r2, #0x0
	lsls r1, r1, #0x10
	lsrs r7, r1, #0x10
	cmp r7, #0xFF
	bhi _081088AC
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810881C
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r6, r0
	bge _0810888E
_08108818:
	movs r0, #0x00
	b _08108916
_0810881C:
	ldr r2, _081088A0 @ =0x08201127
	adds r0, r5, #0x0
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x1C]
	movs r0, #0x03
	ands r0, r1
	adds r0, r0, r2
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r0, #0x64
	subs r0, r0, r1
	cmp r0, #0x64
	beq _08108818
	cmp r0, #0x00
	beq _0810885E
	movs r1, #0x03
	bl __divsi3
	adds r4, r0, #0x0
	subs r4, r6, r4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	cmp r4, r0
	bge _0810885A
	movs r1, #0x00
_0810885A:
	cmp r1, #0x00
	beq _08108818
_0810885E:
	movs r2, #0x91
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08108886
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_08108886:
	ldr r0, _081088A4 @ =0x00000129
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_0810888E:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r0, [r2, #0x00]
	ldr r1, _081088A8 @ =0x0000FF3F
	ands r1, r0
	movs r0, #0x80
	b _081088F6
	.byte 0x00, 0x00
_081088A0: .4byte 0x08201127
_081088A4: .4byte 0x00000129
_081088A8: .4byte 0x0000FF3F
_081088AC:
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	blt _081088E8
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _081088E0
	adds r0, r5, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r5, r2
	str r0, [r1, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r4, #0x00]
_081088E0:
	ldr r0, _0810891C @ =0x00000129
	adds r1, r5, r0
	movs r0, #0xFF
	strb r0, [r1, #0x00]
_081088E8:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r0, [r2, #0x00]
	ldr r1, _08108920 @ =0x0000FF3F
	ands r1, r0
	movs r0, #0x40
_081088F6:
	orrs r1, r0
	strh r1, [r2, #0x00]
	movs r2, #0x8E
	lsls r2, r2, #0x01
	adds r0, r5, r2
	strh r7, [r0, #0x00]
	ldr r0, _08108924 @ =0x00000121
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x0F
	negs r0, r0
	ands r0, r1
	movs r1, #0x0A
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
_08108916:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_0810891C: .4byte 0x00000129
_08108920: .4byte 0x0000FF3F
_08108924: .4byte 0x00000121
	thumb_func_start sub_8108928
sub_8108928:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrh r1, [r2, #0x00]
	subs r0, #0x1E
	ands r0, r1
	cmp r0, #0x00
	beq _0810899C
	ldr r0, _08108980 @ =0x0000FEFF
	ands r0, r1
	strh r0, [r2, #0x00]
	ldr r1, _08108984 @ =0x00000121
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x71
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810898C
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810899C
	ldr r0, _08108988 @ =0x08108A9D
	bl sub_807FFB8
	str r5, [r0, #0x08]
	ldrb r0, [r4, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r4, #0x00]
	b _0810899C
	.byte 0x00, 0x00
_08108980: .4byte 0x0000FEFF
_08108984: .4byte 0x00000121
_08108988: .4byte sub_8108A9C
_0810898C:
	adds r0, r5, #0x0
	adds r0, #0x08
	movs r2, #0x01
	negs r2, r2
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
_0810899C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81089A4
sub_81089A4:
	push {lr}
	adds r3, r0, #0x0
	movs r1, #0x90
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	movs r1, #0xE0
	lsls r1, r1, #0x0A
	ands r0, r1
	cmp r0, #0x00
	beq _08108A3A
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrh r1, [r2, #0x00]
	ldr r0, _081089F0 @ =0x0000F3FF
	ands r0, r1
	strh r0, [r2, #0x00]
	adds r0, r3, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08108A2C
	movs r1, #0x96
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	ldrh r1, [r2, #0x00]
	cmp r0, #0x13
	beq _081089F4
	adds r2, r1, #0x0
	cmp r0, #0x14
	bne _081089FA
	movs r0, #0x80
	lsls r0, r0, #0x03
	orrs r2, r0
	b _081089FA
_081089F0: .4byte 0x0000F3FF
_081089F4:
	movs r2, #0x80
	lsls r2, r2, #0x04
	orrs r2, r1
_081089FA:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r3, r1
	strh r2, [r0, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r3, r2
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	adds r0, #0x27
	adds r2, r3, r0
	movs r1, #0x01
	movs r0, #0x01
	strh r0, [r2, #0x00]
	movs r2, #0x95
	lsls r2, r2, #0x01
	adds r0, r3, r2
	strb r1, [r0, #0x00]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
_08108A2C:
	movs r1, #0x90
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	ldr r2, _08108A40 @ =0xFFFC7FFF
	ands r1, r2
	str r1, [r0, #0x00]
_08108A3A:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08108A40: .4byte 0xFFFC7FFF
	thumb_func_start sub_8108A44
sub_8108A44:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r5, [r6, #0x08]
	adds r2, r5, #0x0
	adds r2, #0x08
	ldr r0, [r2, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08108A94
	movs r4, #0x01
	negs r4, r4
	adds r0, r2, #0x0
	adds r1, r4, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x00
	str r0, [r6, #0x04]
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	movs r1, #0xF5
	cmp r0, r4
	bne _08108A8E
	adds r1, #0x52
_08108A8E:
	adds r0, r1, #0x0
	bl MusicPlayerStopSfx
_08108A94:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8108A9C
sub_8108A9C:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x08]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08108AF4
	adds r1, r2, #0x0
	adds r1, #0x08
	adds r6, r2, #0x0
	adds r6, #0xEC
	movs r2, #0x00
	ldsh r0, [r6, r2]
	movs r5, #0x01
	negs r5, r5
	ldr r2, _08108AEC @ =0x00002057
	cmp r0, r5
	bne _08108AC8
	subs r2, #0x2F
_08108AC8:
	adds r0, r1, #0x0
	movs r1, #0x02
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08108AF0 @ =0x08108A45
	str r0, [r4, #0x04]
	movs r1, #0x00
	ldsh r0, [r6, r1]
	movs r1, #0xF5
	cmp r0, r5
	bne _08108AE2
	adds r1, #0x52
_08108AE2:
	adds r0, r1, #0x0
	adds r1, r5, #0x0
	bl MusicPlayerPlaySfx
	b _08108B08
_08108AEC: .4byte 0x00002057
_08108AF0: .4byte sub_8108A44
_08108AF4:
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r2, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x21
	negs r1, r1
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r0, #0x00
	str r0, [r4, #0x04]
_08108B08:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8108B10
sub_8108B10:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r4, [r5, #0x08]
	adds r3, r4, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08108B48
	movs r2, #0x01
	negs r2, r2
	adds r0, r3, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x00
	str r0, [r5, #0x04]
_08108B48:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8108B50
sub_8108B50:
	push {r4, lr}
	adds r4, r0, #0x0
	ldrh r1, [r4, #0x10]
	movs r2, #0x10
	ldsh r0, [r4, r2]
	cmp r0, #0x00
	beq _08108B68
	subs r0, r1, #0x1
	strh r0, [r4, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08108B76
_08108B68:
	ldr r0, _08108B7C @ =0x00000151
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _08108B80 @ =0x08108B11
	str r0, [r4, #0x04]
_08108B76:
	pop {r4}
	pop {r0}
	bx r0
_08108B7C: .4byte 0x00000151
_08108B80: .4byte sub_8108B10
	thumb_func_start sub_8108B84
sub_8108B84:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	bl sub_8082B00
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08108BD2
	ldr r0, [r5, #0x08]
	adds r1, r0, #0x0
	adds r1, #0x08
	adds r6, r0, #0x0
	adds r6, #0xEC
	movs r2, #0x00
	ldsh r0, [r6, r2]
	movs r4, #0x01
	negs r4, r4
	ldr r2, _08108BD8 @ =0x0000205A
	cmp r0, r4
	bne _08108BAC
	subs r2, #0x2F
_08108BAC:
	adds r0, r1, #0x0
	movs r1, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x00
	ldsh r0, [r6, r1]
	movs r1, #0xFE
	cmp r0, r4
	bne _08108BC2
	movs r1, #0xF0
_08108BC2:
	adds r0, r1, #0x0
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
	movs r0, #0x10
	strh r0, [r5, #0x10]
	ldr r0, _08108BDC @ =0x08108B51
	str r0, [r5, #0x04]
_08108BD2:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08108BD8: .4byte 0x0000205A
_08108BDC: .4byte sub_8108B50
	thumb_func_start sub_8108BE0
sub_8108BE0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x08]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08108C1C
	adds r0, r2, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	ldr r2, _08108C14 @ =0x0000205A
	cmp r1, r0
	bne _08108C08
	subs r2, #0x2F
_08108C08:
	adds r0, r2, #0x0
	bl sub_8082AAC
	ldr r0, _08108C18 @ =0x08108B85
	b _08108C2E
	.byte 0x00, 0x00
_08108C14: .4byte 0x0000205A
_08108C18: .4byte sub_8108B84
_08108C1C:
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r2, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x21
	negs r1, r1
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r0, #0x00
_08108C2E:
	str r0, [r4, #0x04]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8108C38
sub_8108C38:
	push {lr}
	adds r3, r0, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrh r1, [r2, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08108C5C
	ldr r0, _08108C60 @ =0x0000FF7F
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x8E
	lsls r0, r0, #0x01
	adds r1, r3, r0
	subs r0, #0x1C
	strh r0, [r1, #0x00]
_08108C5C:
	pop {r0}
	bx r0
_08108C60: .4byte 0x0000FF7F
	thumb_func_start sub_8108C64
sub_8108C64:
	push {lr}
	adds r3, r0, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrh r1, [r2, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _08108C88
	ldr r0, _08108C8C @ =0x0000FFDF
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x86
	lsls r0, r0, #0x01
	adds r1, r3, r0
	subs r0, #0x0C
	strh r0, [r1, #0x00]
_08108C88:
	pop {r0}
	bx r0
_08108C8C: .4byte 0x0000FFDF
	thumb_func_start sub_8108C90
sub_8108C90:
	push {lr}
	adds r3, r0, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrh r1, [r2, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08108CB4
	ldr r0, _08108CB8 @ =0x0000FFF7
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x01
	adds r1, r3, r0
	subs r0, #0x0A
	strh r0, [r1, #0x00]
_08108CB4:
	pop {r0}
	bx r0
_08108CB8: .4byte 0x0000FFF7
	thumb_func_start sub_8108CBC
sub_8108CBC:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r0, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _08108CCC @ =0x00000FFF
	ands r0, r1
	strh r0, [r2, #0x00]
	bx lr
_08108CCC: .4byte 0x00000FFF
	thumb_func_start sub_8108CD0
sub_8108CD0:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	beq _08108D1E
	adds r0, r5, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08108D10
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08108D10
	ldr r0, _08108D24 @ =0x08108BE1
	bl sub_807FFB8
	str r5, [r0, #0x08]
	ldrb r0, [r4, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r4, #0x00]
_08108D10:
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrh r1, [r2, #0x00]
	ldr r0, _08108D28 @ =0x0000FFFC
	ands r0, r1
	strh r0, [r2, #0x00]
_08108D1E:
	pop {r4, r5}
	pop {r0}
	bx r0
_08108D24: .4byte sub_8108BE0
_08108D28: .4byte 0x0000FFFC
	thumb_func_start sub_8108D2C
sub_8108D2C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldrh r1, [r4, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08108D84
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r5, r0
	blt _08108D84
	ldrh r1, [r4, #0x00]
	ldr r0, _08108D7C @ =0x00000FFF
	ands r0, r1
	ldr r2, _08108D80 @ =0xFFFF8000
	adds r1, r2, #0x0
	orrs r0, r1
	strh r0, [r4, #0x00]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x1D
	negs r0, r0
	ands r0, r1
	movs r1, #0x0C
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	b _08108D86
	.byte 0x00, 0x00
_08108D7C: .4byte 0x00000FFF
_08108D80: .4byte 0xFFFF8000
_08108D84:
	movs r0, #0x00
_08108D86:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_8108D8C
sub_8108D8C:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldrh r1, [r4, #0x00]
	movs r7, #0x80
	lsls r7, r7, #0x07
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108DDC
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r5, r0
	blt _08108DDC
	ldrh r1, [r4, #0x00]
	ldr r0, _08108DD8 @ =0x00000FFF
	ands r0, r1
	orrs r0, r7
	strh r0, [r4, #0x00]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x1D
	negs r0, r0
	ands r0, r1
	movs r1, #0x0C
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	b _08108DDE
_08108DD8: .4byte 0x00000FFF
_08108DDC:
	movs r0, #0x00
_08108DDE:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8108DE4
sub_8108DE4:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldrh r1, [r4, #0x00]
	movs r7, #0x80
	lsls r7, r7, #0x06
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108E34
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r5, r0
	blt _08108E34
	ldrh r1, [r4, #0x00]
	ldr r0, _08108E30 @ =0x00000FFF
	ands r0, r1
	orrs r0, r7
	strh r0, [r4, #0x00]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x1D
	negs r0, r0
	ands r0, r1
	movs r1, #0x0C
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	b _08108E36
_08108E30: .4byte 0x00000FFF
_08108E34:
	movs r0, #0x00
_08108E36:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8108E3C
sub_8108E3C:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x8F
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldrh r1, [r4, #0x00]
	movs r7, #0x80
	lsls r7, r7, #0x05
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08108E8C
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r5, r0
	blt _08108E8C
	ldrh r1, [r4, #0x00]
	ldr r0, _08108E88 @ =0x00000FFF
	ands r0, r1
	orrs r0, r7
	strh r0, [r4, #0x00]
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x1D
	negs r0, r0
	ands r0, r1
	movs r1, #0x0C
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x01
	b _08108E8E
_08108E88: .4byte 0x00000FFF
_08108E8C:
	movs r0, #0x00
_08108E8E:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8108E94
sub_8108E94:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	movs r0, #0x91
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrb r1, [r5, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08108EC0
	adds r0, r4, #0x0
	adds r0, #0x08
	bl sub_8086E8C
	movs r2, #0x8C
	lsls r2, r2, #0x01
	adds r1, r4, r2
	str r0, [r1, #0x00]
	ldrb r0, [r5, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r5, #0x00]
_08108EC0:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0x00, 0xB5, 0x02, 0x1C, 0x0B, 0x1C, 0x0C, 0x20, 0x18, 0x40, 0x00, 0x28, 0x04, 0xD0
	.byte 0x85, 0x20, 0x40, 0x00, 0x11, 0x18, 0x0A, 0x38, 0x08, 0x80, 0x30, 0x20, 0x18, 0x40, 0x00, 0x28
	.byte 0x04, 0xD0, 0x86, 0x20, 0x40, 0x00, 0x11, 0x18, 0x0C, 0x38, 0x08, 0x80, 0xC0, 0x20, 0x18, 0x40
	.byte 0x00, 0x28, 0x04, 0xD0, 0x8E, 0x20, 0x40, 0x00, 0x11, 0x18, 0x1C, 0x38, 0x08, 0x80, 0x8F, 0x20
	.byte 0x40, 0x00, 0x12, 0x18, 0x10, 0x88, 0x98, 0x43, 0x10, 0x80, 0x01, 0xBC, 0x00, 0x47
	thumb_func_start sub_8108F14
sub_8108F14:
	push {r4, r5, r6, lr}
	ldr r2, _08108F30 @ =0x03000FD8
	ldr r3, [r2, #0x00]
	lsls r0, r0, #0x02
	adds r1, r3, #0x0
	adds r1, #0x80
	adds r1, r1, r0
	ldr r4, [r1, #0x00]
	adds r5, r2, #0x0
	cmp r4, #0x00
	bne _08108F38
	ldr r1, _08108F34 @ =0x000002C1
	adds r0, r3, r1
	b _08108F4A
_08108F30: .4byte 0x03000FD8
_08108F34: .4byte 0x000002C1
_08108F38:
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _08108F68
	ldr r2, _08108F60 @ =0x000002C1
	adds r0, r3, r2
_08108F4A:
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08108FD6
	ldr r0, _08108F64 @ =0x0000015F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	b _08108FD6
_08108F60: .4byte 0x000002C1
_08108F64: .4byte 0x0000015F
_08108F68:
	ldr r3, [r4, #0x10]
	adds r0, r3, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08108F7C
	cmp r0, #0x0E
	beq _08108F7C
	cmp r0, #0x01
	bne _08108FD6
_08108F7C:
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r6, #0x00
	ldsh r2, [r0, r6]
	movs r0, #0x01
	negs r0, r0
	cmp r2, r0
	bne _08108FA4
	ldrh r0, [r3, #0x16]
	ldrb r1, [r3, #0x1E]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x10
	movs r6, #0x80
	lsls r6, r6, #0x05
	adds r1, r1, r6
	orrs r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bne _08108FD6
_08108FA4:
	movs r0, #0x02
	negs r0, r0
	cmp r2, r0
	bne _08108FC2
	ldrh r0, [r3, #0x16]
	ldrb r1, [r3, #0x1E]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r1, r1, r2
	orrs r0, r1
	ldr r1, _08108FDC @ =0x0000204D
	cmp r0, r1
	bne _08108FD6
_08108FC2:
	ldr r2, [r5, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, _08108FE0 @ =0x08108FE5
	adds r1, r4, #0x0
	adds r1, #0x08
	bl sub_807FF48
_08108FD6:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08108FDC: .4byte 0x0000204D
_08108FE0: .4byte sub_8108FE4
	thumb_func_start sub_8108FE4
sub_8108FE4:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	ldr r5, [r4, #0x08]
	ldr r3, _08109060 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r2, [r5, #0x08]
	adds r0, r2, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810900A
	cmp r0, #0x0E
	beq _0810900A
	cmp r0, #0x01
	bne _08109050
_0810900A:
	ldr r0, [r5, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r5, [r0, r1]
	movs r0, #0x01
	negs r0, r0
	cmp r5, r0
	bne _08109032
	ldrh r0, [r2, #0x16]
	ldrb r1, [r2, #0x1E]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x10
	movs r6, #0x80
	lsls r6, r6, #0x05
	adds r1, r1, r6
	orrs r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bne _08109050
_08109032:
	movs r0, #0x02
	negs r0, r0
	cmp r5, r0
	bne _08109068
	ldrh r0, [r2, #0x16]
	ldrb r1, [r2, #0x1E]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r1, r1, r2
	orrs r0, r1
	ldr r1, _08109064 @ =0x0000204D
	cmp r0, r1
	beq _08109068
_08109050:
	movs r0, #0x00
	str r0, [r4, #0x04]
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x0B]
	subs r0, #0x05
	ands r0, r1
	strb r0, [r2, #0x0B]
	b _08109072
_08109060: .4byte 0x03000FD8
_08109064: .4byte 0x0000204D
_08109068:
	ldr r1, _08109078 @ =0x0810907D
	str r1, [r4, #0x04]
	adds r0, r4, #0x0
	bl _call_via_r1
_08109072:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08109078: .4byte sub_810907C
	thumb_func_start sub_810907C
sub_810907C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r4, [r6, #0x08]
	ldr r5, _081090A4 @ =0x03000FD8
	ldr r2, [r5, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _081090A8
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	movs r0, #0x00
	b _0810911A
_081090A4: .4byte 0x03000FD8
_081090A8:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x2B
	bl MusicPlayerPlaySfx
	ldr r0, _081090F4 @ =0x03001038
	ldr r1, [r0, #0x00]
	ldr r0, _081090F8 @ =0x00B37D29
	bl _call_via_r1
	subs r0, #0xB3
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0xB2
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	ldr r2, [r0, #0x7C]
	adds r0, r2, #0x0
	adds r0, #0x08
	cmp r4, r0
	bne _081090FC
	adds r0, #0x77
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	movs r1, #0x0A
	cmp r0, #0x00
	beq _081090E6
	movs r1, #0x05
_081090E6:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _08109108
	.byte 0x00, 0x00
_081090F4: .4byte 0x03001038
_081090F8: .4byte 0x00B37D29
_081090FC:
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08109108:
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08109124 @ =0x08109129
_0810911A:
	str r0, [r6, #0x04]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08109124: .4byte sub_8109128
	thumb_func_start sub_8109128
sub_8109128:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r4, [r5, #0x08]
	ldr r3, _08109150 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _08109154
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	movs r0, #0x00
	b _081091AA
_08109150: .4byte 0x03000FD8
_08109154:
	adds r2, r4, #0x0
	adds r2, #0xB2
	ldrh r0, [r2, #0x00]
	subs r0, #0xB3
	strh r0, [r2, #0x00]
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r4, #0x40]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	movs r1, #0x00
	ldsh r0, [r2, r1]
	cmp r0, #0x00
	bgt _081091AC
	ldr r0, [r3, #0x00]
	ldr r0, [r0, #0x7C]
	adds r0, #0x08
	cmp r4, r0
	beq _08109186
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08109186:
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r2, r4, #0x0
	adds r2, #0x77
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081091B4 @ =0x081091B9
_081091AA:
	str r0, [r5, #0x04]
_081091AC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081091B4: .4byte sub_81091B8
	thumb_func_start sub_81091B8
sub_81091B8:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	ldr r3, [r4, #0x08]
	ldr r5, _081091E0 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r2, #0x04
	orrs r1, r2
	strb r1, [r0, #0x0B]
	ldr r2, [r3, #0x4C]
	cmp r2, #0x00
	beq _081091E4
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	movs r0, #0x00
	b _08109232
_081091E0: .4byte 0x03000FD8
_081091E4:
	adds r1, r3, #0x0
	adds r1, #0xB2
	ldrh r0, [r1, #0x00]
	subs r0, #0xB3
	strh r0, [r1, #0x00]
	movs r6, #0x00
	ldsh r0, [r1, r6]
	ldr r1, [r3, #0x40]
	adds r1, r1, r0
	str r1, [r3, #0x18]
	ldr r0, [r3, #0x28]
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bgt _08109234
	str r2, [r3, #0x58]
	adds r2, r3, #0x0
	adds r2, #0x77
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r3, #0x28]
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x18]
	ldr r0, [r5, #0x00]
	ldr r0, [r0, #0x7C]
	adds r0, #0x08
	cmp r3, r0
	beq _08109230
	adds r0, r3, #0x0
	movs r1, #0x08
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08109230:
	ldr r0, _0810923C @ =0x08109241
_08109232:
	str r0, [r4, #0x04]
_08109234:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810923C: .4byte sub_8109240
	thumb_func_start sub_8109240
sub_8109240:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r4, [r5, #0x08]
	ldr r3, _0810925C @ =0x03000FD8
	ldr r2, [r3, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _08109260
	ldr r2, [r3, #0x00]
	b _0810929E
_0810925C: .4byte 0x03000FD8
_08109260:
	ldr r0, [r3, #0x00]
	ldr r2, [r0, #0x7C]
	adds r0, r2, #0x0
	adds r0, #0x08
	cmp r4, r0
	bne _08109282
	adds r0, #0x77
	ldrb r0, [r0, #0x00]
	lsrs r0, r0, #0x03
	movs r1, #0x01
	bics r1, r0
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _0810929A
_08109282:
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081092AC
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_0810929A:
	ldr r0, _081092B4 @ =0x03000FD8
	ldr r2, [r0, #0x00]
_0810929E:
	ldrb r1, [r2, #0x0B]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	movs r0, #0x00
	str r0, [r5, #0x04]
_081092AC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081092B4: .4byte 0x03000FD8
	thumb_func_start sub_81092B8
sub_81092B8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	str r0, [sp, #0x00C]
	movs r1, #0x12
	ldsh r0, [r0, r1]
	mov r9, r0
	ldr r2, [sp, #0x00C]
	movs r0, #0x14
	ldsh r2, [r2, r0]
	str r2, [sp, #0x010]
	ldr r1, [sp, #0x00C]
	ldr r7, [r1, #0x0C]
	ldr r1, _08109300 @ =0x03000FD8
	ldr r3, [r1, #0x00]
	ldrb r2, [r3, #0x07]
	movs r0, #0xE0
	ands r0, r2
	cmp r0, #0x00
	beq _08109370
	lsrs r1, r2, #0x05
	subs r1, #0x05
	lsls r1, r1, #0x02
	movs r2, #0xC3
	lsls r2, r2, #0x02
	adds r0, r3, r2
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	movs r5, #0x00
	mov r2, r10
	adds r2, #0x9C
	b _08109306
_08109300: .4byte 0x03000FD8
_08109304:
	adds r5, #0x01
_08109306:
	cmp r7, #0x00
	beq _08109310
	adds r0, r7, r5
	ldrb r1, [r0, #0x00]
	b _08109312
_08109310:
	movs r1, #0x05
_08109312:
	cmp r1, #0x7F
	bne _0810931A
	movs r1, #0x04
	b _08109322
_0810931A:
	cmp r7, #0x00
	beq _08109322
	ldr r0, [sp, #0x010]
	adds r1, r1, r0
_08109322:
	ldr r0, [r2, #0x00]
	cmp r1, r0
	bne _08109304
	ldr r1, _081093E8 @ =0x03000FD8
	mov r8, r1
	ldr r0, [r1, #0x00]
	lsls r4, r5, #0x02
	movs r6, #0xBF
	lsls r6, r6, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08109342
	bl sub_807C298
_08109342:
	mov r2, r8
	ldr r3, [r2, #0x00]
	adds r0, r3, r6
	adds r0, r0, r4
	mov r1, r10
	str r1, [r0, #0x00]
	ldrb r0, [r3, #0x07]
	lsrs r0, r0, #0x05
	subs r0, #0x05
	lsls r0, r0, #0x02
	movs r2, #0xC3
	lsls r2, r2, #0x02
	adds r1, r3, r2
	adds r1, r1, r0
	movs r0, #0x00
	str r0, [r1, #0x00]
	adds r1, r5, #0x1
	lsls r1, r1, #0x05
	ldrb r2, [r3, #0x07]
	movs r0, #0x1F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x07]
_08109370:
	movs r5, #0x00
	cmp r5, r9
	bge _08109416
	ldr r0, _081093E8 @ =0x03000FD8
	mov r8, r0
	movs r1, #0xBF
	lsls r1, r1, #0x02
	mov r10, r1
_08109380:
	mov r0, r8
	ldr r2, [r0, #0x00]
	lsls r6, r5, #0x02
	mov r1, r10
	adds r0, r2, r1
	adds r0, r0, r6
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	bne _081093DE
	ldr r1, _081093EC @ =0x00007001
	ldr r0, [r2, #0x7C]
	ldr r2, [r0, #0x40]
	cmp r2, #0x00
	bge _0810939E
	adds r2, #0xFF
_0810939E:
	asrs r2, r2, #0x08
	ldr r0, [r0, #0x44]
	cmp r0, #0x00
	bge _081093A8
	adds r0, #0xFF
_081093A8:
	asrs r3, r0, #0x08
	movs r0, #0x30
	str r0, [sp, #0x000]
	str r4, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	movs r0, #0x00
	bl sub_807BF34
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0x74
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r2, r8
	ldr r0, [r2, #0x00]
	add r0, r10
	adds r0, r0, r6
	str r4, [r0, #0x00]
_081093DE:
	cmp r7, #0x00
	beq _081093F0
	adds r0, r7, r5
	ldrb r1, [r0, #0x00]
	b _081093F2
_081093E8: .4byte 0x03000FD8
_081093EC: .4byte 0x00007001
_081093F0:
	movs r1, #0x05
_081093F2:
	cmp r1, #0x7F
	bne _081093FA
	movs r1, #0x04
	b _08109402
_081093FA:
	cmp r7, #0x00
	beq _08109402
	ldr r0, [sp, #0x010]
	adds r1, r1, r0
_08109402:
	adds r0, r4, #0x0
	adds r0, #0x9C
	str r1, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xA0
	movs r0, #0x00
	str r0, [r1, #0x00]
	adds r5, #0x01
	cmp r5, r9
	blt _08109380
_08109416:
	mov r5, r9
	cmp r5, #0x03
	ble _0810941E
	b _0810951E
_0810941E:
	ldr r7, _08109574 @ =0x03000FD8
	movs r6, #0xBF
	lsls r6, r6, #0x02
	movs r0, #0x04
	subs r1, r0, r5
	movs r0, #0x03
	ands r1, r0
	cmp r5, #0x04
	bge _0810947E
	cmp r1, #0x00
	beq _081094A0
	cmp r1, #0x01
	ble _0810947E
	cmp r1, #0x02
	ble _08109460
	adds r1, r7, #0x0
	ldr r0, [r1, #0x00]
	lsls r4, r5, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08109450
	bl sub_807C298
_08109450:
	ldr r2, _08109574 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	movs r1, #0x00
	str r1, [r0, #0x00]
	mov r5, r9
	adds r5, #0x01
_08109460:
	ldr r0, [r7, #0x00]
	lsls r4, r5, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08109472
	bl sub_807C298
_08109472:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	movs r1, #0x00
	str r1, [r0, #0x00]
	adds r5, #0x01
_0810947E:
	ldr r0, [r7, #0x00]
	lsls r4, r5, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08109490
	bl sub_807C298
_08109490:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	movs r1, #0x00
	str r1, [r0, #0x00]
	adds r5, #0x01
	cmp r5, #0x03
	bgt _0810951E
_081094A0:
	ldr r0, [r7, #0x00]
	lsls r4, r5, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081094B2
	bl sub_807C298
_081094B2:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	movs r1, #0x00
	mov r8, r1
	str r1, [r0, #0x00]
	adds r1, r5, #0x1
	ldr r0, [r7, #0x00]
	lsls r4, r1, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081094D2
	bl sub_807C298
_081094D2:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	mov r2, r8
	str r2, [r0, #0x00]
	adds r1, r5, #0x2
	ldr r0, [r7, #0x00]
	lsls r4, r1, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081094F0
	bl sub_807C298
_081094F0:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	mov r1, r8
	str r1, [r0, #0x00]
	adds r1, r5, #0x3
	ldr r0, [r7, #0x00]
	lsls r4, r1, #0x02
	adds r0, r0, r6
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810950E
	bl sub_807C298
_0810950E:
	ldr r0, [r7, #0x00]
	adds r0, r0, r6
	adds r0, r0, r4
	mov r2, r8
	str r2, [r0, #0x00]
	adds r5, #0x04
	cmp r5, #0x03
	ble _081094A0
_0810951E:
	movs r1, #0x00
	mov r2, r9
	ldr r0, [sp, #0x00C]
	strh r2, [r0, #0x16]
	ldr r0, _08109574 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	movs r2, #0xC5
	lsls r2, r2, #0x02
	adds r0, r3, r2
	strh r1, [r0, #0x00]
	ldr r2, _08109578 @ =0x03001038
	ldr r0, _0810957C @ =0x0819832C
	ldr r1, _08109580 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x10
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x08
	mov r1, r9
	bl _call_via_r2
	ldr r2, _08109574 @ =0x03000FD8
	ldr r1, [r2, #0x00]
	ldr r2, _08109584 @ =0x00000316
	adds r1, r1, r2
	strh r0, [r1, #0x00]
	ldr r0, _08109588 @ =0x0810958D
	ldr r1, [sp, #0x00C]
	str r0, [r1, #0x04]
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08109574: .4byte 0x03000FD8
_08109578: .4byte 0x03001038
_0810957C: .4byte 0x0819832C
_08109580: .4byte 0x08198220
_08109584: .4byte 0x00000316
_08109588: .4byte sub_810958C
	thumb_func_start sub_810958C
sub_810958C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_810971C
	ldr r0, _081095DC @ =0x03000FD8
	ldr r3, [r0, #0x00]
	movs r0, #0xC5
	lsls r0, r0, #0x02
	adds r2, r3, r0
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r1, #0x0
	ldrh r1, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	ldr r1, _081095E0 @ =0x1FFF0000
	cmp r0, r1
	ble _081095F4
	movs r0, #0x80
	lsls r0, r0, #0x06
	strh r0, [r2, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r3, r2
	ldr r0, [r0, #0x00]
	movs r2, #0x10
	ldsh r1, [r0, r2]
	lsls r1, r1, #0x02
	movs r2, #0xBF
	lsls r2, r2, #0x02
	adds r0, r3, r2
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x4C]
	cmp r0, #0x00
	beq _081095E8
	ldr r0, _081095E4 @ =0x0810D4E1
	b _081095F2
	.byte 0x00, 0x00
_081095DC: .4byte 0x03000FD8
_081095E0: .4byte 0x1FFF0000
_081095E4: .4byte sub_810D4E0
_081095E8:
	ldrb r0, [r3, #0x07]
	movs r1, #0x1F
	ands r1, r0
	strb r1, [r3, #0x07]
	ldr r0, _081095FC @ =0x0810971D
_081095F2:
	str r0, [r4, #0x04]
_081095F4:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081095FC: .4byte sub_810971C
	thumb_func_start sub_8109600
sub_8109600:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	cmp r0, #0x00
	bne _08109612
_0810960C:
	mov r0, r8
	cmp r0, #0x00
	beq _0810960C
_08109612:
	mov r0, r8
	bl sub_810971C
	ldr r0, _0810970C @ =0x08109601
	mov r1, r8
	str r0, [r1, #0x04]
	ldr r7, _08109710 @ =0x03000FD8
	ldr r2, [r7, #0x00]
	movs r3, #0xC5
	lsls r3, r3, #0x02
	adds r1, r2, r3
	ldr r3, _08109714 @ =0xFFFFFC00
	adds r0, r3, #0x0
	ldrh r3, [r1, #0x00]
	adds r0, r0, r3
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _08109702
	movs r6, #0x00
	adds r5, r7, #0x0
	movs r4, #0x00
	movs r1, #0xBF
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _0810965E
	ldr r0, [r1, #0x4C]
	str r6, [r0, #0x04]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r5, #0x00]
	movs r2, #0xBF
	lsls r2, r2, #0x02
	adds r0, r0, r2
	str r6, [r0, #0x00]
_0810965E:
	ldr r0, [r5, #0x00]
	movs r6, #0x04
	movs r3, #0xC0
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08109682
	ldr r0, [r1, #0x4C]
	str r4, [r0, #0x04]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r5, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r4, [r0, #0x00]
_08109682:
	ldr r0, [r5, #0x00]
	movs r2, #0xC1
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _081096A4
	ldr r0, [r1, #0x4C]
	str r4, [r0, #0x04]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r5, #0x00]
	movs r3, #0xC1
	lsls r3, r3, #0x02
	adds r0, r0, r3
	str r4, [r0, #0x00]
_081096A4:
	ldr r0, [r5, #0x00]
	movs r1, #0xC2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _081096C6
	ldr r0, [r1, #0x4C]
	str r4, [r0, #0x04]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r5, #0x00]
	movs r2, #0xC2
	lsls r2, r2, #0x02
	adds r0, r0, r2
	str r4, [r0, #0x00]
_081096C6:
	ldr r0, [r7, #0x00]
	movs r3, #0xC3
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _081096E8
	ldr r0, [r1, #0x4C]
	str r4, [r0, #0x04]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r7, #0x00]
	movs r1, #0xC3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r4, [r0, #0x00]
_081096E8:
	ldr r0, [r7, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r0, [r1, #0x00]
	cmp r0, #0x00
	beq _081096FC
	mov r3, r8
	str r4, [r3, #0x04]
	str r4, [r1, #0x00]
_081096FC:
	ldr r0, _08109718 @ =0x0300034C
	adds r0, #0x45
	strb r6, [r0, #0x00]
_08109702:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810970C: .4byte sub_8109600
_08109710: .4byte 0x03000FD8
_08109714: .4byte 0xFFFFFC00
_08109718: .4byte 0x0300034C
	thumb_func_start sub_810971C
sub_810971C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	str r0, [sp, #0x000]
	ldr r0, _081097A4 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x7C]
	str r0, [sp, #0x004]
	ldr r2, [r0, #0x18]
	str r2, [sp, #0x008]
	ldr r3, [r0, #0x1C]
	str r3, [sp, #0x00C]
	ldr r4, [sp, #0x000]
	movs r6, #0x16
	ldsh r4, [r4, r6]
	str r4, [sp, #0x010]
	movs r2, #0xC5
	lsls r2, r2, #0x02
	adds r0, r1, r2
	movs r4, #0x00
	ldsh r3, [r0, r4]
	str r3, [sp, #0x014]
	movs r6, #0xC4
	lsls r6, r6, #0x02
	adds r0, r1, r6
	ldr r0, [r0, #0x00]
	movs r3, #0x10
	ldsh r2, [r0, r3]
	str r2, [sp, #0x018]
	ldr r4, _081097A8 @ =0x00000316
	adds r1, r1, r4
	movs r0, #0x00
	ldsh r6, [r1, r0]
	mov r10, r6
	ldr r5, _081097AC @ =0x03001038
	ldr r4, _081097B0 @ =0x0819832C
	ldr r0, _081097B4 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	ldr r1, [sp, #0x018]
	lsls r0, r1, #0x08
	ldr r1, [sp, #0x010]
	bl _call_via_r2
	adds r7, r0, #0x0
	subs r6, r7, r6
	movs r0, #0xFF
	ands r6, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	ldr r3, [sp, #0x010]
	lsrs r0, r3, #0x1F
	adds r0, r3, r0
	asrs r0, r0, #0x01
	adds r0, #0x20
	adds r1, r3, #0x0
	bl _call_via_r2
	cmp r6, #0x7F
	bgt _081097B8
	cmp r6, r0
	blt _081097C0
	add r10, r0
	b _081097CE
_081097A4: .4byte 0x03000FD8
_081097A8: .4byte 0x00000316
_081097AC: .4byte 0x03001038
_081097B0: .4byte 0x0819832C
_081097B4: .4byte 0x08198220
_081097B8:
	ldr r4, _081097C4 @ =0xFFFFFF00
	adds r6, r6, r4
	cmn r6, r0
	ble _081097C8
_081097C0:
	mov r10, r7
	b _081097CE
_081097C4: .4byte 0xFFFFFF00
_081097C8:
	mov r6, r10
	subs r6, r6, r0
	mov r10, r6
_081097CE:
	movs r0, #0xFF
	mov r1, r10
	ands r1, r0
	mov r10, r1
	ldr r0, _081097F0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, _081097F4 @ =0x00000316
	adds r0, r0, r2
	strh r1, [r0, #0x00]
	ldr r3, [sp, #0x010]
	cmp r3, #0x01
	ble _081097FC
	ldr r0, _081097F8 @ =0x0300034C
	adds r0, #0x45
	movs r1, #0x08
	b _08109802
	.byte 0x00, 0x00
_081097F0: .4byte 0x03000FD8
_081097F4: .4byte 0x00000316
_081097F8: .4byte 0x0300034C
_081097FC:
	ldr r0, _08109840 @ =0x0300034C
	adds r0, #0x45
	movs r1, #0x04
_08109802:
	strb r1, [r0, #0x00]
	movs r4, #0x00
	mov r9, r4
_08109808:
	ldr r0, _08109844 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	mov r6, r9
	lsls r2, r6, #0x02
	movs r3, #0xBF
	lsls r3, r3, #0x02
	adds r1, r1, r3
	adds r1, r1, r2
	ldr r5, [r1, #0x00]
	adds r7, r0, #0x0
	cmp r5, #0x00
	bne _08109822
	b _08109BEC
_08109822:
	movs r4, #0x00
	mov r8, r4
	adds r0, r5, #0x0
	adds r0, #0x9C
	ldr r1, [r0, #0x00]
	mov r12, r0
	cmp r1, #0x05
	bls _08109834
	b _08109970
_08109834:
	lsls r0, r1, #0x02
	ldr r1, _08109848 @ =0x0810984C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
	.byte 0x00, 0x00
_08109840: .4byte 0x0300034C
_08109844: .4byte 0x03000FD8
_08109848: .4byte 0x0810984C
	.byte 0x70, 0x99, 0x10, 0x08, 0x64, 0x98, 0x10, 0x08, 0xC6, 0x98, 0x10, 0x08, 0xF0, 0x98, 0x10, 0x08
	.byte 0x70, 0x99, 0x10, 0x08, 0x52, 0x99, 0x10, 0x08, 0x3A, 0x68, 0x10, 0x1C, 0x80, 0x30, 0x06, 0x68
	.byte 0x30, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x23, 0x18, 0x1C, 0x08, 0x40, 0x02, 0x28, 0x21, 0xD1
	.byte 0x10, 0x1C, 0x84, 0x30, 0x04, 0x68, 0x20, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x18, 0x1C, 0x08, 0x40
	.byte 0x02, 0x28, 0x17, 0xD1, 0xD0, 0x21, 0x89, 0x00, 0x50, 0x18, 0x00, 0x78, 0x00, 0x28, 0x11, 0xD0
	.byte 0x8F, 0x22, 0x52, 0x00, 0xB0, 0x18, 0x01, 0x88, 0xC0, 0x22, 0x92, 0x00, 0x10, 0x1C, 0x08, 0x40
	.byte 0x00, 0x28, 0x07, 0xD1, 0x8F, 0x23, 0x5B, 0x00, 0xE0, 0x18, 0x01, 0x88, 0x10, 0x1C, 0x08, 0x40
	.byte 0x00, 0x28, 0x57, 0xD0, 0x01, 0x24, 0xA0, 0x46, 0x54, 0xE0, 0x38, 0x68, 0x08, 0x4E, 0x80, 0x19
	.byte 0x00, 0x78, 0x00, 0x28, 0x09, 0xD0, 0x01, 0x99, 0x8F, 0x22, 0x52, 0x00, 0x88, 0x18, 0x01, 0x88
	.byte 0x80, 0x20, 0x00, 0x02, 0x08, 0x40, 0x00, 0x28, 0x44, 0xD0, 0x01, 0x23, 0x98, 0x46, 0x41, 0xE0
	.byte 0x41, 0x03, 0x00, 0x00, 0x3B, 0x68, 0xD8, 0x69, 0x01, 0x78, 0x80, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x26, 0xD1, 0x18, 0x1C, 0x80, 0x30, 0x02, 0x68, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x24
	.byte 0x20, 0x1C, 0x08, 0x40, 0x02, 0x28, 0x08, 0xD1, 0x8F, 0x26, 0x76, 0x00, 0x90, 0x19, 0x01, 0x88
	.byte 0xC0, 0x20, 0x80, 0x00, 0x08, 0x40, 0x00, 0x28, 0x12, 0xD1, 0x18, 0x1C, 0x84, 0x30, 0x02, 0x68
	.byte 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x20, 0x1C, 0x08, 0x40, 0x02, 0x28, 0x1A, 0xD1, 0x8F, 0x21
	.byte 0x49, 0x00, 0x50, 0x18, 0x01, 0x88, 0xC0, 0x20, 0x80, 0x00, 0x08, 0x40, 0x00, 0x28, 0x11, 0xD0
	.byte 0x01, 0x22, 0x90, 0x46, 0x0E, 0xE0, 0x38, 0x68, 0xC4, 0x23, 0x9B, 0x00, 0xC0, 0x18, 0x01, 0x68
	.byte 0x00, 0x20, 0x08, 0x82, 0x00, 0x24, 0x06, 0x94, 0x01, 0x9E, 0x70, 0x6B, 0x00, 0x28, 0x01, 0xD0
	.byte 0x02, 0x20, 0x80, 0x46
_08109970:
	adds r0, r5, #0x0
	adds r0, #0xA0
	mov r1, r8
	str r1, [r0, #0x00]
	ldr r0, [r7, #0x00]
	ldrb r0, [r0, #0x07]
	lsrs r0, r0, #0x05
	subs r0, #0x01
	cmp r9, r0
	bne _08109986
	b _08109BEC
_08109986:
	mov r2, r12
	ldr r1, [r2, #0x00]
	cmp r1, #0x05
	bne _08109990
	movs r1, #0x04
_08109990:
	mov r3, r8
	cmp r3, #0x01
	bne _08109998
	adds r1, #0x05
_08109998:
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, r1
	beq _081099AC
	adds r0, r5, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_081099AC:
	ldr r4, [sp, #0x010]
	cmp r4, #0x01
	ble _08109A9C
	ldr r3, _08109A78 @ =0x03001038
	ldr r1, _08109A7C @ =0x0819832C
	ldr r0, _08109A80 @ =0x08198220
	subs r4, r1, r0
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	mov r6, r9
	lsls r0, r6, #0x08
	ldr r1, [sp, #0x010]
	str r3, [sp, #0x01C]
	bl _call_via_r2
	mov r1, r10
	subs r0, r0, r1
	ldr r2, _08109A84 @ =0x08198504
	movs r1, #0xFF
	ands r0, r1
	lsls r1, r0, #0x01
	adds r2, r1, r2
	movs r6, #0x00
	ldsh r0, [r2, r6]
	ldr r3, [sp, #0x01C]
	cmp r0, #0x00
	bge _081099E4
	adds r0, #0x3F
_081099E4:
	asrs r0, r0, #0x06
	ldr r2, [sp, #0x014]
	muls r0, r2
	cmp r0, #0x00
	bge _081099F0
	adds r0, #0xFF
_081099F0:
	asrs r7, r0, #0x08
	ldr r0, _08109A88 @ =0x08198584
	adds r0, r1, r0
	movs r6, #0x00
	ldsh r0, [r0, r6]
	cmp r0, #0x00
	bge _08109A00
	adds r0, #0x3F
_08109A00:
	asrs r0, r0, #0x06
	ldr r1, [sp, #0x014]
	muls r0, r1
	cmp r0, #0x00
	bge _08109A0C
	adds r0, #0xFF
_08109A0C:
	asrs r2, r0, #0x08
	ldr r0, _08109A8C @ =0xFFFFE000
	adds r6, r2, r0
	ldr r0, [r3, #0x00]
	adds r3, r0, r4
	movs r4, #0xC8
	lsls r4, r4, #0x10
	adds r0, r6, #0x0
	cmp r6, #0x00
	bge _08109A24
	ldr r1, _08109A90 @ =0xFFFFE00F
	adds r0, r2, r1
_08109A24:
	asrs r0, r0, #0x04
	movs r1, #0xC8
	lsls r1, r1, #0x04
	subs r1, r1, r0
	adds r0, r4, #0x0
	bl _call_via_r3
	adds r4, r0, #0x0
	adds r0, r7, #0x0
	muls r0, r4
	cmp r0, #0x00
	bge _08109A40
	ldr r2, _08109A94 @ =0x00000FFF
	adds r0, r0, r2
_08109A40:
	asrs r0, r0, #0x0C
	ldr r3, [sp, #0x008]
	adds r0, r3, r0
	str r0, [r5, #0x10]
	lsls r0, r4, #0x01
	adds r0, r0, r4
	lsls r0, r0, #0x03
	adds r0, r0, r4
	lsls r0, r0, #0x0A
	cmp r0, #0x00
	bge _08109A5A
	ldr r1, _08109A94 @ =0x00000FFF
	adds r0, r0, r1
_08109A5A:
	asrs r0, r0, #0x0C
	ldr r2, [sp, #0x00C]
	adds r0, r2, r0
	ldr r3, _08109A98 @ =0xFFFF9C00
	adds r0, r0, r3
	str r0, [r5, #0x14]
	adds r1, r5, #0x0
	adds r1, #0x84
	ldr r2, [sp, #0x008]
	adds r0, r2, r7
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r0, r2, r6
	str r0, [r1, #0x00]
	b _08109AEC
_08109A78: .4byte 0x03001038
_08109A7C: .4byte 0x0819832C
_08109A80: .4byte 0x08198220
_08109A84: .4byte 0x08198504
_08109A88: .4byte 0x08198584
_08109A8C: .4byte 0xFFFFE000
_08109A90: .4byte 0xFFFFE00F
_08109A94: .4byte 0x00000FFF
_08109A98: .4byte 0xFFFF9C00
_08109A9C:
	ldr r2, _08109B3C @ =0x03001038
	ldr r1, _08109B40 @ =0x0819832C
	ldr r0, _08109B44 @ =0x08198220
	subs r1, r1, r0
	ldr r0, [r2, #0x00]
	adds r2, r0, r1
	movs r3, #0xC8
	lsls r3, r3, #0x10
	ldr r4, [sp, #0x014]
	ldr r6, _08109B48 @ =0xFFFFE000
	adds r0, r4, r6
	cmp r0, #0x00
	bge _08109ABA
	ldr r1, _08109B4C @ =0xFFFFE00F
	adds r0, r4, r1
_08109ABA:
	asrs r0, r0, #0x04
	movs r1, #0xC8
	lsls r1, r1, #0x04
	subs r1, r1, r0
	adds r0, r3, #0x0
	bl _call_via_r2
	adds r4, r0, #0x0
	ldr r2, [sp, #0x008]
	str r2, [r5, #0x10]
	lsls r0, r4, #0x01
	adds r0, r0, r4
	lsls r0, r0, #0x03
	adds r0, r0, r4
	lsls r0, r0, #0x0A
	cmp r0, #0x00
	bge _08109AE0
	ldr r3, _08109B50 @ =0x00000FFF
	adds r0, r0, r3
_08109AE0:
	asrs r0, r0, #0x0C
	ldr r6, [sp, #0x00C]
	adds r0, r6, r0
	ldr r1, _08109B54 @ =0xFFFF9C00
	adds r0, r0, r1
	str r0, [r5, #0x14]
_08109AEC:
	ldr r2, [sp, #0x018]
	cmp r9, r2
	bne _08109B90
	mov r3, r8
	cmp r3, #0x00
	bne _08109B90
	ldr r6, [sp, #0x000]
	movs r1, #0x18
	ldsh r0, [r6, r1]
	cmp r0, #0x00
	beq _08109B5C
	adds r1, r0, #0x0
	ldr r0, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r5, #0x18]
	ldrh r0, [r6, #0x18]
	subs r0, #0x80
	strh r0, [r6, #0x18]
	ldr r0, _08109B58 @ =0x08198504
	movs r3, #0x02
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _08109B1C
	adds r0, #0x3F
_08109B1C:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x01
	movs r6, #0xC0
	lsls r6, r6, #0x06
	adds r0, r0, r6
	ldr r1, [r5, #0x18]
	cmp r0, r1
	blt _08109B96
	adds r0, r5, #0x0
	adds r0, #0xAC
	mov r1, r8
	strh r1, [r0, #0x00]
	ldr r2, [sp, #0x000]
	strh r1, [r2, #0x18]
	b _08109B96
	.byte 0x00, 0x00
_08109B3C: .4byte 0x03001038
_08109B40: .4byte 0x0819832C
_08109B44: .4byte 0x08198220
_08109B48: .4byte 0xFFFFE000
_08109B4C: .4byte 0xFFFFE00F
_08109B50: .4byte 0x00000FFF
_08109B54: .4byte 0xFFFF9C00
_08109B58: .4byte 0x08198504
_08109B5C:
	ldr r3, _08109B8C @ =0x08198504
	adds r2, r5, #0x0
	adds r2, #0xAC
	ldrh r0, [r2, #0x00]
	adds r1, r0, #0x1
	strh r1, [r2, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x0E
	adds r0, #0x01
	movs r1, #0xFF
	ands r0, r1
	lsls r0, r0, #0x01
	adds r0, r0, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _08109B80
	adds r0, #0x3F
_08109B80:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x01
	movs r6, #0xC0
	lsls r6, r6, #0x06
	adds r0, r0, r6
	b _08109B94
_08109B8C: .4byte 0x08198504
_08109B90:
	movs r0, #0xC0
	lsls r0, r0, #0x06
_08109B94:
	str r0, [r5, #0x18]
_08109B96:
	mov r0, r8
	cmp r0, #0x02
	bne _08109BB8
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x11]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x11]
	ldr r0, [r5, #0x08]
	movs r1, #0x80
	strh r1, [r0, #0x04]
	ldr r0, [r5, #0x08]
	strh r1, [r0, #0x06]
	b _08109BD6
_08109BB8:
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x11]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	ldr r1, [r5, #0x08]
	adds r0, r4, #0x0
	cmp r4, #0x00
	bge _08109BCE
	adds r0, #0x0F
_08109BCE:
	asrs r0, r0, #0x04
	strh r0, [r1, #0x04]
	ldr r1, [r5, #0x08]
	strh r0, [r1, #0x06]
_08109BD6:
	ldr r1, [sp, #0x018]
	cmp r9, r1
	beq _08109BEC
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x11]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x11]
_08109BEC:
	movs r2, #0x01
	add r9, r2
	mov r3, r9
	cmp r3, #0x03
	bgt _08109BF8
	b _08109808
_08109BF8:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8109C08
sub_8109C08:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	ldr r1, _08109C7C @ =0x03000D74
	ldr r0, [r1, #0x00]
	ldr r5, [r0, #0x38]
	movs r7, #0x00
	mov r10, r1
	ldr r0, _08109C80 @ =0x000001FF
	mov r9, r0
	movs r1, #0xFF
	mov r8, r1
	movs r2, #0x80
	lsls r2, r2, #0x07
	mov r12, r2
_08109C2A:
	ldr r3, _08109C84 @ =0x03000FD8
	ldr r0, [r3, #0x00]
	lsls r1, r7, #0x02
	movs r2, #0xBF
	lsls r2, r2, #0x02
	adds r0, r0, r2
	adds r0, r0, r1
	ldr r6, [r0, #0x00]
	cmp r6, #0x00
	beq _08109CD4
	ldr r0, [r6, #0x08]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r2, [r1, #0x00]
	cmp r2, #0x05
	bne _08109C4C
	movs r2, #0x04
_08109C4C:
	cmp r2, #0x04
	ble _08109C52
	subs r2, #0x05
_08109C52:
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r3, #0x02
	ldsh r4, [r0, r3]
	ldr r0, _08109C88 @ =0x0820112C
	adds r0, r2, r0
	ldrb r0, [r0, #0x00]
	adds r3, r0, #0x0
	adds r3, #0x5D
	cmp r2, #0x03
	bne _08109C8C
	subs r1, #0x08
	mov r0, r9
	ands r1, r0
	subs r0, r4, #0x4
	mov r2, r8
	ands r0, r2
	mov r2, r12
	orrs r0, r2
	strh r0, [r5, #0x00]
	b _08109CA0
_08109C7C: .4byte 0x03000D74
_08109C80: .4byte 0x000001FF
_08109C84: .4byte 0x03000FD8
_08109C88: .4byte 0x0820112C
_08109C8C:
	subs r1, #0x10
	mov r0, r9
	ands r1, r0
	subs r0, r4, #0x4
	mov r2, r8
	ands r0, r2
	mov r2, r12
	orrs r0, r2
	strh r0, [r5, #0x00]
	orrs r1, r2
_08109CA0:
	strh r1, [r5, #0x02]
	ldr r1, _08109CF0 @ =0xFFFFD800
	adds r0, r1, #0x0
	orrs r3, r0
	strh r3, [r5, #0x04]
	ldr r4, [r5, #0x10]
	ldr r3, [r5, #0x0C]
	ldr r0, [r6, #0x08]
	ldr r2, [r0, #0x34]
	ldr r1, [r2, #0x0C]
	movs r0, #0x00
	strh r0, [r5, #0x06]
	ldr r0, [r1, #0x08]
	str r0, [r5, #0x08]
	str r3, [r4, #0x0C]
	str r4, [r3, #0x10]
	str r1, [r5, #0x0C]
	str r2, [r5, #0x10]
	str r5, [r1, #0x10]
	str r5, [r2, #0x0C]
	mov r2, r10
	ldr r1, [r2, #0x00]
	ldrb r0, [r1, #0x02]
	adds r0, #0x01
	strb r0, [r1, #0x02]
	adds r5, r4, #0x0
_08109CD4:
	adds r7, #0x01
	cmp r7, #0x04
	ble _08109C2A
	mov r3, r10
	ldr r0, [r3, #0x00]
	str r5, [r0, #0x38]
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08109CF0: .4byte 0xFFFFD800
	thumb_func_start sub_8109CF4
sub_8109CF4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	mov r8, r2
	adds r6, r3, #0x0
	ldr r5, [r4, #0x4C]
	cmp r5, #0x00
	bne _08109D16
	ldr r0, _08109DB4 @ =0x08109DC5
	adds r1, r4, #0x0
	bl sub_807FF48
	adds r5, r0, #0x0
	str r5, [r4, #0x4C]
_08109D16:
	add r1, sp, #0x008
	ldr r2, [r4, #0x18]
	ldr r0, [sp, #0x024]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r3, r6, #0x0
	bl sub_8087878
	adds r0, r4, #0x0
	adds r0, #0xA4
	ldr r3, [sp, #0x004]
	str r3, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xA8
	ldr r0, [sp, #0x008]
	str r0, [r1, #0x00]
	ldr r2, _08109DB8 @ =0x03001038
	ldr r0, _08109DBC @ =0x0819832C
	ldr r1, _08109DC0 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r2, r1, r0
	adds r1, r3, #0x0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _08109D4C
	adds r0, #0x1F
_08109D4C:
	asrs r0, r0, #0x05
	muls r0, r3
	cmp r0, #0x00
	bge _08109D56
	adds r0, #0x3F
_08109D56:
	asrs r1, r0, #0x06
	movs r0, #0xB3
	lsls r0, r0, #0x0E
	bl _call_via_r2
	adds r1, r4, #0x0
	adds r1, #0x7C
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x84
	str r7, [r0, #0x00]
	adds r0, #0x04
	mov r1, r8
	str r1, [r0, #0x00]
	adds r0, #0x04
	str r6, [r0, #0x00]
	adds r0, #0x0C
	ldr r2, [sp, #0x024]
	str r2, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x94
	ldr r0, [r4, #0x08]
	movs r2, #0x04
	ldsh r0, [r0, r2]
	str r0, [r1, #0x00]
	ldr r0, [r4, #0x38]
	cmp r0, #0x00
	bge _08109D90
	adds r0, #0xFF
_08109D90:
	asrs r0, r0, #0x08
	strh r0, [r5, #0x12]
	ldr r0, [r4, #0x3C]
	cmp r0, #0x00
	bge _08109D9C
	adds r0, #0xFF
_08109D9C:
	asrs r0, r0, #0x08
	strh r0, [r5, #0x14]
	movs r0, #0x00
	strh r0, [r5, #0x10]
	adds r0, r5, #0x0
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08109DB4: .4byte sub_8109DC4
_08109DB8: .4byte 0x03001038
_08109DBC: .4byte 0x0819832C
_08109DC0: .4byte 0x08198220
	thumb_func_start sub_8109DC4
sub_8109DC4:
	push {r4, r5, r6, r7, lr}
	adds r2, r0, #0x0
	ldr r4, [r2, #0x08]
	adds r0, r4, #0x0
	adds r0, #0x7C
	ldrh r0, [r0, #0x00]
	ldrh r1, [r2, #0x10]
	adds r0, r0, r1
	movs r3, #0x00
	strh r0, [r2, #0x10]
	lsls r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x17
	cmp r0, r1
	ble _08109E0C
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0x88
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x14]
	adds r0, r4, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x08]
	movs r1, #0x80
	lsls r1, r1, #0x01
	strh r1, [r0, #0x04]
	ldr r0, [r4, #0x08]
	strh r1, [r0, #0x06]
	str r3, [r2, #0x04]
	str r3, [r4, #0x4C]
	b _08109E84
_08109E0C:
	movs r0, #0x10
	ldsh r5, [r2, r0]
	movs r1, #0x12
	ldsh r0, [r2, r1]
	lsls r3, r0, #0x08
	movs r1, #0x14
	ldsh r0, [r2, r1]
	lsls r7, r0, #0x08
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r1, [r0, #0x00]
	adds r0, #0x04
	ldr r2, [r0, #0x00]
	adds r0, r5, #0x0
	cmp r5, #0x00
	bge _08109E2E
	adds r0, #0x3F
_08109E2E:
	asrs r6, r0, #0x06
	subs r0, r1, r3
	muls r0, r6
	cmp r0, #0x00
	bge _08109E3A
	adds r0, #0xFF
_08109E3A:
	asrs r0, r0, #0x08
	adds r0, r3, r0
	str r0, [r4, #0x10]
	subs r0, r2, r7
	muls r0, r6
	cmp r0, #0x00
	bge _08109E4A
	adds r0, #0xFF
_08109E4A:
	asrs r0, r0, #0x08
	adds r0, r7, r0
	str r0, [r4, #0x14]
	adds r0, r4, #0x0
	adds r0, #0xA4
	ldr r1, [r0, #0x00]
	adds r0, #0x04
	ldr r2, [r0, #0x00]
	subs r0, #0x10
	ldr r3, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_80877FC
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	adds r0, #0x94
	ldr r1, [r0, #0x00]
	ldr r2, [r4, #0x08]
	movs r0, #0x80
	lsls r0, r0, #0x01
	subs r0, r0, r1
	muls r0, r6
	cmp r0, #0x00
	bge _08109E7C
	adds r0, #0xFF
_08109E7C:
	asrs r0, r0, #0x08
	adds r0, r1, r0
	strh r0, [r2, #0x04]
	strh r0, [r2, #0x06]
_08109E84:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8109E8C
sub_8109E8C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x7F
	ands r4, r0
	ldr r0, _08109F40 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x07]
	movs r0, #0xE0
	ands r0, r1
	cmp r0, #0x00
	bne _08109F28
	lsls r1, r4, #0x02
	movs r3, #0xBF
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08109EBA
	ldr r0, [r0, #0x4C]
	cmp r0, #0x00
	bne _08109F28
_08109EBA:
	ldr r0, [r2, #0x7C]
	ldr r0, [r0, #0x48]
	cmp r0, #0x00
	bne _08109F28
	ldr r0, _08109F44 @ =0x0300034C
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _08109EF2
	cmp r5, #0x01
	beq _08109EF2
	subs r0, r5, #0x1
	cmp r4, #0x00
	ble _08109EDC
	subs r0, r4, #0x1
_08109EDC:
	adds r4, r0, #0x0
	ldr r1, _08109F48 @ =0x00000316
	adds r0, r2, r1
	ldrh r1, [r0, #0x00]
	subs r1, #0x01
	strh r1, [r0, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x78
	bl MusicPlayerPlaySfx
_08109EF2:
	ldr r0, _08109F44 @ =0x0300034C
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08109F28
	cmp r5, #0x01
	beq _08109F28
	subs r0, r5, #0x1
	movs r1, #0x00
	cmp r4, r0
	bge _08109F0E
	adds r1, r4, #0x1
_08109F0E:
	adds r4, r1, #0x0
	ldr r0, _08109F40 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r3, _08109F48 @ =0x00000316
	adds r1, r1, r3
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x78
	bl MusicPlayerPlaySfx
_08109F28:
	ldr r0, _08109F40 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	strh r4, [r0, #0x10]
	adds r0, r4, #0x0
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08109F40: .4byte 0x03000FD8
_08109F44: .4byte 0x0300034C
_08109F48: .4byte 0x00000316
	thumb_func_start sub_8109F4C
sub_8109F4C:
	push {r4, r5, r6, r7, lr}
	ldr r1, _08109FBC @ =0x03000FD8
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x02
	movs r3, #0xBF
	lsls r3, r3, #0x02
	adds r1, r2, r3
	adds r1, r1, r0
	ldr r6, [r1, #0x00]
	ldrb r1, [r2, #0x07]
	movs r0, #0xE0
	ands r0, r1
	cmp r0, #0x00
	bne _08109FB8
	cmp r6, #0x00
	beq _08109FB8
	ldr r0, [r6, #0x4C]
	cmp r0, #0x00
	bne _08109FB8
	adds r7, r6, #0x0
	adds r7, #0xA0
	ldr r0, [r7, #0x00]
	cmp r0, #0x02
	beq _08109FB8
	ldr r0, [r2, #0x7C]
	adds r4, r0, #0x0
	adds r4, #0x08
	adds r5, r0, #0x0
	adds r5, #0xBA
	movs r1, #0x00
	ldsh r0, [r5, r1]
	cmp r0, #0x00
	blt _08109FB8
	ldr r0, [r4, #0x28]
	bl sub_8083E78
	lsls r0, r0, #0x08
	movs r1, #0xC0
	lsls r1, r1, #0x06
	subs r1, r1, r0
	ldr r0, [r4, #0x18]
	cmp r0, r1
	blt _08109FB8
	str r1, [r4, #0x18]
	movs r3, #0x00
	ldsh r0, [r5, r3]
	negs r0, r0
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	strh r0, [r5, #0x00]
	ldr r0, [r7, #0x00]
	cmp r0, #0x01
	bne _08109FC0
_08109FB8:
	movs r0, #0x00
	b _08109FE4
_08109FBC: .4byte 0x03000FD8
_08109FC0:
	adds r0, r6, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x04
	beq _08109FD2
	cmp r0, #0x04
	ble _08109FD8
	cmp r0, #0x05
	bne _08109FD8
_08109FD2:
	movs r0, #0x01
	negs r0, r0
	b _08109FE4
_08109FD8:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x77
	bl MusicPlayerPlaySfx
	movs r0, #0x01
_08109FE4:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8109FEC
sub_8109FEC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	mov r9, r1
	adds r5, r2, #0x0
	mov r10, r3
	ldr r2, [sp, #0x034]
	cmp r2, #0x00
	bne _0810A060
	adds r3, r7, #0x0
	adds r2, r5, #0x0
	movs r4, #0xFF
	mov r0, r10
	ands r4, r0
	ldr r0, _0810A050 @ =0x0300034C
	movs r5, #0x88
	lsls r5, r5, #0x04
	adds r1, r0, r5
	ldr r1, [r1, #0x00]
	movs r7, #0x0F
	ldr r6, _0810A054 @ =0x000001FF
	ldr r5, _0810A058 @ =0xFFFF8000
	adds r0, r5, #0x0
	orrs r4, r0
	ldr r0, _0810A05C @ =0xFFFFB000
	adds r5, r0, #0x0
_0810A028:
	adds r0, r3, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0xC0
	subs r2, #0x08
	ands r2, r6
	strh r4, [r1, #0x00]
	strh r2, [r1, #0x02]
	orrs r0, r5
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r3, r3, #0x04
	cmp r3, #0x00
	bne _0810A028
	ldr r2, _0810A050 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r0, r2, r3
	str r1, [r0, #0x00]
	b _0810A204
_0810A050: .4byte 0x0300034C
_0810A054: .4byte 0x000001FF
_0810A058: .4byte 0xFFFF8000
_0810A05C: .4byte 0xFFFFB000
_0810A060:
	ldr r3, _0810A214 @ =0x0300034C
	movs r4, #0x88
	lsls r4, r4, #0x04
	adds r0, r3, r4
	ldr r6, [r0, #0x00]
	str r5, [sp, #0x000]
	mov r0, r10
	str r0, [sp, #0x004]
	ldr r0, _0810A218 @ =0x08198504
	movs r1, #0xFF
	ands r2, r1
	lsls r2, r2, #0x01
	adds r0, r2, r0
	movs r4, #0x00
	ldsh r1, [r0, r4]
	cmp r1, #0x00
	bge _0810A084
	adds r1, #0x3F
_0810A084:
	asrs r1, r1, #0x06
	str r1, [sp, #0x008]
	ldr r0, _0810A21C @ =0x08198584
	adds r0, r2, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810A096
	adds r0, #0x3F
_0810A096:
	asrs r0, r0, #0x06
	str r0, [sp, #0x00C]
	ldr r0, _0810A220 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x07]
	lsls r0, r0, #0x1B
	lsrs r0, r0, #0x1B
	mov r8, r0
	ldr r2, _0810A224 @ =0x00000888
	adds r0, r3, r2
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1C
	lsrs r4, r4, #0x1F
	lsls r4, r4, #0x0A
	mov r1, r8
	lsls r0, r1, #0x05
	adds r1, r3, #0x0
	adds r1, #0x80
	adds r0, r0, r1
	adds r4, r4, r0
	ldrh r0, [r4, #0x06]
	movs r1, #0x00
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r4, #0x06]
	ldrh r0, [r4, #0x0E]
	strh r1, [r4, #0x0E]
	ldrh r0, [r4, #0x16]
	strh r1, [r4, #0x16]
	ldr r2, _0810A228 @ =0x0819832C
	ldr r3, _0810A22C @ =0x08198220
	subs r0, r2, r3
	ldr r1, _0810A230 @ =0x03001038
	ldr r2, [r1, #0x00]
	adds r2, r2, r0
	movs r0, #0x80
	lsls r0, r0, #0x09
	ldr r1, [sp, #0x008]
	bl _call_via_r2
	ldrh r1, [r4, #0x1E]
	strh r0, [r4, #0x1E]
	ldr r2, [sp, #0x00C]
	lsls r0, r2, #0x02
	adds r0, r0, r2
	cmp r0, #0x00
	bge _0810A0F6
	adds r0, #0xFF
_0810A0F6:
	asrs r0, r0, #0x08
	mov r4, r10
	subs r3, r4, r0
	movs r0, #0xFF
	ands r3, r0
	ldr r1, [sp, #0x008]
	lsls r1, r1, #0x02
	str r1, [sp, #0x010]
	movs r2, #0x0F
	mov r12, r2
	ldr r4, _0810A234 @ =0x000001FF
	mov r10, r4
	ldr r1, _0810A238 @ =0xFFFF8100
	adds r0, r1, #0x0
	orrs r3, r0
	mov r2, r8
	lsls r4, r2, #0x09
	ldr r0, _0810A23C @ =0xFFFFB000
	adds r2, r0, #0x0
_0810A11C:
	adds r1, r7, #0x0
	mov r0, r12
	ands r1, r0
	lsls r1, r1, #0x01
	adds r1, #0xC0
	subs r5, #0x08
	mov r0, r10
	ands r5, r0
	strh r3, [r6, #0x00]
	adds r0, r5, #0x0
	orrs r0, r4
	strh r0, [r6, #0x02]
	orrs r1, r2
	strh r1, [r6, #0x04]
	adds r6, #0x08
	lsrs r7, r7, #0x04
	cmp r7, #0x00
	bne _0810A11C
	movs r1, #0x01
	negs r1, r1
	add r8, r1
	ldr r2, _0810A214 @ =0x0300034C
	mov r10, r2
	ldr r0, _0810A224 @ =0x00000888
	add r0, r10
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1C
	lsrs r4, r4, #0x1F
	lsls r4, r4, #0x0A
	mov r3, r8
	lsls r0, r3, #0x05
	mov r1, r10
	adds r1, #0x80
	adds r0, r0, r1
	adds r4, r4, r0
	ldrh r0, [r4, #0x06]
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r4, #0x06]
	ldrh r0, [r4, #0x0E]
	strh r7, [r4, #0x0E]
	ldrh r0, [r4, #0x16]
	strh r7, [r4, #0x16]
	ldr r5, _0810A228 @ =0x0819832C
	ldr r1, _0810A22C @ =0x08198220
	subs r0, r5, r1
	ldr r3, _0810A230 @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r0
	movs r0, #0x80
	lsls r0, r0, #0x09
	ldr r1, [sp, #0x00C]
	bl _call_via_r2
	ldrh r1, [r4, #0x1E]
	strh r0, [r4, #0x1E]
	ldr r4, [sp, #0x010]
	ldr r5, [sp, #0x008]
	adds r0, r4, r5
	cmp r0, #0x00
	bge _0810A198
	adds r0, #0xFF
_0810A198:
	asrs r0, r0, #0x08
	ldr r1, [sp, #0x004]
	adds r3, r1, r0
	movs r0, #0xFF
	ands r3, r0
	ldr r5, [sp, #0x000]
	mov r4, r8
	subs r4, #0x01
	movs r2, #0x0F
	mov r12, r2
	ldr r0, _0810A234 @ =0x000001FF
	mov r10, r0
	ldr r1, _0810A238 @ =0xFFFF8100
	adds r0, r1, #0x0
	orrs r3, r0
	mov r2, r8
	lsls r7, r2, #0x09
	ldr r0, _0810A23C @ =0xFFFFB000
	adds r2, r0, #0x0
_0810A1BE:
	mov r1, r9
	mov r0, r12
	ands r1, r0
	lsls r1, r1, #0x01
	adds r1, #0xC0
	subs r5, #0x08
	mov r0, r10
	ands r5, r0
	strh r3, [r6, #0x00]
	adds r0, r5, #0x0
	orrs r0, r7
	strh r0, [r6, #0x02]
	orrs r1, r2
	strh r1, [r6, #0x04]
	adds r6, #0x08
	mov r1, r9
	lsrs r1, r1, #0x04
	mov r9, r1
	cmp r1, #0x00
	bne _0810A1BE
	ldr r3, _0810A220 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	movs r0, #0x1F
	ands r4, r0
	ldrb r1, [r2, #0x07]
	movs r0, #0x20
	negs r0, r0
	ands r0, r1
	orrs r0, r4
	strb r0, [r2, #0x07]
	ldr r4, _0810A214 @ =0x0300034C
	movs r5, #0x88
	lsls r5, r5, #0x04
	adds r0, r4, r5
	str r6, [r0, #0x00]
_0810A204:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810A214: .4byte 0x0300034C
_0810A218: .4byte 0x08198504
_0810A21C: .4byte 0x08198584
_0810A220: .4byte 0x03000FD8
_0810A224: .4byte 0x00000888
_0810A228: .4byte 0x0819832C
_0810A22C: .4byte 0x08198220
_0810A230: .4byte 0x03001038
_0810A234: .4byte 0x000001FF
_0810A238: .4byte 0xFFFF8100
_0810A23C: .4byte 0xFFFFB000
	thumb_func_start sub_810A240
sub_810A240:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	mov r10, r0
	mov r9, r1
	adds r5, r2, #0x0
	ldr r2, [sp, #0x034]
	movs r0, #0x3F
	ands r2, r0
	cmp r2, #0x00
	bne _0810A2B4
	mov r4, r10
	adds r2, r5, #0x0
	movs r5, #0xFF
	ands r5, r3
	ldr r0, _0810A2A4 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r1, r0, r3
	ldr r1, [r1, #0x00]
	movs r7, #0x0F
	ldr r6, _0810A2A8 @ =0x000001FF
	ldr r3, _0810A2AC @ =0xFFFF8000
	adds r0, r3, #0x0
	orrs r5, r0
	ldr r0, _0810A2B0 @ =0xFFFFB000
	adds r3, r0, #0x0
_0810A27C:
	adds r0, r4, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r2, #0x08
	ands r2, r6
	strh r5, [r1, #0x00]
	strh r2, [r1, #0x02]
	orrs r0, r3
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r4, r4, #0x04
	cmp r4, #0x00
	bne _0810A27C
	ldr r2, _0810A2A4 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r0, r2, r3
	str r1, [r0, #0x00]
	b _0810A4AA
_0810A2A4: .4byte 0x0300034C
_0810A2A8: .4byte 0x000001FF
_0810A2AC: .4byte 0xFFFF8000
_0810A2B0: .4byte 0xFFFFB000
_0810A2B4:
	ldr r7, _0810A43C @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r7, r1
	ldr r6, [r0, #0x00]
	str r5, [sp, #0x000]
	str r3, [sp, #0x004]
	ldr r0, _0810A440 @ =0x08198504
	movs r3, #0xFF
	ands r2, r3
	lsls r2, r2, #0x01
	adds r0, r2, r0
	movs r3, #0x00
	ldsh r1, [r0, r3]
	cmp r1, #0x00
	bge _0810A2D6
	adds r1, #0x3F
_0810A2D6:
	asrs r1, r1, #0x06
	str r1, [sp, #0x008]
	ldr r0, _0810A444 @ =0x08198584
	adds r0, r2, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810A2E8
	adds r0, #0x3F
_0810A2E8:
	asrs r0, r0, #0x06
	str r0, [sp, #0x00C]
	ldr r0, _0810A448 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x07]
	lsls r0, r0, #0x1B
	lsrs r0, r0, #0x1B
	mov r8, r0
	ldr r2, _0810A44C @ =0x00000888
	adds r0, r7, r2
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1C
	lsrs r4, r4, #0x1F
	lsls r4, r4, #0x0A
	mov r3, r8
	lsls r0, r3, #0x05
	adds r1, r7, #0x0
	adds r1, #0x80
	adds r0, r0, r1
	adds r4, r4, r0
	ldrh r0, [r4, #0x06]
	movs r1, #0x00
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r4, #0x06]
	ldrh r0, [r4, #0x0E]
	strh r1, [r4, #0x0E]
	ldrh r0, [r4, #0x16]
	strh r1, [r4, #0x16]
	ldr r7, _0810A450 @ =0x03001038
	ldr r1, _0810A454 @ =0x0819832C
	ldr r2, _0810A458 @ =0x08198220
	subs r0, r1, r2
	ldr r2, [r7, #0x00]
	adds r2, r2, r0
	movs r0, #0x80
	lsls r0, r0, #0x09
	ldr r1, [sp, #0x008]
	bl _call_via_r2
	ldrh r1, [r4, #0x1E]
	strh r0, [r4, #0x1E]
	ldr r3, [sp, #0x00C]
	lsls r0, r3, #0x03
	subs r0, r0, r3
	cmp r0, #0x00
	bge _0810A348
	adds r0, #0xFF
_0810A348:
	asrs r0, r0, #0x08
	ldr r1, [sp, #0x004]
	subs r2, r1, r0
	movs r3, #0xFF
	ands r2, r3
	mov r3, r10
	mov r4, r9
	ldr r7, [sp, #0x008]
	lsls r7, r7, #0x03
	str r7, [sp, #0x010]
	ldr r1, _0810A45C @ =0xFFFF8100
	adds r0, r1, #0x0
	orrs r2, r0
	mov r7, r8
	lsls r7, r7, #0x09
	mov r12, r7
_0810A368:
	adds r1, r3, #0x0
	movs r0, #0x0F
	ands r1, r0
	adds r0, r4, #0x0
	movs r7, #0x0F
	ands r0, r7
	cmp r1, r0
	beq _0810A396
	lsls r0, r1, #0x01
	adds r0, #0x49
	subs r5, #0x08
	ldr r1, _0810A460 @ =0x000001FF
	ands r5, r1
	strh r2, [r6, #0x00]
	adds r1, r5, #0x0
	mov r7, r12
	orrs r1, r7
	strh r1, [r6, #0x02]
	ldr r7, _0810A464 @ =0xFFFFB000
	adds r1, r7, #0x0
	orrs r0, r1
	strh r0, [r6, #0x04]
	adds r6, #0x08
_0810A396:
	asrs r3, r3, #0x04
	asrs r4, r4, #0x04
	cmp r3, #0x00
	bne _0810A368
	movs r0, #0x01
	negs r0, r0
	add r8, r0
	ldr r7, _0810A43C @ =0x0300034C
	ldr r1, _0810A44C @ =0x00000888
	adds r0, r7, r1
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1C
	lsrs r4, r4, #0x1F
	lsls r4, r4, #0x0A
	mov r2, r8
	lsls r0, r2, #0x05
	adds r1, r7, #0x0
	adds r1, #0x80
	adds r0, r0, r1
	adds r4, r4, r0
	ldrh r0, [r4, #0x06]
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r4, #0x06]
	ldrh r0, [r4, #0x0E]
	strh r3, [r4, #0x0E]
	ldrh r0, [r4, #0x16]
	strh r3, [r4, #0x16]
	ldr r3, _0810A454 @ =0x0819832C
	ldr r1, _0810A458 @ =0x08198220
	subs r0, r3, r1
	ldr r3, _0810A450 @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r0
	movs r0, #0x80
	lsls r0, r0, #0x09
	ldr r1, [sp, #0x00C]
	bl _call_via_r2
	ldrh r1, [r4, #0x1E]
	strh r0, [r4, #0x1E]
	ldr r1, [sp, #0x010]
	ldr r2, [sp, #0x008]
	subs r0, r1, r2
	cmp r0, #0x00
	bge _0810A3F4
	adds r0, #0xFF
_0810A3F4:
	asrs r0, r0, #0x08
	ldr r3, [sp, #0x004]
	adds r2, r3, r0
	movs r0, #0xFF
	ands r2, r0
	ldr r5, [sp, #0x000]
	mov r3, r8
	subs r3, #0x01
	movs r7, #0x0F
	ldr r1, _0810A45C @ =0xFFFF8100
	adds r0, r1, #0x0
	orrs r2, r0
	ldr r1, _0810A468 @ =0xFFFF8000
	adds r0, r1, #0x0
	ldr r1, [sp, #0x004]
	orrs r1, r0
	mov r12, r1
_0810A416:
	mov r1, r9
	ands r1, r7
	lsls r0, r1, #0x01
	adds r4, r0, #0x0
	adds r4, #0x49
	subs r5, #0x08
	ldr r0, _0810A460 @ =0x000001FF
	ands r5, r0
	mov r0, r10
	ands r0, r7
	cmp r0, r1
	beq _0810A46C
	strh r2, [r6, #0x00]
	mov r1, r8
	lsls r0, r1, #0x09
	orrs r0, r5
	strh r0, [r6, #0x02]
	b _0810A472
	.byte 0x00, 0x00
_0810A43C: .4byte 0x0300034C
_0810A440: .4byte 0x08198504
_0810A444: .4byte 0x08198584
_0810A448: .4byte 0x03000FD8
_0810A44C: .4byte 0x00000888
_0810A450: .4byte 0x03001038
_0810A454: .4byte 0x0819832C
_0810A458: .4byte 0x08198220
_0810A45C: .4byte 0xFFFF8100
_0810A460: .4byte 0x000001FF
_0810A464: .4byte 0xFFFFB000
_0810A468: .4byte 0xFFFF8000
_0810A46C:
	mov r0, r12
	strh r0, [r6, #0x00]
	strh r5, [r6, #0x02]
_0810A472:
	ldr r1, _0810A4BC @ =0xFFFFB000
	adds r0, r1, #0x0
	orrs r4, r0
	strh r4, [r6, #0x04]
	adds r6, #0x08
	mov r0, r10
	lsrs r0, r0, #0x04
	mov r10, r0
	mov r1, r9
	lsrs r1, r1, #0x04
	mov r9, r1
	cmp r1, #0x00
	bne _0810A416
	ldr r7, _0810A4C0 @ =0x03000FD8
	ldr r2, [r7, #0x00]
	movs r0, #0x1F
	ands r3, r0
	ldrb r1, [r2, #0x07]
	movs r0, #0x20
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x07]
	ldr r1, _0810A4C4 @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r0, r1, r2
	str r6, [r0, #0x00]
_0810A4AA:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810A4BC: .4byte 0xFFFFB000
_0810A4C0: .4byte 0x03000FD8
_0810A4C4: .4byte 0x0300034C
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x81, 0xB0, 0x07, 0x1C, 0x0D, 0x1C
	.byte 0x90, 0x46, 0x99, 0x46, 0x00, 0x2B, 0x00, 0xDC, 0x97, 0xE0, 0xFF, 0x2B, 0x2C, 0xDD, 0x3C, 0x1C
	.byte 0x2A, 0x1C, 0xFF, 0x25, 0x40, 0x46, 0x05, 0x40, 0x0F, 0x48, 0x88, 0x23, 0x1B, 0x01, 0xC1, 0x18
	.byte 0x09, 0x68, 0x84, 0x46, 0x0F, 0x23, 0x0D, 0x4F, 0x0D, 0x4E, 0x30, 0x1C, 0x05, 0x43, 0x0D, 0x48
	.byte 0x06, 0x1C, 0x20, 0x1C, 0x18, 0x40, 0x40, 0x00, 0x49, 0x30, 0x08, 0x3A, 0x3A, 0x40, 0x0D, 0x80
	.byte 0x4A, 0x80, 0x30, 0x43, 0x88, 0x80, 0x08, 0x31, 0x24, 0x09, 0x00, 0x2C, 0xF1, 0xD1, 0x88, 0x20
	.byte 0x00, 0x01, 0x60, 0x44, 0x01, 0x60, 0x70, 0xE0, 0x4C, 0x03, 0x00, 0x03, 0xFF, 0x01, 0x00, 0x00
	.byte 0x00, 0x80, 0xFF, 0xFF, 0x00, 0xB0, 0xFF, 0xFF, 0x38, 0x49, 0x8A, 0x46, 0x88, 0x20, 0x00, 0x01
	.byte 0x50, 0x44, 0x06, 0x68, 0x36, 0x48, 0x04, 0x68, 0xE2, 0x79, 0xD3, 0x06, 0xD9, 0x0E, 0x01, 0x39
	.byte 0x1F, 0x20, 0x01, 0x40, 0x20, 0x20, 0x40, 0x42, 0x10, 0x40, 0x08, 0x43, 0xE0, 0x71, 0xDB, 0x0E
	.byte 0x00, 0x93, 0x30, 0x4A, 0x30, 0x48, 0x31, 0x49, 0x40, 0x1A, 0x12, 0x68, 0x12, 0x18, 0x80, 0x20
	.byte 0x40, 0x02, 0x49, 0x46, 0xD0, 0xF0, 0x78, 0xFA, 0x2D, 0x49, 0x51, 0x44, 0x09, 0x78, 0x09, 0x07
	.byte 0xC9, 0x0F, 0x89, 0x02, 0x00, 0x9B, 0x5A, 0x01, 0x53, 0x46, 0x80, 0x33, 0xD2, 0x18, 0x89, 0x18
	.byte 0xCA, 0x88, 0x00, 0x22, 0xC8, 0x80, 0xC8, 0x89, 0xCA, 0x81, 0xC8, 0x8A, 0xCA, 0x82, 0xC8, 0x8B
	.byte 0x48, 0x46, 0xC8, 0x83, 0x08, 0x21, 0x49, 0x42, 0x88, 0x44, 0xFF, 0x20, 0x43, 0x46, 0x03, 0x40
	.byte 0x98, 0x46, 0x04, 0x3D, 0x09, 0x98, 0x00, 0x28, 0x04, 0xD0, 0x38, 0x1C, 0x29, 0x1C, 0x02, 0xF0
	.byte 0x4B, 0xFE, 0x05, 0x1C, 0xD4, 0x46, 0x0F, 0x20, 0x82, 0x46, 0x1A, 0x49, 0x89, 0x46, 0x1A, 0x4B
	.byte 0x18, 0x1C, 0x44, 0x46, 0x04, 0x43, 0x00, 0x98, 0x42, 0x02, 0x18, 0x49, 0x0B, 0x1C, 0x39, 0x1C
	.byte 0x50, 0x46, 0x01, 0x40, 0x49, 0x00, 0x49, 0x31, 0x08, 0x3D, 0x48, 0x46, 0x05, 0x40, 0x34, 0x80
	.byte 0x28, 0x1C, 0x10, 0x43, 0x70, 0x80, 0x19, 0x43, 0xB1, 0x80, 0x08, 0x36, 0x3F, 0x09, 0x00, 0x2F
	.byte 0xED, 0xD1, 0x88, 0x20, 0x00, 0x01, 0x60, 0x44, 0x06, 0x60, 0x01, 0xB0, 0x38, 0xBC, 0x98, 0x46
	.byte 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x4C, 0x03, 0x00, 0x03
	.byte 0xD8, 0x0F, 0x00, 0x03, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x88, 0x08, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00, 0x00, 0x83, 0xFF, 0xFF, 0x00, 0xB0, 0xFF, 0xFF
	thumb_func_start sub_810A648
sub_810A648:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	mov r8, r2
	adds r4, r3, #0x0
	ldr r0, _0810A6C0 @ =0x03000FD8
	mov r10, r0
	ldr r1, [r0, #0x00]
	movs r2, #0x9E
	lsls r2, r2, #0x02
	mov r9, r2
	adds r0, r1, r2
	ldr r5, [r0, #0x00]
	ldr r2, [r1, #0x7C]
	ldr r0, [r1, #0x74]
	cmp r2, r0
	bne _0810A676
	adds r4, #0x01
_0810A676:
	cmp r5, #0x00
	bne _0810A6C4
	ldr r1, [sp, #0x02C]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	mov r0, r8
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	movs r0, #0x00
	adds r2, r6, #0x0
	adds r3, r7, #0x0
	bl sub_807BF34
	adds r5, r0, #0x0
	adds r2, r5, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r5, #0x0
	adds r1, #0x74
	movs r0, #0x80
	strb r0, [r1, #0x00]
	mov r1, r10
	ldr r0, [r1, #0x00]
	add r0, r9
	str r5, [r0, #0x00]
	b _0810A718
_0810A6C0: .4byte 0x03000FD8
_0810A6C4:
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _0810A6D6
	adds r0, r2, #0x0
	bl sub_807BC90
_0810A6D6:
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x31
	negs r1, r1
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x0D
	negs r1, r1
	ands r0, r1
	movs r1, #0x08
	orrs r0, r1
	movs r1, #0x04
	negs r1, r1
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x1F]
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, r4
	beq _0810A718
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_0810A718:
	lsls r6, r6, #0x08
	lsls r7, r7, #0x08
	mov r2, r8
	lsls r2, r2, #0x08
	mov r8, r2
	adds r0, r5, #0x0
	adds r0, #0x84
	ldr r1, [r0, #0x00]
	adds r4, r0, #0x0
	adds r3, r5, #0x0
	adds r3, #0x88
	adds r2, r5, #0x0
	adds r2, #0x8C
	cmp r1, r6
	bne _0810A742
	ldr r0, [r3, #0x00]
	cmp r0, r7
	bne _0810A742
	ldr r0, [r2, #0x00]
	cmp r0, r8
	beq _0810A778
_0810A742:
	str r6, [r4, #0x00]
	str r7, [r3, #0x00]
	mov r0, r8
	str r0, [r2, #0x00]
	adds r2, r5, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x7C
	movs r0, #0x80
	lsls r0, r0, #0x05
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x80
	ldr r4, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_8085B38
	cmp r4, #0x00
	bne _0810A778
	ldr r0, _0810A788 @ =0x0810D1A5
	adds r1, r5, #0x0
	bl sub_807FF48
_0810A778:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810A788: .4byte sub_810D1A4
	thumb_func_start sub_810A78C
sub_810A78C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	cmp r7, #0x10
	ble _0810A7B4
	ldr r0, [r4, #0x40]
	cmp r0, #0x00
	bge _0810A7A0
	adds r0, #0xFF
_0810A7A0:
	asrs r0, r0, #0x08
	adds r6, r0, #0x0
	adds r6, #0x20
	ldr r0, [r4, #0x44]
	cmp r0, #0x00
	bge _0810A7AE
	adds r0, #0xFF
_0810A7AE:
	asrs r5, r0, #0x08
	movs r2, #0x04
	b _0810A832
_0810A7B4:
	adds r0, r4, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x06
	bne _0810A7F8
	ldr r0, [r4, #0x40]
	cmp r0, #0x00
	bge _0810A7CA
	adds r0, #0xFF
_0810A7CA:
	asrs r0, r0, #0x08
	adds r1, r4, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r6, r0, r1
	ldr r1, [r4, #0x44]
	cmp r1, #0x00
	bge _0810A7E0
	adds r1, #0xFF
_0810A7E0:
	asrs r1, r1, #0x08
	movs r0, #0x05
	ldsb r0, [r2, r0]
	adds r5, r1, r0
	ldr r0, [r4, #0x48]
	cmp r0, #0x00
	bge _0810A7F0
	adds r0, #0xFF
_0810A7F0:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	adds r2, #0x10
	b _0810A832
_0810A7F8:
	ldr r0, [r4, #0x40]
	cmp r0, #0x00
	bge _0810A800
	adds r0, #0xFF
_0810A800:
	asrs r0, r0, #0x08
	adds r1, r4, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r6, r0, r1
	ldr r1, [r4, #0x44]
	cmp r1, #0x00
	bge _0810A816
	adds r1, #0xFF
_0810A816:
	asrs r1, r1, #0x08
	movs r0, #0x05
	ldsb r0, [r2, r0]
	adds r5, r1, r0
	adds r0, r4, #0x0
	bl sub_8083E78
	adds r1, r0, #0x0
	ldr r0, [r4, #0x48]
	cmp r0, #0x00
	bge _0810A82E
	adds r0, #0xFF
_0810A82E:
	asrs r0, r0, #0x08
	adds r2, r0, r1
_0810A832:
	ldr r0, _0810A848 @ =0x00007001
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	adds r3, r7, #0x0
	bl sub_810A648
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810A848: .4byte 0x00007001
	thumb_func_start sub_810A84C
sub_810A84C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	cmp r7, #0x01
	beq _0810A88C
	cmp r7, #0x01
	bgt _0810A870
	cmp r7, #0x00
	beq _0810A87C
	ldr r0, _0810A86C @ =0x03000FD8
	mov r9, r0
	b _0810A8A8
_0810A86C: .4byte 0x03000FD8
_0810A870:
	cmp r7, #0x02
	beq _0810A89C
	ldr r1, _0810A878 @ =0x03000FD8
	b _0810A8A6
_0810A878: .4byte 0x03000FD8
_0810A87C:
	ldr r1, _0810A884 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r4, _0810A888 @ =0x0000033F
	b _0810A8A2
_0810A884: .4byte 0x03000FD8
_0810A888: .4byte 0x0000033F
_0810A88C:
	ldr r1, _0810A898 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	movs r5, #0xD0
	lsls r5, r5, #0x02
	adds r0, r0, r5
	b _0810A8A4
_0810A898: .4byte 0x03000FD8
_0810A89C:
	ldr r1, _0810A900 @ =0x03000FD8
	ldr r0, [r1, #0x00]
	ldr r4, _0810A904 @ =0x00000341
_0810A8A2:
	adds r0, r0, r4
_0810A8A4:
	ldrb r4, [r0, #0x00]
_0810A8A6:
	mov r9, r1
_0810A8A8:
	lsls r0, r4, #0x10
	asrs r4, r0, #0x10
	cmp r4, #0x05
	ble _0810A8E2
	mov r5, r9
	ldr r0, [r5, #0x00]
	ldr r5, _0810A908 @ =0x000002C5
	adds r1, r0, r5
	adds r1, r1, r7
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r5, #0x03
	adds r0, r0, r5
	adds r0, r0, r7
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	subs r6, r6, r0
	cmp r6, #0x00
	bge _0810A8D4
	adds r6, r6, r4
_0810A8D4:
	subs r0, r6, #0x1
	cmp r0, r1
	ble _0810A8DC
	subs r6, r1, #0x1
_0810A8DC:
	cmp r6, #0x04
	bls _0810A8E2
	adds r6, r1, #0x0
_0810A8E2:
	mov r1, r9
	ldr r0, [r1, #0x00]
	ldr r4, _0810A908 @ =0x000002C5
	adds r0, r0, r4
	adds r0, r0, r7
	strb r6, [r0, #0x00]
	cmp r2, #0x00
	beq _0810A90C
	adds r0, r3, #0x0
	adds r0, #0x09
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r8, r0
	b _0810A910
	.byte 0x00, 0x00
_0810A900: .4byte 0x03000FD8
_0810A904: .4byte 0x00000341
_0810A908: .4byte 0x000002C5
_0810A90C:
	movs r5, #0x0B
	mov r8, r5
_0810A910:
	mov r1, r9
	ldr r0, [r1, #0x00]
	movs r5, #0x93
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	bl sub_8082D50
	ldr r1, _0810A978 @ =0x08201131
	adds r1, r7, r1
	ldrb r4, [r1, #0x00]
	lsls r4, r4, #0x03
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	adds r0, #0x04
	adds r4, r4, r0
	mov r1, r9
	ldr r0, [r1, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	bl sub_8082D40
	adds r2, r0, #0x0
	movs r0, #0x0B
	adds r1, r6, #0x0
	muls r1, r0
	ldr r0, _0810A97C @ =0x08201134
	adds r0, r7, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x03
	adds r1, r1, r0
	lsls r2, r2, #0x10
	asrs r2, r2, #0x10
	subs r2, r2, r1
	subs r2, #0x18
	mov r5, r8
	lsls r3, r5, #0x10
	asrs r3, r3, #0x10
	ldr r0, _0810A980 @ =0x00007001
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_810A648
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810A978: .4byte 0x08201131
_0810A97C: .4byte 0x08201134
_0810A980: .4byte 0x00007001
	thumb_func_start sub_810A984
sub_810A984:
	push {r4, lr}
	add sp, #-0x004
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	adds r2, r1, #0x0
	ldr r4, _0810A9C8 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r3, #0xAF
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldrb r3, [r0, #0x00]
	cmp r3, #0x00
	bne _0810A9D8
	ldr r0, _0810A9CC @ =0x03000FDC
	lsls r1, r1, #0x09
	ldr r2, _0810A9D0 @ =0x00004E70
	adds r1, r1, r2
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _0810A9D4 @ =0x060113A0
	movs r2, #0x80
	lsls r2, r2, #0x01
	str r3, [sp, #0x000]
	movs r3, #0x20
	bl sub_8018218__FPvT0Ulii
	ldr r0, [r4, #0x00]
	movs r3, #0xAF
	lsls r3, r3, #0x02
	adds r0, r0, r3
	movs r1, #0x26
	strb r1, [r0, #0x00]
	b _0810A9FC
	.byte 0x00, 0x00
_0810A9C8: .4byte 0x03000FD8
_0810A9CC: .4byte 0x03000FDC
_0810A9D0: .4byte 0x00004E70
_0810A9D4: .4byte 0x060113A0
_0810A9D8:
	cmp r3, #0x13
	bne _0810A9FC
	ldr r0, _0810AA14 @ =0x03000FDC
	lsls r1, r2, #0x04
	adds r1, #0x08
	lsls r1, r1, #0x05
	ldr r2, _0810AA18 @ =0x00004E70
	adds r1, r1, r2
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _0810AA1C @ =0x060113A0
	movs r2, #0x80
	lsls r2, r2, #0x01
	movs r3, #0x00
	str r3, [sp, #0x000]
	movs r3, #0x20
	bl sub_8018218__FPvT0Ulii
_0810A9FC:
	ldr r0, _0810AA20 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r3, #0xAF
	lsls r3, r3, #0x02
	adds r1, r1, r3
	ldrb r0, [r1, #0x00]
	subs r0, #0x01
	strb r0, [r1, #0x00]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0810AA14: .4byte 0x03000FDC
_0810AA18: .4byte 0x00004E70
_0810AA1C: .4byte 0x060113A0
_0810AA20: .4byte 0x03000FD8
	thumb_func_start sub_810AA24
sub_810AA24:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	movs r0, #0x00
	mov r9, r0
	movs r0, #0x40
	strh r0, [r7, #0x12]
	mov r1, r9
	strh r1, [r7, #0x16]
	ldr r5, _0810AB28 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x11
	str r1, [sp, #0x000]
	str r1, [sp, #0x004]
	movs r1, #0x02
	mov r8, r1
	str r1, [sp, #0x008]
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x0F
	bl sub_8084578
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x05
	movs r2, #0x04
	movs r3, #0x04
	bl sub_80847B0
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x04
	movs r2, #0x90
	bl sub_8085170
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x04
	bl sub_8084E84
	adds r6, r0, #0x0
	ldr r0, [r5, #0x00]
	movs r1, #0xA7
	lsls r1, r1, #0x02
	adds r4, r0, r1
	mov r0, r9
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	mov r1, r8
	str r1, [sp, #0x00C]
	str r0, [sp, #0x010]
	movs r0, #0x03
	str r0, [sp, #0x014]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r2, #0x11
	movs r3, #0x00
	bl sub_8199D78
	bl sub_8105858
	adds r5, r0, #0x0
	movs r0, #0x03
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8083F20
	movs r1, #0x00
	cmp r0, #0x67
	bgt _0810AACA
	movs r1, #0x01
_0810AACA:
	strh r1, [r7, #0x18]
	ldr r0, _0810AB2C @ =0x03001034
	movs r2, #0x88
	lsls r2, r2, #0x03
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r1, r6, #0x0
	bl _call_via_r3
	str r5, [r4, #0x08]
	movs r0, #0x00
	strb r0, [r4, #0x0C]
	movs r0, #0x0D
	strb r0, [r4, #0x0D]
	ldrb r0, [r4, #0x12]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r4, #0x12]
_0810AAEE:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	blt _0810AB02
	adds r0, r4, #0x0
	bl sub_8199624
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0810AAEE
_0810AB02:
	ldr r0, _0810AB28 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, _0810AB30 @ =0x0810CEC1
	str r0, [r7, #0x04]
	movs r0, #0x5A
	strh r0, [r7, #0x16]
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810AB28: .4byte 0x03000FD8
_0810AB2C: .4byte 0x03001034
_0810AB30: .4byte sub_810CEC0
	thumb_func_start sub_810AB34
sub_810AB34:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r7, r0, #0x0
	ldr r0, _0810AC20 @ =0x03000FD8
	mov r8, r0
	ldr r4, [r0, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	ldrh r3, [r2, #0x12]
	movs r0, #0x12
	ldsh r1, [r2, r0]
	ldr r0, _0810AC24 @ =0x000007FF
	cmp r1, r0
	bgt _0810AB58
	b _0810AC54
_0810AB58:
	ldr r1, _0810AC28 @ =0xFFFFF800
	adds r0, r3, r1
	movs r5, #0x00
	strh r0, [r2, #0x12]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x04
	bl sub_8084E84
	adds r4, r0, #0x0
	ldr r2, _0810AC2C @ =0x03001034
	ldr r0, _0810AC30 @ =0x08198154
	ldr r1, _0810AC34 @ =0x081980D8
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	adds r0, r4, #0x0
	adds r0, #0x20
	movs r6, #0x84
	lsls r6, r6, #0x03
	adds r1, r4, #0x0
	adds r2, r6, #0x0
	bl _call_via_r3
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r6, r4, r6
	str r5, [r6, #0x00]
	ldr r1, _0810AC38 @ =0x00000424
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, r1
	str r5, [r0, #0x00]
	ldr r0, _0810AC3C @ =0x0000043C
	adds r4, r4, r0
	str r5, [r4, #0x00]
	mov r1, r8
	ldr r0, [r1, #0x00]
	movs r1, #0xA7
	lsls r1, r1, #0x02
	adds r4, r0, r1
	ldr r0, [r4, #0x08]
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810AC40
	ldrb r0, [r4, #0x0C]
	subs r0, #0x08
	strb r0, [r4, #0x0C]
_0810AC04:
	movs r0, #0x0C
	ldsb r0, [r4, r0]
	cmp r0, #0x00
	blt _0810AC18
	adds r0, r4, #0x0
	bl sub_8199624
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0810AC04
_0810AC18:
	movs r0, #0x00
	strh r0, [r7, #0x12]
	b _0810AC54
	.byte 0x00, 0x00
_0810AC20: .4byte 0x03000FD8
_0810AC24: .4byte 0x000007FF
_0810AC28: .4byte 0xFFFFF800
_0810AC2C: .4byte 0x03001034
_0810AC30: .4byte 0x08198154
_0810AC34: .4byte 0x081980D8
_0810AC38: .4byte 0x00000424
_0810AC3C: .4byte 0x0000043C
_0810AC40:
	ldrh r0, [r7, #0x12]
	adds r0, #0x01
	strh r0, [r7, #0x12]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x0A
	ble _0810AC54
	bl sub_8105858
	str r0, [r4, #0x08]
_0810AC54:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810AC60
sub_810AC60:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _0810AC7C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xA3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r3, [r0, #0x00]
	cmp r3, #0x00
	beq _0810AC84
	ldr r0, _0810AC80 @ =0x0810AD9D
	str r0, [r3, #0x04]
	b _0810AC94
	.byte 0x00, 0x00
_0810AC7C: .4byte 0x03000FD8
_0810AC80: .4byte sub_810AD9C
_0810AC84:
	ldr r0, _0810ACC4 @ =0x0810AD9D
	movs r1, #0x00
	bl sub_807FF70
	adds r3, r0, #0x0
	movs r0, #0x01
	negs r0, r0
	str r0, [r3, #0x0C]
_0810AC94:
	ldr r0, _0810ACC8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	mov r12, r0
	movs r0, #0xA3
	lsls r0, r0, #0x02
	add r0, r12
	str r3, [r0, #0x00]
	movs r0, #0x00
	strh r0, [r3, #0x14]
	strh r0, [r3, #0x10]
	ldr r1, [r3, #0x0C]
	movs r2, #0x0F
	ands r1, r2
	adds r0, r4, #0x0
	ands r0, r2
	cmp r1, r0
	beq _0810ACF0
	cmp r4, #0x01
	beq _0810ACD8
	cmp r4, #0x01
	bgt _0810ACCC
	cmp r4, #0x00
	beq _0810ACD2
	b _0810ACE8
_0810ACC4: .4byte sub_810AD9C
_0810ACC8: .4byte 0x03000FD8
_0810ACCC:
	cmp r4, #0x02
	beq _0810ACE0
	b _0810ACE8
_0810ACD2:
	movs r0, #0xC8
	lsls r0, r0, #0x02
	b _0810ACE4
_0810ACD8:
	ldr r0, _0810ACDC @ =0x00000323
	b _0810ACE4
_0810ACDC: .4byte 0x00000323
_0810ACE0:
	movs r0, #0xCB
	lsls r0, r0, #0x02
_0810ACE4:
	add r0, r12
	str r0, [r3, #0x08]
_0810ACE8:
	movs r0, #0x80
	lsls r0, r0, #0x18
	orrs r0, r4
	str r0, [r3, #0x0C]
_0810ACF0:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0x00, 0xB5, 0x07, 0x48, 0x00, 0x68, 0xA3, 0x21, 0x89, 0x00, 0x40, 0x18, 0x01, 0x68
	.byte 0xCB, 0x68, 0x0F, 0x20, 0x03, 0x40, 0x14, 0x22, 0x88, 0x5E, 0x3F, 0x28, 0x03, 0xDC, 0x08, 0x22
	.byte 0x07, 0xE0, 0xD8, 0x0F, 0x00, 0x03, 0x14, 0x22, 0x88, 0x5E, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30
	.byte 0x02, 0x12, 0x15, 0x49, 0x00, 0x20, 0x08, 0x80, 0x02, 0x31, 0xD0, 0x1E, 0x08, 0x80, 0x2E, 0x31
	.byte 0x13, 0x4A, 0x10, 0x1C, 0x08, 0x80, 0x02, 0x31, 0x04, 0x3A, 0x10, 0x1C, 0x08, 0x80, 0x10, 0x4A
	.byte 0x11, 0x48, 0x18, 0x18, 0x01, 0x78, 0x10, 0x48, 0x18, 0x18, 0x00, 0x78, 0x08, 0x18, 0x01, 0x38
	.byte 0xC0, 0x00, 0x01, 0x31, 0xC9, 0x02, 0x08, 0x43, 0x10, 0x80, 0x04, 0x32, 0x0C, 0x48, 0x18, 0x18
	.byte 0x01, 0x78, 0x0B, 0x48, 0x18, 0x18, 0x00, 0x78, 0x08, 0x18, 0x01, 0x38, 0xC0, 0x00, 0x01, 0x31
	.byte 0xC9, 0x02, 0x08, 0x43, 0x10, 0x80, 0x01, 0xBC, 0x00, 0x47, 0x18, 0x00, 0x00, 0x04, 0x3F, 0x3F
	.byte 0x00, 0x00, 0x42, 0x00, 0x00, 0x04, 0x31, 0x11, 0x20, 0x08, 0x37, 0x11, 0x20, 0x08, 0x34, 0x11
	.byte 0x20, 0x08, 0x3A, 0x11, 0x20, 0x08
	thumb_func_start sub_810AD9C
sub_810AD9C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x02C
	mov r10, r0
	ldr r0, [r0, #0x0C]
	mov r9, r0
	movs r0, #0x0F
	mov r1, r9
	ands r1, r0
	mov r9, r1
	ldr r0, _0810ADE0 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xF8
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x014]
	mov r3, r10
	movs r4, #0x10
	ldsh r7, [r3, r4]
	ldr r5, [r3, #0x08]
	str r5, [sp, #0x01C]
	mov r0, r9
	cmp r0, #0x01
	beq _0810AE00
	cmp r0, #0x01
	bgt _0810ADE4
	cmp r0, #0x00
	beq _0810ADEC
	b _0810AE1C
	.byte 0x00, 0x00
_0810ADE0: .4byte 0x03000FD8
_0810ADE4:
	mov r2, r9
	cmp r2, #0x02
	beq _0810AE10
	b _0810AE1C
_0810ADEC:
	ldr r3, _0810ADFC @ =0x0000033F
	adds r0, r1, r3
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x018]
	mov r4, r10
	strh r0, [r4, #0x16]
	b _0810AE1C
	.byte 0x00, 0x00
_0810ADFC: .4byte 0x0000033F
_0810AE00:
	movs r5, #0xD0
	lsls r5, r5, #0x02
	adds r0, r1, r5
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x018]
	mov r1, r10
	strh r0, [r1, #0x16]
	b _0810AE1C
_0810AE10:
	ldr r2, _0810AE70 @ =0x00000341
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x018]
	mov r3, r10
	strh r0, [r3, #0x16]
_0810AE1C:
	cmp r7, #0x00
	bne _0810AE30
	ldr r0, _0810AE74 @ =0x03001034
	movs r2, #0x87
	lsls r2, r2, #0x05
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	ldr r1, [sp, #0x014]
	bl _call_via_r3
_0810AE30:
	ldr r0, _0810AE78 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r4, _0810AE7C @ =0x000002C2
	adds r0, r0, r4
	add r0, r9
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x020]
_0810AE46:
	ldr r5, [sp, #0x020]
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	adds r0, r0, r7
	ldr r1, [sp, #0x018]
	cmp r0, r1
	blt _0810AE56
	subs r0, r0, r1
_0810AE56:
	ldr r2, [sp, #0x01C]
	adds r0, r2, r0
	ldrb r4, [r0, #0x00]
	mov r3, r9
	cmp r3, #0x01
	beq _0810AF1C
	cmp r3, #0x01
	bgt _0810AE80
	cmp r3, #0x00
	beq _0810AE8C
	adds r6, r7, #0x1
	b _0810B1CA
	.byte 0x00, 0x00
_0810AE70: .4byte 0x00000341
_0810AE74: .4byte 0x03001034
_0810AE78: .4byte 0x03000FD8
_0810AE7C: .4byte 0x000002C2
_0810AE80:
	mov r5, r9
	cmp r5, #0x02
	bne _0810AE88
	b _0810AFE0
_0810AE88:
	adds r6, r7, #0x1
	b _0810B1CA
_0810AE8C:
	ldr r0, _0810AED8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, [r0, #0x7C]
	cmp r7, #0x00
	bne _0810AEA8
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r1
	cmp r0, #0x00
	bne _0810AED4
_0810AEA8:
	cmp r7, #0x01
	bne _0810AEBE
	movs r3, #0x8F
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _0810AED4
_0810AEBE:
	cmp r7, #0x02
	bne _0810AEDC
	movs r5, #0x8F
	lsls r5, r5, #0x01
	adds r0, r2, r5
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x07
	ands r0, r1
	cmp r0, #0x00
	beq _0810AEDC
_0810AED4:
	movs r2, #0x03
	b _0810AEDE
_0810AED8: .4byte 0x03000FD8
_0810AEDC:
	movs r2, #0x01
_0810AEDE:
	movs r0, #0x0B
	adds r3, r7, #0x0
	muls r3, r0
	adds r3, #0x01
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	ldr r1, _0810AF14 @ =0x083BA63C
	ldr r0, _0810AF18 @ =0x0300034C
	movs r5, #0x8C
	lsls r5, r5, #0x04
	adds r0, r0, r5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	lsls r0, r4, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x000]
	str r2, [sp, #0x004]
	ldr r0, [sp, #0x014]
	movs r1, #0x09
	movs r2, #0x00
	bl sub_8083860
	adds r6, r7, #0x1
	b _0810B1CA
_0810AF14: .4byte 0x083BA63C
_0810AF18: .4byte 0x0300034C
_0810AF1C:
	ldr r0, _0810AF4C @ =0x03000FD8
	ldr r3, [r0, #0x00]
	ldr r5, [r3, #0x7C]
	movs r0, #0xDC
	lsls r0, r0, #0x01
	adds r1, r3, r0
	lsls r2, r4, #0x01
	adds r0, r2, r4
	lsls r0, r0, #0x03
	ldr r1, [r1, #0x00]
	adds r6, r1, r0
	movs r1, #0xC6
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	lsrs r0, r2
	movs r1, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _0810AF50
	ldrb r2, [r6, #0x11]
	mov r8, r2
	b _0810AF54
	.byte 0x00, 0x00
_0810AF4C: .4byte 0x03000FD8
_0810AF50:
	ldrb r3, [r6, #0x10]
	mov r8, r3
_0810AF54:
	adds r0, r5, #0x0
	adds r0, #0xFC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r8, r0
	bgt _0810AF88
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrh r0, [r0, #0x00]
	lsrs r1, r0, #0x0C
	cmp r4, #0x02
	ble _0810AF80
	cmp r4, #0x05
	bgt _0810AF76
	movs r0, #0x02
	b _0810AF78
_0810AF76:
	movs r0, #0x04
_0810AF78:
	ands r1, r0
	cmp r1, #0x00
	bne _0810AF88
	b _0810AF8C
_0810AF80:
	movs r0, #0x01
	ands r1, r0
	cmp r1, #0x00
	beq _0810AF8C
_0810AF88:
	movs r5, #0x03
	b _0810AF8E
_0810AF8C:
	movs r5, #0x01
_0810AF8E:
	movs r0, #0x0B
	adds r4, r7, #0x0
	muls r4, r0
	adds r4, #0x01
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	ldr r0, _0810AFDC @ =0x0300034C
	movs r3, #0x8C
	lsls r3, r3, #0x04
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	ldr r1, [r6, #0x0C]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r0, [sp, #0x014]
	movs r1, #0x0C
	movs r2, #0x00
	adds r3, r4, #0x0
	bl sub_8083860
	mov r0, r8
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	movs r0, #0x00
	str r0, [sp, #0x00C]
	ldr r0, [sp, #0x014]
	movs r1, #0x0C
	movs r2, #0x60
	adds r3, r4, #0x0
	bl sub_8083934
	adds r6, r7, #0x1
	b _0810B1CA
_0810AFDC: .4byte 0x0300034C
_0810AFE0:
	ldr r0, _0810B02C @ =0x03000FF4
	ldr r0, [r0, #0x00]
	adds r0, #0x8A
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x024]
	movs r1, #0x03
	mov r12, r1
	cmp r0, #0x00
	beq _0810AFF8
	movs r2, #0x01
	mov r12, r2
_0810AFF8:
	movs r3, #0x00
	movs r5, #0x00
	lsls r4, r4, #0x04
	mov r8, r4
	adds r6, r7, #0x1
_0810B002:
	ldr r4, _0810B030 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	lsls r1, r5, #0x02
	adds r0, #0x80
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	bne _0810B014
	b _0810B168
_0810B014:
	ldr r0, _0810B034 @ =0x083BBDD0
	add r0, r8
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	cmp r0, #0x0D
	bls _0810B022
	b _0810B168
_0810B022:
	lsls r0, r0, #0x02
	ldr r1, _0810B038 @ =0x0810B03C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_0810B02C: .4byte 0x03000FF4
_0810B030: .4byte 0x03000FD8
_0810B034: .4byte 0x083BBDD0
_0810B038: .4byte 0x0810B03C
	.byte 0x74, 0xB0, 0x10, 0x08, 0xF0, 0xB0, 0x10, 0x08, 0x98, 0xB0, 0x10, 0x08, 0x68, 0xB1, 0x10, 0x08
	.byte 0x68, 0xB1, 0x10, 0x08, 0x68, 0xB1, 0x10, 0x08, 0x68, 0xB1, 0x10, 0x08, 0x68, 0xB1, 0x10, 0x08
	.byte 0x68, 0xB1, 0x10, 0x08, 0x68, 0xB1, 0x10, 0x08, 0xA8, 0xB0, 0x10, 0x08, 0xB8, 0xB0, 0x10, 0x08
	.byte 0x66, 0xB1, 0x10, 0x08, 0x66, 0xB1, 0x10, 0x08, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20
	.byte 0x08, 0x40, 0x02, 0x28, 0x72, 0xD1, 0x11, 0x1C, 0xF6, 0x31, 0x10, 0x1C, 0xF8, 0x30, 0x00, 0x22
	.byte 0x89, 0x5E, 0x00, 0x24, 0x00, 0x5F, 0x81, 0x42, 0x68, 0xDA, 0x66, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x06, 0x28, 0x60, 0xD1, 0x5E, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28, 0x58, 0xD1, 0x10, 0xE0, 0x10, 0x1C, 0x7E, 0x30
	.byte 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28, 0x50, 0xD1, 0x11, 0x1C, 0xF6, 0x31, 0x10, 0x1C
	.byte 0xF8, 0x30, 0x00, 0x24, 0x09, 0x5F, 0x00, 0x24, 0x00, 0x5F, 0x81, 0x42, 0x45, 0xDB, 0x10, 0x1C
	.byte 0xFC, 0x30, 0x11, 0x1C, 0xFE, 0x31, 0x00, 0x24, 0x02, 0x5F, 0x00, 0x24, 0x08, 0x5F, 0x82, 0x42
	.byte 0x3C, 0xDA, 0x3A, 0xE0, 0x10, 0x1C, 0x7E, 0x30, 0x01, 0x78, 0x06, 0x20, 0x08, 0x40, 0x02, 0x28
	.byte 0x34, 0xD1, 0x96, 0x21, 0x49, 0x00, 0x50, 0x18, 0x00, 0x78, 0x13, 0x28, 0x14, 0xD0, 0x14, 0x28
	.byte 0x19, 0xD0, 0x8F, 0x24, 0x64, 0x00, 0x10, 0x19, 0x01, 0x88, 0xC0, 0x20, 0x00, 0x01, 0x08, 0x40
	.byte 0x00, 0x28, 0x1A, 0xD0, 0x90, 0x21, 0x49, 0x00, 0x50, 0x18, 0x00, 0x68, 0xE0, 0x21, 0x89, 0x02
	.byte 0x08, 0x40, 0x00, 0x28, 0x11, 0xD0, 0x0F, 0xE0, 0x8F, 0x24, 0x64, 0x00, 0x10, 0x19, 0x01, 0x88
	.byte 0x80, 0x20, 0x00, 0x01, 0x05, 0xE0, 0x8F, 0x21, 0x49, 0x00, 0x50, 0x18, 0x01, 0x88, 0x80, 0x20
	.byte 0xC0, 0x00, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD1, 0x01, 0x23, 0x8F, 0x24, 0x64, 0x00, 0x10, 0x19
	.byte 0x01, 0x88, 0x27, 0x48, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD0, 0x01, 0x23
_0810B168:
	adds r5, #0x01
	cmp r5, #0x01
	bgt _0810B170
	b _0810B002
_0810B170:
	cmp r3, #0x00
	bne _0810B178
	movs r5, #0x03
	mov r12, r5
_0810B178:
	movs r0, #0x0B
	adds r4, r7, #0x0
	muls r4, r0
	adds r4, #0x01
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	ldr r1, _0810B200 @ =0x083BBDD0
	adds r1, #0x0C
	add r1, r8
	ldr r2, _0810B204 @ =0x0300034C
	movs r3, #0x8C
	lsls r3, r3, #0x04
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x000]
	mov r5, r12
	str r5, [sp, #0x004]
	ldr r0, [sp, #0x014]
	movs r1, #0x0F
	movs r2, #0x08
	adds r3, r4, #0x0
	bl sub_8083860
	ldr r0, [sp, #0x024]
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	movs r0, #0x00
	str r0, [sp, #0x00C]
	ldr r0, [sp, #0x014]
	movs r1, #0x0F
	movs r2, #0x78
	adds r3, r4, #0x0
	bl sub_8083934
_0810B1CA:
	adds r7, r6, #0x0
	ldr r1, [sp, #0x018]
	cmp r1, r7
	ble _0810B1D8
	cmp r7, #0x04
	bgt _0810B1D8
	b _0810B2EC
_0810B1D8:
	mov r2, r10
	ldr r1, [r2, #0x0C]
	cmp r1, #0x00
	blt _0810B1E2
	b _0810B2E4
_0810B1E2:
	ldr r0, _0810B208 @ =0x7FFFFFFF
	ands r1, r0
	str r1, [r2, #0x0C]
	movs r0, #0x00
	strh r0, [r2, #0x10]
	mov r3, r9
	cmp r3, #0x01
	beq _0810B228
	cmp r3, #0x01
	bgt _0810B20C
	cmp r3, #0x00
	beq _0810B214
	b _0810B24E
	.byte 0xAB, 0xF1, 0x00, 0x00
_0810B200: .4byte 0x083BBDD0
_0810B204: .4byte 0x0300034C
_0810B208: .4byte 0x7FFFFFFF
_0810B20C:
	mov r4, r9
	cmp r4, #0x02
	beq _0810B238
	b _0810B24E
_0810B214:
	ldr r2, _0810B220 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r5, _0810B224 @ =0x0000033F
	adds r0, r0, r5
	b _0810B240
	.byte 0x00, 0x00
_0810B220: .4byte 0x03000FD8
_0810B224: .4byte 0x0000033F
_0810B228:
	ldr r2, _0810B234 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	b _0810B240
_0810B234: .4byte 0x03000FD8
_0810B238:
	ldr r2, _0810B288 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r3, _0810B28C @ =0x00000341
	adds r0, r0, r3
_0810B240:
	ldrb r1, [r0, #0x00]
	movs r0, #0x0B
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	lsrs r0, r0, #0x03
	str r0, [sp, #0x028]
_0810B24E:
	ldr r4, _0810B288 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r5, #0x94
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x00]
	ldr r0, _0810B290 @ =0x08201131
	add r0, r9
	ldrb r0, [r0, #0x00]
	adds r3, r0, #0x1
	ldr r0, _0810B294 @ =0x08201134
	add r0, r9
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	str r0, [sp, #0x000]
	ldr r0, _0810B298 @ =0x08201137
	add r0, r9
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x004]
	ldr r0, _0810B29C @ =0x0820113A
	add r0, r9
	ldrb r0, [r0, #0x00]
	subs r0, #0x02
	ldr r1, [sp, #0x028]
	cmp r0, r1
	blt _0810B2A0
	adds r0, r1, #0x0
	adds r0, #0x02
	b _0810B2A2
_0810B288: .4byte 0x03000FD8
_0810B28C: .4byte 0x00000341
_0810B290: .4byte 0x08201131
_0810B294: .4byte 0x08201134
_0810B298: .4byte 0x08201137
_0810B29C: .4byte 0x0820113A
_0810B2A0:
	movs r0, #0x09
_0810B2A2:
	str r0, [sp, #0x008]
	adds r0, r2, #0x0
	movs r1, #0x02
	movs r2, #0x00
	bl sub_8084578
	ldr r5, _0810B2DC @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x03
	movs r2, #0x02
	movs r3, #0x02
	bl sub_80847B0
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x02
	movs r2, #0x90
	bl sub_8085170
	ldr r0, _0810B2E0 @ =0x0810CD31
	mov r2, r10
	str r0, [r2, #0x04]
	b _0810B300
	.byte 0x00, 0x00
_0810B2DC: .4byte 0x03000FD8
_0810B2E0: .4byte sub_810CD30
_0810B2E4:
	mov r0, r10
	bl sub_810CD30
	b _0810B300
_0810B2EC:
	add r0, sp, #0x010
	bl sub_8199470
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x46
	bhi _0810B2FC
	b _0810AE46
_0810B2FC:
	mov r3, r10
	strh r7, [r3, #0x10]
_0810B300:
	mov r0, r10
	bl sub_810B318
	add sp, #0x02C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810B318
sub_810B318:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r9, r0
	ldr r0, [r0, #0x0C]
	mov r8, r0
	movs r0, #0x0F
	mov r1, r8
	ands r1, r0
	mov r8, r1
	ldr r1, _0810B34C @ =0x03000FD8
	ldr r0, _0810B350 @ =0x000002C2
	add r0, r8
	ldr r3, [r1, #0x00]
	adds r0, r0, r3
	mov r12, r0
	mov r2, r8
	cmp r2, #0x01
	beq _0810B368
	cmp r2, #0x01
	bgt _0810B354
	cmp r2, #0x00
	beq _0810B35C
	b _0810B52C
_0810B34C: .4byte 0x03000FD8
_0810B350: .4byte 0x000002C2
_0810B354:
	mov r5, r8
	cmp r5, #0x02
	beq _0810B3E0
	b _0810B52C
_0810B35C:
	ldr r1, _0810B364 @ =0x00000343
	adds r0, r3, r1
	b _0810B526
	.byte 0x00, 0x00
_0810B364: .4byte 0x00000343
_0810B368:
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	movs r7, #0x7F
	ands r7, r0
	ldr r4, _0810B3C8 @ =0x0300034C
	movs r5, #0x88
	lsls r5, r5, #0x04
	adds r4, r4, r5
	ldr r2, [r4, #0x00]
	ldr r0, _0810B3CC @ =0x08201134
	ldrb r1, [r0, #0x01]
	lsls r1, r1, #0x03
	ldr r5, _0810B3D0 @ =0x000002C6
	adds r0, r3, r5
	movs r3, #0x00
	ldsb r3, [r0, r3]
	movs r0, #0x0B
	muls r0, r3
	adds r0, r0, r1
	adds r0, #0x06
	movs r1, #0xFF
	ands r0, r1
	movs r3, #0x80
	lsls r3, r3, #0x07
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x02
	ldr r0, _0810B3D4 @ =0x08201131
	ldrb r0, [r0, #0x01]
	lsls r0, r0, #0x03
	adds r0, #0x68
	subs r5, #0xC7
	adds r1, r5, #0x0
	ands r0, r1
	ldr r3, _0810B3D8 @ =0xFFFF8000
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x02
	ldr r5, _0810B3DC @ =0x0000D09D
	adds r0, r5, #0x0
	strh r0, [r2, #0x00]
	adds r2, #0x04
	str r2, [r4, #0x00]
	b _0810B52C
_0810B3C8: .4byte 0x0300034C
_0810B3CC: .4byte 0x08201134
_0810B3D0: .4byte 0x000002C6
_0810B3D4: .4byte 0x08201131
_0810B3D8: .4byte 0xFFFF8000
_0810B3DC: .4byte 0x0000D09D
_0810B3E0:
	ldr r1, _0810B5DC @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r0, r1, r2
	ldr r4, [r0, #0x00]
	ldr r5, _0810B5E0 @ =0x00000341
	adds r2, r3, r5
	ldrb r7, [r2, #0x00]
	cmp r7, #0x05
	ble _0810B3F6
	movs r7, #0x05
_0810B3F6:
	movs r6, #0x00
	cmp r6, r7
	blt _0810B3FE
	b _0810B514
_0810B3FE:
	ldr r0, _0810B5E4 @ =0x083BBDD0
	mov r10, r0
	movs r0, #0x01
	ands r0, r7
	cmp r7, #0x00
	ble _0810B40E
	cmp r0, #0x00
	beq _0810B458
_0810B40E:
	mov r5, r12
	movs r1, #0x00
	ldsb r1, [r5, r1]
	ldrb r0, [r2, #0x00]
	cmp r1, r0
	blt _0810B41C
	subs r1, r1, r0
_0810B41C:
	movs r2, #0xCB
	lsls r2, r2, #0x02
	adds r0, r3, r2
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x04
	add r0, r10
	ldrb r1, [r0, #0x02]
	movs r0, #0x21
	strh r0, [r4, #0x00]
	adds r4, #0x02
	movs r0, #0x6E
	strh r0, [r4, #0x00]
	adds r4, #0x02
	adds r2, r1, #0x0
	adds r2, #0xA8
	movs r0, #0x00
	cmp r1, #0x05
	beq _0810B446
	cmp r1, #0x07
	bne _0810B448
_0810B446:
	movs r0, #0x01
_0810B448:
	adds r0, #0x0B
	lsls r0, r0, #0x0C
	orrs r2, r0
	strh r2, [r4, #0x00]
	adds r4, #0x04
	adds r6, #0x01
	cmp r6, r7
	bge _0810B514
_0810B458:
	movs r0, #0x0B
	adds r5, r6, #0x0
	muls r5, r0
	mov r3, r12
	movs r0, #0x00
	ldsb r0, [r3, r0]
	adds r1, r0, r6
	ldr r0, _0810B5E8 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r3, _0810B5E0 @ =0x00000341
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	cmp r1, r0
	blt _0810B476
	subs r1, r1, r0
_0810B476:
	movs r3, #0xCB
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x04
	add r0, r10
	ldrb r3, [r0, #0x02]
	adds r0, r5, #0x0
	adds r0, #0x21
	movs r1, #0xFF
	ands r0, r1
	strh r0, [r4, #0x00]
	adds r4, #0x02
	movs r0, #0x6E
	strh r0, [r4, #0x00]
	adds r4, #0x02
	adds r2, r3, #0x0
	adds r2, #0xA8
	movs r0, #0x00
	cmp r3, #0x05
	beq _0810B4A6
	cmp r3, #0x07
	bne _0810B4A8
_0810B4A6:
	movs r0, #0x01
_0810B4A8:
	adds r0, #0x0B
	lsls r0, r0, #0x0C
	orrs r2, r0
	strh r2, [r4, #0x00]
	adds r4, #0x04
	adds r1, r6, #0x1
	movs r0, #0x0B
	adds r5, r1, #0x0
	muls r5, r0
	mov r2, r12
	movs r0, #0x00
	ldsb r0, [r2, r0]
	adds r1, r0, r1
	ldr r3, _0810B5E8 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	ldr r3, _0810B5E0 @ =0x00000341
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	cmp r1, r0
	blt _0810B4D2
	subs r1, r1, r0
_0810B4D2:
	movs r3, #0xCB
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x04
	add r0, r10
	ldrb r3, [r0, #0x02]
	adds r0, r5, #0x0
	adds r0, #0x21
	movs r1, #0xFF
	ands r0, r1
	strh r0, [r4, #0x00]
	adds r4, #0x02
	movs r0, #0x6E
	strh r0, [r4, #0x00]
	adds r4, #0x02
	adds r2, r3, #0x0
	adds r2, #0xA8
	movs r0, #0x00
	cmp r3, #0x05
	beq _0810B502
	cmp r3, #0x07
	bne _0810B504
_0810B502:
	movs r0, #0x01
_0810B504:
	adds r0, #0x0B
	lsls r0, r0, #0x0C
	orrs r2, r0
	strh r2, [r4, #0x00]
	adds r4, #0x04
	adds r6, #0x02
	cmp r6, r7
	blt _0810B458
_0810B514:
	ldr r5, _0810B5DC @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r5, r1
	str r4, [r0, #0x00]
	ldr r2, _0810B5E8 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r3, _0810B5EC @ =0x00000345
	adds r0, r0, r3
_0810B526:
	ldrb r0, [r0, #0x00]
	movs r7, #0x7F
	ands r7, r0
_0810B52C:
	mov r5, r9
	movs r1, #0x16
	ldsh r0, [r5, r1]
	cmp r0, #0x05
	bgt _0810B538
	b _0810B670
_0810B538:
	ldr r4, _0810B5DC @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r4, r4, r2
	ldr r2, [r4, #0x00]
	ldr r3, _0810B5F0 @ =0x08201131
	add r3, r8
	ldr r0, _0810B5F4 @ =0x08201137
	add r0, r8
	ldrb r1, [r0, #0x00]
	lsrs r1, r1, #0x01
	ldrb r3, [r3, #0x00]
	adds r1, r1, r3
	lsls r1, r1, #0x03
	ldr r0, _0810B5F8 @ =0x08201134
	add r0, r8
	ldrb r3, [r0, #0x00]
	lsls r3, r3, #0x03
	movs r6, #0xFF
	movs r0, #0xFF
	ands r0, r3
	strh r0, [r2, #0x00]
	adds r2, #0x02
	adds r1, #0x08
	ldr r5, _0810B5FC @ =0x000001FF
	adds r0, r5, #0x0
	ands r1, r0
	strh r1, [r2, #0x00]
	adds r2, #0x02
	ldr r0, _0810B600 @ =0x0000B0A7
	adds r5, r0, #0x0
	strh r5, [r2, #0x00]
	adds r2, #0x04
	ldr r0, _0810B604 @ =0x0820113A
	add r0, r8
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	lsls r0, r0, #0x03
	adds r3, r3, r0
	ands r3, r6
	strh r3, [r2, #0x00]
	adds r2, #0x02
	movs r3, #0x80
	lsls r3, r3, #0x06
	adds r0, r3, #0x0
	orrs r1, r0
	strh r1, [r2, #0x00]
	adds r2, #0x02
	strh r5, [r2, #0x00]
	adds r2, #0x04
	str r2, [r4, #0x00]
	ldr r5, _0810B5E8 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	ldr r1, _0810B608 @ =0x000002C5
	adds r0, r0, r1
	add r0, r8
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x00
	bne _0810B620
	mov r2, r12
	movs r1, #0x00
	ldsb r1, [r2, r1]
	mov r3, r9
	movs r5, #0x16
	ldsh r0, [r3, r5]
	subs r0, #0x01
	cmp r1, r0
	bne _0810B5C8
	cmp r7, #0x00
	beq _0810B670
_0810B5C8:
	cmp r7, r1
	bge _0810B60C
	mov r0, r12
	strb r7, [r0, #0x00]
	mov r1, r9
	ldr r0, [r1, #0x0C]
	bl sub_810AC60
	b _0810B670
	.byte 0x00, 0x00
_0810B5DC: .4byte 0x0300034C
_0810B5E0: .4byte 0x00000341
_0810B5E4: .4byte 0x083BBDD0
_0810B5E8: .4byte 0x03000FD8
_0810B5EC: .4byte 0x00000345
_0810B5F0: .4byte 0x08201131
_0810B5F4: .4byte 0x08201137
_0810B5F8: .4byte 0x08201134
_0810B5FC: .4byte 0x000001FF
_0810B600: .4byte 0x0000B0A7
_0810B604: .4byte 0x0820113A
_0810B608: .4byte 0x000002C5
_0810B60C:
	subs r0, r7, #0x4
	cmp r1, r0
	bge _0810B670
	mov r2, r12
	strb r7, [r2, #0x00]
	mov r3, r9
	ldr r0, [r3, #0x0C]
	bl sub_810AC60
	b _0810B670
_0810B620:
	cmp r0, #0x04
	bne _0810B670
	mov r5, r12
	movs r1, #0x00
	ldsb r1, [r5, r1]
	cmp r7, r1
	bge _0810B65E
	mov r2, r9
	movs r3, #0x16
	ldsh r0, [r2, r3]
	adds r0, r7, r0
	subs r0, #0x05
	cmp r0, r1
	bne _0810B65E
	ldrb r0, [r5, #0x00]
	adds r0, #0x01
	strb r0, [r5, #0x00]
	movs r1, #0x00
	ldsb r1, [r5, r1]
	movs r5, #0x16
	ldsh r0, [r2, r5]
	cmp r1, r0
	blt _0810B654
	movs r0, #0x00
	mov r1, r12
	strb r0, [r1, #0x00]
_0810B654:
	mov r2, r9
	ldr r0, [r2, #0x0C]
	bl sub_810AC60
	b _0810B670
_0810B65E:
	subs r0, r7, #0x4
	cmp r1, r0
	bge _0810B670
	mov r3, r12
	strb r0, [r3, #0x00]
	mov r5, r9
	ldr r0, [r5, #0x0C]
	bl sub_810AC60
_0810B670:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810B680
sub_810B680:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	ldrh r0, [r5, #0x14]
	adds r0, #0x03
	strh r0, [r5, #0x14]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x20
	ble _0810B698
	movs r0, #0x18
	strh r0, [r5, #0x14]
	b _0810B6DE
_0810B698:
	cmp r0, #0x18
	ble _0810B6DE
	movs r0, #0x20
	strh r0, [r5, #0x14]
	ldr r4, _0810B738 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810B6DA
	subs r2, #0x40
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x04
	bl sub_8085260
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x05
	bl sub_8085260
	ldr r0, [r4, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	ldr r0, _0810B73C @ =0x0810CD99
	str r0, [r1, #0x04]
_0810B6DA:
	ldr r0, _0810B740 @ =0x0810CC8D
	str r0, [r5, #0x0C]
_0810B6DE:
	ldr r0, _0810B738 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x0C]
	movs r2, #0x16
	ldsh r1, [r0, r2]
	ldr r2, _0810B744 @ =0x0400001A
	ldrh r0, [r5, #0x14]
	adds r0, #0x06
	subs r1, r1, r0
	strh r1, [r2, #0x00]
	adds r2, #0x04
	ldr r0, _0810B748 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	ldrh r1, [r5, #0x14]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	ldr r6, _0810B74C @ =0x04000044
	ldr r4, _0810B750 @ =0x0200001A
	ldrh r2, [r4, #0x00]
	movs r0, #0x14
	ldsh r3, [r5, r0]
	adds r5, r3, #0x0
	subs r5, #0x99
	subs r2, r2, r5
	ldrh r0, [r4, #0x00]
	subs r3, #0x8E
	subs r0, r0, r3
	lsls r0, r0, #0x08
	orrs r2, r0
	ldrh r1, [r4, #0x00]
	subs r1, r1, r5
	ldrh r0, [r4, #0x00]
	subs r0, r0, r3
	lsls r0, r0, #0x08
	orrs r1, r0
	lsls r1, r1, #0x10
	orrs r2, r1
	str r2, [r6, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0810B738: .4byte 0x03000FD8
_0810B73C: .4byte 0x0810CD99
_0810B740: .4byte 0x0810CC8D
_0810B744: .4byte 0x0400001A
_0810B748: .4byte 0x0200001E
_0810B74C: .4byte 0x04000044
_0810B750: .4byte 0x0200001A
	thumb_func_start sub_810B754
sub_810B754:
	push {r4, r5, lr}
	add sp, #-0x00C
	movs r5, #0x00
	bl sub_810D00C
	ldr r4, _0810B7DC @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r5, [sp, #0x000]
	movs r1, #0x12
	str r1, [sp, #0x004]
	movs r1, #0x03
	str r1, [sp, #0x008]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x0D
	bl sub_8084578
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_80847B0
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	str r5, [sp, #0x000]
	movs r1, #0x91
	str r1, [sp, #0x004]
	movs r1, #0x00
	movs r2, #0x07
	movs r3, #0x06
	bl sub_808520C
	ldr r0, _0810B7E0 @ =0x0810CC4D
	movs r1, #0x00
	movs r2, #0x00
	bl sub_807D2D0
	adds r4, r0, #0x0
	movs r0, #0x18
	strh r0, [r4, #0x14]
	ldr r0, _0810B7E4 @ =0x0810CC0D
	movs r1, #0x02
	movs r2, #0x00
	bl sub_807D2D0
	str r4, [r0, #0x08]
	ldr r0, _0810B7E8 @ =0x0810CBDD
	movs r1, #0x18
	movs r2, #0x00
	bl sub_807D2D0
	str r4, [r0, #0x08]
	add sp, #0x00C
	pop {r4, r5}
	pop {r0}
	bx r0
_0810B7DC: .4byte 0x03000FD8
_0810B7E0: .4byte sub_810CC4C
_0810B7E4: .4byte sub_810CC0C
_0810B7E8: .4byte sub_810CBDC
	thumb_func_start sub_810B7EC
sub_810B7EC:
	push {r4, lr}
	ldr r4, _0810B860 @ =0x03000FD8
	ldr r1, [r4, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810B85A
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810B84C
	ldr r0, _0810B864 @ =0x0810CEC1
	movs r1, #0x00
	bl sub_807FF48
	ldr r2, [r4, #0x00]
	movs r3, #0xA4
	lsls r3, r3, #0x02
	adds r1, r2, r3
	str r0, [r1, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, _0810B868 @ =0x0810CDFD
	ldr r2, _0810B86C @ =0x0810AB35
	movs r1, #0x86
	bl sub_807D2D0
	ldr r1, [r4, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	str r0, [r1, #0x0C]
	ldr r1, _0810B870 @ =0x0200001A
	ldrh r1, [r1, #0x00]
	strh r1, [r0, #0x16]
	ldr r1, _0810B874 @ =0x02000048
	ldr r3, _0810B878 @ =0x00003F3F
	adds r0, r3, #0x0
	strh r0, [r1, #0x00]
	adds r1, #0x02
	ldr r2, _0810B87C @ =0x00003F3B
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
_0810B84C:
	ldr r0, _0810B880 @ =0x0810B885
	movs r1, #0x88
	movs r2, #0x00
	bl sub_807D2D0
	movs r1, #0x18
	strh r1, [r0, #0x14]
_0810B85A:
	pop {r4}
	pop {r0}
	bx r0
_0810B860: .4byte 0x03000FD8
_0810B864: .4byte sub_810CEC0
_0810B868: .4byte sub_810CDFC
_0810B86C: .4byte sub_810AB34
_0810B870: .4byte 0x0200001A
_0810B874: .4byte 0x02000048
_0810B878: .4byte 0x00003F3F
_0810B87C: .4byte 0x00003F3B
_0810B880: .4byte sub_810B884
	thumb_func_start sub_810B884
sub_810B884:
	push {r4, r5, r6, lr}
	adds r3, r0, #0x0
	ldrh r1, [r3, #0x14]
	subs r0, r1, #0x3
	strh r0, [r3, #0x14]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _0810B89A
	movs r0, #0x00
	str r0, [r3, #0x04]
	b _0810B8EC
_0810B89A:
	ldr r0, _0810B8F4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x0C]
	movs r2, #0x16
	ldsh r0, [r0, r2]
	ldr r2, _0810B8F8 @ =0x0400001A
	adds r1, #0x03
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x04
	ldr r0, _0810B8FC @ =0x0200001E
	ldrh r0, [r0, #0x00]
	ldrh r1, [r3, #0x14]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	ldr r6, _0810B900 @ =0x04000044
	ldr r4, _0810B904 @ =0x0200001A
	ldrh r2, [r4, #0x00]
	movs r0, #0x14
	ldsh r3, [r3, r0]
	adds r5, r3, #0x0
	subs r5, #0x99
	subs r2, r2, r5
	ldrh r0, [r4, #0x00]
	subs r3, #0x8E
	subs r0, r0, r3
	lsls r0, r0, #0x08
	orrs r2, r0
	ldrh r1, [r4, #0x00]
	subs r1, r1, r5
	ldrh r0, [r4, #0x00]
	subs r0, r0, r3
	lsls r0, r0, #0x08
	orrs r1, r0
	lsls r1, r1, #0x10
	orrs r2, r1
	str r2, [r6, #0x00]
_0810B8EC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810B8F4: .4byte 0x03000FD8
_0810B8F8: .4byte 0x0400001A
_0810B8FC: .4byte 0x0200001E
_0810B900: .4byte 0x04000044
_0810B904: .4byte 0x0200001A
	thumb_func_start sub_810B908
sub_810B908:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r5, _0810B924 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	lsls r2, r6, #0x02
	adds r0, r1, #0x0
	adds r0, #0x80
	adds r0, r0, r2
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	bne _0810B928
	movs r0, #0x00
	b _0810B98E
	.byte 0x00, 0x00
_0810B924: .4byte 0x03000FD8
_0810B928:
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r0, r1, r3
	adds r0, r0, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810B98E
	adds r0, r1, #0x0
	adds r0, #0x48
	ldr r1, _0810B954 @ =0x0810BFFD
	bl sub_807FFD8
	adds r2, r0, #0x0
	str r4, [r2, #0x08]
	ldr r0, [r5, #0x00]
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810B958
	movs r0, #0x20
	b _0810B96E
	.byte 0x00, 0x00
_0810B954: .4byte sub_810BFFC
_0810B958:
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _0810B96C
	movs r0, #0x3C
	b _0810B96E
_0810B96C:
	movs r0, #0x04
_0810B96E:
	strh r0, [r2, #0x12]
	movs r1, #0x00
	movs r0, #0xA0
	strh r0, [r2, #0x14]
	strh r1, [r2, #0x16]
	ldr r0, _0810B994 @ =0x0000FFFF
	strh r0, [r2, #0x18]
	ldr r0, _0810B998 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	lsls r1, r6, #0x02
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r0, r0, r3
	adds r0, r0, r1
	str r2, [r0, #0x00]
	adds r0, r2, #0x0
_0810B98E:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_0810B994: .4byte 0x0000FFFF
_0810B998: .4byte 0x03000FD8
	thumb_func_start sub_810B99C
sub_810B99C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	mov r8, r0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	movs r3, #0x0C
	str r3, [sp, #0x004]
	cmp r1, r0
	bne _0810B9C4
	movs r4, #0x0B
	str r4, [sp, #0x004]
_0810B9C4:
	movs r5, #0x12
	ldsh r7, [r6, r5]
	movs r1, #0x14
	ldsh r0, [r6, r1]
	str r0, [sp, #0x008]
	mov r0, r8
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810B9EC
	ldr r0, _0810BA44 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0810B9EC
	b _0810BD68
_0810B9EC:
	mov r0, r8
	adds r0, #0xFA
	mov r1, r8
	adds r1, #0xF6
	movs r2, #0x00
	ldsh r3, [r0, r2]
	movs r4, #0x00
	ldsh r2, [r1, r4]
	str r0, [sp, #0x010]
	str r1, [sp, #0x00C]
	cmp r3, r2
	beq _0810BA48
	movs r5, #0x00
	ldsh r0, [r0, r5]
	bl sub_8083F88
	adds r4, r0, #0x0
	ldr r1, [sp, #0x00C]
	movs r2, #0x00
	ldsh r0, [r1, r2]
	bl sub_8083F88
	adds r1, r0, #0x0
	adds r2, r7, #0x0
	adds r2, #0x14
	ldr r3, [sp, #0x008]
	subs r3, #0x06
	movs r5, #0x10
	ldsh r0, [r6, r5]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_810A240
	mov r0, r8
	adds r0, #0xFC
	str r0, [sp, #0x018]
	movs r1, #0x28
	adds r1, r1, r7
	mov r9, r1
	ldr r2, [sp, #0x008]
	adds r2, #0x06
	mov r10, r2
	b _0810BABE
	.byte 0x00, 0x00
_0810BA44: .4byte 0x03000FD8
_0810BA48:
	ldr r3, [sp, #0x00C]
	movs r4, #0x00
	ldsh r0, [r3, r4]
	bl sub_8083F88
	ldr r5, [sp, #0x008]
	subs r5, #0x06
	adds r3, r0, #0x0
	adds r2, r7, #0x0
	adds r2, #0x14
	movs r0, #0xFF
	ands r5, r0
	str r5, [sp, #0x014]
	ldr r0, _0810BAFC @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	mov r4, r8
	adds r4, #0xFC
	str r4, [sp, #0x018]
	movs r5, #0x28
	adds r5, r5, r7
	mov r9, r5
	ldr r0, [sp, #0x008]
	adds r0, #0x06
	mov r10, r0
	ldr r4, _0810BB00 @ =0xFFFF8000
	mov r12, r4
	ldr r5, [sp, #0x014]
	mov r0, r12
	orrs r5, r0
	str r5, [sp, #0x014]
	ldr r4, _0810BB04 @ =0xFFFFB000
	mov r12, r4
_0810BA8E:
	adds r0, r3, #0x0
	movs r5, #0x0F
	ands r0, r5
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r2, #0x08
	ldr r4, _0810BB08 @ =0x000001FF
	ands r2, r4
	mov r5, sp
	ldrh r5, [r5, #0x14]
	strh r5, [r1, #0x00]
	strh r2, [r1, #0x02]
	mov r4, r12
	orrs r0, r4
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r3, r3, #0x04
	cmp r3, #0x00
	bne _0810BA8E
	ldr r0, _0810BAFC @ =0x0300034C
	movs r5, #0x88
	lsls r5, r5, #0x04
	adds r0, r0, r5
	str r1, [r0, #0x00]
_0810BABE:
	movs r2, #0x80
	lsls r2, r2, #0x01
	add r2, r8
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r3, [sp, #0x018]
	movs r4, #0x00
	ldsh r0, [r3, r4]
	cmp r1, r0
	beq _0810BB20
	adds r0, r1, #0x0
	bl sub_8083F88
	adds r4, r0, #0x0
	ldr r1, [sp, #0x018]
	movs r2, #0x00
	ldsh r0, [r1, r2]
	bl sub_8083F88
	adds r1, r0, #0x0
	ldr r3, [sp, #0x018]
	movs r5, #0x00
	ldsh r0, [r3, r5]
	cmp r0, #0x63
	bgt _0810BB0C
	mov r2, r9
	cmp r0, #0x09
	bgt _0810BB10
	adds r2, r7, #0x0
	adds r2, #0x20
	b _0810BB10
_0810BAFC: .4byte 0x0300034C
_0810BB00: .4byte 0xFFFF8000
_0810BB04: .4byte 0xFFFFB000
_0810BB08: .4byte 0x000001FF
_0810BB0C:
	adds r2, r7, #0x0
	adds r2, #0x30
_0810BB10:
	movs r3, #0x10
	ldsh r0, [r6, r3]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	mov r3, r10
	bl sub_810A240
	b _0810BB9C
_0810BB20:
	ldr r4, [sp, #0x018]
	movs r5, #0x00
	ldsh r0, [r4, r5]
	bl sub_8083F88
	movs r2, #0x00
	ldsh r1, [r4, r2]
	cmp r1, #0x63
	bgt _0810BB3E
	mov r2, r9
	cmp r1, #0x09
	bgt _0810BB42
	adds r2, r7, #0x0
	adds r2, #0x20
	b _0810BB42
_0810BB3E:
	adds r2, r7, #0x0
	adds r2, #0x30
_0810BB42:
	adds r3, r0, #0x0
	movs r4, #0xFF
	mov r5, r10
	ands r4, r5
	str r4, [sp, #0x014]
	ldr r0, _0810BBC8 @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	ldr r1, [r1, r0]
	movs r4, #0x0F
	mov r12, r4
	ldr r5, _0810BBCC @ =0x000001FF
	mov r10, r5
	ldr r0, _0810BBD0 @ =0xFFFF8000
	mov r9, r0
	ldr r4, [sp, #0x014]
	mov r5, r9
	orrs r4, r5
	str r4, [sp, #0x014]
	ldr r0, _0810BBD4 @ =0xFFFFB000
	mov r9, r0
_0810BB6C:
	adds r0, r3, #0x0
	mov r4, r12
	ands r0, r4
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r2, #0x08
	mov r5, r10
	ands r2, r5
	mov r4, sp
	ldrh r4, [r4, #0x14]
	strh r4, [r1, #0x00]
	strh r2, [r1, #0x02]
	mov r5, r9
	orrs r0, r5
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r3, r3, #0x04
	cmp r3, #0x00
	bne _0810BB6C
	ldr r2, _0810BBC8 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r0, r2, r3
	str r1, [r0, #0x00]
_0810BB9C:
	ldrh r1, [r6, #0x10]
	movs r4, #0x10
	ldsh r0, [r6, r4]
	cmp r0, #0x00
	ble _0810BBD8
	subs r0, r1, #0x6
	strh r0, [r6, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _0810BC00
	ldr r5, [sp, #0x00C]
	ldrh r0, [r5, #0x00]
	ldr r1, [sp, #0x010]
	strh r0, [r1, #0x00]
	ldr r2, [sp, #0x018]
	ldrh r1, [r2, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	add r0, r8
	strh r1, [r0, #0x00]
	movs r0, #0x00
	b _0810BBFE
_0810BBC8: .4byte 0x0300034C
_0810BBCC: .4byte 0x000001FF
_0810BBD0: .4byte 0xFFFF8000
_0810BBD4: .4byte 0xFFFFB000
_0810BBD8:
	ldr r3, [sp, #0x010]
	movs r4, #0x00
	ldsh r1, [r3, r4]
	ldr r5, [sp, #0x00C]
	movs r2, #0x00
	ldsh r0, [r5, r2]
	cmp r1, r0
	bne _0810BBFC
	movs r0, #0x80
	lsls r0, r0, #0x01
	add r0, r8
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r4, [sp, #0x018]
	movs r5, #0x00
	ldsh r0, [r4, r5]
	cmp r1, r0
	beq _0810BC00
_0810BBFC:
	movs r0, #0x3A
_0810BBFE:
	strh r0, [r6, #0x10]
_0810BC00:
	ldr r2, _0810BCA4 @ =0x03000FD8
	ldr r4, [r2, #0x00]
	ldrb r1, [r4, #0x0B]
	movs r0, #0x80
	ands r0, r1
	mov r10, r2
	cmp r0, #0x00
	beq _0810BC12
	b _0810BD68
_0810BC12:
	ldr r2, _0810BCA8 @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r0, r2, r1
	ldr r5, [r0, #0x00]
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r1, [r0, #0x00]
	movs r0, #0xFC
	ands r0, r1
	lsls r3, r0, #0x10
	cmp r3, #0x00
	bne _0810BC30
	b _0810BD28
_0810BC30:
	movs r2, #0xAC
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x3F
	ands r0, r1
	ldr r4, [sp, #0x004]
	lsls r4, r4, #0x0C
	mov r8, r4
	cmp r0, #0x20
	bne _0810BC6C
	movs r4, #0x00
	lsrs r3, r3, #0x12
	movs r2, #0x01
_0810BC4C:
	ldrh r0, [r6, #0x18]
	adds r0, #0x01
	strh r0, [r6, #0x18]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x05
	ble _0810BC5C
	strh r4, [r6, #0x18]
_0810BC5C:
	movs r0, #0x18
	ldsh r1, [r6, r0]
	adds r0, r3, #0x0
	asrs r0, r1
	eors r0, r2
	ands r0, r2
	cmp r0, #0x00
	bne _0810BC4C
_0810BC6C:
	ldrh r1, [r6, #0x18]
	mov r9, r1
	movs r2, #0x18
	ldsh r3, [r6, r2]
	cmp r3, #0x00
	blt _0810BD32
	adds r2, r5, #0x0
	movs r4, #0x00
	adds r5, #0x02
	mov r1, r10
	ldr r0, [r1, #0x00]
	movs r1, #0xAC
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x3F
	ands r0, r1
	cmp r0, #0x1F
	bhi _0810BC94
	movs r4, #0x01
_0810BC94:
	movs r0, #0x01
	ands r3, r0
	ldr r6, [sp, #0x008]
	subs r6, #0x08
	cmp r3, #0x00
	beq _0810BCAC
	lsls r0, r4, #0x01
	b _0810BCB0
_0810BCA4: .4byte 0x03000FD8
_0810BCA8: .4byte 0x0300034C
_0810BCAC:
	lsls r0, r4, #0x01
	negs r0, r0
_0810BCB0:
	adds r1, r6, r0
	movs r0, #0xFF
	ands r1, r0
	movs r0, #0x80
	lsls r0, r0, #0x08
	orrs r1, r0
	strh r1, [r2, #0x00]
	adds r0, r7, #0x0
	adds r0, #0x27
	ldr r2, _0810BD14 @ =0x000001FF
	adds r4, r2, #0x0
	ands r0, r4
	strh r0, [r5, #0x00]
	adds r5, #0x02
	mov r3, r9
	lsls r2, r3, #0x10
	asrs r3, r2, #0x10
	movs r0, #0x01
	ands r0, r3
	lsls r0, r0, #0x01
	adds r0, #0x95
	ldr r1, _0810BD18 @ =0xFFFFC000
	mov r9, r1
	mov r1, r9
	orrs r0, r1
	strh r0, [r5, #0x00]
	adds r5, #0x04
	movs r0, #0xFF
	ands r6, r0
	strh r6, [r5, #0x00]
	adds r5, #0x02
	adds r0, r7, #0x0
	adds r0, #0x19
	ands r0, r4
	movs r4, #0x80
	lsls r4, r4, #0x07
	adds r1, r4, #0x0
	orrs r0, r1
	strh r0, [r5, #0x00]
	adds r5, #0x02
	lsrs r2, r2, #0x1F
	adds r2, r3, r2
	asrs r2, r2, #0x01
	lsls r2, r2, #0x02
	adds r2, #0x89
	cmp r3, #0x03
	bgt _0810BD1C
	movs r0, #0xB0
	lsls r0, r0, #0x08
	b _0810BD20
_0810BD14: .4byte 0x000001FF
_0810BD18: .4byte 0xFFFFC000
_0810BD1C:
	movs r0, #0xC0
	lsls r0, r0, #0x08
_0810BD20:
	orrs r0, r2
	strh r0, [r5, #0x00]
	adds r5, #0x04
	b _0810BD32
_0810BD28:
	ldr r0, _0810BD78 @ =0x0000FFFF
	strh r0, [r6, #0x18]
	ldr r0, [sp, #0x004]
	lsls r0, r0, #0x0C
	mov r8, r0
_0810BD32:
	movs r0, #0xFF
	ldr r1, [sp, #0x008]
	ands r1, r0
	movs r2, #0x80
	lsls r2, r2, #0x07
	adds r0, r2, #0x0
	orrs r1, r0
	strh r1, [r5, #0x00]
	adds r5, #0x02
	ldr r4, _0810BD7C @ =0x000001FF
	adds r0, r4, #0x0
	ands r7, r0
	ldr r1, _0810BD80 @ =0xFFFFC000
	adds r0, r1, #0x0
	orrs r7, r0
	strh r7, [r5, #0x00]
	adds r5, #0x02
	movs r0, #0x6F
	mov r2, r8
	orrs r2, r0
	strh r2, [r5, #0x00]
	ldr r3, _0810BD84 @ =0x0300034C
	movs r4, #0x88
	lsls r4, r4, #0x04
	adds r1, r3, r4
	adds r0, r5, #0x4
	str r0, [r1, #0x00]
_0810BD68:
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810BD78: .4byte 0x0000FFFF
_0810BD7C: .4byte 0x000001FF
_0810BD80: .4byte 0xFFFFC000
_0810BD84: .4byte 0x0300034C
	thumb_func_start sub_810BD88
sub_810BD88:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	ldr r6, [r7, #0x08]
	adds r0, r6, #0x0
	adds r0, #0xEC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x01
	negs r0, r0
	movs r3, #0x0C
	str r3, [sp, #0x004]
	cmp r1, r0
	bne _0810BDB0
	movs r0, #0x0B
	str r0, [sp, #0x004]
_0810BDB0:
	movs r3, #0x12
	ldsh r1, [r7, r3]
	mov r8, r1
	movs r1, #0x14
	ldsh r0, [r7, r1]
	mov r9, r0
	adds r0, r6, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810BDDA
	ldr r0, _0810BE00 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0810BDDA
	b _0810BFD2
_0810BDDA:
	movs r3, #0x16
	ldsh r0, [r7, r3]
	cmp r0, #0x01
	bne _0810BE04
	adds r0, r6, #0x0
	adds r0, #0xFC
	movs r1, #0x00
	ldsh r4, [r0, r1]
	adds r0, #0x02
	movs r3, #0x00
	ldsh r2, [r0, r3]
	str r2, [sp, #0x008]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r6, r1
	movs r3, #0x00
	ldsh r2, [r0, r3]
	b _0810BE1E
	.byte 0x00, 0x00
_0810BE00: .4byte 0x03000FD8
_0810BE04:
	cmp r0, #0x02
	bne _0810BE1E
	adds r0, r6, #0x0
	adds r0, #0xF6
	movs r1, #0x00
	ldsh r4, [r0, r1]
	adds r0, #0x02
	movs r3, #0x00
	ldsh r2, [r0, r3]
	str r2, [sp, #0x008]
	adds r0, #0x02
	movs r1, #0x00
	ldsh r2, [r0, r1]
_0810BE1E:
	cmp r2, r4
	beq _0810BE52
	adds r0, r2, #0x0
	bl sub_8083F88
	adds r5, r0, #0x0
	adds r0, r4, #0x0
	bl sub_8083F88
	adds r1, r0, #0x0
	mov r2, r8
	adds r2, #0x15
	mov r4, r9
	adds r4, #0x04
	movs r3, #0x10
	ldsh r0, [r7, r3]
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r3, r4, #0x0
	bl sub_810A240
	str r4, [sp, #0x00C]
	mov r0, r8
	adds r0, #0x29
	str r0, [sp, #0x010]
	b _0810BEB2
_0810BE52:
	adds r0, r4, #0x0
	bl sub_8083F88
	mov r1, r9
	adds r1, #0x04
	adds r5, r0, #0x0
	mov r3, r8
	adds r3, #0x15
	movs r4, #0xFF
	ands r4, r1
	ldr r0, _0810BEE4 @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r0, r0, r2
	ldr r2, [r0, #0x00]
	str r1, [sp, #0x00C]
	mov r0, r8
	adds r0, #0x29
	str r0, [sp, #0x010]
	movs r1, #0x0F
	mov r10, r1
	ldr r0, _0810BEE8 @ =0x000001FF
	mov r12, r0
	ldr r1, _0810BEEC @ =0xFFFF8000
	adds r0, r1, #0x0
	orrs r4, r0
_0810BE86:
	adds r0, r5, #0x0
	mov r1, r10
	ands r0, r1
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r3, #0x08
	mov r1, r12
	ands r3, r1
	strh r4, [r2, #0x00]
	strh r3, [r2, #0x02]
	ldr r1, _0810BEF0 @ =0xFFFFB000
	orrs r0, r1
	strh r0, [r2, #0x04]
	adds r2, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810BE86
	ldr r0, _0810BEE4 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r0, r0, r3
	str r2, [r0, #0x00]
_0810BEB2:
	ldrh r1, [r7, #0x10]
	movs r2, #0x10
	ldsh r0, [r7, r2]
	cmp r0, #0x00
	ble _0810BEF4
	subs r0, r1, #0x6
	strh r0, [r7, #0x10]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _0810BF22
	adds r0, r6, #0x0
	adds r0, #0xF6
	ldrh r0, [r0, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xFA
	strh r0, [r1, #0x00]
	adds r0, r6, #0x0
	adds r0, #0xFC
	ldrh r1, [r0, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r0, r6, r3
	strh r1, [r0, #0x00]
	movs r0, #0x00
	b _0810BF20
_0810BEE4: .4byte 0x0300034C
_0810BEE8: .4byte 0x000001FF
_0810BEEC: .4byte 0xFFFF8000
_0810BEF0: .4byte 0xFFFFB000
_0810BEF4:
	adds r0, r6, #0x0
	adds r0, #0xFA
	adds r2, r6, #0x0
	adds r2, #0xF6
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r3, #0x00
	ldsh r0, [r2, r3]
	cmp r1, r0
	bne _0810BF1E
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r6, r1
	adds r1, r6, #0x0
	adds r1, #0xFC
	movs r3, #0x00
	ldsh r2, [r0, r3]
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r2, r0
	beq _0810BF22
_0810BF1E:
	movs r0, #0x3A
_0810BF20:
	strh r0, [r7, #0x10]
_0810BF22:
	ldr r0, [sp, #0x008]
	bl sub_8083F88
	ldr r1, [sp, #0x008]
	cmp r1, #0x63
	bgt _0810BF3C
	ldr r1, [sp, #0x010]
	ldr r2, [sp, #0x008]
	cmp r2, #0x09
	bgt _0810BF40
	mov r1, r8
	adds r1, #0x21
	b _0810BF40
_0810BF3C:
	mov r1, r8
	adds r1, #0x31
_0810BF40:
	adds r5, r0, #0x0
	adds r3, r1, #0x0
	movs r6, #0xFF
	ldr r0, [sp, #0x00C]
	ands r6, r0
	ldr r0, _0810BFE4 @ =0x0300034C
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r1, r0, r2
	ldr r2, [r1, #0x00]
	ldr r1, _0810BFE8 @ =0x03000FD8
	mov r12, r1
	mov r10, r0
	movs r7, #0x0F
	ldr r4, _0810BFEC @ =0x000001FF
	ldr r1, _0810BFF0 @ =0xFFFF8000
	adds r0, r1, #0x0
	orrs r6, r0
	ldr r0, _0810BFF4 @ =0xFFFFB000
	adds r1, r0, #0x0
_0810BF68:
	adds r0, r5, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r3, #0x08
	ands r3, r4
	strh r6, [r2, #0x00]
	strh r3, [r2, #0x02]
	orrs r0, r1
	strh r0, [r2, #0x04]
	adds r2, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810BF68
	movs r3, #0x88
	lsls r3, r3, #0x04
	add r3, r10
	str r2, [r3, #0x00]
	mov r1, r12
	ldr r0, [r1, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810BFD2
	movs r0, #0xFF
	mov r1, r9
	ands r1, r0
	mov r9, r1
	movs r1, #0x80
	lsls r1, r1, #0x07
	adds r0, r1, #0x0
	mov r1, r9
	orrs r1, r0
	strh r1, [r2, #0x00]
	ldr r1, _0810BFEC @ =0x000001FF
	adds r0, r1, #0x0
	mov r1, r8
	ands r1, r0
	mov r8, r1
	ldr r1, _0810BFF8 @ =0xFFFFC000
	adds r0, r1, #0x0
	mov r1, r8
	orrs r1, r0
	strh r1, [r2, #0x02]
	adds r2, #0x04
	ldr r1, [sp, #0x004]
	lsls r0, r1, #0x0C
	movs r1, #0x6F
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x04
	str r2, [r3, #0x00]
_0810BFD2:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810BFE4: .4byte 0x0300034C
_0810BFE8: .4byte 0x03000FD8
_0810BFEC: .4byte 0x000001FF
_0810BFF0: .4byte 0xFFFF8000
_0810BFF4: .4byte 0xFFFFB000
_0810BFF8: .4byte 0xFFFFC000
	thumb_func_start sub_810BFFC
sub_810BFFC:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _0810C054 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x0A]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	bls _0810C04E
	adds r0, r4, #0x0
	bl sub_810B99C
	ldrh r3, [r4, #0x14]
	movs r1, #0x14
	ldsh r0, [r4, r1]
	cmp r0, #0x88
	ble _0810C046
	subs r0, r3, #0x4
	strh r0, [r4, #0x14]
	ldr r2, [r4, #0x08]
	cmp r2, #0x00
	beq _0810C03E
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810C03E
	ldr r1, [r2, #0x10]
	adds r0, r3, #0x0
	adds r0, #0x14
	strh r0, [r1, #0x02]
_0810C03E:
	movs r1, #0x14
	ldsh r0, [r4, r1]
	cmp r0, #0x88
	bgt _0810C04E
_0810C046:
	movs r0, #0x88
	strh r0, [r4, #0x14]
	ldr r0, _0810C058 @ =0x0810B99D
	str r0, [r4, #0x04]
_0810C04E:
	pop {r4}
	pop {r0}
	bx r0
_0810C054: .4byte 0x03000FD8
_0810C058: .4byte sub_810B99C
	thumb_func_start sub_810C05C
sub_810C05C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_810B99C
	ldrh r3, [r4, #0x14]
	movs r1, #0x14
	ldsh r0, [r4, r1]
	cmp r0, #0x9F
	bgt _0810C096
	adds r0, r3, #0x4
	strh r0, [r4, #0x14]
	ldr r2, [r4, #0x08]
	cmp r2, #0x00
	beq _0810C08E
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810C08E
	ldr r1, [r2, #0x10]
	adds r0, r3, #0x0
	adds r0, #0x1C
	strh r0, [r1, #0x02]
_0810C08E:
	movs r1, #0x14
	ldsh r0, [r4, r1]
	cmp r0, #0x9F
	ble _0810C0C2
_0810C096:
	ldr r0, _0810C0B0 @ =0x03000FD8
	ldr r3, [r0, #0x00]
	movs r0, #0x9F
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r0, [r2, #0x00]
	ldr r1, [r4, #0x08]
	ldr r0, [r0, #0x08]
	cmp r1, r0
	bne _0810C0B4
	movs r0, #0x00
	str r0, [r2, #0x00]
	b _0810C0BE
_0810C0B0: .4byte 0x03000FD8
_0810C0B4:
	movs r0, #0xA0
	lsls r0, r0, #0x02
	adds r1, r3, r0
	movs r0, #0x00
	str r0, [r1, #0x00]
_0810C0BE:
	movs r0, #0x00
	str r0, [r4, #0x04]
_0810C0C2:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_810C0C8
sub_810C0C8:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	mov r9, r0
	ldr r6, _0810C0F8 @ =0x03000FD8
	ldr r2, [r6, #0x00]
	lsls r5, r0, #0x02
	ldrb r1, [r2, #0x0B]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810C0E6
	b _0810C2A0
_0810C0E6:
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r2, r1
	adds r0, r0, r5
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C0FC
	adds r7, r4, #0x0
	b _0810C118
_0810C0F8: .4byte 0x03000FD8
_0810C0FC:
	adds r0, r2, #0x0
	adds r0, #0x48
	ldr r1, _0810C134 @ =0x0810C399
	bl sub_807FFD8
	str r4, [r0, #0x08]
	strh r4, [r0, #0x16]
	ldr r1, [r6, #0x00]
	movs r2, #0xA1
	lsls r2, r2, #0x02
	adds r1, r1, r2
	adds r1, r1, r5
	str r0, [r1, #0x00]
	adds r7, r0, #0x0
_0810C118:
	cmp r7, #0x00
	bne _0810C11E
	b _0810C2A0
_0810C11E:
	ldr r0, _0810C138 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldr r0, _0810C13C @ =0x000002F9
	adds r3, r2, r0
	ldrb r0, [r3, #0x00]
	cmp r0, #0x00
	bne _0810C140
	mov r0, r9
	bl sub_810C9A4
	b _0810C2A0
_0810C134: .4byte sub_810C398
_0810C138: .4byte 0x03000FD8
_0810C13C: .4byte 0x000002F9
_0810C140:
	mov r0, r9
	lsls r1, r0, #0x02
	adds r0, r2, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r6, [r0, #0x00]
	ldrb r3, [r3, #0x00]
	mov r8, r3
	cmp r3, #0x02
	bne _0810C16C
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r1
	movs r5, #0x19
	cmp r0, #0x00
	beq _0810C182
	movs r5, #0x1D
	b _0810C182
_0810C16C:
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r1
	movs r5, #0x17
	cmp r0, #0x00
	beq _0810C182
	movs r5, #0x1B
_0810C182:
	cmp r5, #0x03
	ble _0810C18E
	movs r0, #0x20
	mov r3, r8
	orrs r3, r0
	mov r8, r3
_0810C18E:
	subs r1, r5, #0x1
	adds r0, r6, #0x0
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	subs r5, r1, r0
	ldrh r0, [r7, #0x16]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x11
	movs r1, #0x1F
	ands r0, r1
	cmp r0, r8
	beq _0810C2A0
	ldr r0, [r7, #0x08]
	cmp r0, #0x00
	beq _0810C1B2
	adds r4, r0, #0x0
	b _0810C1C2
_0810C1B2:
	ldr r0, _0810C274 @ =0x00007001
	movs r1, #0x00
	movs r2, #0x02
	movs r3, #0x01
	bl sub_8084338
	adds r4, r0, #0x0
	str r4, [r7, #0x08]
_0810C1C2:
	movs r2, #0x01
	negs r2, r2
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	adds r0, r6, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810C1E0
	adds r0, #0xFF
_0810C1E0:
	asrs r0, r0, #0x08
	subs r0, #0x0E
	strh r0, [r4, #0x00]
	adds r0, r6, #0x0
	adds r0, #0xDC
	adds r1, r6, #0x0
	adds r1, #0xE0
	ldr r2, [r0, #0x00]
	ldr r0, [r1, #0x00]
	subs r0, r2, r0
	cmp r0, #0x00
	bge _0810C1FA
	adds r0, #0xFF
_0810C1FA:
	asrs r0, r0, #0x08
	subs r0, #0x34
	strh r0, [r4, #0x02]
	ldrb r1, [r4, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x31
	negs r1, r1
	ands r0, r1
	movs r2, #0x10
	orrs r0, r2
	movs r5, #0x0D
	negs r5, r5
	ands r0, r5
	movs r3, #0x04
	orrs r0, r3
	adds r1, #0x2D
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r4, #0x1F]
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _0810C244
	ldrb r1, [r4, #0x11]
	adds r0, r5, #0x0
	ands r0, r1
	orrs r0, r3
	strb r0, [r4, #0x11]
_0810C244:
	ldrh r1, [r7, #0x16]
	lsls r1, r1, #0x10
	asrs r1, r1, #0x11
	movs r0, #0x0F
	ands r1, r0
	ldr r0, _0810C278 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r3, _0810C27C @ =0x000002F9
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	cmp r1, r0
	bne _0810C284
	movs r0, #0x04
	ldsh r1, [r4, r0]
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	bne _0810C28C
	adds r0, r4, #0x0
	bl sub_807BC90
	ldr r0, _0810C280 @ =0x0810C2B5
	b _0810C294
	.byte 0x00, 0x00
_0810C274: .4byte 0x00007001
_0810C278: .4byte 0x03000FD8
_0810C27C: .4byte 0x000002F9
_0810C280: .4byte sub_810C2B4
_0810C284:
	movs r0, #0x80
	lsls r0, r0, #0x03
	strh r0, [r4, #0x06]
	strh r0, [r4, #0x04]
_0810C28C:
	ldrb r0, [r4, #0x12]
	orrs r0, r2
	strb r0, [r4, #0x12]
	ldr r0, _0810C2B0 @ =0x0810C399
_0810C294:
	str r0, [r7, #0x04]
	mov r1, r8
	lsls r0, r1, #0x01
	mov r2, r9
	orrs r0, r2
	strh r0, [r7, #0x16]
_0810C2A0:
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810C2B0: .4byte sub_810C398
	thumb_func_start sub_810C2B4
sub_810C2B4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r5, r0, #0x0
	ldrh r0, [r5, #0x16]
	movs r1, #0x01
	mov r12, r1
	mov r3, r12
	ands r3, r0
	ldr r2, _0810C2F8 @ =0x03000FD8
	ldr r4, [r2, #0x00]
	ldrb r1, [r4, #0x0B]
	movs r0, #0x80
	ands r0, r1
	adds r7, r2, #0x0
	cmp r0, #0x00
	beq _0810C2FC
	lsls r5, r3, #0x02
	movs r2, #0xA1
	lsls r2, r2, #0x02
	adds r0, r4, r2
	adds r0, r0, r5
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C38E
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r7, #0x00]
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	b _0810C386
	.byte 0x00, 0x00
_0810C2F8: .4byte 0x03000FD8
_0810C2FC:
	lsls r1, r3, #0x02
	movs r2, #0xA1
	lsls r2, r2, #0x02
	adds r0, r4, r2
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsls r3, r3, #0x10
	mov r8, r3
	cmp r0, #0x00
	beq _0810C38E
	adds r0, r4, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r6, [r0, #0x00]
	ldr r3, [r5, #0x08]
	ldr r1, _0810C340 @ =0x000002BF
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	mov r0, r12
	ands r0, r1
	cmp r0, #0x00
	beq _0810C33A
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _0810C344
_0810C33A:
	movs r2, #0x01
	b _0810C346
	.byte 0x00, 0x00
_0810C340: .4byte 0x000002BF
_0810C344:
	movs r2, #0x00
_0810C346:
	lsls r2, r2, #0x02
	ldrb r1, [r3, #0x11]
	movs r0, #0x0D
	negs r0, r0
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x11]
	adds r0, r6, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810C38E
	mov r0, r8
	asrs r1, r0, #0x10
	ldr r0, [r7, #0x00]
	lsls r5, r1, #0x02
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	adds r0, r0, r5
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C38E
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r7, #0x00]
	movs r2, #0xA1
	lsls r2, r2, #0x02
	adds r0, r0, r2
_0810C386:
	adds r0, r0, r5
	movs r1, #0x00
	str r1, [r0, #0x00]
	str r1, [r4, #0x04]
_0810C38E:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_810C398
sub_810C398:
	push {r4, r5, r6, lr}
	adds r3, r0, #0x0
	ldr r6, _0810C3D8 @ =0x03000FD8
	ldr r2, [r6, #0x00]
	ldrb r1, [r2, #0x0B]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0810C3DC
	ldrh r0, [r3, #0x16]
	movs r1, #0x01
	ands r1, r0
	lsls r5, r1, #0x02
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r2, r1
	adds r0, r0, r5
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C40A
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r6, #0x00]
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	adds r0, r0, r5
	movs r1, #0x00
	str r1, [r0, #0x00]
	str r1, [r4, #0x04]
	b _0810C40A
_0810C3D8: .4byte 0x03000FD8
_0810C3DC:
	ldr r2, [r3, #0x08]
	ldrh r0, [r2, #0x06]
	subs r0, #0x40
	strh r0, [r2, #0x06]
	strh r0, [r2, #0x04]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x01
	cmp r0, r1
	bgt _0810C404
	strh r1, [r2, #0x06]
	strh r1, [r2, #0x04]
	ldrb r0, [r2, #0x12]
	movs r1, #0x11
	negs r1, r1
	ands r1, r0
	strb r1, [r2, #0x12]
	ldr r0, _0810C410 @ =0x0810C2B5
	str r0, [r3, #0x04]
_0810C404:
	adds r0, r2, #0x0
	bl sub_807BC90
_0810C40A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0810C410: .4byte sub_810C2B4
	thumb_func_start sub_810C414
sub_810C414:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	str r0, [sp, #0x000]
	adds r6, r1, #0x0
	ldr r0, [r0, #0x34]
	mov r8, r0
	ldr r1, _0810C494 @ =0x03000FD8
	mov r9, r1
	ldr r7, _0810C498 @ =0x0300034C
	ldr r0, [r1, #0x00]
	adds r2, r0, #0x0
	adds r2, #0x58
	movs r3, #0x06
	movs r4, #0x07
_0810C438:
	ldr r5, [r2, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	ldr r5, [r2, #0x04]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	ldr r5, [r2, #0x08]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	ldr r5, [r2, #0x0C]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	adds r2, #0x10
	subs r4, #0x04
	cmp r4, #0x00
	bge _0810C438
	cmp r6, #0x03
	bne _0810C4B0
	mov r2, r8
	cmp r2, #0x00
	bne _0810C49C
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810C48A
	b _0810C936
_0810C48A:
	ldr r0, [sp, #0x000]
	bl sub_808761C
	b _0810C932
	.byte 0x00, 0x00
_0810C494: .4byte 0x03000FD8
_0810C498: .4byte 0x0300034C
_0810C49C:
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _0810C4AC
	b _0810C936
_0810C4AC:
	movs r0, #0x00
	b _0810C934
_0810C4B0:
	cmp r6, #0x01
	bne _0810C53E
	ldr r2, [sp, #0x000]
	adds r2, #0x08
	cmp r8, r2
	bne _0810C4D0
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0810C4D0
	movs r1, #0x00
	mov r8, r1
	b _0810C936
_0810C4D0:
	mov r0, r8
	cmp r0, #0x00
	bne _0810C4EA
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810C4E6
	b _0810C936
_0810C4E6:
	mov r8, r2
	b _0810C936
_0810C4EA:
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0xF0
	ands r0, r1
	cmp r0, #0x00
	bne _0810C4FA
	b _0810C936
_0810C4FA:
	mov r2, r9
	ldr r1, [r2, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _0810C524
	subs r0, #0x04
	ldr r0, [r0, #0x00]
	adds r0, #0x08
	cmp r8, r0
	bne _0810C524
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810C522
	b _0810C936
_0810C522:
	b _0810C922
_0810C524:
	mov r1, r9
	ldr r0, [r1, #0x00]
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810C53C
	b _0810C936
_0810C53C:
	b _0810C922
_0810C53E:
	cmp r6, #0x81
	bne _0810C564
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0810C556
	movs r2, #0x00
	mov r8, r2
	b _0810C936
_0810C556:
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810C560
	b _0810C936
_0810C560:
	ldr r0, [sp, #0x000]
	b _0810C932
_0810C564:
	mov r1, r8
	cmp r1, #0x00
	bne _0810C588
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _0810C57A
	b _0810C936
_0810C57A:
	mov r2, r9
	ldr r0, [r2, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	b _0810C934
_0810C588:
	mov r2, r8
	ldr r0, [r2, #0x38]
	cmp r0, #0x00
	bge _0810C592
	adds r0, #0xFF
_0810C592:
	asrs r0, r0, #0x08
	mov r2, r8
	ldr r1, [r2, #0x28]
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	str r0, [sp, #0x004]
	mov r0, r8
	ldr r1, [r0, #0x3C]
	cmp r1, #0x00
	bge _0810C5AE
	adds r1, #0xFF
_0810C5AE:
	asrs r1, r1, #0x08
	movs r0, #0x05
	ldsb r0, [r2, r0]
	adds r1, r1, r0
	str r1, [sp, #0x008]
	movs r1, #0x00
	str r1, [sp, #0x014]
	ldr r2, _0810C660 @ =0x7FFFFFFF
	mov r10, r2
	movs r0, #0x00
	str r0, [sp, #0x010]
	str r1, [sp, #0x00C]
	adds r0, r7, #0x0
	adds r0, #0x42
	ldrh r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0810C6A0
	movs r7, #0x00
	ldr r1, _0810C664 @ =0x0819832C
	ldr r0, _0810C668 @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
_0810C5DE:
	ldr r0, _0810C66C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	lsls r1, r7, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r4, #0x06
	ands r4, r0
	cmp r4, #0x06
	beq _0810C692
	ldr r0, [r5, #0x44]
	cmp r0, #0x00
	bge _0810C600
	adds r0, #0xFF
_0810C600:
	asrs r0, r0, #0x08
	ldr r2, [sp, #0x008]
	subs r0, r2, r0
	adds r1, r5, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x05
	ldsb r1, [r2, r1]
	subs r3, r0, r1
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _0810C61A
	adds r0, #0xFF
_0810C61A:
	asrs r0, r0, #0x08
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x004]
	subs r2, r0, r1
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810C692
	cmp r4, #0x04
	bne _0810C692
	adds r6, r3, #0x0
	muls r6, r3
	adds r0, r2, #0x0
	muls r0, r2
	adds r0, r6, r0
	cmp r3, #0x00
	ble _0810C674
	ldr r1, _0810C670 @ =0x03001038
	ldr r2, [r1, #0x00]
	add r2, r9
	adds r1, r3, #0x0
	bl _call_via_r2
	cmp r10, r0
	ble _0810C692
	mov r10, r0
	str r5, [sp, #0x00C]
	b _0810C692
	.byte 0x00, 0x00
_0810C660: .4byte 0x7FFFFFFF
_0810C664: .4byte 0x0819832C
_0810C668: .4byte 0x08198220
_0810C66C: .4byte 0x03000FD8
_0810C670: .4byte 0x03001038
_0810C674:
	ldr r2, _0810C69C @ =0x03001038
	ldr r1, [r2, #0x00]
	mov r2, r9
	adds r4, r1, r2
	bl _call_via_r1
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	bl _call_via_r4
	ldr r1, [sp, #0x014]
	cmp r0, r1
	ble _0810C692
	str r0, [sp, #0x014]
	str r5, [sp, #0x010]
_0810C692:
	adds r7, #0x01
	cmp r7, #0x07
	ble _0810C5DE
	b _0810C91C
	.byte 0x00, 0x00
_0810C69C: .4byte 0x03001038
_0810C6A0:
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0810C770
	movs r7, #0x00
	ldr r1, _0810C734 @ =0x0819832C
	ldr r0, _0810C738 @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
_0810C6B2:
	ldr r0, _0810C73C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	lsls r1, r7, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r4, #0x06
	ands r4, r0
	cmp r4, #0x06
	beq _0810C762
	ldr r0, [r5, #0x44]
	cmp r0, #0x00
	bge _0810C6D4
	adds r0, #0xFF
_0810C6D4:
	asrs r0, r0, #0x08
	adds r1, r5, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x05
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x008]
	subs r3, r0, r1
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _0810C6EE
	adds r0, #0xFF
_0810C6EE:
	asrs r0, r0, #0x08
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x004]
	subs r2, r0, r1
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810C762
	cmp r4, #0x04
	bne _0810C762
	adds r6, r3, #0x0
	muls r6, r3
	adds r0, r2, #0x0
	muls r0, r2
	adds r0, r6, r0
	cmp r3, #0x00
	ble _0810C744
	ldr r1, _0810C740 @ =0x03001038
	ldr r2, [r1, #0x00]
	add r2, r9
	adds r1, r3, #0x0
	bl _call_via_r2
	cmp r10, r0
	ble _0810C762
	mov r10, r0
	str r5, [sp, #0x00C]
	b _0810C762
	.byte 0x00, 0x00
_0810C734: .4byte 0x0819832C
_0810C738: .4byte 0x08198220
_0810C73C: .4byte 0x03000FD8
_0810C740: .4byte 0x03001038
_0810C744:
	ldr r2, _0810C76C @ =0x03001038
	ldr r1, [r2, #0x00]
	mov r2, r9
	adds r4, r1, r2
	bl _call_via_r1
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	bl _call_via_r4
	ldr r1, [sp, #0x014]
	cmp r0, r1
	ble _0810C762
	str r0, [sp, #0x014]
	str r5, [sp, #0x010]
_0810C762:
	adds r7, #0x01
	cmp r7, #0x07
	ble _0810C6B2
	b _0810C91C
	.byte 0x00, 0x00
_0810C76C: .4byte 0x03001038
_0810C770:
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _0810C854
	mov r2, r9
	ldr r0, [r2, #0x00]
	movs r1, #0xDE
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r8, r0
	bne _0810C78E
	movs r2, #0x00
	mov r8, r2
	b _0810C91C
_0810C78E:
	movs r7, #0x00
	ldr r1, _0810C818 @ =0x0819832C
	ldr r0, _0810C81C @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
_0810C798:
	ldr r0, _0810C820 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	lsls r1, r7, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r4, #0x06
	ands r4, r0
	cmp r4, #0x06
	beq _0810C846
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _0810C7BA
	adds r0, #0xFF
_0810C7BA:
	asrs r0, r0, #0x08
	ldr r1, [sp, #0x004]
	subs r0, r1, r0
	adds r1, r5, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x04
	ldsb r1, [r2, r1]
	subs r3, r0, r1
	ldr r0, [r5, #0x44]
	cmp r0, #0x00
	bge _0810C7D4
	adds r0, #0xFF
_0810C7D4:
	asrs r0, r0, #0x08
	movs r1, #0x05
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x008]
	subs r2, r0, r1
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810C846
	cmp r4, #0x04
	bne _0810C846
	adds r6, r3, #0x0
	muls r6, r3
	adds r0, r2, #0x0
	muls r0, r2
	adds r0, r6, r0
	cmp r3, #0x00
	ble _0810C828
	ldr r1, _0810C824 @ =0x03001038
	ldr r2, [r1, #0x00]
	add r2, r9
	adds r1, r3, #0x0
	bl _call_via_r2
	cmp r10, r0
	ble _0810C846
	mov r10, r0
	str r5, [sp, #0x00C]
	b _0810C846
_0810C818: .4byte 0x0819832C
_0810C81C: .4byte 0x08198220
_0810C820: .4byte 0x03000FD8
_0810C824: .4byte 0x03001038
_0810C828:
	ldr r2, _0810C850 @ =0x03001038
	ldr r1, [r2, #0x00]
	mov r2, r9
	adds r4, r1, r2
	bl _call_via_r1
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	bl _call_via_r4
	ldr r1, [sp, #0x014]
	cmp r0, r1
	ble _0810C846
	str r0, [sp, #0x014]
	str r5, [sp, #0x010]
_0810C846:
	adds r7, #0x01
	cmp r7, #0x07
	ble _0810C798
	b _0810C91C
	.byte 0x00, 0x00
_0810C850: .4byte 0x03001038
_0810C854:
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _0810C91C
	movs r7, #0x00
	ldr r1, _0810C8E8 @ =0x0819832C
	ldr r0, _0810C8EC @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
_0810C866:
	ldr r0, _0810C8F0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	lsls r1, r7, #0x02
	adds r0, #0x58
	adds r0, r0, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r4, #0x06
	ands r4, r0
	cmp r4, #0x06
	beq _0810C916
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _0810C888
	adds r0, #0xFF
_0810C888:
	asrs r0, r0, #0x08
	adds r1, r5, #0x0
	adds r1, #0xE4
	ldr r2, [r1, #0x00]
	movs r1, #0x04
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x004]
	subs r3, r0, r1
	ldr r0, [r5, #0x44]
	cmp r0, #0x00
	bge _0810C8A2
	adds r0, #0xFF
_0810C8A2:
	asrs r0, r0, #0x08
	movs r1, #0x05
	ldsb r1, [r2, r1]
	adds r0, r0, r1
	ldr r1, [sp, #0x008]
	subs r2, r0, r1
	movs r1, #0x88
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0810C916
	cmp r4, #0x04
	bne _0810C916
	adds r6, r3, #0x0
	muls r6, r3
	adds r0, r2, #0x0
	muls r0, r2
	adds r0, r6, r0
	cmp r3, #0x00
	ble _0810C8F8
	ldr r1, _0810C8F4 @ =0x03001038
	ldr r2, [r1, #0x00]
	add r2, r9
	adds r1, r3, #0x0
	bl _call_via_r2
	cmp r10, r0
	ble _0810C916
	mov r10, r0
	str r5, [sp, #0x00C]
	b _0810C916
	.byte 0x00, 0x00
_0810C8E8: .4byte 0x0819832C
_0810C8EC: .4byte 0x08198220
_0810C8F0: .4byte 0x03000FD8
_0810C8F4: .4byte 0x03001038
_0810C8F8:
	ldr r2, _0810C928 @ =0x03001038
	ldr r1, [r2, #0x00]
	mov r2, r9
	adds r4, r1, r2
	bl _call_via_r1
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	bl _call_via_r4
	ldr r1, [sp, #0x014]
	cmp r0, r1
	ble _0810C916
	str r0, [sp, #0x014]
	str r5, [sp, #0x010]
_0810C916:
	adds r7, #0x01
	cmp r7, #0x07
	ble _0810C866
_0810C91C:
	ldr r2, [sp, #0x00C]
	cmp r2, #0x00
	beq _0810C92C
_0810C922:
	adds r2, #0x08
	mov r8, r2
	b _0810C936
_0810C928: .4byte 0x03001038
_0810C92C:
	ldr r0, [sp, #0x010]
	cmp r0, #0x00
	beq _0810C936
_0810C932:
	adds r0, #0x08
_0810C934:
	mov r8, r0
_0810C936:
	mov r1, r8
	ldr r2, [sp, #0x000]
	str r1, [r2, #0x34]
	movs r0, #0x01
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_810C950
sub_810C950:
	push {r4, r5, lr}
	ldr r5, _0810C9A0 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C976
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r5, #0x00]
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0x00
	str r1, [r0, #0x00]
	str r1, [r4, #0x04]
_0810C976:
	ldr r0, [r5, #0x00]
	movs r1, #0xA2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r4, [r0, #0x00]
	cmp r4, #0x00
	beq _0810C998
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r5, #0x00]
	movs r1, #0xA2
	lsls r1, r1, #0x02
	adds r0, r0, r1
	movs r1, #0x00
	str r1, [r0, #0x00]
	str r1, [r4, #0x04]
_0810C998:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810C9A0: .4byte 0x03000FD8
	thumb_func_start sub_810C9A4
sub_810C9A4:
	push {r4, r5, r6, lr}
	ldr r6, _0810C9D8 @ =0x03000FD8
	ldr r1, [r6, #0x00]
	lsls r5, r0, #0x02
	movs r0, #0xA1
	lsls r0, r0, #0x02
	adds r1, r1, r0
	adds r1, r1, r5
	ldr r4, [r1, #0x00]
	cmp r4, #0x00
	beq _0810C9D0
	ldr r0, [r4, #0x08]
	bl sub_807FB34
	ldr r0, [r6, #0x00]
	movs r1, #0xA1
	lsls r1, r1, #0x02
	adds r0, r0, r1
	adds r0, r0, r5
	movs r1, #0x00
	str r1, [r0, #0x00]
	str r1, [r4, #0x04]
_0810C9D0:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810C9D8: .4byte 0x03000FD8
	.byte 0x70, 0xB5, 0x03, 0x1C, 0x04, 0x4E, 0x32, 0x68, 0xD1, 0x7A, 0x08, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x04, 0xD0, 0x00, 0x20, 0x1B, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0x9D, 0x00, 0xA1, 0x21
	.byte 0x89, 0x00, 0x50, 0x18, 0x40, 0x19, 0x04, 0x68, 0x00, 0x2C, 0x0F, 0xD1, 0x10, 0x1C, 0x48, 0x30
	.byte 0x05, 0x49, 0x73, 0xF7, 0xE3, 0xFA, 0x84, 0x60, 0xC4, 0x82, 0x31, 0x68, 0xA1, 0x22, 0x92, 0x00
	.byte 0x89, 0x18, 0x49, 0x19, 0x08, 0x60, 0x02, 0xE0, 0x99, 0xC3, 0x10, 0x08, 0x20, 0x1C, 0x70, 0xBC
	.byte 0x02, 0xBC, 0x08, 0x47
	thumb_func_start sub_810CA30
sub_810CA30:
	push {lr}
	ldr r0, _0810CA50 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _0810CA54
	movs r0, #0x00
	bl sub_810C0C8
	b _0810CA5A
	.byte 0x00, 0x00
_0810CA50: .4byte 0x03000FD8
_0810CA54:
	movs r0, #0x00
	bl sub_810C9A4
_0810CA5A:
	ldr r0, _0810CA7C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810CA86
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _0810CA80
	movs r0, #0x01
	bl sub_810C0C8
	b _0810CA86
	.byte 0x00, 0x00
_0810CA7C: .4byte 0x03000FD8
_0810CA80:
	movs r0, #0x01
	bl sub_810C9A4
_0810CA86:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810CA8C
sub_810CA8C:
	push {lr}
	ldr r1, _0810CAA0 @ =0x03000FD8
	ldr r1, [r1, #0x00]
	ldr r2, _0810CAA4 @ =0x000002F9
	adds r1, r1, r2
	strb r0, [r1, #0x00]
	bl sub_810CA30
	pop {r0}
	bx r0
_0810CAA0: .4byte 0x03000FD8
_0810CAA4: .4byte 0x000002F9
	.byte 0x00, 0xB5, 0x07, 0x49, 0x09, 0x68, 0x80, 0x00, 0x9F, 0x22, 0x92, 0x00, 0x89, 0x18, 0x09, 0x18
	.byte 0x09, 0x68, 0x00, 0x29, 0x01, 0xD0, 0x03, 0x48, 0x48, 0x60, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	.byte 0xD8, 0x0F, 0x00, 0x03, 0x5D, 0xC0, 0x10, 0x08
	thumb_func_start sub_810CAD0
sub_810CAD0:
	push {lr}
	ldr r2, _0810CAFC @ =0x03000FD8
	ldr r0, [r2, #0x00]
	movs r1, #0x9F
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _0810CAE6
	ldr r0, _0810CB00 @ =0x0810C05D
	str r0, [r1, #0x04]
_0810CAE6:
	ldr r0, [r2, #0x00]
	movs r1, #0xA0
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _0810CAF8
	ldr r0, _0810CB00 @ =0x0810C05D
	str r0, [r1, #0x04]
_0810CAF8:
	pop {r0}
	bx r0
_0810CAFC: .4byte 0x03000FD8
_0810CB00: .4byte sub_810C05C
	thumb_func_start sub_810CB04
sub_810CB04:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	ldr r1, _0810CB5C @ =0x03000FD8
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x02
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r1, r2, r3
	adds r1, r1, r0
	ldr r5, [r1, #0x00]
	cmp r5, #0x00
	beq _0810CB78
	movs r1, #0x16
	ldsh r0, [r5, r1]
	cmp r0, r4
	beq _0810CB78
	movs r3, #0x00
	strh r4, [r5, #0x16]
	movs r1, #0xF8
	lsls r1, r1, #0x01
	adds r0, r2, r1
	lsls r1, r4, #0x01
	adds r1, r1, r4
	lsls r1, r1, #0x08
	movs r2, #0xC4
	lsls r2, r2, #0x05
	adds r1, r1, r2
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _0810CB60 @ =0x06010DE0
	movs r2, #0xC0
	lsls r2, r2, #0x02
	str r3, [sp, #0x000]
	movs r3, #0x20
	bl sub_8018218__FPvT0Ulii
	cmp r4, #0x01
	beq _0810CB74
	cmp r4, #0x01
	bgt _0810CB64
	cmp r4, #0x00
	beq _0810CB6A
	b _0810CB78
_0810CB5C: .4byte 0x03000FD8
_0810CB60: .4byte 0x06010DE0
_0810CB64:
	cmp r4, #0x02
	beq _0810CB74
	b _0810CB78
_0810CB6A:
	ldr r0, _0810CB70 @ =0x0810B99D
	b _0810CB76
	.byte 0x00, 0x00
_0810CB70: .4byte sub_810B99C
_0810CB74:
	ldr r0, _0810CB80 @ =0x0810BD89
_0810CB76:
	str r0, [r5, #0x04]
_0810CB78:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_0810CB80: .4byte sub_810BD88
	thumb_func_start sub_810CB84
sub_810CB84:
	push {lr}
	add sp, #-0x008
	ldr r0, _0810CBBC @ =0x084FB588
	ldrh r0, [r0, #0x0E]
	lsls r0, r0, #0x02
	ldr r2, _0810CBC0 @ =0x089F808C
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	adds r1, r1, r2
	ldr r0, _0810CBC4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0xF8
	lsls r2, r2, #0x01
	adds r0, r0, r2
	ldr r2, [r0, #0x00]
	movs r0, #0xC4
	lsls r0, r0, #0x05
	adds r2, r2, r0
	movs r3, #0x90
	lsls r3, r3, #0x04
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	bl sub_80827F0
	add sp, #0x008
	pop {r0}
	bx r0
_0810CBBC: .4byte 0x084FB588
_0810CBC0: .4byte 0x089F808C
_0810CBC4: .4byte 0x03000FD8
	thumb_func_start sub_810CBC8
sub_810CBC8:
	push {lr}
	movs r0, #0x00
	bl sub_810B908
	movs r0, #0x01
	bl sub_810B908
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810CBDC
sub_810CBDC:
	push {lr}
	adds r1, r0, #0x0
	ldr r0, [r1, #0x08]
	ldr r0, [r0, #0x04]
	cmp r0, #0x00
	bne _0810CBEC
	str r0, [r1, #0x04]
	b _0810CBFC
_0810CBEC:
	ldr r1, _0810CC00 @ =0x0400001A
	ldr r0, _0810CC04 @ =0x0200001A
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, _0810CC08 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
_0810CBFC:
	pop {r0}
	bx r0
_0810CC00: .4byte 0x0400001A
_0810CC04: .4byte 0x0200001A
_0810CC08: .4byte 0x0200001E
	thumb_func_start sub_810CC0C
sub_810CC0C:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, [r2, #0x08]
	ldrh r1, [r0, #0x14]
	movs r0, #0x19
	subs r0, r0, r1
	strh r0, [r2, #0x10]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x17
	ble _0810CC28
	movs r0, #0x00
	str r0, [r2, #0x04]
	b _0810CC3C
_0810CC28:
	ldr r1, _0810CC40 @ =0x0400001A
	ldr r0, _0810CC44 @ =0x0200001A
	ldrh r0, [r0, #0x00]
	subs r0, #0x18
	strh r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, _0810CC48 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	subs r0, #0x18
	strh r0, [r1, #0x00]
_0810CC3C:
	pop {r0}
	bx r0
_0810CC40: .4byte 0x0400001A
_0810CC44: .4byte 0x0200001A
_0810CC48: .4byte 0x0200001E
	thumb_func_start sub_810CC4C
sub_810CC4C:
	push {lr}
	adds r3, r0, #0x0
	ldrh r0, [r3, #0x14]
	subs r2, r0, #0x3
	strh r2, [r3, #0x14]
	lsls r0, r2, #0x10
	cmp r0, #0x00
	bgt _0810CC62
	movs r0, #0x00
	str r0, [r3, #0x04]
	b _0810CC78
_0810CC62:
	ldr r1, _0810CC7C @ =0x0400001A
	ldr r0, _0810CC80 @ =0x0200001A
	ldrh r0, [r0, #0x00]
	adds r0, r0, r2
	strh r0, [r1, #0x00]
	ldr r2, _0810CC84 @ =0x0400001E
	ldr r0, _0810CC88 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	ldrh r1, [r3, #0x14]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
_0810CC78:
	pop {r0}
	bx r0
_0810CC7C: .4byte 0x0400001A
_0810CC80: .4byte 0x0200001A
_0810CC84: .4byte 0x0400001E
_0810CC88: .4byte 0x0200001E
	.byte 0x06, 0x4A, 0x1A, 0x23, 0x5B, 0x42, 0x19, 0x1C, 0x11, 0x80, 0x04, 0x32, 0x04, 0x49, 0x09, 0x88
	.byte 0x20, 0x39, 0x11, 0x80, 0x00, 0x21, 0x41, 0x60, 0x70, 0x47, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x04
	.byte 0x1E, 0x00, 0x00, 0x02
	thumb_func_start sub_810CCB0
sub_810CCB0:
	push {lr}
	ldr r0, _0810CCC4 @ =0x0810B681
	movs r1, #0x86
	movs r2, #0x00
	bl sub_807D2D0
	movs r1, #0x00
	strh r1, [r0, #0x14]
	pop {r0}
	bx r0
_0810CCC4: .4byte sub_810B680
	thumb_func_start sub_810CCC8
sub_810CCC8:
	push {r4, lr}
	ldr r0, _0810CCEC @ =0x0810D625
	movs r1, #0x00
	movs r2, #0x00
	bl sub_807D2D0
	adds r4, r0, #0x0
	movs r0, #0x00
	strh r0, [r4, #0x14]
	ldr r0, _0810CCF0 @ =0x0810D5F5
	movs r1, #0x18
	movs r2, #0x00
	bl sub_807D2D0
	str r4, [r0, #0x08]
	pop {r4}
	pop {r0}
	bx r0
_0810CCEC: .4byte sub_810D624
_0810CCF0: .4byte sub_810D5F4
	thumb_func_start sub_810CCF4
sub_810CCF4:
	push {r4, r5, lr}
	ldr r5, _0810CD2C @ =0x03000FD8
	ldr r3, [r5, #0x00]
	movs r0, #0xA3
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r1, [r2, #0x00]
	cmp r1, #0x00
	beq _0810CD26
	movs r0, #0x00
	str r0, [r2, #0x00]
	str r0, [r1, #0x04]
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x02
	bl sub_8085260
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x03
	bl sub_8085260
_0810CD26:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810CD2C: .4byte 0x03000FD8
	thumb_func_start sub_810CD30
sub_810CD30:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, _0810CD8C @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xF8
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldr r6, [r0, #0x00]
	movs r3, #0x16
	ldsh r1, [r4, r3]
	cmp r1, #0x05
	ble _0810CD4C
	movs r1, #0x05
_0810CD4C:
	movs r3, #0x94
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldr r5, [r0, #0x00]
	movs r0, #0x0B
	muls r0, r1
	adds r3, r0, #0x0
	adds r3, #0x08
	cmp r3, #0x00
	bge _0810CD62
	adds r3, #0x07
_0810CD62:
	asrs r3, r3, #0x03
	ldr r2, _0810CD90 @ =0x08201137
	ldr r0, [r4, #0x0C]
	movs r1, #0x0F
	ands r0, r1
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	muls r0, r3
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	movs r1, #0x02
	adds r2, r6, #0x0
	movs r3, #0x00
	bl sub_80850F8
	ldr r0, _0810CD94 @ =0x0810B319
	str r0, [r4, #0x04]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0810CD8C: .4byte 0x03000FD8
_0810CD90: .4byte 0x08201137
_0810CD94: .4byte sub_810B318
	.byte 0xC2, 0x68, 0x00, 0x21, 0x51, 0x60, 0x41, 0x60, 0x03, 0x48, 0x00, 0x68, 0xA4, 0x22, 0x92, 0x00
	.byte 0x80, 0x18, 0x01, 0x60, 0x70, 0x47, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03
	thumb_func_start sub_810CDB4
sub_810CDB4:
	push {r4, r5, lr}
	ldr r5, _0810CDF4 @ =0x03000FD8
	ldr r1, [r5, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810CDEE
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r1, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x04
	bl sub_8085260
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x05
	bl sub_8085260
	ldr r0, [r5, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldr r0, _0810CDF8 @ =0x0810CD99
	str r0, [r1, #0x04]
_0810CDEE:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810CDF4: .4byte 0x03000FD8
_0810CDF8: .4byte 0x0810CD99
	thumb_func_start sub_810CDFC
sub_810CDFC:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r0, _0810CE18 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	movs r2, #0x12
	ldsh r0, [r1, r2]
	cmp r0, #0x3F
	bgt _0810CE1C
	movs r0, #0x08
	b _0810CE28
_0810CE18: .4byte 0x03000FD8
_0810CE1C:
	movs r4, #0x12
	ldsh r0, [r1, r4]
	cmp r0, #0x00
	bge _0810CE26
	adds r0, #0xFF
_0810CE26:
	asrs r0, r0, #0x08
_0810CE28:
	ldr r2, _0810CE70 @ =0x04000018
	subs r1, r0, #0x7
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	movs r4, #0x16
	ldsh r0, [r3, r4]
	subs r0, #0x06
	lsls r0, r0, #0x10
	orrs r1, r0
	str r1, [r2, #0x00]
	ldr r1, _0810CE74 @ =0x04000048
	ldr r0, _0810CE78 @ =0x3F3B3F3F
	str r0, [r1, #0x00]
	subs r1, #0x08
	ldr r0, _0810CE7C @ =0x7FF07FF0
	str r0, [r1, #0x00]
	ldr r4, _0810CE80 @ =0x04000044
	ldr r3, _0810CE84 @ =0x0200001A
	ldrh r2, [r3, #0x00]
	adds r2, #0x99
	ldrh r0, [r3, #0x00]
	adds r0, #0x8E
	lsls r0, r0, #0x08
	orrs r2, r0
	ldrh r1, [r3, #0x00]
	adds r1, #0x99
	ldrh r0, [r3, #0x00]
	adds r0, #0x8E
	lsls r0, r0, #0x08
	orrs r1, r0
	lsls r1, r1, #0x10
	orrs r2, r1
	str r2, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_0810CE70: .4byte 0x04000018
_0810CE74: .4byte 0x04000048
_0810CE78: .4byte 0x3F3B3F3F
_0810CE7C: .4byte 0x7FF07FF0
_0810CE80: .4byte 0x04000044
_0810CE84: .4byte 0x0200001A
	thumb_func_start sub_810CE88
sub_810CE88:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x0C]
	ldrh r0, [r2, #0x16]
	subs r0, #0x03
	strh r0, [r2, #0x16]
	ldr r3, _0810CEB8 @ =0x0200001A
	ldrh r0, [r3, #0x00]
	subs r0, #0x0F
	movs r5, #0x16
	ldsh r1, [r2, r5]
	cmp r0, r1
	ble _0810CEB2
	ldrh r0, [r3, #0x00]
	subs r0, #0x0F
	strh r0, [r2, #0x16]
	adds r0, r4, #0x0
	bl sub_810AA24
	ldr r0, _0810CEBC @ =0x0810D695
	str r0, [r4, #0x04]
_0810CEB2:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810CEB8: .4byte 0x0200001A
_0810CEBC: .4byte sub_810D694
	thumb_func_start sub_810CEC0
sub_810CEC0:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, _0810CEDC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0B]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0810CEE0
	adds r0, r2, #0x0
	bl sub_810CE88
	b _0810CEFE
	.byte 0x00, 0x00
_0810CEDC: .4byte 0x03000FD8
_0810CEE0:
	ldrh r1, [r2, #0x16]
	movs r3, #0x16
	ldsh r0, [r2, r3]
	cmp r0, #0x00
	ble _0810CEF0
	subs r0, r1, #0x1
	strh r0, [r2, #0x16]
	b _0810CEFE
_0810CEF0:
	movs r1, #0x18
	ldsh r0, [r2, r1]
	cmp r0, #0x00
	bne _0810CEFE
	ldrh r0, [r2, #0x12]
	adds r0, #0x40
	strh r0, [r2, #0x12]
_0810CEFE:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810CF04
sub_810CF04:
	push {r4, lr}
	ldr r4, _0810CF64 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0810CF5C
	ldr r0, _0810CF68 @ =0x0810CEC1
	movs r1, #0x00
	bl sub_807FF48
	ldr r2, [r4, #0x00]
	movs r3, #0xA4
	lsls r3, r3, #0x02
	adds r1, r2, r3
	str r0, [r1, #0x00]
	ldrb r0, [r2, #0x0B]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x0B]
	ldr r0, _0810CF6C @ =0x0810CDFD
	ldr r2, _0810CF70 @ =0x0810AB35
	movs r1, #0x86
	bl sub_807D2D0
	ldr r1, [r4, #0x00]
	movs r2, #0xA4
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	str r0, [r1, #0x0C]
	ldr r1, _0810CF74 @ =0x0200001A
	ldrh r1, [r1, #0x00]
	strh r1, [r0, #0x16]
	ldr r1, _0810CF78 @ =0x02000048
	ldr r3, _0810CF7C @ =0x00003F3F
	adds r0, r3, #0x0
	strh r0, [r1, #0x00]
	adds r1, #0x02
	ldr r2, _0810CF80 @ =0x00003F3B
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
_0810CF5C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810CF64: .4byte 0x03000FD8
_0810CF68: .4byte sub_810CEC0
_0810CF6C: .4byte sub_810CDFC
_0810CF70: .4byte sub_810AB34
_0810CF74: .4byte 0x0200001A
_0810CF78: .4byte 0x02000048
_0810CF7C: .4byte 0x00003F3F
_0810CF80: .4byte 0x00003F3B
	thumb_func_start sub_810CF84
sub_810CF84:
	push {r4, r5, r6, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldr r4, _0810D008 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x00
	bl sub_8085260
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	bl sub_8085260
	ldr r0, [r4, #0x00]
	movs r5, #0x94
	lsls r5, r5, #0x02
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0E
	str r1, [sp, #0x004]
	movs r1, #0x03
	str r1, [sp, #0x008]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8084578
	ldr r0, [r4, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x01
	bl sub_80847B0
	movs r0, #0x03
	adds r1, r6, #0x0
	movs r2, #0x00
	bl sub_8083F20
	ldr r1, [r4, #0x00]
	adds r1, r1, r5
	ldr r1, [r1, #0x00]
	movs r2, #0x60
	subs r2, r2, r0
	str r6, [sp, #0x000]
	movs r0, #0x91
	str r0, [sp, #0x004]
	adds r0, r1, #0x0
	movs r1, #0x00
	movs r3, #0x06
	bl sub_808520C
	add sp, #0x00C
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0810D008: .4byte 0x03000FD8
	thumb_func_start sub_810D00C
sub_810D00C:
	push {r4, r5, lr}
	ldr r5, _0810D034 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x00
	bl sub_8085260
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	bl sub_8085260
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D034: .4byte 0x03000FD8
	thumb_func_start sub_810D038
sub_810D038:
	push {r4, r5, r6, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	bl sub_810D00C
	ldr r5, _0810D094 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r4, #0x94
	lsls r4, r4, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x12
	str r1, [sp, #0x004]
	movs r1, #0x03
	str r1, [sp, #0x008]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x0D
	bl sub_8084578
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_80847B0
	ldr r0, [r5, #0x00]
	adds r0, r0, r4
	ldr r0, [r0, #0x00]
	str r6, [sp, #0x000]
	movs r1, #0x91
	str r1, [sp, #0x004]
	movs r1, #0x00
	movs r2, #0x07
	movs r3, #0x06
	bl sub_808520C
	add sp, #0x00C
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D094: .4byte 0x03000FD8
	thumb_func_start sub_810D098
sub_810D098:
	push {lr}
	add sp, #-0x004
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	adds r2, r1, #0x0
	ldr r0, _0810D0D0 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r3, #0xAF
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x13
	bls _0810D0E0
	ldr r0, _0810D0D4 @ =0x03000FDC
	lsls r1, r1, #0x09
	ldr r2, _0810D0D8 @ =0x00004E70
	adds r1, r1, r2
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _0810D0DC @ =0x060113A0
	movs r2, #0x80
	lsls r2, r2, #0x01
	movs r3, #0x00
	str r3, [sp, #0x000]
	movs r3, #0x20
	bl sub_8018218__FPvT0Ulii
	b _0810D10A
_0810D0D0: .4byte 0x03000FD8
_0810D0D4: .4byte 0x03000FDC
_0810D0D8: .4byte 0x00004E70
_0810D0DC: .4byte 0x060113A0
_0810D0E0:
	subs r0, #0x01
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x11
	bhi _0810D10A
	ldr r0, _0810D110 @ =0x03000FDC
	lsls r1, r2, #0x04
	adds r1, #0x08
	lsls r1, r1, #0x05
	ldr r3, _0810D114 @ =0x00004E70
	adds r1, r1, r3
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	ldr r1, _0810D118 @ =0x060113A0
	movs r2, #0x80
	lsls r2, r2, #0x01
	movs r3, #0x00
	str r3, [sp, #0x000]
	movs r3, #0x20
	bl sub_8018218__FPvT0Ulii
_0810D10A:
	add sp, #0x004
	pop {r0}
	bx r0
_0810D110: .4byte 0x03000FDC
_0810D114: .4byte 0x00004E70
_0810D118: .4byte 0x060113A0
	thumb_func_start sub_810D11C
sub_810D11C:
	push {r4, lr}
	add sp, #-0x008
	ldr r0, _0810D15C @ =0x084FB588
	ldrh r0, [r0, #0x10]
	lsls r0, r0, #0x02
	ldr r2, _0810D160 @ =0x089F808C
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	adds r1, r1, r2
	ldr r0, _0810D164 @ =0x03000FDC
	ldr r2, [r0, #0x00]
	ldr r0, _0810D168 @ =0x00004E70
	adds r2, r2, r0
	movs r3, #0x01
	negs r3, r3
	movs r4, #0x00
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	movs r0, #0x00
	bl sub_80827F0
	ldr r0, _0810D16C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xAF
	lsls r1, r1, #0x02
	adds r0, r0, r1
	strb r4, [r0, #0x00]
	add sp, #0x008
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D15C: .4byte 0x084FB588
_0810D160: .4byte 0x089F808C
_0810D164: .4byte 0x03000FDC
_0810D168: .4byte 0x00004E70
_0810D16C: .4byte 0x03000FD8
	thumb_func_start sub_810D170
sub_810D170:
	push {r4, r5, lr}
	ldr r5, _0810D1A0 @ =0x03000FD8
	ldr r0, [r5, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _0810D19A
	adds r0, r1, #0x0
	adds r0, #0x80
	movs r4, #0x00
	str r4, [r0, #0x00]
	adds r0, r1, #0x0
	bl sub_807C298
	ldr r0, [r5, #0x00]
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r4, [r0, #0x00]
_0810D19A:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810D1A0: .4byte 0x03000FD8
	thumb_func_start sub_810D1A4
sub_810D1A4:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x08]
	adds r3, r2, #0x0
	adds r3, #0x79
	ldrb r1, [r3, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810D1CE
	adds r0, r2, #0x0
	bl sub_8085A6C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0810D1D2
_0810D1CE:
	movs r0, #0x00
	str r0, [r4, #0x04]
_0810D1D2:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_810D1D8
sub_810D1D8:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, _0810D220 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, [r0, #0x7C]
	ldr r0, [r2, #0x40]
	cmp r0, #0x00
	bge _0810D1EC
	adds r0, #0xFF
_0810D1EC:
	asrs r0, r0, #0x08
	subs r3, r0, #0x4
	ldr r1, [r2, #0x44]
	cmp r1, #0x00
	bge _0810D1F8
	adds r1, #0xFF
_0810D1F8:
	asrs r1, r1, #0x08
	adds r0, r2, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810D206
	adds r0, #0xFF
_0810D206:
	asrs r2, r0, #0x08
	adds r2, #0x18
	ldr r0, _0810D224 @ =0x00007001
	str r0, [sp, #0x000]
	adds r0, r3, #0x0
	adds r3, r4, #0x0
	bl sub_810A648
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D220: .4byte 0x03000FD8
_0810D224: .4byte 0x00007001
	thumb_func_start sub_810D228
sub_810D228:
	push {r4, lr}
	ldr r3, _0810D25C @ =0x03000FD8
	ldr r3, [r3, #0x00]
	movs r4, #0x9E
	lsls r4, r4, #0x02
	adds r3, r3, r4
	ldr r3, [r3, #0x00]
	mov r12, r3
	adds r3, #0x84
	lsls r0, r0, #0x08
	str r0, [r3, #0x00]
	mov r3, r12
	str r0, [r3, #0x10]
	mov r0, r12
	adds r0, #0x88
	lsls r1, r1, #0x08
	str r1, [r0, #0x00]
	str r1, [r3, #0x14]
	adds r0, #0x04
	lsls r2, r2, #0x08
	str r2, [r0, #0x00]
	str r2, [r3, #0x18]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D25C: .4byte 0x03000FD8
	thumb_func_start sub_810D260
sub_810D260:
	push {lr}
	adds r2, r1, #0x0
	movs r1, #0x00
_0810D266:
	lsrs r0, r0, #0x04
	adds r1, #0x04
	cmp r0, #0x00
	bne _0810D266
	adds r0, r2, r1
	pop {r1}
	bx r1
	thumb_func_start sub_810D274
sub_810D274:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	cmp r3, #0x00
	beq _0810D286
	bl sub_810D260
	adds r4, r0, #0x0
_0810D286:
	movs r2, #0xFF
	ands r2, r6
	ldr r0, _0810D2D0 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r1, r0, r3
	ldr r1, [r1, #0x00]
	mov r12, r0
	movs r7, #0x0F
	ldr r6, _0810D2D4 @ =0x000001FF
	ldr r3, _0810D2D8 @ =0xFFFF8000
	adds r0, r3, #0x0
	orrs r2, r0
	ldr r0, _0810D2DC @ =0xFFFFC000
	adds r3, r0, #0x0
_0810D2A4:
	adds r0, r5, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0xC0
	subs r4, #0x08
	ands r4, r6
	strh r2, [r1, #0x00]
	strh r4, [r1, #0x02]
	orrs r0, r3
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810D2A4
	movs r0, #0x88
	lsls r0, r0, #0x04
	add r0, r12
	str r1, [r0, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D2D0: .4byte 0x0300034C
_0810D2D4: .4byte 0x000001FF
_0810D2D8: .4byte 0xFFFF8000
_0810D2DC: .4byte 0xFFFFC000
	thumb_func_start sub_810D2E0
sub_810D2E0:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	cmp r3, #0x00
	beq _0810D2F2
	bl sub_810D260
	adds r4, r0, #0x0
_0810D2F2:
	movs r2, #0xFF
	ands r2, r6
	ldr r0, _0810D33C @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r1, r0, r3
	ldr r1, [r1, #0x00]
	mov r12, r0
	movs r7, #0x0F
	ldr r6, _0810D340 @ =0x000001FF
	ldr r3, _0810D344 @ =0xFFFF8000
	adds r0, r3, #0x0
	orrs r2, r0
	ldr r0, _0810D348 @ =0xFFFFC000
	adds r3, r0, #0x0
_0810D310:
	adds r0, r5, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r4, #0x08
	ands r4, r6
	strh r2, [r1, #0x00]
	strh r4, [r1, #0x02]
	orrs r0, r3
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810D310
	movs r0, #0x88
	lsls r0, r0, #0x04
	add r0, r12
	str r1, [r0, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D33C: .4byte 0x0300034C
_0810D340: .4byte 0x000001FF
_0810D344: .4byte 0xFFFF8000
_0810D348: .4byte 0xFFFFC000
	thumb_func_start sub_810D34C
sub_810D34C:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	cmp r3, #0x00
	beq _0810D35E
	bl sub_810D260
	adds r4, r0, #0x0
_0810D35E:
	movs r2, #0xFF
	ands r2, r6
	ldr r0, _0810D3A8 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r1, r0, r3
	ldr r1, [r1, #0x00]
	mov r12, r0
	movs r7, #0x0F
	ldr r6, _0810D3AC @ =0x000001FF
	ldr r3, _0810D3B0 @ =0xFFFF8000
	adds r0, r3, #0x0
	orrs r2, r0
	ldr r0, _0810D3B4 @ =0xFFFFB000
	adds r3, r0, #0x0
_0810D37C:
	adds r0, r5, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0xC0
	subs r4, #0x08
	ands r4, r6
	strh r2, [r1, #0x00]
	strh r4, [r1, #0x02]
	orrs r0, r3
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810D37C
	movs r0, #0x88
	lsls r0, r0, #0x04
	add r0, r12
	str r1, [r0, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D3A8: .4byte 0x0300034C
_0810D3AC: .4byte 0x000001FF
_0810D3B0: .4byte 0xFFFF8000
_0810D3B4: .4byte 0xFFFFB000
	thumb_func_start sub_810D3B8
sub_810D3B8:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	cmp r3, #0x00
	beq _0810D3CA
	bl sub_810D260
	adds r4, r0, #0x0
_0810D3CA:
	movs r2, #0xFF
	ands r2, r6
	ldr r0, _0810D414 @ =0x0300034C
	movs r3, #0x88
	lsls r3, r3, #0x04
	adds r1, r0, r3
	ldr r1, [r1, #0x00]
	mov r12, r0
	movs r7, #0x0F
	ldr r6, _0810D418 @ =0x000001FF
	ldr r3, _0810D41C @ =0xFFFF8000
	adds r0, r3, #0x0
	orrs r2, r0
	ldr r0, _0810D420 @ =0xFFFFB000
	adds r3, r0, #0x0
_0810D3E8:
	adds r0, r5, #0x0
	ands r0, r7
	lsls r0, r0, #0x01
	adds r0, #0x49
	subs r4, #0x08
	ands r4, r6
	strh r2, [r1, #0x00]
	strh r4, [r1, #0x02]
	orrs r0, r3
	strh r0, [r1, #0x04]
	adds r1, #0x08
	lsrs r5, r5, #0x04
	cmp r5, #0x00
	bne _0810D3E8
	movs r0, #0x88
	lsls r0, r0, #0x04
	add r0, r12
	str r1, [r0, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D414: .4byte 0x0300034C
_0810D418: .4byte 0x000001FF
_0810D41C: .4byte 0xFFFF8000
_0810D420: .4byte 0xFFFFB000
	thumb_func_start sub_810D424
sub_810D424:
	push {r4, lr}
	add sp, #-0x004
	ldr r3, _0810D464 @ =0x03000FD8
	ldr r2, [r3, #0x00]
	movs r1, #0xC3
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r4, [r0, #0x00]
	ldrb r1, [r2, #0x07]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0xA0
	orrs r0, r1
	strb r0, [r2, #0x07]
_0810D440:
	cmp r4, #0x00
	beq _0810D440
	ldr r0, [r3, #0x00]
	ldr r0, [r0, #0x7C]
	ldr r1, [r0, #0x40]
	ldr r2, [r0, #0x44]
	movs r3, #0xC0
	lsls r3, r3, #0x06
	movs r0, #0xE0
	lsls r0, r0, #0x06
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_8109CF4
	add sp, #0x004
	pop {r4}
	pop {r1}
	bx r1
_0810D464: .4byte 0x03000FD8
	thumb_func_start sub_810D468
sub_810D468:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	ldr r0, _0810D4B8 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r0, [r0, #0x00]
	movs r3, #0x10
	ldsh r0, [r0, r3]
	lsls r0, r0, #0x02
	movs r4, #0xBF
	lsls r4, r4, #0x02
	adds r3, r1, r4
	adds r3, r3, r0
	ldr r0, [r3, #0x00]
	ldr r5, [r1, #0x7C]
	ldr r2, [r5, #0x44]
	ldr r6, _0810D4BC @ =0xFFFFF800
	adds r2, r2, r6
	movs r4, #0x00
	movs r6, #0xC3
	lsls r6, r6, #0x02
	adds r1, r1, r6
	str r0, [r1, #0x00]
	str r4, [r3, #0x00]
	ldr r1, [r5, #0x40]
	ldr r3, _0810D4C0 @ =0xFFFFE000
	adds r1, r1, r3
	movs r3, #0xE0
	lsls r3, r3, #0x06
	str r3, [sp, #0x000]
	movs r3, #0x00
	bl sub_8109CF4
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0810D4B8: .4byte 0x03000FD8
_0810D4BC: .4byte 0xFFFFF800
_0810D4C0: .4byte 0xFFFFE000
	thumb_func_start sub_810D4C4
sub_810D4C4:
	ldr r0, _0810D4D8 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldr r0, _0810D4DC @ =0x00000241
	strh r0, [r1, #0x18]
	bx lr
	.byte 0x00, 0x00
_0810D4D8: .4byte 0x03000FD8
_0810D4DC: .4byte 0x00000241
	thumb_func_start sub_810D4E0
sub_810D4E0:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_810971C
	ldr r0, _0810D51C @ =0x03000FD8
	ldr r2, [r0, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r0, [r0, #0x00]
	movs r3, #0x10
	ldsh r1, [r0, r3]
	lsls r1, r1, #0x02
	movs r3, #0xBF
	lsls r3, r3, #0x02
	adds r0, r2, r3
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x4C]
	cmp r0, #0x00
	bne _0810D516
	ldrb r0, [r2, #0x07]
	movs r1, #0x1F
	ands r1, r0
	strb r1, [r2, #0x07]
	ldr r0, _0810D520 @ =0x0810971D
	str r0, [r4, #0x04]
_0810D516:
	pop {r4}
	pop {r0}
	bx r0
_0810D51C: .4byte 0x03000FD8
_0810D520: .4byte sub_810971C
	thumb_func_start sub_810D524
sub_810D524:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	ldr r7, _0810D564 @ =0x03000FD8
	ldr r1, [r7, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r1, r1, r2
	ldr r2, [r1, #0x00]
	cmp r2, #0x00
	bne _0810D568
	movs r0, #0x00
	movs r1, #0x00
	bl sub_807FF48
	adds r2, r0, #0x0
	ldr r0, [r7, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r2, [r0, #0x00]
	movs r0, #0x00
	strh r4, [r2, #0x12]
	strh r5, [r2, #0x14]
	str r6, [r2, #0x0C]
	strh r0, [r2, #0x18]
	adds r0, r2, #0x0
	bl sub_81092B8
	b _0810D572
	.byte 0x00, 0x00
_0810D564: .4byte 0x03000FD8
_0810D568:
	strh r4, [r2, #0x12]
	strh r5, [r2, #0x14]
	str r6, [r2, #0x0C]
	ldr r1, _0810D578 @ =0x0810D6C5
	str r1, [r2, #0x04]
_0810D572:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_0810D578: .4byte sub_810D6C4
	thumb_func_start sub_810D57C
sub_810D57C:
	push {lr}
	ldr r0, _0810D5A8 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0810D5B6
	ldr r0, _0810D5AC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _0810D5B0
	movs r0, #0x00
	bl sub_8108F14
	b _0810D5B6
_0810D5A8: .4byte 0x0300034C
_0810D5AC: .4byte 0x03000FD8
_0810D5B0:
	movs r0, #0x01
	bl sub_8108F14
_0810D5B6:
	ldr r0, _0810D5E0 @ =0x0300034C
	ldrh r1, [r0, #0x3E]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _0810D5EE
	ldr r0, _0810D5E4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bne _0810D5E8
	movs r0, #0x00
	bl sub_8108F14
	b _0810D5EE
_0810D5E0: .4byte 0x0300034C
_0810D5E4: .4byte 0x03000FD8
_0810D5E8:
	movs r0, #0x01
	bl sub_8108F14
_0810D5EE:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810D5F4
sub_810D5F4:
	push {lr}
	adds r1, r0, #0x0
	ldr r0, [r1, #0x08]
	ldr r0, [r0, #0x04]
	cmp r0, #0x00
	bne _0810D602
	str r0, [r1, #0x04]
_0810D602:
	ldr r1, _0810D618 @ =0x0400001A
	ldr r0, _0810D61C @ =0x0200001A
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, _0810D620 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D618: .4byte 0x0400001A
_0810D61C: .4byte 0x0200001A
_0810D620: .4byte 0x0200001E
	thumb_func_start sub_810D624
sub_810D624:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldrh r0, [r5, #0x14]
	adds r0, #0x03
	strh r0, [r5, #0x14]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x18
	ble _0810D660
	movs r0, #0x18
	strh r0, [r5, #0x14]
	ldr r4, _0810D680 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x00
	bl sub_8085260
	ldr r0, [r4, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x01
	bl sub_8085260
	ldr r0, _0810D684 @ =0x0810D70D
	str r0, [r5, #0x0C]
_0810D660:
	ldr r2, _0810D688 @ =0x0400001A
	ldr r0, _0810D68C @ =0x0200001A
	ldrh r0, [r0, #0x00]
	ldrh r1, [r5, #0x14]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x04
	ldr r0, _0810D690 @ =0x0200001E
	ldrh r0, [r0, #0x00]
	ldrh r1, [r5, #0x14]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D680: .4byte 0x03000FD8
_0810D684: .4byte sub_810D70C
_0810D688: .4byte 0x0400001A
_0810D68C: .4byte 0x0200001A
_0810D690: .4byte 0x0200001E
	thumb_func_start sub_810D694
sub_810D694:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x0C]
	ldrh r0, [r2, #0x16]
	adds r0, #0x03
	strh r0, [r2, #0x16]
	movs r0, #0x16
	ldsh r1, [r2, r0]
	ldr r3, _0810D6BC @ =0x0200001A
	ldrh r0, [r3, #0x00]
	cmp r1, r0
	ble _0810D6B4
	ldrh r0, [r3, #0x00]
	strh r0, [r2, #0x16]
	ldr r0, _0810D6C0 @ =0x0810CEC1
	str r0, [r4, #0x04]
_0810D6B4:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810D6BC: .4byte 0x0200001A
_0810D6C0: .4byte sub_810CEC0
	thumb_func_start sub_810D6C4
sub_810D6C4:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _0810D6EC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	movs r2, #0xC5
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r2, _0810D6F0 @ =0xFFFFFC00
	adds r0, r2, #0x0
	ldrh r2, [r1, #0x00]
	adds r0, r0, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	ble _0810D6F4
	adds r0, r4, #0x0
	bl sub_810971C
	b _0810D704
	.byte 0x00, 0x00
_0810D6EC: .4byte 0x03000FD8
_0810D6F0: .4byte 0xFFFFFC00
_0810D6F4:
	movs r0, #0x00
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	bl sub_81092B8
	adds r0, r4, #0x0
	bl sub_810971C
_0810D704:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_810D70C
sub_810D70C:
	ldr r3, _0810D72C @ =0x0400001A
	ldr r1, _0810D730 @ =0x0200001A
	ldrh r1, [r1, #0x00]
	ldrh r2, [r0, #0x14]
	adds r1, r1, r2
	strh r1, [r3, #0x00]
	adds r3, #0x04
	ldr r1, _0810D734 @ =0x0200001E
	ldrh r1, [r1, #0x00]
	ldrh r2, [r0, #0x14]
	adds r1, r1, r2
	strh r1, [r3, #0x00]
	movs r1, #0x00
	str r1, [r0, #0x04]
	bx lr
	.byte 0x00, 0x00
_0810D72C: .4byte 0x0400001A
_0810D730: .4byte 0x0200001A
_0810D734: .4byte 0x0200001E
	thumb_func_start sub_810D738
sub_810D738:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	mov r10, r0
	adds r7, r1, #0x0
	ldr r6, [sp, #0x048]
	ldr r0, [r0, #0x28]
	str r0, [sp, #0x00C]
	ldr r1, [r7, #0x28]
	str r1, [sp, #0x010]
	ldr r3, _0810D77C @ =0x03000FD8
	ldr r1, [r3, #0x00]
	ldr r2, _0810D780 @ =0x000002C1
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [sp, #0x010]
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r1, #0x06
	ands r1, r0
	cmp r1, #0x02
	beq _0810D784
	cmp r1, #0x04
	beq _0810D784
	movs r0, #0x01
	negs r0, r0
	b _0810DD6A
_0810D77C: .4byte 0x03000FD8
_0810D780: .4byte 0x000002C1
_0810D784:
	ldr r0, [r7, #0x08]
	cmp r0, #0x00
	bne _0810D790
	ldr r0, [r7, #0x28]
	adds r7, r0, #0x0
	adds r7, #0x08
_0810D790:
	ldr r2, [r3, #0x00]
	lsrs r1, r6, #0x13
	movs r0, #0x01
	ands r1, r0
	ldr r3, _0810D7E8 @ =0x000002C1
	adds r2, r2, r3
	lsls r1, r1, #0x01
	ldrb r3, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r4, #0x01
	negs r4, r4
	mov r9, r4
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x014]
	movs r1, #0x00
	str r1, [sp, #0x018]
	adds r0, r7, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r2, #0x06
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x04
	bne _0810D7EC
	ldr r1, [r7, #0x6C]
	cmp r1, #0x00
	beq _0810D7EC
	adds r0, r6, #0x0
	ands r0, r2
	cmp r0, #0x00
	bne _0810D7EC
	ldrb r1, [r1, #0x09]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810D7EC
	movs r0, #0x02
	b _0810DD6A
	.byte 0x00, 0x00
_0810D7E8: .4byte 0x000002C1
_0810D7EC:
	ldr r2, [sp, #0x010]
	adds r2, #0x08
	str r2, [sp, #0x024]
	cmp r2, r7
	beq _0810D7F8
	b _0810D960
_0810D7F8:
	ldr r0, [sp, #0x010]
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	beq _0810D808
	b _0810D960
_0810D808:
	movs r0, #0x80
	lsls r0, r0, #0x05
	ands r0, r6
	cmp r0, #0x00
	bne _0810D822
	movs r0, #0x80
	lsls r0, r0, #0x06
	ands r0, r6
	movs r1, #0x02
	cmp r0, #0x00
	beq _0810D824
	movs r1, #0x01
	b _0810D824
_0810D822:
	movs r1, #0x00
_0810D824:
	ldr r0, [sp, #0x010]
	bl sub_8083EEC
	adds r4, r0, #0x0
	cmp r4, #0x01
	bne _0810D91A
	movs r0, #0x06
	ands r0, r6
	cmp r0, #0x00
	bne _0810D894
	mov r3, r10
	ldr r0, [r3, #0x28]
	ldr r1, _0810D888 @ =0x0000012B
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	beq _0810D88C
	movs r5, #0x80
	lsls r5, r5, #0x09
	ands r5, r6
	cmp r5, #0x00
	bne _0810D88C
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x03
	bl sub_81DD77C
	adds r2, r0, #0x1
	mov r3, r10
	ldr r0, [r3, #0x10]
	cmp r0, #0x00
	bge _0810D868
	adds r0, #0xFF
_0810D868:
	asrs r0, r0, #0x08
	str r0, [sp, #0x000]
	mov r1, r10
	ldr r0, [r1, #0x18]
	cmp r0, #0x00
	bge _0810D876
	adds r0, #0xFF
_0810D876:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	str r5, [sp, #0x008]
	adds r0, r7, #0x0
	mov r1, r10
	movs r3, #0x02
	bl sub_810E03C
	b _0810D894
_0810D888: .4byte 0x0000012B
_0810D88C:
	movs r2, #0x80
	lsls r2, r2, #0x02
	str r2, [sp, #0x014]
	movs r4, #0x00
_0810D894:
	cmp r4, #0x01
	bne _0810D91A
	movs r0, #0x06
	ands r0, r6
	cmp r0, #0x02
	beq _0810D8A4
	cmp r0, #0x04
	bne _0810D91A
_0810D8A4:
	movs r0, #0x18
	ands r0, r6
	cmp r0, #0x10
	beq _0810D8B6
	movs r0, #0x80
	lsls r0, r0, #0x0A
	ands r0, r6
	cmp r0, #0x00
	beq _0810D8BA
_0810D8B6:
	movs r4, #0x00
	b _0810D91A
_0810D8BA:
	movs r0, #0x80
	lsls r0, r0, #0x0B
	ands r0, r6
	cmp r0, #0x00
	beq _0810D8C8
	ldr r0, _0810D8F8 @ =0x080875B9
	str r0, [r7, #0x4C]
_0810D8C8:
	movs r2, #0x20
	negs r2, r2
	movs r3, #0x18
	negs r3, r3
	movs r0, #0x06
	mov r1, r10
	bl sub_807EAE4
	asrs r0, r6, #0x08
	movs r1, #0x0F
	ands r0, r1
	cmp r0, #0x01
	bne _0810D900
	adds r1, r7, #0x0
	adds r1, #0xAC
	movs r0, #0x05
	strh r0, [r1, #0x00]
	adds r1, #0x02
	movs r0, #0xB3
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, _0810D8FC @ =0x0000FE9A
	b _0810D914
_0810D8F8: .4byte sub_80875B8
_0810D8FC: .4byte 0x0000FE9A
_0810D900:
	adds r1, r7, #0x0
	adds r1, #0xAC
	movs r0, #0x02
	strh r0, [r1, #0x00]
	adds r1, #0x02
	adds r0, #0xFE
	strh r0, [r1, #0x00]
	adds r1, #0x04
	movs r0, #0xFF
	lsls r0, r0, #0x08
_0810D914:
	strh r0, [r1, #0x00]
	movs r0, #0x04
	orrs r4, r0
_0810D91A:
	cmp r4, #0x02
	bne _0810D934
	ldr r0, _0810D958 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r3, _0810D95C @ =0x000002C1
	adds r1, r1, r3
	ldrb r0, [r1, #0x00]
	movs r2, #0x04
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r4, #0x01
	mov r9, r4
	movs r4, #0x00
_0810D934:
	cmp r4, #0x00
	ble _0810D960
	ldr r0, _0810D958 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, _0810D95C @ =0x000002C1
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x02
	cmp r4, #0x01
	beq _0810D952
	b _0810DD6A
_0810D952:
	movs r0, #0x01
	b _0810DD6A
	.byte 0x00, 0x00
_0810D958: .4byte 0x03000FD8
_0810D95C: .4byte 0x000002C1
_0810D960:
	ldr r0, [sp, #0x010]
	adds r0, #0xF0
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r1, #0x00
	str r1, [sp, #0x01C]
	mov r2, r9
	cmp r2, #0x00
	ble _0810D974
	b _0810DC7A
_0810D974:
	movs r0, #0x18
	ands r0, r6
	cmp r0, #0x10
	bne _0810D982
	movs r3, #0x00
	str r3, [sp, #0x018]
	b _0810D9A8
_0810D982:
	cmp r0, #0x08
	bne _0810D990
	asrs r4, r6, #0x08
	movs r0, #0x0F
	ands r4, r0
	str r4, [sp, #0x018]
	b _0810D9A8
_0810D990:
	asrs r1, r6, #0x08
	movs r0, #0x0F
	ands r1, r0
	cmp r1, #0x01
	bne _0810D9A0
	movs r0, #0x00
	str r0, [sp, #0x018]
	b _0810D9A8
_0810D9A0:
	cmp r1, #0x00
	bne _0810D9A8
	movs r1, #0x01
	str r1, [sp, #0x018]
_0810D9A8:
	movs r1, #0xFC
	lsls r1, r1, #0x12
	ands r1, r6
	movs r0, #0x80
	lsls r0, r0, #0x0F
	cmp r1, r0
	beq _0810DA78
	cmp r1, r0
	bgt _0810D9CC
	movs r0, #0x80
	lsls r0, r0, #0x0D
	cmp r1, r0
	beq _0810DA68
	movs r0, #0x80
	lsls r0, r0, #0x0E
	cmp r1, r0
	beq _0810DA70
	b _0810DA92
_0810D9CC:
	movs r0, #0x80
	lsls r0, r0, #0x11
	cmp r1, r0
	beq _0810DA88
	cmp r1, r0
	bgt _0810D9E2
	movs r0, #0x80
	lsls r0, r0, #0x10
	cmp r1, r0
	beq _0810DA80
	b _0810DA92
_0810D9E2:
	movs r0, #0x80
	lsls r0, r0, #0x12
	cmp r1, r0
	bne _0810DA92
	ldr r0, [r7, #0x28]
	movs r2, #0x91
	lsls r2, r2, #0x01
	mov r9, r2
	add r0, r9
	ldrh r1, [r0, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _0810DA92
	mov r0, r8
	adds r0, #0x28
	ldrb r4, [r0, #0x00]
	lsls r4, r4, #0x1B
	lsrs r5, r4, #0x1B
	adds r4, r5, #0x0
	adds r0, #0x02
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1B
	lsrs r0, r0, #0x1B
	adds r4, r4, r0
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_81DD77C
	cmp r5, r0
	bgt _0810DA44
	ldr r2, [r7, #0x28]
	add r2, r9
	ldrh r1, [r2, #0x00]
	ldr r0, _0810DA40 @ =0xFFFFFE7F
	ands r0, r1
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	mov r4, r8
	ldrh r0, [r4, #0x28]
	b _0810DA58
_0810DA40: .4byte 0xFFFFFE7F
_0810DA44:
	ldr r2, [r7, #0x28]
	add r2, r9
	ldrh r1, [r2, #0x00]
	ldr r0, _0810DA64 @ =0xFFFFFE7F
	ands r0, r1
	movs r1, #0x80
	orrs r0, r1
	strh r0, [r2, #0x00]
	mov r1, r8
	ldrh r0, [r1, #0x2A]
_0810DA58:
	lsrs r0, r0, #0x05
	movs r1, #0x01
	bl sub_80F6F74
	b _0810DA92
	.byte 0x00, 0x00
_0810DA64: .4byte 0xFFFFFE7F
_0810DA68:
	mov r1, r10
	adds r1, #0xC8
	movs r0, #0x01
	b _0810DA90
_0810DA70:
	mov r1, r10
	adds r1, #0xC8
	movs r0, #0x02
	b _0810DA90
_0810DA78:
	mov r1, r10
	adds r1, #0xC8
	movs r0, #0x08
	b _0810DA90
_0810DA80:
	mov r1, r10
	adds r1, #0xC8
	movs r0, #0x20
	b _0810DA90
_0810DA88:
	mov r1, r10
	adds r1, #0xC8
	movs r0, #0x80
	lsls r0, r0, #0x01
_0810DA90:
	strh r0, [r1, #0x00]
_0810DA92:
	movs r0, #0x80
	lsls r0, r0, #0x07
	ands r0, r6
	cmp r0, #0x00
	beq _0810DAA8
	mov r2, r8
	ldrb r1, [r2, #0x1E]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x40
	beq _0810DABE
_0810DAA8:
	movs r0, #0x80
	lsls r0, r0, #0x08
	ands r0, r6
	cmp r0, #0x00
	beq _0810DAC4
	mov r3, r8
	ldrb r1, [r3, #0x1E]
	movs r0, #0x30
	ands r0, r1
	cmp r0, #0x10
	bne _0810DAC4
_0810DABE:
	movs r4, #0x02
	str r4, [sp, #0x01C]
	b _0810DC44
_0810DAC4:
	movs r0, #0x80
	lsls r0, r0, #0x07
	ands r0, r6
	cmp r0, #0x00
	beq _0810DADA
	mov r0, r8
	ldrb r1, [r0, #0x1E]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x80
	beq _0810DAF0
_0810DADA:
	movs r0, #0x80
	lsls r0, r0, #0x08
	ands r0, r6
	cmp r0, #0x00
	beq _0810DAF4
	mov r2, r8
	ldrb r1, [r2, #0x1E]
	movs r0, #0x30
	ands r0, r1
	cmp r0, #0x20
	bne _0810DAF4
_0810DAF0:
	movs r3, #0x03
	b _0810DC42
_0810DAF4:
	movs r0, #0x18
	ands r0, r6
	cmp r0, #0x00
	beq _0810DAFE
	b _0810DC44
_0810DAFE:
	ldr r4, [sp, #0x018]
	cmp r4, #0x00
	beq _0810DB06
	b _0810DC44
_0810DB06:
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	str r0, [sp, #0x020]
	ldr r1, [sp, #0x00C]
	movs r2, #0x84
	lsls r2, r2, #0x01
	adds r0, r1, r2
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r4, [sp, #0x00C]
	adds r2, #0x23
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x07
	bne _0810DB3C
	ldr r0, _0810DB38 @ =0x00000133
	adds r3, r1, #0x0
	muls r3, r0
	mov r9, r3
	b _0810DB40
	.byte 0x00, 0x00
_0810DB38: .4byte 0x00000133
_0810DB3C:
	lsls r1, r1, #0x08
	mov r9, r1
_0810DB40:
	ldr r0, [sp, #0x00C]
	adds r0, #0xF5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r5, r0, #0x08
	ldr r0, [sp, #0x010]
	adds r0, #0xF5
	movs r2, #0x00
	ldsb r2, [r0, r2]
	lsls r3, r2, #0x08
	ldr r4, [sp, #0x010]
	movs r0, #0x84
	lsls r0, r0, #0x01
	adds r4, r4, r0
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r1, r0, #0x08
	ldr r4, [sp, #0x00C]
	movs r0, #0x84
	lsls r0, r0, #0x01
	adds r4, r4, r0
	movs r0, #0x00
	ldsh r4, [r4, r0]
	mov r12, r4
	lsls r4, r4, #0x08
	mov r8, r4
	movs r0, #0xC6
	lsls r0, r0, #0x07
	cmp r3, r0
	bne _0810DB82
	movs r0, #0x00
	b _0810DC2E
_0810DB82:
	lsls r0, r2, #0x09
	adds r0, r0, r3
	lsls r0, r0, #0x03
	adds r2, r0, r3
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0810DB92
	adds r0, #0xFF
_0810DB92:
	asrs r4, r0, #0x08
	adds r0, r4, r3
	adds r0, #0x01
	cmp r5, r0
	bgt _0810DBC6
	subs r0, r3, r4
	subs r0, #0x01
	cmp r5, r0
	blt _0810DBC6
	mov r2, r12
	lsls r0, r2, #0x0A
	add r0, r8
	lsls r0, r0, #0x09
	bl __divsi3
	cmp r0, #0x00
	bge _0810DBB6
	adds r0, #0xFF
_0810DBB6:
	asrs r0, r0, #0x08
	cmp r0, #0x05
	bgt _0810DBBE
	movs r0, #0x06
_0810DBBE:
	cmp r0, #0x10
	ble _0810DC22
	movs r0, #0x0F
	b _0810DC22
_0810DBC6:
	adds r0, r3, #0x0
	cmp r3, #0x00
	bge _0810DBCE
	adds r0, r3, #0x3
_0810DBCE:
	asrs r2, r0, #0x02
	adds r0, r2, r3
	adds r0, #0x02
	cmp r5, r0
	bgt _0810DC02
	subs r0, r3, r2
	subs r0, #0x02
	cmp r5, r0
	blt _0810DC02
	mov r3, r8
	lsls r0, r3, #0x01
	add r0, r8
	lsls r0, r0, #0x0A
	bl __divsi3
	cmp r0, #0x00
	bge _0810DBF2
	adds r0, #0xFF
_0810DBF2:
	asrs r0, r0, #0x08
	cmp r0, #0x09
	bgt _0810DBFA
	movs r0, #0x0A
_0810DBFA:
	cmp r0, #0x14
	ble _0810DC22
	movs r0, #0x14
	b _0810DC22
_0810DC02:
	mov r4, r8
	lsls r0, r4, #0x01
	add r0, r8
	lsls r0, r0, #0x09
	bl __divsi3
	cmp r0, #0x00
	bge _0810DC14
	adds r0, #0xFF
_0810DC14:
	asrs r0, r0, #0x08
	cmp r0, #0x03
	bgt _0810DC1C
	movs r0, #0x04
_0810DC1C:
	cmp r0, #0x0A
	ble _0810DC22
	movs r0, #0x0A
_0810DC22:
	cmp r9, r8
	beq _0810DC2E
	adds r0, #0x0F
	cmp r0, #0x19
	ble _0810DC2E
	movs r0, #0x19
_0810DC2E:
	ldr r1, [sp, #0x020]
	cmp r1, r0
	bcs _0810DC44
	movs r2, #0x02
	str r2, [sp, #0x018]
	ldr r0, _0810DC68 @ =0xFFFFFCFF
	ands r6, r0
	lsls r0, r2, #0x08
	orrs r6, r0
	movs r3, #0x01
_0810DC42:
	str r3, [sp, #0x01C]
_0810DC44:
	mov r0, r10
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_810E5D0
	ldr r4, [sp, #0x014]
	muls r0, r4
	cmp r0, #0x00
	bge _0810DC58
	adds r0, #0xFF
_0810DC58:
	asrs r0, r0, #0x08
	mov r9, r0
	ldr r0, [sp, #0x01C]
	cmp r0, #0x02
	beq _0810DC6C
	cmp r0, #0x03
	beq _0810DC74
	b _0810DC7A
_0810DC68: .4byte 0xFFFFFCFF
_0810DC6C:
	mov r1, r9
	lsls r1, r1, #0x01
	mov r9, r1
	b _0810DC7A
_0810DC74:
	mov r2, r9
	negs r2, r2
	mov r9, r2
_0810DC7A:
	movs r0, #0x80
	lsls r0, r0, #0x13
	ands r0, r6
	cmp r0, #0x00
	beq _0810DCB2
	ldr r1, [r7, #0x10]
	cmp r1, #0x00
	bge _0810DC8C
	adds r1, #0xFF
_0810DC8C:
	asrs r1, r1, #0x08
	adds r0, r7, #0x0
	adds r0, #0xC3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r2, r1, r0
	ldr r1, [r7, #0x18]
	cmp r1, #0x00
	bge _0810DCA2
	adds r1, #0xFF
_0810DCA2:
	asrs r1, r1, #0x08
	adds r0, r7, #0x0
	adds r0, #0xC5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r1, r1, r0
	b _0810DCCA
_0810DCB2:
	ldr r1, [r7, #0x10]
	cmp r1, #0x00
	bge _0810DCBA
	adds r1, #0xFF
_0810DCBA:
	asrs r1, r1, #0x08
	adds r0, r7, #0x0
	adds r0, #0xC3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r2, r1, r0
	movs r1, #0x00
_0810DCCA:
	str r2, [sp, #0x000]
	str r1, [sp, #0x004]
	ldr r3, [sp, #0x01C]
	str r3, [sp, #0x008]
	mov r0, r10
	adds r1, r7, #0x0
	mov r2, r9
	ldr r3, [sp, #0x018]
	bl sub_810E03C
	movs r0, #0x18
	ands r0, r6
	cmp r0, #0x00
	bne _0810DD26
	ldr r4, [sp, #0x018]
	cmp r4, #0x01
	beq _0810DD26
	ldr r1, [sp, #0x00C]
	ldr r2, _0810DD58 @ =0x0000012B
	adds r0, r1, r2
	ldrb r1, [r0, #0x00]
	cmp r1, #0x04
	bne _0810DD00
	movs r0, #0x06
	ands r0, r6
	cmp r0, #0x00
	beq _0810DD16
_0810DD00:
	cmp r1, #0x05
	bne _0810DD0C
	movs r0, #0x06
	ands r0, r6
	cmp r0, #0x02
	beq _0810DD16
_0810DD0C:
	cmp r1, #0x06
	bne _0810DD26
	ands r6, r1
	cmp r6, #0x04
	bne _0810DD26
_0810DD16:
	ldr r0, _0810DD5C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r1, r7, #0x0
	adds r1, #0xBA
	ldrh r1, [r1, #0x00]
	ldr r3, _0810DD60 @ =0x000002D6
	adds r0, r0, r3
	strh r1, [r0, #0x00]
_0810DD26:
	ldr r4, [sp, #0x010]
	ldr r1, _0810DD64 @ =0x00000111
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810DD68
	adds r0, r4, #0x0
	adds r0, #0xF6
	movs r2, #0x00
	ldsh r4, [r0, r2]
	cmp r4, #0x00
	bne _0810DD68
	ldr r0, [sp, #0x024]
	bl sub_8086700
	ldr r3, [sp, #0x010]
	movs r1, #0x8F
	lsls r1, r1, #0x01
	adds r0, r3, r1
	strh r4, [r0, #0x00]
	movs r0, #0x01
	negs r0, r0
	b _0810DD6A
_0810DD58: .4byte 0x0000012B
_0810DD5C: .4byte 0x03000FD8
_0810DD60: .4byte 0x000002D6
_0810DD64: .4byte 0x00000111
_0810DD68:
	movs r0, #0x00
_0810DD6A:
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_810DD7C
sub_810DD7C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	ldr r0, [r4, #0x28]
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r1, #0x06
	ands r1, r0
	cmp r1, #0x02
	beq _0810DD9A
	cmp r1, #0x04
	beq _0810DD9A
	b _0810DEAE
_0810DD9A:
	ldr r0, [r6, #0x6C]
	ldrh r0, [r0, #0x0C]
	mov r12, r0
	ldr r0, [r6, #0x28]
	movs r1, #0x85
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	ldr r3, [r4, #0x28]
	movs r2, #0x82
	lsls r2, r2, #0x01
	adds r0, r3, r2
	movs r2, #0x00
	ldsh r5, [r0, r2]
	movs r2, #0x86
	lsls r2, r2, #0x01
	adds r0, r3, r2
	ldrh r3, [r0, #0x00]
	movs r0, #0x66
	mov r2, r12
	muls r2, r0
	adds r0, r2, #0x0
	muls r0, r1
	cmp r0, #0x00
	bge _0810DDCE
	adds r0, #0xFF
_0810DDCE:
	asrs r2, r0, #0x08
	lsls r0, r5, #0x01
	adds r0, r0, r5
	lsls r1, r0, #0x04
	adds r0, r0, r1
	muls r0, r3
	cmp r0, #0x00
	bge _0810DDE0
	adds r0, #0xFF
_0810DDE0:
	asrs r0, r0, #0x08
	subs r2, r2, r0
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0810DDEC
	adds r0, #0xFF
_0810DDEC:
	asrs r2, r0, #0x08
	cmp r2, #0x00
	bgt _0810DDF4
	movs r2, #0x01
_0810DDF4:
	movs r3, #0x00
	cmp r7, #0x02
	beq _0810DE20
	cmp r7, #0x01
	bne _0810DE08
	adds r0, r4, #0x0
	adds r0, #0xB2
	strh r3, [r0, #0x00]
	movs r3, #0x01
	b _0810DE26
_0810DE08:
	cmp r7, #0x03
	bne _0810DE20
	adds r1, r4, #0x0
	adds r1, #0xB2
	movs r3, #0x80
	lsls r3, r3, #0x03
	adds r0, r3, #0x0
	ldrh r3, [r1, #0x00]
	adds r0, r0, r3
	strh r0, [r1, #0x00]
	movs r3, #0x02
	b _0810DE26
_0810DE20:
	adds r0, r4, #0x0
	adds r0, #0xB2
	strh r3, [r0, #0x00]
_0810DE26:
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _0810DE2E
	adds r0, #0xFF
_0810DE2E:
	asrs r0, r0, #0x08
	str r0, [sp, #0x000]
	ldr r0, [r4, #0x18]
	cmp r0, #0x00
	bge _0810DE3A
	adds r0, #0xFF
_0810DE3A:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_810E03C
	ldr r2, [r4, #0x28]
	ldr r1, _0810DE78 @ =0x00000111
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810DE7C
	adds r0, r2, #0x0
	adds r0, #0xF6
	movs r2, #0x00
	ldsh r5, [r0, r2]
	cmp r5, #0x00
	bne _0810DE7C
	adds r0, r4, #0x0
	bl sub_8086700
	ldr r0, [r4, #0x28]
	movs r3, #0x8F
	lsls r3, r3, #0x01
	adds r0, r0, r3
	strh r5, [r0, #0x00]
	b _0810DEAE
_0810DE78: .4byte 0x00000111
_0810DE7C:
	ldr r0, [r6, #0x6C]
	cmp r0, #0x00
	beq _0810DE94
	ldrb r1, [r0, #0x08]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0810DE94
	ldr r0, [r6, #0x54]
	cmp r0, #0x00
	beq _0810DE94
	str r0, [r6, #0x4C]
_0810DE94:
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	beq _0810DE9E
	bl sub_807C298
_0810DE9E:
	ldr r3, [r4, #0x58]
	cmp r3, #0x00
	beq _0810DEAE
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r2, #0x00
	bl _call_via_r3
_0810DEAE:
	movs r0, #0x01
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_810DEB8
sub_810DEB8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	mov r8, r0
	movs r0, #0x90
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r1, [r0, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x00
	beq _0810DEE4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x05
	bl sub_81DD77C
	adds r6, r0, #0x2
	b _0810DEF2
_0810DEE4:
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x09
	bl sub_81DD77C
	adds r6, r0, #0x4
_0810DEF2:
	ldr r0, _0810DF18 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0D]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0810DF02
	lsls r6, r6, #0x01
_0810DF02:
	mov r1, r8
	adds r1, #0xF6
	movs r2, #0x00
	ldsh r0, [r1, r2]
	subs r0, r0, r6
	adds r7, r1, #0x0
	cmp r0, #0x00
	bge _0810DF1C
	movs r0, #0x00
	b _0810DF20
	.byte 0x00, 0x00
_0810DF18: .4byte 0x03000FD8
_0810DF1C:
	ldrh r0, [r7, #0x00]
	subs r0, r0, r6
_0810DF20:
	strh r0, [r7, #0x00]
	ldr r0, _0810E014 @ =0x00000111
	add r0, r8
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _0810DF46
	movs r0, #0x00
	ldsh r5, [r7, r0]
	cmp r5, #0x00
	bne _0810DF46
	adds r0, r4, #0x0
	bl sub_8086700
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r8
	strh r5, [r0, #0x00]
_0810DF46:
	adds r0, r4, #0x0
	adds r0, #0xBA
	movs r3, #0x00
	strh r6, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xC2
	movs r0, #0x04
	strb r0, [r1, #0x00]
	ldr r1, [r4, #0x10]
	cmp r1, #0x00
	bge _0810DF5E
	adds r1, #0xFF
_0810DF5E:
	asrs r1, r1, #0x08
	ldr r0, [r4, #0x28]
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x04]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r4, #0x0
	adds r1, #0xBC
	strh r0, [r1, #0x00]
	ldr r1, [r4, #0x14]
	cmp r1, #0x00
	bge _0810DF7C
	adds r1, #0xFF
_0810DF7C:
	asrs r1, r1, #0x08
	ldr r0, [r4, #0x28]
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x05]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r2, r4, #0x0
	adds r2, #0xBE
	strh r0, [r2, #0x00]
	ldr r1, [r4, #0x18]
	cmp r1, #0x00
	bge _0810DF9A
	adds r1, #0xFF
_0810DF9A:
	asrs r1, r1, #0x08
	ldr r0, [r4, #0x28]
	adds r0, #0xE4
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x06]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	adds r0, r0, r1
	adds r1, r4, #0x0
	adds r1, #0xC0
	strh r0, [r1, #0x00]
	mov r6, r8
	adds r6, #0xEC
	movs r1, #0x00
	ldsh r0, [r6, r1]
	cmp r0, #0x00
	bge _0810E024
	adds r0, r4, #0x0
	adds r0, #0xB8
	ldr r1, _0810E018 @ =0x00002020
	strh r1, [r0, #0x00]
	movs r2, #0x00
	ldsh r0, [r7, r2]
	cmp r0, #0x00
	bne _0810DFFC
	ldr r4, _0810E01C @ =0x03000FD8
	ldr r1, [r4, #0x00]
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r1, r1, r5
	ldrb r2, [r1, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r2
	movs r3, #0x01
	orrs r0, r3
	strb r0, [r1, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r6, #0x00]
	mvns r1, r1
	adds r2, r2, r5
	ands r1, r3
	lsls r1, r1, #0x02
	ldrb r3, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
_0810DFFC:
	movs r1, #0x00
	ldsh r0, [r6, r1]
	movs r1, #0x01
	negs r1, r1
	ldr r2, _0810E020 @ =0x0000014D
	cmp r0, r1
	bne _0810E00C
	movs r2, #0xE7
_0810E00C:
	adds r0, r2, #0x0
	bl MusicPlayerPlaySfx
	b _0810E02C
_0810E014: .4byte 0x00000111
_0810E018: .4byte 0x00002020
_0810E01C: .4byte 0x03000FD8
_0810E020: .4byte 0x0000014D
_0810E024:
	adds r1, r4, #0x0
	adds r1, #0xB8
	ldr r0, _0810E038 @ =0x00000193
	strh r0, [r1, #0x00]
_0810E02C:
	movs r0, #0x01
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_0810E038: .4byte 0x00000193
	thumb_func_start sub_810E03C
sub_810E03C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	mov r9, r0
	adds r7, r1, #0x0
	mov r8, r2
	mov r10, r3
	ldr r0, [r7, #0x28]
	cmp r0, #0x00
	bne _0810E074
	ldr r0, _0810E06C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, _0810E070 @ =0x000002C1
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	b _0810E34C
	.byte 0x00, 0x00
_0810E06C: .4byte 0x03000FD8
_0810E070: .4byte 0x000002C1
_0810E074:
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810E0B4
	ldr r0, _0810E0AC @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r2, _0810E0B0 @ =0x000002C1
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r3, [sp, #0x02C]
	str r3, [sp, #0x000]
	ldr r4, [sp, #0x030]
	str r4, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	mov r0, r9
	adds r1, r7, #0x0
	mov r2, r8
	mov r3, r10
	bl sub_810E360
	b _0810E34C
	.byte 0x00, 0x00
_0810E0AC: .4byte 0x03000FD8
_0810E0B0: .4byte 0x000002C1
_0810E0B4:
	ldr r2, _0810E120 @ =0x03000FD8
	ldr r0, [r2, #0x00]
	ldr r1, _0810E124 @ =0x000002C1
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	adds r4, r2, #0x0
	cmp r3, #0x00
	beq _0810E0CE
	b _0810E1FE
_0810E0CE:
	mov r2, r9
	ldr r0, [r2, #0x28]
	movs r2, #0x92
	lsls r2, r2, #0x01
	adds r1, r0, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _0810E0EE
	mov r2, r8
	muls r2, r0
	cmp r2, #0x00
	bge _0810E0E8
	adds r2, #0xFF
_0810E0E8:
	asrs r2, r2, #0x08
	mov r8, r2
	strh r3, [r1, #0x00]
_0810E0EE:
	mov r3, r9
	ldr r0, [r3, #0x28]
	ldr r1, _0810E128 @ =0x0000012B
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x09
	beq _0810E0FE
	b _0810E1FE
_0810E0FE:
	mov r2, r8
	cmp r2, #0x00
	ble _0810E186
	ldr r0, _0810E12C @ =0x03000FF4
	ldr r1, [r0, #0x00]
	adds r2, r1, #0x0
	adds r2, #0x8A
	ldrb r1, [r2, #0x00]
	adds r3, r0, #0x0
	cmp r1, #0xFF
	beq _0810E130
	adds r0, r1, #0x0
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r0, r1, #0x04
	adds r1, r1, r0
	b _0810E132
_0810E120: .4byte 0x03000FD8
_0810E124: .4byte 0x000002C1
_0810E128: .4byte 0x0000012B
_0810E12C: .4byte 0x03000FF4
_0810E130:
	movs r1, #0x00
_0810E132:
	adds r2, r1, #0x0
	ldr r3, [r3, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x8B
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E14A
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r0, r1, #0x04
	adds r1, r1, r0
	adds r2, r2, r1
_0810E14A:
	adds r1, r3, #0x0
	adds r1, #0x8C
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E158
	lsls r0, r0, #0x06
	adds r2, r2, r0
_0810E158:
	adds r1, r3, #0x0
	adds r1, #0x8D
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E176
	movs r1, #0x4C
	muls r0, r1
	adds r0, r2, r0
	cmp r0, #0x00
	bge _0810E16E
	adds r0, #0xFF
_0810E16E:
	asrs r0, r0, #0x08
	mov r3, r8
	adds r2, r3, r0
	b _0810E1FC
_0810E176:
	adds r0, r2, #0x0
	cmp r0, #0x00
	bge _0810E17E
	adds r0, #0xFF
_0810E17E:
	asrs r0, r0, #0x08
	mov r1, r8
	adds r2, r1, r0
	b _0810E1FC
_0810E186:
	ldr r0, _0810E1A4 @ =0x03000FF4
	ldr r1, [r0, #0x00]
	adds r2, r1, #0x0
	adds r2, #0x8A
	ldrb r1, [r2, #0x00]
	adds r3, r0, #0x0
	cmp r1, #0xFF
	beq _0810E1A8
	adds r0, r1, #0x0
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r0, r1, #0x04
	adds r1, r1, r0
	b _0810E1AA
	.byte 0x00, 0x00
_0810E1A4: .4byte 0x03000FF4
_0810E1A8:
	movs r1, #0x00
_0810E1AA:
	adds r2, r1, #0x0
	ldr r3, [r3, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x8B
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E1C2
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r0, r1, #0x04
	adds r1, r1, r0
	adds r2, r2, r1
_0810E1C2:
	adds r1, r3, #0x0
	adds r1, #0x8C
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E1D0
	lsls r0, r0, #0x06
	adds r2, r2, r0
_0810E1D0:
	adds r1, r3, #0x0
	adds r1, #0x8D
	ldrb r0, [r1, #0x00]
	cmp r0, #0xFF
	beq _0810E1EE
	movs r1, #0x4C
	muls r0, r1
	adds r0, r2, r0
	cmp r0, #0x00
	bge _0810E1E6
	adds r0, #0xFF
_0810E1E6:
	asrs r0, r0, #0x08
	mov r3, r8
	subs r2, r3, r0
	b _0810E1FC
_0810E1EE:
	adds r0, r2, #0x0
	cmp r0, #0x00
	bge _0810E1F6
	adds r0, #0xFF
_0810E1F6:
	asrs r0, r0, #0x08
	mov r1, r8
	subs r2, r1, r0
_0810E1FC:
	mov r8, r2
_0810E1FE:
	ldr r1, [r4, #0x00]
	ldr r2, _0810E250 @ =0x000002C1
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x0D]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0810E220
	mov r3, r8
	lsls r3, r3, #0x01
	mov r8, r3
_0810E220:
	adds r2, r7, #0x0
	adds r2, #0x76
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r7, #0x0
	adds r0, #0x77
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	cmp r2, #0x00
	bne _0810E2C4
	ldr r0, [r7, #0x28]
	adds r1, r0, #0x0
	adds r1, #0xF6
	movs r4, #0x00
	ldsh r0, [r1, r4]
	cmp r0, r8
	bgt _0810E254
	strh r2, [r1, #0x00]
	b _0810E25C
_0810E250: .4byte 0x000002C1
_0810E254:
	ldrh r0, [r1, #0x00]
	mov r2, r8
	subs r0, r0, r2
	strh r0, [r1, #0x00]
_0810E25C:
	mov r3, r8
	cmp r3, #0x00
	bge _0810E28E
	ldr r0, [r7, #0x28]
	adds r2, r0, #0x0
	adds r2, #0xF6
	adds r0, #0xF8
	movs r4, #0x00
	ldsh r1, [r2, r4]
	ldrh r3, [r0, #0x00]
	movs r4, #0x00
	ldsh r0, [r0, r4]
	cmp r1, r0
	ble _0810E27A
	strh r3, [r2, #0x00]
_0810E27A:
	mov r0, r8
	negs r0, r0
	mov r8, r0
	mov r5, r9
	adds r5, #0xC8
	mov r4, r9
	adds r4, #0xCC
	mov r6, r9
	adds r6, #0xCA
	b _0810E2B2
_0810E28E:
	mov r0, r9
	adds r0, #0xC8
	ldrh r1, [r0, #0x00]
	adds r5, r0, #0x0
	mov r4, r9
	adds r4, #0xCC
	mov r6, r9
	adds r6, #0xCA
	cmp r1, #0x00
	beq _0810E2B2
	ldr r0, [r7, #0x28]
	ldrh r1, [r5, #0x00]
	ldrb r2, [r4, #0x00]
	lsls r2, r2, #0x19
	lsrs r2, r2, #0x19
	ldrh r3, [r6, #0x00]
	bl sub_8107D58
_0810E2B2:
	movs r2, #0x00
	strh r2, [r5, #0x00]
	ldrb r1, [r4, #0x00]
	movs r0, #0x80
	negs r0, r0
	ands r0, r1
	strb r0, [r4, #0x00]
	strh r2, [r6, #0x00]
	ldr r4, _0810E2E0 @ =0x03000FD8
_0810E2C4:
	ldr r0, [r4, #0x00]
	ldr r0, [r0, #0x7C]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0810E2E4
	movs r0, #0x20
	bl sub_80F75D8
	ldr r0, [r7, #0x28]
	bl sub_80F77AC
	b _0810E2F2
_0810E2E0: .4byte 0x03000FD8
_0810E2E4:
	movs r0, #0x80
	lsls r0, r0, #0x04
	bl sub_80F75D8
	ldr r0, [r7, #0x28]
	bl sub_80F7770
_0810E2F2:
	adds r0, r7, #0x0
	adds r0, #0xB4
	mov r2, r9
	str r2, [r0, #0x00]
	ldr r0, [r2, #0x6C]
	cmp r0, #0x00
	beq _0810E318
	ldr r3, [r0, #0x00]
	ldrh r1, [r3, #0x00]
	ldr r0, _0810E35C @ =0x00000193
	cmp r1, r0
	beq _0810E312
	mov r4, r10
	lsls r0, r4, #0x01
	adds r0, r0, r3
	ldrh r1, [r0, #0x00]
_0810E312:
	adds r0, r7, #0x0
	adds r0, #0xB8
	strh r1, [r0, #0x00]
_0810E318:
	adds r0, r7, #0x0
	adds r0, #0xBA
	mov r1, r8
	strh r1, [r0, #0x00]
	adds r1, r7, #0x0
	adds r1, #0xC2
	ldr r0, [sp, #0x034]
	strb r0, [r1, #0x00]
	adds r0, r7, #0x0
	adds r0, #0xBC
	mov r2, sp
	ldrh r2, [r2, #0x2C]
	strh r2, [r0, #0x00]
	ldr r0, [r7, #0x14]
	cmp r0, #0x00
	bge _0810E33A
	adds r0, #0xFF
_0810E33A:
	asrs r0, r0, #0x08
	adds r1, r7, #0x0
	adds r1, #0xBE
	strh r0, [r1, #0x00]
	adds r0, r7, #0x0
	adds r0, #0xC0
	mov r3, sp
	ldrh r3, [r3, #0x30]
	strh r3, [r0, #0x00]
_0810E34C:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0810E35C: .4byte 0x00000193
	thumb_func_start sub_810E360
sub_810E360:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	mov r10, r2
	str r3, [sp, #0x000]
	ldr r0, [r6, #0x28]
	mov r8, r0
	cmp r0, #0x00
	bne _0810E37E
	b _0810E5AE
_0810E37E:
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r5, [r0, r1]
	movs r1, #0x02
	negs r1, r1
	str r0, [sp, #0x004]
	cmp r5, r1
	bne _0810E39A
	adds r2, r7, #0x0
	adds r2, #0x77
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
_0810E39A:
	movs r0, #0x01
	negs r0, r0
	cmp r5, r0
	bne _0810E3AE
	adds r2, r7, #0x0
	adds r2, #0x77
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
_0810E3AE:
	adds r2, r6, #0x0
	adds r2, #0x76
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r7, #0x28]
	movs r2, #0x92
	lsls r2, r2, #0x01
	adds r1, r0, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _0810E3DA
	mov r2, r10
	muls r2, r0
	cmp r2, #0x00
	bge _0810E3D2
	adds r2, #0xFF
_0810E3D2:
	asrs r2, r2, #0x08
	mov r10, r2
	movs r0, #0x00
	strh r0, [r1, #0x00]
_0810E3DA:
	ldr r4, _0810E438 @ =0x03000FD8
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x0D]
	movs r3, #0x01
	mov r12, r3
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0810E3F2
	mov r0, r10
	lsls r0, r0, #0x01
	mov r10, r0
_0810E3F2:
	mov r0, r8
	adds r0, #0xF6
	movs r3, #0x00
	ldsh r1, [r0, r3]
	mov r9, r0
	cmp r1, r10
	bgt _0810E43C
	movs r0, #0x00
	mov r1, r9
	strh r0, [r1, #0x00]
	movs r3, #0xB0
	lsls r3, r3, #0x02
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	subs r0, #0x04
	ands r0, r1
	mov r1, r12
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	ldr r0, [sp, #0x004]
	ldrb r1, [r0, #0x00]
	mvns r1, r1
	adds r2, r2, r3
	mov r3, r12
	ands r1, r3
	lsls r1, r1, #0x02
	ldrb r3, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _0810E446
	.byte 0x00, 0x00
_0810E438: .4byte 0x03000FD8
_0810E43C:
	mov r1, r9
	ldrh r0, [r1, #0x00]
	mov r2, r10
	subs r0, r0, r2
	strh r0, [r1, #0x00]
_0810E446:
	ldr r4, [r7, #0x6C]
	cmp r4, #0x00
	beq _0810E47C
	ldr r3, _0810E474 @ =0x084FB814
	ldr r0, [r4, #0x00]
	ldrh r0, [r0, #0x00]
	lsls r2, r0, #0x01
	adds r2, r2, r0
	ldr r0, [sp, #0x000]
	adds r2, r2, r0
	lsls r2, r2, #0x01
	ldr r0, _0810E478 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x0C]
	lsrs r1, r1, #0x07
	lsls r0, r1, #0x03
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	adds r2, r2, r3
	ldrh r2, [r2, #0x00]
	b _0810E47E
	.byte 0x00, 0x00
_0810E474: .4byte 0x084FB814
_0810E478: .4byte 0x03000FD8
_0810E47C:
	movs r2, #0x00
_0810E47E:
	adds r0, r6, #0x0
	adds r0, #0xB8
	strh r2, [r0, #0x00]
	cmp r4, #0x00
	beq _0810E4B2
	ldr r0, [r4, #0x00]
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810E4B2
	movs r4, #0x01
	negs r4, r4
	cmp r5, r4
	bne _0810E4A0
	movs r0, #0x73
	adds r1, r5, #0x0
	bl MusicPlayerPlaySfx
_0810E4A0:
	movs r0, #0x02
	negs r0, r0
	cmp r5, r0
	bne _0810E4D0
	movs r0, #0x73
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
	b _0810E4D0
_0810E4B2:
	movs r1, #0x01
	negs r1, r1
	cmp r5, r1
	bne _0810E4C2
	movs r0, #0x72
	bl MusicPlayerPlaySfx
	b _0810E4D0
_0810E4C2:
	movs r0, #0x02
	negs r0, r0
	cmp r5, r0
	bne _0810E4D0
	movs r0, #0x72
	bl MusicPlayerPlaySfx
_0810E4D0:
	movs r0, #0x8F
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r5, [r0, #0x00]
	mov r1, r9
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	beq _0810E540
	adds r0, r7, #0x0
	adds r0, #0xC8
	ldrh r1, [r0, #0x00]
	adds r4, r0, #0x0
	cmp r1, #0x00
	beq _0810E540
	ldrh r1, [r4, #0x00]
	adds r0, #0x04
	ldrb r2, [r0, #0x00]
	lsls r2, r2, #0x19
	lsrs r2, r2, #0x19
	subs r0, #0x02
	ldrh r3, [r0, #0x00]
	mov r0, r8
	bl sub_8107D58
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0810E540
	ldrh r1, [r4, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	beq _0810E538
	cmp r1, r0
	ble _0810E520
	movs r0, #0x80
	lsls r0, r0, #0x02
	cmp r1, r0
	beq _0810E538
	b _0810E540
_0810E520:
	cmp r1, #0x02
	bgt _0810E540
	cmp r1, #0x01
	blt _0810E540
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _0810E540
	adds r0, r6, #0x0
	bl sub_807DAD4
	b _0810E540
_0810E538:
	ldrh r1, [r4, #0x00]
	adds r0, r6, #0x0
	bl sub_807DAD4
_0810E540:
	movs r0, #0x80
	lsls r0, r0, #0x02
	ands r5, r0
	cmp r5, #0x00
	beq _0810E566
	movs r2, #0x8F
	lsls r2, r2, #0x01
	add r2, r8
	ldrh r1, [r2, #0x00]
	ldr r0, _0810E5C0 @ =0x0000FCFF
	ands r0, r1
	strh r0, [r2, #0x00]
	ldr r2, _0810E5C4 @ =0x00000121
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x71
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0810E566:
	adds r0, r6, #0x0
	adds r0, #0xB4
	str r7, [r0, #0x00]
	adds r0, #0x06
	mov r3, r10
	strh r3, [r0, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xC2
	ldr r0, [sp, #0x030]
	strb r0, [r1, #0x00]
	subs r1, #0x06
	ldr r0, [sp, #0x028]
	strh r0, [r1, #0x00]
	ldr r0, [r6, #0x14]
	cmp r0, #0x00
	bge _0810E588
	adds r0, #0xFF
_0810E588:
	asrs r0, r0, #0x08
	adds r1, r6, #0x0
	adds r1, #0xBE
	strh r0, [r1, #0x00]
	adds r1, #0x02
	ldr r0, [sp, #0x02C]
	strh r0, [r1, #0x00]
	ldr r0, _0810E5C8 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, _0810E5CC @ =0x000002C1
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x01
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x09
	bl sub_80F75D8
_0810E5AE:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810E5C0: .4byte 0x0000FCFF
_0810E5C4: .4byte 0x00000121
_0810E5C8: .4byte 0x03000FD8
_0810E5CC: .4byte 0x000002C1
	thumb_func_start sub_810E5D0
sub_810E5D0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	mov r10, r0
	mov r9, r1
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	beq _0810E5F0
	bl _0810F5D0
_0810E5F0:
	movs r0, #0x18
	ands r0, r2
	mov r1, r10
	ldr r3, [r1, #0x28]
	cmp r0, #0x08
	beq _0810E600
	bl _0810F094
_0810E600:
	movs r0, #0x7F
	ands r0, r2
	subs r0, #0x08
	cmp r0, #0x45
	bls _0810E60E
	bl _0810F5D0
_0810E60E:
	lsls r0, r0, #0x02
	ldr r1, _0810E618 @ =0x0810E61C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_0810E618: .4byte 0x0810E61C
	.byte 0x34, 0xE7, 0x10, 0x08, 0x4E, 0xEC, 0x10, 0x08, 0xDC, 0xE9, 0x10, 0x08, 0x68, 0xED, 0x10, 0x08
	.byte 0x0E, 0xEB, 0x10, 0x08, 0xA0, 0xEF, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0x60, 0xE8, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0xAC, 0xEE, 0x10, 0x08
	.byte 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08, 0xD0, 0xF5, 0x10, 0x08
	.byte 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08
	.byte 0x90, 0xF0, 0x10, 0x08, 0x90, 0xF0, 0x10, 0x08, 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24
	.byte 0x64, 0x00, 0x18, 0x19, 0x00, 0x25, 0x47, 0x5F, 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x06, 0x88
	.byte 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23, 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x24, 0x05, 0x5F, 0x08, 0x33
	.byte 0xC8, 0x18, 0x00, 0x88, 0x80, 0x46, 0x07, 0x48, 0x00, 0x68, 0x07, 0x4C, 0x00, 0x19, 0x00, 0x78
	.byte 0x80, 0x09, 0x01, 0x30, 0x02, 0x28, 0x0E, 0xD0, 0x02, 0x28, 0x07, 0xDC, 0x01, 0x28, 0x08, 0xD0
	.byte 0x11, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x07, 0xD0
	.byte 0x09, 0xE0, 0xF5, 0x24, 0x08, 0xE0, 0x01, 0x4C, 0x06, 0xE0, 0x00, 0x00, 0x33, 0x01, 0x00, 0x00
	.byte 0xB8, 0x24, 0x64, 0x00, 0x00, 0xE0, 0x01, 0x24, 0x66, 0x20, 0x3B, 0x1C, 0x43, 0x43, 0x18, 0x1C
	.byte 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x03, 0x12, 0x68, 0x00, 0x40, 0x19, 0x01, 0x01
	.byte 0x40, 0x18, 0x45, 0x46, 0x45, 0x43, 0x28, 0x1C, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12
	.byte 0x1B, 0x1A, 0x06, 0x48, 0x83, 0x42, 0x01, 0xDC, 0x80, 0x23, 0x9B, 0x00, 0x08, 0x2A, 0x2B, 0xD8
	.byte 0x90, 0x00, 0x03, 0x49, 0x40, 0x18, 0x00, 0x68, 0x87, 0x46, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00
	.byte 0xF0, 0xE7, 0x10, 0x08, 0x14, 0xE8, 0x10, 0x08, 0x34, 0xE8, 0x10, 0x08, 0x34, 0xE8, 0x10, 0x08
	.byte 0x24, 0xE8, 0x10, 0x08, 0x18, 0xE8, 0x10, 0x08, 0x1E, 0xE8, 0x10, 0x08, 0x34, 0xE8, 0x10, 0x08
	.byte 0x24, 0xE8, 0x10, 0x08, 0x2A, 0xE8, 0x10, 0x08, 0x80, 0x20, 0x0F, 0xE0, 0x80, 0x20, 0x80, 0x00
	.byte 0x0C, 0xE0, 0xA0, 0x20, 0x80, 0x00, 0x09, 0xE0, 0xC0, 0x20, 0x40, 0x00, 0x06, 0xE0, 0x01, 0x48
	.byte 0x04, 0xE0, 0x00, 0x00, 0x33, 0x02, 0x00, 0x00, 0x80, 0x20, 0x40, 0x00, 0x58, 0x43, 0x00, 0x28
	.byte 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x60, 0x43, 0x00, 0x28, 0x01, 0xDA, 0x04, 0x4E, 0x80, 0x19
	.byte 0x00, 0x14, 0x00, 0x28, 0x01, 0xDD, 0x00, 0xF0, 0xBE, 0xFE, 0x01, 0x20, 0x00, 0xF0, 0xBB, 0xFE
	.byte 0xFF, 0xFF, 0x00, 0x00, 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x21, 0x49, 0x00, 0x58, 0x18
	.byte 0x00, 0x24, 0x07, 0x5F, 0x85, 0x25, 0x6D, 0x00, 0x58, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A
	.byte 0x82, 0x23, 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x24, 0x05, 0x5F, 0x08, 0x33, 0xC8, 0x18, 0x00, 0x88
	.byte 0x80, 0x46, 0x07, 0x49, 0x08, 0x68, 0x07, 0x4C, 0x00, 0x19, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30
	.byte 0x0C, 0x1C, 0x02, 0x28, 0x0D, 0xD0, 0x02, 0x28, 0x06, 0xDC, 0x01, 0x28, 0x07, 0xD0, 0x11, 0xE0
	.byte 0xD8, 0x0F, 0x00, 0x03, 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x07, 0xD0, 0x0A, 0xE0, 0xF5, 0x20
	.byte 0x09, 0xE0, 0x01, 0x49, 0x89, 0x46, 0x07, 0xE0, 0x33, 0x01, 0x00, 0x00, 0xB8, 0x23, 0x5B, 0x00
	.byte 0x99, 0x46, 0x01, 0xE0, 0x01, 0x20, 0x81, 0x46, 0x66, 0x20, 0x3B, 0x1C, 0x43, 0x43, 0x18, 0x1C
	.byte 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x03, 0x12, 0x68, 0x00, 0x40, 0x19, 0x01, 0x01
	.byte 0x40, 0x18, 0x41, 0x46, 0x41, 0x43, 0x08, 0x1C, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12
	.byte 0x1B, 0x1A, 0x06, 0x48, 0x83, 0x42, 0x01, 0xDC, 0x80, 0x23, 0x9B, 0x00, 0x08, 0x2A, 0x4E, 0xD8
	.byte 0x90, 0x00, 0x03, 0x49, 0x40, 0x18, 0x00, 0x68, 0x87, 0x46, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00
	.byte 0x20, 0xE9, 0x10, 0x08, 0x44, 0xE9, 0x10, 0x08, 0x44, 0xE9, 0x10, 0x08, 0x78, 0xE9, 0x10, 0x08
	.byte 0x48, 0xE9, 0x10, 0x08, 0x78, 0xE9, 0x10, 0x08, 0x60, 0xE9, 0x10, 0x08, 0x78, 0xE9, 0x10, 0x08
	.byte 0x8E, 0xE9, 0x10, 0x08, 0xA6, 0xE9, 0x10, 0x08, 0x80, 0x22, 0x32, 0xE0, 0x20, 0x68, 0x01, 0x6F
	.byte 0x40, 0x6F, 0x49, 0x6B, 0x40, 0x6B, 0xC0, 0x22, 0x52, 0x00, 0x81, 0x42, 0x29, 0xD1, 0xA0, 0x22
	.byte 0x92, 0x00, 0x26, 0xE0, 0x20, 0x68, 0x01, 0x6F, 0x40, 0x6F, 0x49, 0x6B, 0x40, 0x6B, 0x80, 0x22
	.byte 0x92, 0x00, 0x81, 0x42, 0x1D, 0xD1, 0xC0, 0x22, 0x92, 0x00, 0x1A, 0xE0, 0x20, 0x68, 0x01, 0x6F
	.byte 0x40, 0x6F, 0x49, 0x6B, 0x40, 0x6B, 0x80, 0x22, 0x52, 0x00, 0x81, 0x42, 0x11, 0xD1, 0x80, 0x32
	.byte 0x0F, 0xE0, 0x20, 0x68, 0x01, 0x6F, 0x40, 0x6F, 0x49, 0x6B, 0x40, 0x6B, 0xA0, 0x22, 0x92, 0x00
	.byte 0x81, 0x42, 0x06, 0xD1, 0x80, 0x22, 0xD2, 0x00, 0x03, 0xE0, 0x33, 0x22, 0x01, 0xE0, 0x80, 0x22
	.byte 0x52, 0x00, 0x18, 0x1C, 0x50, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x02, 0x12, 0x48, 0x46
	.byte 0x50, 0x43, 0x00, 0x28, 0x01, 0xDA, 0x05, 0x4A, 0x80, 0x18, 0x02, 0x14, 0x00, 0x2A, 0x01, 0xDD
	.byte 0x00, 0xF0, 0xF8, 0xFD, 0x01, 0x22, 0x00, 0xF0, 0xF5, 0xFD, 0x00, 0x00, 0xFF, 0xFF, 0x00, 0x00
	.byte 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19, 0x00, 0x25, 0x47, 0x5F
	.byte 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23, 0x5B, 0x00
	.byte 0xC8, 0x18, 0x00, 0x25, 0x44, 0x5F, 0x08, 0x33, 0xC8, 0x18, 0x00, 0x88, 0x80, 0x46, 0x07, 0x48
	.byte 0x00, 0x68, 0x07, 0x4D, 0x40, 0x19, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30, 0x02, 0x28, 0x0E, 0xD0
	.byte 0x02, 0x28, 0x07, 0xDC, 0x01, 0x28, 0x08, 0xD0, 0x10, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03
	.byte 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x05, 0xD0, 0x08, 0xE0, 0xCC, 0x25, 0x07, 0xE0, 0x80, 0x25
	.byte 0x6D, 0x00, 0x04, 0xE0, 0x00, 0x4D, 0x02, 0xE0, 0x33, 0x01, 0x00, 0x00, 0x01, 0x25, 0x66, 0x20
	.byte 0x3B, 0x1C, 0x43, 0x43, 0x18, 0x1C, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x03, 0x12
	.byte 0x60, 0x00, 0x00, 0x19, 0x01, 0x01, 0x40, 0x18, 0x46, 0x46, 0x46, 0x43, 0x30, 0x1C, 0x00, 0x28
	.byte 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x1B, 0x1A, 0x06, 0x48, 0x83, 0x42, 0x01, 0xDC, 0x80, 0x23
	.byte 0x9B, 0x00, 0x05, 0x2A, 0x00, 0xD9, 0x60, 0xE1, 0x90, 0x00, 0x03, 0x49, 0x40, 0x18, 0x00, 0x68
	.byte 0x87, 0x46, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00, 0x98, 0xEA, 0x10, 0x08, 0x42, 0xED, 0x10, 0x08
	.byte 0x46, 0xED, 0x10, 0x08, 0x3C, 0xED, 0x10, 0x08, 0xB0, 0xEA, 0x10, 0x08, 0xB6, 0xEA, 0x10, 0x08
	.byte 0xE2, 0xEA, 0x10, 0x08, 0xD3, 0x20, 0x40, 0x00, 0x49, 0xE1, 0x50, 0x46, 0x24, 0x22, 0x81, 0x5E
	.byte 0xC0, 0x20, 0x40, 0x00, 0x00, 0x29, 0x00, 0xD1, 0x41, 0xE1, 0x66, 0x20, 0x02, 0x29, 0x00, 0xDC
	.byte 0x3D, 0xE1, 0x33, 0x20, 0x04, 0x29, 0x00, 0xDC, 0x39, 0xE1, 0x0C, 0x20, 0x06, 0x29, 0x00, 0xDD
	.byte 0x35, 0xE1, 0x19, 0x20, 0x33, 0xE1, 0x54, 0x46, 0x24, 0x26, 0xA1, 0x5F, 0x80, 0x20, 0x80, 0x00
	.byte 0x00, 0x29, 0x00, 0xD1, 0x2B, 0xE1, 0x99, 0x20, 0x02, 0x29, 0x00, 0xDC, 0x27, 0xE1, 0x4C, 0x20
	.byte 0x04, 0x29, 0x00, 0xDC, 0x23, 0xE1, 0x19, 0x20, 0x06, 0x29, 0x00, 0xDD, 0x1F, 0xE1, 0x33, 0x20
	.byte 0x1D, 0xE1, 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19, 0x00, 0x25
	.byte 0x44, 0x5F, 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x05, 0x88, 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23
	.byte 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x26, 0x83, 0x5F, 0x86, 0x26, 0x76, 0x00, 0x88, 0x19, 0x06, 0x88
	.byte 0x06, 0x48, 0x00, 0x68, 0x06, 0x49, 0x40, 0x18, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30, 0x02, 0x28
	.byte 0x0D, 0xD0, 0x02, 0x28, 0x06, 0xDC, 0x01, 0x28, 0x07, 0xD0, 0x0D, 0xE0, 0xD8, 0x0F, 0x00, 0x03
	.byte 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x04, 0xD0, 0x06, 0xE0, 0xCC, 0x27, 0x05, 0xE0, 0xE6, 0x27
	.byte 0x03, 0xE0, 0x80, 0x27, 0x7F, 0x00, 0x00, 0xE0, 0x01, 0x27, 0x66, 0x20, 0x44, 0x43, 0x20, 0x1C
	.byte 0x68, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x04, 0x12, 0x58, 0x00, 0xC0, 0x18, 0x01, 0x01
	.byte 0x40, 0x18, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x24, 0x1A, 0x06, 0x48
	.byte 0x84, 0x42, 0x01, 0xDC, 0x80, 0x24, 0xA4, 0x00, 0x05, 0x2A, 0x49, 0xD8, 0x90, 0x00, 0x03, 0x49
	.byte 0x40, 0x18, 0x00, 0x68, 0x87, 0x46, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00, 0xBC, 0xEB, 0x10, 0x08
	.byte 0xD4, 0xEB, 0x10, 0x08, 0xD4, 0xEB, 0x10, 0x08, 0xD8, 0xEB, 0x10, 0x08, 0xDC, 0xEB, 0x10, 0x08
	.byte 0xF4, 0xEB, 0x10, 0x08, 0x0C, 0xEC, 0x10, 0x08, 0x80, 0x20, 0x33, 0xE0, 0x40, 0x20, 0x31, 0xE0
	.byte 0x50, 0x46, 0x9C, 0x30, 0x00, 0x68, 0xCC, 0xF0, 0xBF, 0xFE, 0x02, 0x4B, 0x00, 0x4A, 0x16, 0xE0
	.byte 0x99, 0x99, 0xB9, 0x3F, 0x9A, 0x99, 0x99, 0x99, 0x50, 0x46, 0x9C, 0x30, 0x00, 0x68, 0xCC, 0xF0
	.byte 0xB3, 0xFE, 0x02, 0x4B, 0x00, 0x4A, 0x0A, 0xE0, 0x00, 0x00, 0xD0, 0x3F, 0x00, 0x00, 0x00, 0x00
	.byte 0x50, 0x46, 0x9C, 0x30, 0x00, 0x68, 0xCC, 0xF0, 0xA7, 0xFE, 0x06, 0x4B, 0x04, 0x4A, 0xCC, 0xF0
	.byte 0x11, 0xFB, 0x05, 0x4A, 0x05, 0x4B, 0xCC, 0xF0, 0x0D, 0xFB, 0xCC, 0xF0, 0xDB, 0xFE, 0x09, 0xE0
	.byte 0xCC, 0xCC, 0xDC, 0x3F, 0xCD, 0xCC, 0xCC, 0xCC, 0x00, 0x00, 0x70, 0x40, 0x00, 0x00, 0x00, 0x00
	.byte 0x80, 0x20, 0x40, 0x00, 0x60, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x78, 0x43
	.byte 0xA0, 0xE1, 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19, 0x00, 0x25
	.byte 0x47, 0x5F, 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23
	.byte 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x25, 0x44, 0x5F, 0x08, 0x33, 0xC8, 0x18, 0x00, 0x88, 0x80, 0x46
	.byte 0x06, 0x48, 0x00, 0x68, 0x06, 0x4D, 0x40, 0x19, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30, 0x02, 0x28
	.byte 0x0D, 0xD0, 0x02, 0x28, 0x06, 0xDC, 0x01, 0x28, 0x07, 0xD0, 0x0F, 0xE0, 0xD8, 0x0F, 0x00, 0x03
	.byte 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x05, 0xD0, 0x08, 0xE0, 0xCC, 0x25, 0x07, 0xE0, 0x80, 0x25
	.byte 0x6D, 0x00, 0x04, 0xE0, 0x00, 0x4D, 0x02, 0xE0, 0x33, 0x01, 0x00, 0x00, 0x01, 0x25, 0x66, 0x20
	.byte 0x3B, 0x1C, 0x43, 0x43, 0x18, 0x1C, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x03, 0x12
	.byte 0x60, 0x00, 0x00, 0x19, 0x01, 0x01, 0x40, 0x18, 0x46, 0x46, 0x46, 0x43, 0x30, 0x1C, 0x00, 0x28
	.byte 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x1B, 0x1A, 0x05, 0x48, 0x83, 0x42, 0x01, 0xDC, 0x80, 0x23
	.byte 0x9B, 0x00, 0x0A, 0x2A, 0x29, 0xD8, 0x90, 0x00, 0x02, 0x49, 0x40, 0x18, 0x00, 0x68, 0x87, 0x46
	.byte 0xFF, 0x01, 0x00, 0x00, 0x04, 0xED, 0x10, 0x08, 0x42, 0xED, 0x10, 0x08, 0x46, 0xED, 0x10, 0x08
	.byte 0x46, 0xED, 0x10, 0x08, 0x3C, 0xED, 0x10, 0x08, 0x30, 0xED, 0x10, 0x08, 0x36, 0xED, 0x10, 0x08
	.byte 0x3C, 0xED, 0x10, 0x08, 0x42, 0xED, 0x10, 0x08, 0x46, 0xED, 0x10, 0x08, 0x42, 0xED, 0x10, 0x08
	.byte 0x46, 0xED, 0x10, 0x08, 0x80, 0x20, 0x80, 0x00, 0x09, 0xE0, 0xA0, 0x20, 0x80, 0x00, 0x06, 0xE0
	.byte 0xC0, 0x20, 0x40, 0x00, 0x03, 0xE0, 0x80, 0x20, 0x01, 0xE0, 0x80, 0x20, 0x40, 0x00, 0x58, 0x43
	.byte 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x68, 0x43, 0x00, 0x28, 0x00, 0xDB, 0x77, 0xE5
	.byte 0x01, 0x49, 0x40, 0x18, 0x74, 0xE5, 0x00, 0x00, 0xFF, 0xFF, 0x00, 0x00, 0x12, 0x12, 0x0F, 0x20
	.byte 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19, 0x00, 0x25, 0x47, 0x5F, 0x85, 0x26, 0x76, 0x00
	.byte 0x98, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23, 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x25
	.byte 0x44, 0x5F, 0x08, 0x33, 0xC8, 0x18, 0x00, 0x88, 0x80, 0x46, 0x07, 0x48, 0x00, 0x68, 0x07, 0x4D
	.byte 0x40, 0x19, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30, 0x02, 0x28, 0x0E, 0xD0, 0x02, 0x28, 0x07, 0xDC
	.byte 0x01, 0x28, 0x08, 0xD0, 0x11, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xBF, 0x02, 0x00, 0x00
	.byte 0x03, 0x28, 0x07, 0xD0, 0x09, 0xE0, 0xF5, 0x25, 0x08, 0xE0, 0x01, 0x4D, 0x06, 0xE0, 0x00, 0x00
	.byte 0x33, 0x01, 0x00, 0x00, 0xB8, 0x25, 0x6D, 0x00, 0x00, 0xE0, 0x01, 0x25, 0x66, 0x20, 0x3B, 0x1C
	.byte 0x43, 0x43, 0x18, 0x1C, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x03, 0x12, 0x60, 0x00
	.byte 0x00, 0x19, 0x01, 0x01, 0x40, 0x18, 0x46, 0x46, 0x46, 0x43, 0x30, 0x1C, 0x00, 0x28, 0x00, 0xDA
	.byte 0xFF, 0x30, 0x00, 0x12, 0x1B, 0x1A, 0x06, 0x48, 0x83, 0x42, 0x01, 0xDC, 0x80, 0x23, 0x9B, 0x00
	.byte 0x05, 0x2A, 0x37, 0xD8, 0x90, 0x00, 0x03, 0x49, 0x40, 0x18, 0x00, 0x68, 0x87, 0x46, 0x00, 0x00
	.byte 0xFF, 0x01, 0x00, 0x00, 0x24, 0xEE, 0x10, 0x08, 0x3C, 0xEE, 0x10, 0x08, 0x80, 0xEE, 0x10, 0x08
	.byte 0x52, 0xEE, 0x10, 0x08, 0x40, 0xEE, 0x10, 0x08, 0x46, 0xEE, 0x10, 0x08, 0x58, 0xEE, 0x10, 0x08
	.byte 0x80, 0x21, 0x21, 0xE0, 0x80, 0x21, 0x89, 0x00, 0x1E, 0xE0, 0x51, 0x46, 0x24, 0x22, 0x88, 0x5E
	.byte 0x07, 0x21, 0x00, 0x28, 0x18, 0xD1, 0xC0, 0x21, 0x49, 0x00, 0x15, 0xE0, 0x54, 0x46, 0x24, 0x26
	.byte 0xA0, 0x5F, 0x07, 0x49, 0x00, 0x28, 0x0F, 0xD0, 0x66, 0x21, 0x02, 0x28, 0x0C, 0xDD, 0x33, 0x21
	.byte 0x04, 0x28, 0x09, 0xDD, 0x0C, 0x21, 0x06, 0x28, 0x06, 0xDC, 0x19, 0x21, 0x04, 0xE0, 0x00, 0x00
	.byte 0x33, 0x02, 0x00, 0x00, 0x80, 0x21, 0x49, 0x00, 0x18, 0x1C, 0x48, 0x43, 0x00, 0x28, 0x00, 0xDA
	.byte 0xFF, 0x30, 0x01, 0x12, 0x08, 0x1C, 0x68, 0x43, 0x00, 0x28, 0x01, 0xDA, 0x03, 0x49, 0x40, 0x18
	.byte 0x01, 0x14, 0x00, 0x29, 0x00, 0xDC, 0x01, 0x21, 0x08, 0x1C, 0x94, 0xE3, 0xFF, 0xFF, 0x00, 0x00
	.byte 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19, 0x00, 0x25, 0x44, 0x5F
	.byte 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A, 0x82, 0x23, 0x5B, 0x00
	.byte 0xC8, 0x18, 0x00, 0x25, 0x43, 0x5F, 0x86, 0x25, 0x6D, 0x00, 0x48, 0x19, 0x07, 0x88, 0x07, 0x48
	.byte 0x00, 0x68, 0x07, 0x49, 0x40, 0x18, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30, 0x02, 0x28, 0x0E, 0xD0
	.byte 0x02, 0x28, 0x07, 0xDC, 0x01, 0x28, 0x08, 0xD0, 0x11, 0xE0, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03
	.byte 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x07, 0xD0, 0x09, 0xE0, 0xF5, 0x25, 0x08, 0xE0, 0x01, 0x4D
	.byte 0x06, 0xE0, 0x00, 0x00, 0x33, 0x01, 0x00, 0x00, 0xB8, 0x25, 0x6D, 0x00, 0x00, 0xE0, 0x01, 0x25
	.byte 0x66, 0x20, 0x44, 0x43, 0x20, 0x1C, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x04, 0x12
	.byte 0x58, 0x00, 0xC0, 0x18, 0x01, 0x01, 0x40, 0x18, 0x78, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30
	.byte 0x00, 0x12, 0x24, 0x1A, 0x05, 0x48, 0x84, 0x42, 0x01, 0xDC, 0x80, 0x24, 0xA4, 0x00, 0x01, 0x2A
	.byte 0x0D, 0xD0, 0x01, 0x2A, 0x04, 0xDC, 0x00, 0x2A, 0x07, 0xD0, 0x13, 0xE0, 0xFF, 0x01, 0x00, 0x00
	.byte 0x02, 0x2A, 0x06, 0xD0, 0x03, 0x2A, 0x04, 0xD0, 0x0C, 0xE0, 0x80, 0x20, 0x0C, 0xE0, 0x4C, 0x20
	.byte 0x0A, 0xE0, 0x8A, 0xF0, 0xDF, 0xFF, 0x01, 0x1C, 0x04, 0x20, 0xCE, 0xF0, 0x01, 0xFC, 0x01, 0x30
	.byte 0x80, 0x01, 0x01, 0xE0, 0x80, 0x20, 0x40, 0x00, 0x60, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30
	.byte 0x00, 0x12, 0x68, 0x43, 0x00, 0x28, 0x00, 0xDB, 0x5A, 0xE4, 0x01, 0x4A, 0x80, 0x18, 0x57, 0xE4
	.byte 0xFF, 0xFF, 0x00, 0x00, 0x12, 0x12, 0x0F, 0x20, 0x02, 0x40, 0x81, 0x24, 0x64, 0x00, 0x18, 0x19
	.byte 0x00, 0x25, 0x47, 0x5F, 0x85, 0x26, 0x76, 0x00, 0x98, 0x19, 0x06, 0x88, 0x48, 0x46, 0x81, 0x6A
	.byte 0x82, 0x23, 0x5B, 0x00, 0xC8, 0x18, 0x00, 0x24, 0x05, 0x5F, 0x08, 0x33, 0xC8, 0x18, 0x00, 0x88
	.byte 0x80, 0x46, 0x07, 0x48, 0x00, 0x68, 0x07, 0x4C, 0x00, 0x19, 0x00, 0x78, 0x80, 0x09, 0x01, 0x30
	.byte 0x02, 0x28, 0x0E, 0xD0, 0x02, 0x28, 0x07, 0xDC, 0x01, 0x28, 0x08, 0xD0, 0x10, 0xE0, 0x00, 0x00
	.byte 0xD8, 0x0F, 0x00, 0x03, 0xBF, 0x02, 0x00, 0x00, 0x03, 0x28, 0x05, 0xD0, 0x08, 0xE0, 0xCC, 0x24
	.byte 0x07, 0xE0, 0x80, 0x24, 0x64, 0x00, 0x04, 0xE0, 0x00, 0x4C, 0x02, 0xE0, 0x33, 0x01, 0x00, 0x00
	.byte 0x01, 0x24, 0x66, 0x20, 0x3B, 0x1C, 0x43, 0x43, 0x18, 0x1C, 0x70, 0x43, 0x00, 0x28, 0x00, 0xDA
	.byte 0xFF, 0x30, 0x03, 0x12, 0x68, 0x00, 0x40, 0x19, 0x01, 0x01, 0x40, 0x18, 0x45, 0x46, 0x45, 0x43
	.byte 0x28, 0x1C, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x1B, 0x1A, 0x06, 0x48, 0x83, 0x42
	.byte 0x01, 0xDC, 0x80, 0x23, 0x9B, 0x00, 0x06, 0x2A, 0x01, 0xD9, 0xFF, 0xF7, 0xF5, 0xFB, 0x90, 0x00
	.byte 0x02, 0x49, 0x40, 0x18, 0x00, 0x68, 0x87, 0x46, 0xFF, 0x01, 0x00, 0x00, 0x5C, 0xF0, 0x10, 0x08
	.byte 0x14, 0xE8, 0x10, 0x08, 0x34, 0xE8, 0x10, 0x08, 0x78, 0xF0, 0x10, 0x08, 0x14, 0xE8, 0x10, 0x08
	.byte 0x34, 0xE8, 0x10, 0x08, 0x7E, 0xF0, 0x10, 0x08, 0x88, 0xF0, 0x10, 0x08, 0x33, 0x20, 0xFF, 0xF7
	.byte 0xDD, 0xFB, 0x01, 0x48, 0xFF, 0xF7, 0xDA, 0xFB, 0x33, 0x01, 0x00, 0x00, 0xE0, 0x20, 0x40, 0x00
	.byte 0xFF, 0xF7, 0xD4, 0xFB, 0x01, 0x20, 0x9E, 0xE2
_0810F094:
	.byte 0x10, 0x28, 0x4B, 0xD1, 0x1E, 0x49, 0x58, 0x18, 0x00, 0x78, 0x00, 0x25, 0x01, 0x28, 0x01, 0xD1
	.byte 0xE0, 0x25, 0x6D, 0x00, 0x81, 0x22, 0x52, 0x00, 0x98, 0x18, 0x00, 0x24, 0x02, 0x5F, 0x85, 0x26
	.byte 0x76, 0x00, 0x98, 0x19, 0x01, 0x88, 0x48, 0x46, 0x83, 0x6A, 0x82, 0x24, 0x64, 0x00, 0x18, 0x19
	.byte 0x00, 0x26, 0x84, 0x5F, 0x86, 0x26, 0x76, 0x00, 0x98, 0x19, 0x03, 0x88, 0x66, 0x20, 0x42, 0x43
	.byte 0x10, 0x1C, 0x48, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x02, 0x12, 0x60, 0x00, 0x00, 0x19
	.byte 0x01, 0x01, 0x40, 0x18, 0x58, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x12, 0x1A
	.byte 0xD0, 0x0F, 0x10, 0x18, 0x42, 0x10, 0x80, 0x20, 0x40, 0x00, 0x85, 0x42, 0x0C, 0xDD, 0x6A, 0x43
	.byte 0x10, 0x1C, 0x00, 0x2A, 0x01, 0xDA, 0x03, 0x49, 0x50, 0x18, 0x02, 0x14, 0x09, 0xE0, 0x00, 0x00
	.byte 0x2B, 0x01, 0x00, 0x00, 0xFF, 0xFF, 0x00, 0x00, 0x10, 0x1C, 0x00, 0x2A, 0x00, 0xDA, 0xFF, 0x30
	.byte 0x02, 0x12, 0x01, 0x2A, 0x00, 0xDD, 0x49, 0xE2, 0x01, 0x22, 0x47, 0xE2, 0x00, 0x28, 0x00, 0xD0
	.byte 0x4C, 0xE2, 0x0A, 0x49, 0x11, 0x40, 0x81, 0x20, 0x40, 0x00, 0x81, 0x42, 0x56, 0xD0, 0x81, 0x42
	.byte 0x1E, 0xDC, 0x03, 0x29, 0x00, 0xD1, 0x0F, 0xE1, 0x03, 0x29, 0x09, 0xDC, 0x01, 0x29, 0x46, 0xD0
	.byte 0x01, 0x29, 0x00, 0xDD, 0x08, 0xE1, 0x00, 0x29, 0x41, 0xD0, 0x37, 0xE2, 0x07, 0x03, 0x00, 0x00
	.byte 0x05, 0x29, 0x00, 0xD1, 0xDF, 0xE1, 0x05, 0x29, 0x00, 0xDA, 0xDC, 0xE1, 0x80, 0x22, 0x52, 0x00
	.byte 0x91, 0x42, 0x2D, 0xD0, 0x01, 0x48, 0x81, 0x42, 0x33, 0xD0, 0x27, 0xE2, 0x01, 0x01, 0x00, 0x00
	.byte 0x09, 0x48, 0x81, 0x42, 0x2F, 0xD0, 0x81, 0x42, 0x10, 0xDC, 0xFD, 0x38, 0x81, 0x42, 0x00, 0xD1
	.byte 0xCB, 0xE1, 0x81, 0x42, 0x00, 0xDA, 0xE9, 0xE0, 0x01, 0x30, 0x81, 0x42, 0x00, 0xD1, 0xC4, 0xE1
	.byte 0xFB, 0x30, 0x81, 0x42, 0x18, 0xD0, 0x11, 0xE2, 0x01, 0x02, 0x00, 0x00, 0x07, 0x48, 0x81, 0x42
	.byte 0x00, 0xD1, 0xB5, 0xE1, 0x81, 0x42, 0x00, 0xDA, 0xD2, 0xE0, 0x01, 0x30, 0x81, 0x42, 0x00, 0xD1
	.byte 0xB6, 0xE1, 0x01, 0x30, 0x81, 0x42, 0x00, 0xD1, 0xB2, 0xE1, 0xFF, 0xE1, 0x03, 0x02, 0x00, 0x00
	.byte 0x00, 0x48, 0xAE, 0xE1, 0x33, 0x01, 0x00, 0x00, 0x93, 0x20, 0x80, 0x00, 0xA9, 0xE1, 0x99, 0x20
	.byte 0xA7, 0xE1, 0x10, 0x1C, 0xA5, 0xE1, 0x80, 0x20, 0x80, 0x00, 0xA2, 0xE1, 0x8A, 0xF0, 0x9E, 0xFE
	.byte 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0xC0, 0xFA, 0x80, 0x46, 0x4C, 0x4D, 0x28, 0x68, 0xE3, 0x24
	.byte 0xA4, 0x00, 0x00, 0x19, 0x81, 0x26, 0xB6, 0x00, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x56, 0xFB
	.byte 0x07, 0x1C, 0x8A, 0xF0, 0x8B, 0xFE, 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0xAD, 0xFA, 0x00, 0x90
	.byte 0x28, 0x68, 0x00, 0x19, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x48, 0xFB, 0x6A, 0x46, 0x10, 0x71
	.byte 0x28, 0x68, 0x00, 0x19, 0x01, 0x36, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x3F, 0xFB, 0x6B, 0x46
	.byte 0x18, 0x72, 0x8A, 0xF0, 0x73, 0xFE, 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0x95, 0xFA, 0x03, 0x90
	.byte 0x28, 0x68, 0x00, 0x19, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x30, 0xFB, 0x6C, 0x46, 0x20, 0x74
	.byte 0x40, 0x46, 0xCC, 0xF0, 0x7D, 0xFB, 0x45, 0x46, 0x00, 0x2D, 0x03, 0xDA, 0x30, 0x4A, 0x31, 0x4B
	.byte 0xCB, 0xF0, 0xB0, 0xFF, 0x30, 0x4A, 0x31, 0x4B, 0xCB, 0xF0, 0xE0, 0xFF, 0x30, 0x4A, 0x31, 0x4B
	.byte 0xCB, 0xF0, 0xA8, 0xFF, 0x0D, 0x1C, 0x04, 0x1C, 0x39, 0x06, 0x09, 0x0E, 0x01, 0x20, 0x40, 0x1A
	.byte 0xCC, 0xF0, 0x66, 0xFB, 0x0B, 0x1C, 0x02, 0x1C, 0x29, 0x1C, 0x20, 0x1C, 0xCB, 0xF0, 0xCE, 0xFF
	.byte 0x0F, 0x1C, 0x06, 0x1C, 0x00, 0x98, 0xCC, 0xF0, 0x5B, 0xFB, 0x00, 0x9A, 0x00, 0x2A, 0x03, 0xDA
	.byte 0x1F, 0x4A, 0x20, 0x4B, 0xCB, 0xF0, 0x8E, 0xFF, 0x23, 0x4A, 0x24, 0x4B, 0xCB, 0xF0, 0xBE, 0xFF
	.byte 0x23, 0x4A, 0x24, 0x4B, 0xCB, 0xF0, 0x86, 0xFF, 0x0D, 0x1C, 0x04, 0x1C, 0x6B, 0x46, 0x1B, 0x79
	.byte 0x18, 0x06, 0x00, 0x0E, 0x6A, 0x46, 0x12, 0x7A, 0x11, 0x06, 0x09, 0x0E, 0x40, 0x1A, 0xCC, 0xF0
	.byte 0x3F, 0xFB, 0x0B, 0x1C, 0x02, 0x1C, 0x29, 0x1C, 0x20, 0x1C, 0xCB, 0xF0, 0xA7, 0xFF, 0x0B, 0x1C
	.byte 0x02, 0x1C, 0x39, 0x1C, 0x30, 0x1C, 0xCB, 0xF0, 0x6D, 0xFF, 0x0F, 0x1C, 0x06, 0x1C, 0x03, 0x98
	.byte 0xCC, 0xF0, 0x2E, 0xFB, 0x03, 0x9B, 0x00, 0x2B, 0x03, 0xDA, 0x09, 0x4A, 0x09, 0x4B, 0xCB, 0xF0
	.byte 0x61, 0xFF, 0x11, 0x4A, 0x11, 0x4B, 0xCB, 0xF0, 0x91, 0xFF, 0x0D, 0x4A, 0x0D, 0x4B, 0xCB, 0xF0
	.byte 0x59, 0xFF, 0x0D, 0x1C, 0x04, 0x1C, 0x69, 0x46, 0x09, 0x7C, 0xBE, 0xE0, 0xC0, 0x0F, 0x00, 0x03
	.byte 0x00, 0x00, 0xF0, 0x41, 0x00, 0x00, 0x00, 0x00, 0x99, 0x99, 0xB9, 0x3F, 0x9A, 0x99, 0x99, 0x99
	.byte 0xCC, 0xCC, 0xEC, 0x3F, 0xCD, 0xCC, 0xCC, 0xCC, 0x99, 0x99, 0xC9, 0x3F, 0x9A, 0x99, 0x99, 0x99
	.byte 0x99, 0x99, 0xE9, 0x3F, 0x9A, 0x99, 0x99, 0x99, 0x00, 0x00, 0xD0, 0x3F, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x48, 0xE6, 0xE0, 0x19, 0x02, 0x00, 0x00, 0x66, 0x20, 0xE2, 0xE0, 0x8A, 0xF0, 0xDE, 0xFD
	.byte 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0x00, 0xFA, 0x80, 0x46, 0x58, 0x4D, 0x28, 0x68, 0xE3, 0x24
	.byte 0xA4, 0x00, 0x00, 0x19, 0x81, 0x26, 0xB6, 0x00, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x96, 0xFA
	.byte 0x07, 0x1C, 0x8A, 0xF0, 0xCB, 0xFD, 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0xED, 0xF9, 0x05, 0x90
	.byte 0x28, 0x68, 0x00, 0x19, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x88, 0xFA, 0x6B, 0x46, 0x18, 0x76
	.byte 0x28, 0x68, 0x00, 0x19, 0x01, 0x36, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x7F, 0xFA, 0x69, 0x46
	.byte 0x08, 0x77, 0x8A, 0xF0, 0xB3, 0xFD, 0x01, 0x1C, 0x03, 0x20, 0xCE, 0xF0, 0xD5, 0xF9, 0x08, 0x90
	.byte 0x28, 0x68, 0x00, 0x19, 0x00, 0x21, 0x32, 0x1C, 0xDA, 0xF7, 0x70, 0xFA, 0x09, 0xAA, 0x10, 0x70
	.byte 0x40, 0x46, 0xCC, 0xF0, 0xBD, 0xFA, 0x43, 0x46, 0x00, 0x2B, 0x03, 0xDA, 0x3C, 0x4A, 0x3D, 0x4B
	.byte 0xCB, 0xF0, 0xF0, 0xFE, 0x3C, 0x4A, 0x3D, 0x4B, 0xCB, 0xF0, 0x20, 0xFF, 0x3C, 0x4A, 0x3D, 0x4B
	.byte 0xCB, 0xF0, 0xE8, 0xFE, 0x0D, 0x1C, 0x04, 0x1C, 0x39, 0x06, 0x09, 0x0E, 0x01, 0x20, 0x40, 0x1A
	.byte 0xCC, 0xF0, 0xA6, 0xFA, 0x0B, 0x1C, 0x02, 0x1C, 0x29, 0x1C, 0x20, 0x1C, 0xCB, 0xF0, 0x0E, 0xFF
	.byte 0x0F, 0x1C, 0x06, 0x1C, 0x05, 0x98, 0xCC, 0xF0, 0x9B, 0xFA, 0x05, 0x9C, 0x00, 0x2C, 0x03, 0xDA
	.byte 0x2B, 0x4A, 0x2C, 0x4B, 0xCB, 0xF0, 0xCE, 0xFE, 0x2F, 0x4A, 0x30, 0x4B, 0xCB, 0xF0, 0xFE, 0xFE
	.byte 0x2F, 0x4A, 0x30, 0x4B, 0xCB, 0xF0, 0xC6, 0xFE, 0x0D, 0x1C, 0x04, 0x1C, 0x69, 0x46, 0x09, 0x7E
	.byte 0x08, 0x06, 0x00, 0x0E, 0x6A, 0x46, 0x12, 0x7F, 0x11, 0x06, 0x09, 0x0E, 0x40, 0x1A, 0xCC, 0xF0
	.byte 0x7F, 0xFA, 0x0B, 0x1C, 0x02, 0x1C, 0x29, 0x1C, 0x20, 0x1C, 0xCB, 0xF0, 0xE7, 0xFE, 0x0B, 0x1C
	.byte 0x02, 0x1C, 0x39, 0x1C, 0x30, 0x1C, 0xCB, 0xF0, 0xAD, 0xFE, 0x0F, 0x1C, 0x06, 0x1C, 0x08, 0x98
	.byte 0xCC, 0xF0, 0x6E, 0xFA, 0x08, 0x9B, 0x00, 0x2B, 0x03, 0xDA, 0x15, 0x4A, 0x15, 0x4B, 0xCB, 0xF0
	.byte 0xA1, 0xFE, 0x1D, 0x4A, 0x1D, 0x4B, 0xCB, 0xF0, 0xD1, 0xFE, 0x1D, 0x4A, 0x1D, 0x4B, 0xCB, 0xF0
	.byte 0x99, 0xFE, 0x0D, 0x1C, 0x04, 0x1C, 0x09, 0xA9, 0x09, 0x78, 0x08, 0x06, 0x00, 0x0E, 0xCC, 0xF0
	.byte 0x57, 0xFA, 0x0B, 0x1C, 0x02, 0x1C, 0x29, 0x1C, 0x20, 0x1C, 0xCB, 0xF0, 0xBF, 0xFE, 0x0B, 0x1C
	.byte 0x02, 0x1C, 0x39, 0x1C, 0x30, 0x1C, 0xCB, 0xF0, 0x85, 0xFE, 0x13, 0x4A, 0x13, 0x4B, 0xCB, 0xF0
	.byte 0xB5, 0xFE, 0xCC, 0xF0, 0x83, 0xFA, 0x52, 0x46, 0x93, 0x6A, 0x2A, 0xE0, 0xC0, 0x0F, 0x00, 0x03
	.byte 0x00, 0x00, 0xF0, 0x41, 0x00, 0x00, 0x00, 0x00, 0x33, 0x33, 0xC3, 0x3F, 0x33, 0x33, 0x33, 0x33
	.byte 0x00, 0x00, 0xF0, 0x3F, 0x00, 0x00, 0x00, 0x00, 0xA3, 0x70, 0xCD, 0x3F, 0x71, 0x3D, 0x0A, 0xD7
	.byte 0xCC, 0xCC, 0xEC, 0x3F, 0xCD, 0xCC, 0xCC, 0xCC, 0x33, 0x33, 0xD3, 0x3F, 0x33, 0x33, 0x33, 0x33
	.byte 0x99, 0x99, 0xE9, 0x3F, 0x9A, 0x99, 0x99, 0x99, 0x00, 0x00, 0x70, 0x40, 0x00, 0x00, 0x00, 0x00
	.byte 0xA0, 0x20, 0x80, 0x00, 0x05, 0xE0, 0x4C, 0x20, 0x03, 0xE0, 0x93, 0x20, 0x40, 0x00, 0x00, 0xE0
	.byte 0x23, 0x48, 0x81, 0x24, 0x64, 0x00, 0x19, 0x19, 0x00, 0x25, 0x4A, 0x5F, 0x05, 0x1C, 0x85, 0x26
	.byte 0x76, 0x00, 0x98, 0x19, 0x01, 0x88, 0x48, 0x46, 0x83, 0x6A, 0x02, 0x34, 0x18, 0x19, 0x00, 0x26
	.byte 0x84, 0x5F, 0x86, 0x26, 0x76, 0x00, 0x98, 0x19, 0x03, 0x88, 0x66, 0x20, 0x42, 0x43, 0x10, 0x1C
	.byte 0x48, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x02, 0x12, 0x60, 0x00, 0x00, 0x19, 0x01, 0x01
	.byte 0x40, 0x18, 0x58, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x00, 0x12, 0x12, 0x1A, 0x10, 0x1C
	.byte 0x68, 0x43, 0x00, 0x28, 0x00, 0xDA, 0xFF, 0x30, 0x02, 0x12, 0x99, 0x2D, 0x04, 0xDD, 0x0D, 0x48
	.byte 0x82, 0x42, 0x01, 0xDC, 0x80, 0x22, 0x92, 0x00, 0x0A, 0x48, 0x85, 0x42, 0x04, 0xDD, 0x0A, 0x48
	.byte 0x82, 0x42, 0x01, 0xDC, 0x80, 0x22, 0xD2, 0x00, 0x80, 0x20, 0x40, 0x00, 0x82, 0x42, 0x00, 0xDC
	.byte 0x02, 0x1C, 0x10, 0x1C, 0x00, 0x2A, 0x00, 0xDA, 0xFF, 0x30, 0x02, 0x12, 0x10, 0x1C, 0x06, 0xE0
	.byte 0x33, 0x02, 0x00, 0x00, 0xFF, 0x01, 0x00, 0x00, 0xFF, 0x03, 0x00, 0x00
_0810F5D0:
	.byte 0x00, 0x20, 0x0A, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00
	thumb_func_start sub_810F5E4
sub_810F5E4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810F6C6
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810F658
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F61C
	adds r0, #0xFF
_0810F61C:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x2A
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F62E
	adds r0, #0xFF
_0810F62E:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F63E
	ldr r3, _0810F650 @ =0x00000FFF
	adds r0, r0, r3
_0810F63E:
	asrs r3, r0, #0x0C
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	ldr r0, _0810F654 @ =0x0810FD95
	b _0810F694
_0810F650: .4byte 0x00000FFF
_0810F654: .4byte sub_810FD94
_0810F658:
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F664
	adds r0, #0xFF
_0810F664:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x22
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F676
	adds r0, #0xFF
_0810F676:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F684
	adds r0, #0xFF
_0810F684:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	ldr r0, _0810F6D0 @ =0x0810FD55
_0810F694:
	str r0, [r4, #0x4C]
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r1, r4, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	movs r0, #0x89
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_0810F6C6:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810F6D0: .4byte sub_810FD54
	thumb_func_start sub_810F6D4
sub_810F6D4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810F758
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F6F6
	adds r0, #0xFF
_0810F6F6:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x22
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F708
	adds r0, #0xFF
_0810F708:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F716
	adds r0, #0xFF
_0810F716:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r1, r4, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	movs r0, #0x89
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _0810F760 @ =0x0810FD55
	str r0, [r4, #0x4C]
_0810F758:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0810F760: .4byte sub_810FD54
	thumb_func_start sub_810F764
sub_810F764:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810F80E
	adds r0, r5, #0x0
	movs r1, #0x11
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	mov r8, r0
	ands r0, r1
	movs r7, #0x02
	orrs r0, r7
	strb r0, [r2, #0x12]
	ldr r6, [r5, #0x2C]
	ldr r4, [r5, #0x28]
	adds r0, r4, #0x0
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ldr r1, _0810F81C @ =0x000040E1
	cmp r0, #0x3C
	bne _0810F7AC
	subs r1, #0x01
_0810F7AC:
	ldr r2, [r6, #0x10]
	cmp r2, #0x00
	bge _0810F7B4
	adds r2, #0xFF
_0810F7B4:
	asrs r2, r2, #0x08
	ldr r3, [r6, #0x14]
	cmp r3, #0x00
	bge _0810F7BE
	adds r3, #0xFF
_0810F7BE:
	asrs r3, r3, #0x08
	movs r0, #0x00
	str r0, [sp, #0x000]
	ldr r0, [r5, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	adds r0, r4, #0x0
	bl sub_807BF34
	adds r4, r0, #0x0
	str r4, [r5, #0x30]
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	mov r0, r8
	ands r0, r1
	orrs r0, r7
	strb r0, [r2, #0x12]
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r4, #0x75
	strb r0, [r4, #0x00]
	ldr r0, _0810F820 @ =0x0810FD11
	str r0, [r5, #0x4C]
_0810F80E:
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810F81C: .4byte 0x000040E1
_0810F820: .4byte sub_810FD10
	thumb_func_start sub_810F824
sub_810F824:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r2, [r5, #0x2C]
	adds r0, r2, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0810F84A
	ldr r0, [r2, #0x18]
	cmp r0, #0x00
	bne _0810F84A
	adds r0, r5, #0x0
	adds r1, r2, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
_0810F84A:
	adds r0, r5, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810F8EA
	ldr r4, [r5, #0x30]
	ldr r0, [r5, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ldr r6, _0810F8F4 @ =0x0000216E
	cmp r0, #0x3C
	bne _0810F868
	subs r6, #0x09
_0810F868:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0810F870
	adds r1, #0xFF
_0810F870:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0810F87A
	adds r2, #0xFF
_0810F87A:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0810F884
	adds r3, #0xFF
_0810F884:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	bl sub_80DF024
	adds r0, r4, #0x0
	bl sub_807C298
	ldr r0, _0810F8F8 @ =0x0000010F
	bl MusicPlayerStopSfx
	ldr r3, [r5, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F8A8
	adds r0, #0xFF
_0810F8A8:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F8B6
	adds r0, #0xFF
_0810F8B6:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F8C4
	adds r0, #0xFF
_0810F8C4:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r5, #0x0
	bl sub_80880C4
	ldr r0, _0810F8FC @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _0810F900 @ =0x0810FCE1
	str r0, [r5, #0x4C]
_0810F8EA:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810F8F4: .4byte 0x0000216E
_0810F8F8: .4byte 0x0000010F
_0810F8FC: .4byte 0x0000011B
_0810F900: .4byte sub_810FCE0
	thumb_func_start sub_810F904
sub_810F904:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810F9EC
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0810F974
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F93C
	adds r0, #0xFF
_0810F93C:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x2A
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F94E
	adds r0, #0xFF
_0810F94E:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F95C
	adds r0, #0xFF
_0810F95C:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	ldr r0, _0810F970 @ =0x0810FC71
	b _0810F9B0
	.byte 0x00, 0x00
_0810F970: .4byte sub_810FC70
_0810F974:
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F980
	adds r0, #0xFF
_0810F980:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x22
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F992
	adds r0, #0xFF
_0810F992:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810F9A0
	adds r0, #0xFF
_0810F9A0:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	ldr r0, _0810F9F4 @ =0x0810FC35
_0810F9B0:
	str r0, [r4, #0x4C]
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r1, r4, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	movs r0, #0x89
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _0810F9F8 @ =0x0810FBC5
	str r0, [r4, #0x60]
_0810F9EC:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0810F9F4: .4byte sub_810FC34
_0810F9F8: .4byte sub_810FBC4
	thumb_func_start sub_810F9FC
sub_810F9FC:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FA80
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FA1E
	adds r0, #0xFF
_0810FA1E:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x22
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FA30
	adds r0, #0xFF
_0810FA30:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FA3E
	adds r0, #0xFF
_0810FA3E:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r1, r4, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	movs r0, #0x89
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _0810FA88 @ =0x0810FC35
	str r0, [r4, #0x4C]
_0810FA80:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0810FA88: .4byte sub_810FC34
	thumb_func_start sub_810FA8C
sub_810FA8C:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FB0C
	ldr r0, [r4, #0x2C]
	ldr r1, [r0, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FAAE
	adds r0, #0xFF
_0810FAAE:
	asrs r2, r0, #0x08
	adds r0, r1, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FABC
	adds r0, #0xFF
_0810FABC:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x20
	negs r1, r1
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x2C]
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	ldr r1, _0810FB14 @ =0x00001830
	adds r0, r4, #0x0
	bl sub_8086858
	ldr r0, _0810FB18 @ =0x0810FBBD
	str r0, [r4, #0x60]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x86
	bl MusicPlayerPlaySfx
	ldr r0, _0810FB1C @ =0x0810FB21
	str r0, [r4, #0x4C]
_0810FB0C:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0810FB14: .4byte 0x00001830
_0810FB18: .4byte 0x0810FBBD
_0810FB1C: .4byte sub_810FB20
	thumb_func_start sub_810FB20
sub_810FB20:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FBAE
	adds r0, r4, #0x0
	bl sub_807F47C
	movs r0, #0x86
	bl MusicPlayerStopSfx
	ldr r1, [r4, #0x28]
	movs r0, #0x80
	lsls r0, r0, #0x09
	str r0, [r4, #0x10]
	str r0, [r4, #0x38]
	adds r2, r1, #0x0
	adds r2, #0xDC
	ldr r0, [r2, #0x00]
	str r0, [r4, #0x14]
	str r0, [r4, #0x3C]
	adds r3, r1, #0x0
	adds r3, #0xE0
	ldr r0, [r3, #0x00]
	str r0, [r4, #0x18]
	str r0, [r4, #0x40]
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FB66
	adds r0, #0xFF
_0810FB66:
	asrs r1, r0, #0x08
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _0810FB70
	adds r0, #0xFF
_0810FB70:
	asrs r2, r0, #0x08
	ldr r0, [r3, #0x00]
	cmp r0, #0x00
	bge _0810FB7A
	adds r0, #0xFF
_0810FB7A:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r1, r4, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldr r0, _0810FBB8 @ =0x0810FBFD
	str r0, [r4, #0x4C]
_0810FBAE:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FBB8: .4byte sub_810FBFC
	.byte 0x01, 0x20, 0x40, 0x42, 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_810FBC4
sub_810FBC4:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	bl sub_8087124
	adds r4, r0, #0x0
	cmp r4, #0x00
	bne _0810FBF2
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r5, #0x0
	bl sub_80880C4
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r5, #0x0
	adds r0, #0x80
	str r4, [r0, #0x00]
	movs r0, #0x00
	b _0810FBF4
_0810FBF2:
	adds r0, r4, #0x0
_0810FBF4:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_810FBFC
sub_810FBFC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FC2A
	adds r0, r4, #0x0
	movs r1, #0x08
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0810FC30 @ =0x0810FE1D
	str r0, [r4, #0x4C]
_0810FC2A:
	pop {r4}
	pop {r0}
	bx r0
_0810FC30: .4byte sub_810FE1C
	thumb_func_start sub_810FC34
sub_810FC34:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FC66
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r0, r4, #0x0
	movs r1, #0x28
	bl sub_80883A0
	movs r0, #0x89
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	ldr r0, _0810FC6C @ =0x0810FE45
	str r0, [r4, #0x4C]
_0810FC66:
	pop {r4}
	pop {r0}
	bx r0
_0810FC6C: .4byte sub_810FE44
	thumb_func_start sub_810FC70
sub_810FC70:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FCCE
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x89
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0810FCAC
	adds r1, #0xFF
_0810FCAC:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0810FCB6
	adds r2, #0xFF
_0810FCB6:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0810FCC0
	adds r3, #0xFF
_0810FCC0:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _0810FCD8 @ =0x0000215C
	bl sub_80DF024
	ldr r0, _0810FCDC @ =0x0810FE95
	str r0, [r4, #0x4C]
_0810FCCE:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FCD8: .4byte 0x0000215C
_0810FCDC: .4byte sub_810FE94
	thumb_func_start sub_810FCE0
sub_810FCE0:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _0810FD06
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _0810FD0C @ =0x0000011B
	bl MusicPlayerStopSfx
	str r5, [r4, #0x4C]
_0810FD06:
	pop {r4, r5}
	pop {r0}
	bx r0
_0810FD0C: .4byte 0x0000011B
	thumb_func_start sub_810FD10
sub_810FD10:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x30]
	ldr r0, [r2, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FD44
	adds r0, r2, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x0C
	bl sub_80883A0
	ldr r0, _0810FD4C @ =0x0000010F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _0810FD50 @ =0x0810F825
	str r0, [r4, #0x4C]
_0810FD44:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FD4C: .4byte 0x0000010F
_0810FD50: .4byte sub_810F824
	thumb_func_start sub_810FD54
sub_810FD54:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FD8A
	adds r0, r4, #0x0
	movs r1, #0x0F
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x89
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	ldr r0, _0810FD90 @ =0x0810FEF5
	str r0, [r4, #0x4C]
_0810FD8A:
	pop {r4}
	pop {r0}
	bx r0
_0810FD90: .4byte sub_810FEF4
	thumb_func_start sub_810FD94
sub_810FD94:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FDF2
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x89
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0810FDD0
	adds r1, #0xFF
_0810FDD0:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0810FDDA
	adds r2, #0xFF
_0810FDDA:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0810FDE4
	adds r3, #0xFF
_0810FDE4:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _0810FDFC @ =0x0000215C
	bl sub_80DF024
	ldr r0, _0810FE00 @ =0x0810FF19
	str r0, [r4, #0x4C]
_0810FDF2:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FDFC: .4byte 0x0000215C
_0810FE00: .4byte sub_810FF18
	.byte 0x01, 0x49, 0xC1, 0x64, 0x01, 0x20, 0x70, 0x47, 0xC9, 0xFE, 0x10, 0x08, 0x01, 0x49, 0xC1, 0x64
	.byte 0x01, 0x20, 0x70, 0x47, 0x4D, 0xFF, 0x10, 0x08
	thumb_func_start sub_810FE1C
sub_810FE1C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FE3E
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_0810FE3E:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_810FE44
sub_810FE44:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x08]
	adds r0, r2, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _0810FE5C
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
_0810FE5C:
	adds r0, r4, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FE88
	adds r0, r4, #0x0
	movs r1, #0x0B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0810FE90 @ =0x0810FA8D
	str r0, [r4, #0x4C]
_0810FE88:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FE90: .4byte sub_810FA8C
	thumb_func_start sub_810FE94
sub_810FE94:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FEBC
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x1E
	bl sub_80883A0
	ldr r0, _0810FEC4 @ =0x0810FF79
	str r0, [r4, #0x4C]
_0810FEBC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FEC4: .4byte sub_810FF78
	thumb_func_start sub_810FEC8
sub_810FEC8:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0810FEF0 @ =0x0810FFB1
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
_0810FEF0: .4byte sub_810FFB0
	thumb_func_start sub_810FEF4
sub_810FEF4:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, [r2, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FF10
	adds r0, r2, #0x0
	adds r0, #0xAC
	movs r1, #0x0C
	strh r1, [r0, #0x00]
	ldr r0, _0810FF14 @ =0x08110035
	str r0, [r2, #0x4C]
_0810FF10:
	pop {r0}
	bx r0
_0810FF14: .4byte sub_8110034
	thumb_func_start sub_810FF18
sub_810FF18:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0810FF40
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x1E
	bl sub_80883A0
	ldr r0, _0810FF48 @ =0x08110079
	str r0, [r4, #0x4C]
_0810FF40:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0810FF48: .4byte sub_8110078
	thumb_func_start sub_810FF4C
sub_810FF4C:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0810FF74 @ =0x081100B1
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
_0810FF74: .4byte sub_81100B0
	thumb_func_start sub_810FF78
sub_810FF78:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0810FFA6
	adds r0, r4, #0x0
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0810FFAC @ =0x0810F9FD
	str r0, [r4, #0x4C]
_0810FFA6:
	pop {r4}
	pop {r0}
	bx r0
_0810FFAC: .4byte sub_810F9FC
	thumb_func_start sub_810FFB0
sub_810FFB0:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08110024
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FFD2
	adds r0, #0xFF
_0810FFD2:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x44
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FFE4
	adds r0, #0xFF
_0810FFE4:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0810FFF2
	adds r0, #0xFF
_0810FFF2:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xA0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _0811002C @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _08110030 @ =0x08110135
	str r0, [r4, #0x4C]
_08110024:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0811002C: .4byte 0x0000011B
_08110030: .4byte sub_8110134
	thumb_func_start sub_8110034
sub_8110034:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r2, [r1, #0x00]
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r0, #0x00
	beq _0811004C
	subs r0, r2, #0x1
	strh r0, [r1, #0x00]
	b _0811006C
_0811004C:
	adds r0, r4, #0x0
	movs r1, #0x10
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08110074 @ =0x0810F765
	str r0, [r4, #0x4C]
_0811006C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110074: .4byte sub_810F764
	thumb_func_start sub_8110078
sub_8110078:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081100A6
	adds r0, r4, #0x0
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081100AC @ =0x0810F6D5
	str r0, [r4, #0x4C]
_081100A6:
	pop {r4}
	pop {r0}
	bx r0
_081100AC: .4byte sub_810F6D4
	thumb_func_start sub_81100B0
sub_81100B0:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08110124
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081100D2
	adds r0, #0xFF
_081100D2:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x44
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081100E4
	adds r0, #0xFF
_081100E4:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081100F2
	adds r0, #0xFF
_081100F2:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xA0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _0811012C @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _08110130 @ =0x08110179
	str r0, [r4, #0x4C]
_08110124:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0811012C: .4byte 0x0000011B
_08110130: .4byte sub_8110178
	thumb_func_start sub_8110134
sub_8110134:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08110168
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08110170 @ =0x0000011B
	bl MusicPlayerStopSfx
	ldr r0, _08110174 @ =0x0810F905
	str r0, [r4, #0x4C]
_08110168:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110170: .4byte 0x0000011B
_08110174: .4byte sub_810F904
	thumb_func_start sub_8110178
sub_8110178:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081101AC
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081101B4 @ =0x0000011B
	bl MusicPlayerStopSfx
	ldr r0, _081101B8 @ =0x0810F5E5
	str r0, [r4, #0x4C]
_081101AC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081101B4: .4byte 0x0000011B
_081101B8: .4byte sub_810F5E4
	thumb_func_start sub_81101BC
sub_81101BC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08110292
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r4, #0x0
	adds r1, #0x84
	movs r0, #0xF0
	lsls r0, r0, #0x07
	str r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x88
	movs r0, #0xD8
	lsls r0, r0, #0x07
	str r0, [r2, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x8C
	movs r3, #0x80
	lsls r3, r3, #0x07
	str r3, [r0, #0x00]
	ldr r1, [r1, #0x00]
	ldr r0, [r4, #0x38]
	subs r7, r1, r0
	ldr r1, [r2, #0x00]
	ldr r0, [r4, #0x3C]
	subs r1, r1, r0
	mov r8, r1
	ldr r0, [r4, #0x40]
	subs r5, r3, r0
	ldr r2, _0811024C @ =0x03001038
	adds r0, r7, #0x0
	muls r0, r7
	adds r3, r1, #0x0
	mov r1, r8
	muls r1, r3
	adds r0, r0, r1
	adds r1, r5, #0x0
	muls r1, r5
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _0811022E
	ldr r1, _08110250 @ =0x000001FF
	adds r0, r0, r1
_0811022E:
	asrs r6, r0, #0x09
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r5, #0x0
	bl __divsi3
	adds r1, r4, #0x0
	adds r1, #0xA8
	cmp r0, #0x01
	bgt _08110256
	cmp r0, #0x00
	bge _08110254
	negs r0, r0
	b _08110256
	.byte 0x00, 0x00
_0811024C: .4byte 0x03001038
_08110250: .4byte 0x000001FF
_08110254:
	movs r0, #0x02
_08110256:
	str r0, [r1, #0x00]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _08110260
	adds r0, #0xFF
_08110260:
	asrs r0, r0, #0x08
	adds r2, r4, #0x0
	adds r2, #0xAE
	strh r0, [r2, #0x00]
	mov r1, r8
	cmp r1, #0x00
	bge _08110270
	adds r1, #0xFF
_08110270:
	asrs r1, r1, #0x08
	adds r0, r4, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r6, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8A
	bl MusicPlayerPlaySfx
	ldr r0, _0811029C @ =0x081102A1
	str r0, [r4, #0x4C]
_08110292:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0811029C: .4byte sub_81102A0
	thumb_func_start sub_81102A0
sub_81102A0:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r7, r4, #0x0
	adds r7, #0xAC
	movs r2, #0x00
	ldsh r0, [r7, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	adds r6, r4, #0x0
	adds r6, #0xB2
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	ldr r5, [r4, #0x28]
	adds r1, r5, #0x0
	adds r1, #0xD8
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0xB0
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r2, #0x00
	ldsh r0, [r7, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	adds r1, r5, #0x0
	adds r1, #0xDC
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	movs r1, #0x00
	ldsh r0, [r7, r1]
	adds r1, r0, #0x0
	muls r1, r0
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	muls r0, r1
	adds r1, r5, #0x0
	adds r1, #0xE0
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	ldrh r0, [r7, #0x00]
	adds r0, #0x01
	strh r0, [r7, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r2, #0x00
	ldsh r1, [r6, r2]
	cmp r0, r1
	ble _0811036A
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x04
	cmp r0, #0x01
	beq _08110330
	movs r1, #0x15
_08110330:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0x88
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x14]
	adds r0, r4, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x18]
	movs r0, #0x40
	strh r0, [r7, #0x00]
	movs r0, #0x8A
	bl MusicPlayerStopSfx
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x88
	bl MusicPlayerPlaySfx
	ldr r0, _08110370 @ =0x08110375
	str r0, [r4, #0x4C]
_0811036A:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08110370: .4byte sub_8110374
	thumb_func_start sub_8110374
sub_8110374:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	ldr r0, _08110418 @ =0x08198504
	adds r3, r5, #0x0
	adds r3, #0xAC
	movs r2, #0x00
	ldsh r1, [r3, r2]
	lsls r1, r1, #0x02
	movs r2, #0xFF
	ands r1, r2
	lsls r1, r1, #0x01
	adds r1, r1, r0
	movs r0, #0x00
	ldsh r1, [r1, r0]
	cmp r1, #0x00
	bge _08110396
	adds r1, #0xFF
_08110396:
	asrs r1, r1, #0x08
	ldr r0, [r5, #0x40]
	adds r0, r0, r1
	str r0, [r5, #0x40]
	str r0, [r5, #0x18]
	ldrh r0, [r3, #0x00]
	subs r0, #0x01
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08110494
	ldr r0, [r5, #0x2C]
	ldr r2, [r0, #0x28]
	adds r4, r5, #0x0
	adds r4, #0x84
	adds r0, r2, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x00]
	adds r3, r5, #0x0
	adds r3, #0x88
	adds r0, r2, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x8C
	adds r0, r2, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	ldr r1, [r5, #0x38]
	strh r1, [r5, #0x1C]
	ldr r2, [r5, #0x3C]
	strh r2, [r5, #0x1E]
	ldr r0, [r4, #0x00]
	subs r4, r0, r1
	ldr r0, [r3, #0x00]
	subs r7, r0, r2
	ldr r2, _0811041C @ =0x03001038
	adds r0, r4, #0x0
	muls r0, r4
	adds r1, r7, #0x0
	muls r1, r7
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _081103FC
	adds r0, #0xFF
_081103FC:
	asrs r6, r0, #0x08
	adds r1, r6, #0x0
	muls r1, r6
	ldr r0, [r5, #0x40]
	bl __divsi3
	adds r1, r5, #0x0
	adds r1, #0xA8
	cmp r0, #0x01
	bgt _08110422
	cmp r0, #0x00
	bge _08110420
	negs r0, r0
	b _08110422
_08110418: .4byte 0x08198504
_0811041C: .4byte 0x03001038
_08110420:
	movs r0, #0x02
_08110422:
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	cmp r0, #0x00
	bge _0811042C
	adds r0, #0xFF
_0811042C:
	asrs r0, r0, #0x08
	adds r1, r5, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _0811043C
	adds r0, #0xFF
_0811043C:
	asrs r1, r0, #0x08
	adds r0, r5, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r6, [r0, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x94
	movs r0, #0x00
	str r0, [r1, #0x00]
	adds r1, #0x18
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r5, #0x0
	bl sub_807F4FC
	ldr r0, _0811049C @ =0x08110875
	str r0, [r5, #0x58]
	ldr r0, _081104A0 @ =0x0811090D
	str r0, [r5, #0x5C]
	adds r1, r5, #0x0
	adds r1, #0x92
	movs r0, #0x03
	strh r0, [r1, #0x00]
	adds r1, #0x06
	movs r0, #0x04
	str r0, [r1, #0x00]
	ldr r0, _081104A4 @ =0x081104AD
	str r0, [r5, #0x4C]
	movs r0, #0x88
	bl MusicPlayerStopSfx
	ldr r0, _081104A8 @ =0x0000010F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08110494:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811049C: .4byte sub_8110874
_081104A0: .4byte sub_811090C
_081104A4: .4byte sub_81104AC
_081104A8: .4byte 0x0000010F
	thumb_func_start sub_81104AC
sub_81104AC:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	adds r0, #0x98
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08110560
	adds r1, r4, #0x0
	adds r1, #0x92
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	asrs r6, r0, #0x10
	adds r7, r1, #0x0
	cmp r6, #0x00
	bne _08110560
	ldr r1, _0811051C @ =0x00004137
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r5, r0, #0x0
	adds r2, r5, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r0, #0xA8
	str r6, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r5, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	ldr r2, [r4, #0x08]
	ldrh r1, [r2, #0x16]
	ldrb r0, [r2, #0x1E]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x10
	movs r3, #0x80
	lsls r3, r3, #0x05
	adds r0, r0, r3
	orrs r1, r0
	ldr r0, _08110520 @ =0x00004136
	cmp r1, r0
	bne _08110524
	adds r0, r2, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	adds r1, r0, #0x2
	b _08110526
	.byte 0x00, 0x00
_0811051C: .4byte 0x00004137
_08110520: .4byte 0x00004136
_08110524:
	movs r1, #0x00
_08110526:
	adds r0, r5, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r5, #0x08]
	ldr r0, [r4, #0x08]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	adds r1, #0x23
	strb r0, [r1, #0x00]
	ldr r2, [r5, #0x08]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08110614 @ =0x081107CD
	str r0, [r5, #0x4C]
	adds r0, r5, #0x0
	movs r1, #0x0C
	bl sub_80883A0
	movs r0, #0x03
	strh r0, [r7, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x98
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
_08110560:
	adds r0, r4, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r5, r4, #0x0
	adds r5, #0x94
	ldr r0, [r5, #0x00]
	muls r0, r1
	adds r6, r4, #0x0
	adds r6, #0xB2
	movs r3, #0x00
	ldsh r1, [r6, r3]
	bl __divsi3
	movs r2, #0x1C
	ldsh r1, [r4, r2]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0xB0
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r5, #0x00]
	muls r0, r1
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	movs r3, #0x1E
	ldsh r1, [r4, r3]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bge _081105A8
	adds r0, #0xFF
_081105A8:
	asrs r0, r0, #0x08
	movs r2, #0x00
	ldsh r1, [r6, r2]
	subs r0, r0, r1
	adds r1, r0, #0x0
	muls r1, r0
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	muls r0, r1
	str r0, [r4, #0x18]
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	adds r0, #0x14
	strh r0, [r1, #0x00]
	movs r3, #0x00
	ldsh r1, [r1, r3]
	ldr r0, [r5, #0x00]
	adds r0, r0, r1
	str r0, [r5, #0x00]
	cmp r0, #0x00
	bge _081105D8
	adds r0, #0xFF
_081105D8:
	asrs r1, r0, #0x08
	movs r2, #0x00
	ldsh r0, [r6, r2]
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _0811060C
	adds r1, r4, #0x0
	adds r1, #0x84
	movs r0, #0x80
	lsls r0, r0, #0x09
	str r0, [r1, #0x00]
	str r0, [r4, #0x10]
	adds r1, #0x04
	ldr r0, [r4, #0x28]
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	str r0, [r4, #0x14]
	movs r0, #0x96
	lsls r0, r0, #0x09
	str r0, [r4, #0x18]
	ldr r0, _08110618 @ =0x0000010F
	bl MusicPlayerStopSfx
	ldr r0, _0811061C @ =0x08110621
	str r0, [r4, #0x4C]
_0811060C:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110614: .4byte sub_81107CC
_08110618: .4byte 0x0000010F
_0811061C: .4byte sub_8110620
	thumb_func_start sub_8110620
sub_8110620:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r5, r0, #0x0
	ldr r0, [r5, #0x30]
	cmp r0, #0x00
	bne _081106C6
	ldr r2, [r5, #0x28]
	adds r0, r2, #0x0
	adds r0, #0xD8
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x10]
	subs r7, r1, r0
	adds r0, r2, #0x0
	adds r0, #0xDC
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x14]
	subs r1, r1, r0
	mov r8, r1
	adds r0, r2, #0x0
	adds r0, #0xE0
	ldr r4, [r0, #0x00]
	ldr r0, [r5, #0x18]
	subs r4, r4, r0
	ldr r2, _08110688 @ =0x03001038
	adds r0, r7, #0x0
	muls r0, r7
	adds r3, r1, #0x0
	mov r1, r8
	muls r1, r3
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r1, #0xC0
	lsls r1, r1, #0x02
	bl __divsi3
	adds r6, r0, #0x0
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r4, #0x0
	bl __divsi3
	adds r1, r5, #0x0
	adds r1, #0xA8
	cmp r0, #0x01
	bgt _0811068E
	cmp r0, #0x00
	bge _0811068C
	negs r0, r0
	b _0811068E
_08110688: .4byte 0x03001038
_0811068C:
	movs r0, #0x02
_0811068E:
	str r0, [r1, #0x00]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _08110698
	adds r0, #0xFF
_08110698:
	asrs r0, r0, #0x08
	adds r2, r5, #0x0
	adds r2, #0xAE
	strh r0, [r2, #0x00]
	mov r1, r8
	cmp r1, #0x00
	bge _081106A8
	adds r1, #0xFF
_081106A8:
	asrs r1, r1, #0x08
	adds r0, r5, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r6, [r0, #0x00]
	adds r1, r5, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	bl sub_807F47C
	ldr r0, _081106D0 @ =0x081106D5
	str r0, [r5, #0x4C]
_081106C6:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081106D0: .4byte sub_81106D4
	thumb_func_start sub_81106D4
sub_81106D4:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r4, r5, #0x0
	adds r4, #0xAC
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	adds r6, r5, #0x0
	adds r6, #0xB2
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	adds r1, r5, #0x0
	adds r1, #0x84
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	adds r0, #0xB0
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	adds r1, r5, #0x0
	adds r1, #0x88
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r5, #0x14]
	movs r1, #0x00
	ldsh r0, [r4, r1]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	subs r0, r0, r1
	adds r1, r0, #0x0
	muls r1, r0
	adds r0, r5, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	muls r1, r0
	ldr r0, [r5, #0x28]
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	adds r1, r1, r0
	str r1, [r5, #0x18]
	ldrh r0, [r4, #0x00]
	adds r0, #0x01
	strh r0, [r4, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r2, #0x00
	ldsh r1, [r6, r2]
	cmp r0, r1
	ble _081107C4
	ldr r1, [r5, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x38]
	str r0, [r5, #0x10]
	adds r0, r1, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x3C]
	str r0, [r5, #0x14]
	adds r0, r1, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x40]
	str r0, [r5, #0x18]
	ldr r2, _081107AC @ =0x00000113
	adds r0, r1, r2
	ldrb r4, [r0, #0x00]
	cmp r4, #0x00
	beq _081107B4
	ldr r0, [r5, #0x08]
	adds r0, #0x21
	ldrb r1, [r0, #0x00]
	adds r1, #0x04
	adds r0, r5, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081107B0 @ =0x08110949
	str r0, [r5, #0x4C]
	movs r0, #0xA3
	bl MusicPlayerStopSfx
	b _081107C4
_081107AC: .4byte 0x00000113
_081107B0: .4byte sub_8110948
_081107B4:
	movs r2, #0x01
	negs r2, r2
	adds r0, r5, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r4, [r5, #0x4C]
_081107C4:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81107CC
sub_81107CC:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0811086E
	ldr r2, [r4, #0x28]
	adds r5, r2, #0x0
	adds r5, #0x08
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08110868
	ldr r0, [r5, #0x28]
	adds r0, #0xD8
	ldr r1, [r5, #0x10]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bge _08110868
	str r1, [r4, #0x38]
	str r1, [r4, #0x10]
	ldr r0, [r5, #0x14]
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r5, #0x18]
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	adds r0, r2, #0x0
	adds r0, #0x7D
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	ldr r2, [r5, #0x08]
	ldrh r1, [r2, #0x16]
	ldrb r0, [r2, #0x1E]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x10
	movs r3, #0x80
	lsls r3, r3, #0x05
	adds r0, r0, r3
	orrs r1, r0
	ldr r0, _08110838 @ =0x00004136
	cmp r1, r0
	bne _0811083C
	adds r0, r2, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	adds r1, r0, #0x2
	b _0811083E
	.byte 0x00, 0x00
_08110838: .4byte 0x00004136
_0811083C:
	movs r1, #0x00
_0811083E:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r4, #0x08]
	ldr r0, [r5, #0x08]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	adds r1, #0x23
	strb r0, [r1, #0x00]
	ldr r2, [r4, #0x08]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r0, r4, #0x0
	movs r1, #0x0C
	bl sub_80883A0
	b _0811086E
_08110868:
	adds r0, r4, #0x0
	bl sub_807C298
_0811086E:
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_8110874
sub_8110874:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	ldr r1, [r6, #0x2C]
	ldr r0, [r1, #0x28]
	movs r2, #0x8F
	lsls r2, r2, #0x01
	adds r7, r0, r2
	ldrh r0, [r7, #0x00]
	movs r4, #0xF0
	lsls r4, r4, #0x08
	adds r5, r4, #0x0
	ands r5, r0
	ldr r0, _081108FC @ =0x0000FFFF
	eors r5, r0
	adds r0, r6, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	ldr r0, _08110900 @ =0x081104AD
	str r0, [r6, #0x4C]
	ldrh r0, [r7, #0x00]
	ands r4, r0
	ands r5, r4
	lsls r0, r5, #0x10
	cmp r0, #0x00
	beq _081108F4
	lsrs r5, r0, #0x1C
	movs r3, #0x00
	movs r1, #0x01
	adds r0, r5, #0x0
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _081108D2
	movs r2, #0x01
_081108BA:
	lsls r1, r3, #0x10
	movs r0, #0x80
	lsls r0, r0, #0x09
	adds r1, r1, r0
	lsrs r3, r1, #0x10
	asrs r1, r1, #0x10
	adds r0, r5, #0x0
	asrs r0, r1
	eors r0, r2
	ands r0, r2
	cmp r0, #0x00
	bne _081108BA
_081108D2:
	lsls r1, r3, #0x10
	asrs r1, r1, #0x10
	ldr r2, _08110904 @ =0x00004136
	adds r0, r6, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r6, #0x28]
	ldr r2, _08110908 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x01
	strb r0, [r1, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xA3
	bl MusicPlayerPlaySfx
_081108F4:
	movs r0, #0x00
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_081108FC: .4byte 0x0000FFFF
_08110900: .4byte sub_81104AC
_08110904: .4byte 0x00004136
_08110908: .4byte 0x00000113
	thumb_func_start sub_811090C
sub_811090C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8086C64
	cmp r0, #0x00
	bne _08110938
	ldr r1, [r4, #0x30]
	ldr r3, _08110940 @ =0x081109D1
	cmp r1, #0x00
	beq _0811092E
	movs r2, #0x01
_08110922:
	adds r0, r1, #0x0
	adds r0, #0xA8
	str r2, [r0, #0x00]
	ldr r1, [r1, #0x30]
	cmp r1, #0x00
	bne _08110922
_0811092E:
	str r3, [r4, #0x4C]
	ldr r0, _08110944 @ =0x0000010F
	bl MusicPlayerStopSfx
	movs r0, #0x00
_08110938:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08110940: .4byte sub_81109D0
_08110944: .4byte 0x0000010F
	thumb_func_start sub_8110948
sub_8110948:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0811096A
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_0811096A:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x01, 0x49, 0xC1, 0x64, 0x01, 0x20, 0x70, 0x47, 0x89, 0x09, 0x11, 0x08, 0x01, 0x49, 0xC1, 0x64
	.byte 0x01, 0x20, 0x70, 0x47, 0xF5, 0x09, 0x11, 0x08
	thumb_func_start sub_8110988
sub_8110988:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	negs r1, r1
	adds r1, #0x0D
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081109C8 @ =0x00000119
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, _081109CC @ =0x08110A31
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
_081109C8: .4byte 0x00000119
_081109CC: .4byte sub_8110A30
	thumb_func_start sub_81109D0
sub_81109D0:
	push {lr}
	adds r1, r0, #0x0
	ldr r0, [r1, #0x18]
	ldr r2, _081109EC @ =0xFFFFFE00
	adds r0, r0, r2
	str r0, [r1, #0x18]
	cmp r0, #0x00
	bgt _081109E8
	movs r0, #0x00
	str r0, [r1, #0x18]
	ldr r0, _081109F0 @ =0x0808750D
	str r0, [r1, #0x4C]
_081109E8:
	pop {r0}
	bx r0
_081109EC: .4byte 0xFFFFFE00
_081109F0: .4byte sub_808750C
	thumb_func_start sub_81109F4
sub_81109F4:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r4, #0x28]
	ldr r2, _08110A28 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x00
	strb r0, [r1, #0x00]
	ldr r0, _08110A2C @ =0x081101BD
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110A28: .4byte 0x00000113
_08110A2C: .4byte sub_81101BC
	thumb_func_start sub_8110A30
sub_8110A30:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08110A86
	adds r0, r4, #0x0
	movs r1, #0x20
	bl sub_80883A0
	ldr r0, [r4, #0x2C]
	ldr r1, [r0, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x06
	adds r0, r0, r2
	str r0, [r4, #0x10]
	str r0, [r4, #0x38]
	adds r0, r1, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x14]
	str r0, [r4, #0x3C]
	adds r0, r1, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r0, r0, r1
	str r0, [r4, #0x18]
	str r0, [r4, #0x40]
	ldr r0, [r4, #0x08]
	bl sub_807FB64
	ldr r0, _08110A8C @ =0x00000119
	bl MusicPlayerStopSfx
	ldr r0, _08110A90 @ =0x08110A95
	str r0, [r4, #0x4C]
_08110A86:
	pop {r4}
	pop {r0}
	bx r0
_08110A8C: .4byte 0x00000119
_08110A90: .4byte sub_8110A94
	thumb_func_start sub_8110A94
sub_8110A94:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08110AEE
	adds r0, r4, #0x0
	movs r1, #0x10
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	bl sub_807BC90
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08110AF8 @ =0x0000219E
	str r5, [sp, #0x000]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_80DF024
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08110AFC @ =0x08110B05
	str r0, [r4, #0x60]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xD5
	bl MusicPlayerPlaySfx
	ldr r0, _08110B00 @ =0x08110B3D
	str r0, [r4, #0x4C]
_08110AEE:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110AF8: .4byte 0x0000219E
_08110AFC: .4byte sub_8110B04
_08110B00: .4byte sub_8110B3C
	thumb_func_start sub_8110B04
sub_8110B04:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	bl sub_8087124
	adds r4, r0, #0x0
	cmp r4, #0x00
	bne _08110B32
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r5, #0x0
	bl sub_80880C4
	adds r0, r5, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r5, #0x0
	adds r0, #0x80
	str r4, [r0, #0x00]
	movs r0, #0x00
	b _08110B34
_08110B32:
	adds r0, r4, #0x0
_08110B34:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8110B3C
sub_8110B3C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08110B78
	adds r0, r4, #0x0
	movs r1, #0x11
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x10
	bl sub_80883A0
	ldr r0, [r4, #0x2C]
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	movs r0, #0xD5
	bl MusicPlayerStopSfx
	ldr r0, _08110B80 @ =0x08110B85
	str r0, [r4, #0x4C]
_08110B78:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110B80: .4byte sub_8110B84
	thumb_func_start sub_8110B84
sub_8110B84:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08110BEC
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08110B9C
	adds r2, #0xFF
_08110B9C:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08110BA6
	adds r3, #0xFF
_08110BA6:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x20
	negs r1, r1
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x12
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x83
	bl MusicPlayerPlaySfx
	ldr r0, _08110BF4 @ =0x08110BF9
	str r0, [r4, #0x4C]
_08110BEC:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08110BF4: .4byte sub_8110BF8
	thumb_func_start sub_8110BF8
sub_8110BF8:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08110C7A
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r5, [r4, #0x28]
	movs r0, #0x80
	lsls r0, r0, #0x09
	str r0, [r4, #0x10]
	str r0, [r4, #0x38]
	adds r6, r5, #0x0
	adds r6, #0xDC
	ldr r0, [r6, #0x00]
	str r0, [r4, #0x14]
	str r0, [r4, #0x3C]
	adds r7, r5, #0x0
	adds r7, #0xE0
	ldr r0, [r7, #0x00]
	str r0, [r4, #0x18]
	str r0, [r4, #0x40]
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r5, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08110C44
	adds r0, #0xFF
_08110C44:
	asrs r1, r0, #0x08
	ldr r0, [r6, #0x00]
	cmp r0, #0x00
	bge _08110C4E
	adds r0, #0xFF
_08110C4E:
	asrs r2, r0, #0x08
	ldr r0, [r7, #0x00]
	cmp r0, #0x00
	bge _08110C58
	adds r0, #0xFF
_08110C58:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	movs r0, #0x83
	bl MusicPlayerStopSfx
	ldr r0, _08110C84 @ =0x08110C89
	str r0, [r4, #0x4C]
_08110C7A:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110C84: .4byte sub_8110C88
	thumb_func_start sub_8110C88
sub_8110C88:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08110CA8
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
_08110CA8:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8110CB0
sub_8110CB0:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r7, r0, #0x0
	ldr r0, [r7, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08110CC4
	b _08110E10
_08110CC4:
	ldr r0, [r7, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x05
	cmp r0, #0x01
	beq _08110CD8
	movs r1, #0x08
_08110CD8:
	adds r0, r7, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r7, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r7, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	ldr r1, _08110E18 @ =0x000040A7
	cmp r0, #0x01
	beq _08110D06
	adds r1, #0x01
_08110D06:
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r5, r0, #0x0
	ldr r0, [r7, #0x38]
	ldr r1, _08110E1C @ =0xFFFFE500
	adds r0, r0, r1
	str r0, [r5, #0x38]
	str r0, [r5, #0x10]
	ldr r0, [r7, #0x3C]
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r0, [r5, #0x3C]
	str r0, [r5, #0x14]
	ldr r0, [r7, #0x40]
	movs r1, #0xF0
	lsls r1, r1, #0x04
	adds r0, r0, r1
	str r0, [r5, #0x40]
	str r0, [r5, #0x18]
	adds r0, r7, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r5, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	ldr r0, _08110E20 @ =0x08110ED9
	str r0, [r5, #0x4C]
	adds r2, r5, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r6, #0x1F
	adds r0, r6, #0x0
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r7, #0x28]
	ldr r0, [r7, #0x38]
	cmp r0, #0x00
	bge _08110D60
	adds r0, #0xFF
_08110D60:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x0E
	ldr r0, [r7, #0x3C]
	cmp r0, #0x00
	bge _08110D6E
	adds r0, #0xFF
_08110D6E:
	asrs r0, r0, #0x08
	subs r3, r0, #0x1
	ldr r0, [r7, #0x40]
	cmp r0, #0x00
	bge _08110D7A
	adds r0, #0xFF
_08110D7A:
	asrs r0, r0, #0x08
	adds r0, #0x10
	str r0, [sp, #0x000]
	ldr r0, [r7, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r0, #0x01
	str r0, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _08110E24 @ =0x000040A9
	bl sub_807BF34
	adds r4, r0, #0x0
	str r4, [r5, #0x30]
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08110E28 @ =0x08110E31
	str r0, [r4, #0x4C]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	adds r0, r6, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r6, r4, #0x0
	adds r6, #0x0C
	bl sub_807FA50
	str r0, [r4, #0x04]
	ldr r1, [r4, #0x08]
	str r1, [r0, #0x04]
	str r6, [r0, #0x08]
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r4, #0x0C]
	adds r6, r0, #0x0
	movs r5, #0x00
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	str r5, [r0, #0x00]
	ldr r0, _08110E2C @ =0x08110F5D
	str r0, [r7, #0x4C]
_08110E10:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08110E18: .4byte 0x000040A7
_08110E1C: .4byte 0xFFFFE500
_08110E20: .4byte sub_8110ED8
_08110E24: .4byte 0x000040A9
_08110E28: .4byte sub_8110E30
_08110E2C: .4byte sub_8110F5C
	thumb_func_start sub_8110E30
sub_8110E30:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	ldr r1, [r0, #0x28]
	adds r4, r1, #0x0
	adds r4, #0x14
	ldr r3, [r1, #0x38]
	adds r3, #0x0C
	ldr r1, [r4, #0x04]
	ldr r2, _08110ED0 @ =0xFFFFF200
	adds r2, r1, r2
	str r2, [sp, #0x000]
	ldr r2, [r4, #0x08]
	ldr r1, _08110ED4 @ =0xFFFFFF00
	adds r1, r2, r1
	str r1, [sp, #0x004]
	ldr r1, [r4, #0x0C]
	movs r4, #0x80
	lsls r4, r4, #0x05
	adds r4, r1, r4
	str r4, [sp, #0x008]
	ldr r1, [r3, #0x04]
	ldr r4, [sp, #0x000]
	subs r4, r1, r4
	mov r10, r4
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r2, r2, r1
	ldr r1, [r3, #0x08]
	subs r1, r1, r2
	mov r9, r1
	ldr r1, [r3, #0x0C]
	ldr r2, [sp, #0x008]
	subs r2, r1, r2
	mov r8, r2
	adds r4, r0, #0x0
	adds r4, #0x0C
	cmp r4, #0x00
	beq _08110EC0
	mov r7, r8
	mov r6, r9
	mov r5, r10
_08110E8A:
	adds r0, r5, #0x0
	movs r1, #0x06
	bl __divsi3
	ldr r1, [sp, #0x000]
	adds r0, r0, r1
	str r0, [r4, #0x04]
	adds r0, r6, #0x0
	movs r1, #0x06
	bl __divsi3
	ldr r2, [sp, #0x004]
	adds r0, r0, r2
	str r0, [r4, #0x08]
	adds r0, r7, #0x0
	movs r1, #0x06
	bl __divsi3
	ldr r1, [sp, #0x008]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	ldr r4, [r4, #0x00]
	add r7, r8
	add r6, r9
	add r5, r10
	cmp r4, #0x00
	bne _08110E8A
_08110EC0:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08110ED0: .4byte 0xFFFFF200
_08110ED4: .4byte 0xFFFFFF00
	thumb_func_start sub_8110ED8
sub_8110ED8:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r5, [r0, #0x28]
	adds r0, r5, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08110EEE
	adds r0, #0xFF
_08110EEE:
	asrs r1, r0, #0x08
	adds r0, r5, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08110EFC
	adds r0, #0xFF
_08110EFC:
	asrs r2, r0, #0x08
	adds r0, r5, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08110F0A
	adds r0, #0xFF
_08110F0A:
	asrs r3, r0, #0x08
	adds r3, #0x04
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r5, #0x0
	adds r0, #0x7D
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08110F54 @ =0x08110FC5
	str r0, [r4, #0x5C]
	ldr r0, _08110F58 @ =0x08110FC9
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x89
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110F54: .4byte 0x08110FC5
_08110F58: .4byte sub_8110FC8
	thumb_func_start sub_8110F5C
sub_8110F5C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _08110F98
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x06
	cmp r0, #0x01
	beq _08110F7A
	movs r1, #0x09
_08110F7A:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08110FA0 @ =0x0811108D
	str r0, [r4, #0x4C]
_08110F98:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08110FA0: .4byte sub_811108C
	.byte 0x00, 0xB5, 0x01, 0x1C, 0x9C, 0x30, 0x00, 0x68, 0x03, 0x4A, 0x00, 0x28, 0x00, 0xD0, 0x03, 0x4A
	.byte 0xCA, 0x64, 0x01, 0x20, 0x02, 0xBC, 0x08, 0x47, 0xB5, 0x10, 0x11, 0x08, 0x4D, 0x10, 0x11, 0x08
	.byte 0x01, 0x20, 0x70, 0x47
	thumb_func_start sub_8110FC8
sub_8110FC8:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0811103A
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	movs r1, #0x04
	bl sub_80883A0
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	ldr r5, _08111044 @ =0x000020CD
	cmp r0, #0x01
	beq _08111000
	adds r5, #0x08
_08111000:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08111008
	adds r1, #0xFF
_08111008:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08111012
	adds r2, #0xFF
_08111012:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0811101C
	adds r3, #0xFF
_0811101C:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	adds r0, r5, #0x0
	bl sub_80DF024
	ldr r0, _08111048 @ =0x08111101
	str r0, [r4, #0x4C]
	movs r0, #0x89
	bl MusicPlayerStopSfx
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x41
	bl MusicPlayerPlaySfx
_0811103A:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111044: .4byte 0x000020CD
_08111048: .4byte sub_8111100
	thumb_func_start sub_811104C
sub_811104C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x11
	cmp r0, #0x01
	beq _08111064
	movs r1, #0x12
_08111064:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08111088 @ =0x08111175
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
_08111088: .4byte sub_8111174
	thumb_func_start sub_811108C
sub_811108C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081110AE
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_081110AE:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81110B4
sub_81110B4:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x0F
	cmp r0, #0x01
	beq _081110CC
	movs r1, #0x10
_081110CC:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081110FC @ =0x081111C1
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x89
	bl MusicPlayerPlaySfx
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081110FC: .4byte sub_81111C0
	thumb_func_start sub_8111100
sub_8111100:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08111168
	ldr r0, [r4, #0x28]
	adds r3, r0, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x38]
	cmp r0, #0x00
	bge _0811111E
	adds r0, #0xFF
_0811111E:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x1B
	ldr r0, [r3, #0x3C]
	cmp r0, #0x00
	bge _0811112C
	adds r0, #0xFF
_0811112C:
	asrs r0, r0, #0x08
	adds r2, r0, #0x2
	ldr r0, [r3, #0x40]
	cmp r0, #0x00
	bge _08111138
	adds r0, #0xFF
_08111138:
	asrs r3, r0, #0x08
	adds r3, #0x0F
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08111170 @ =0x08111215
	str r0, [r4, #0x4C]
	movs r0, #0x41
	bl MusicPlayerStopSfx
_08111168:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08111170: .4byte sub_8111214
	thumb_func_start sub_8111174
sub_8111174:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081111B6
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x0A
	cmp r0, #0x01
	beq _08111198
	movs r1, #0x0B
_08111198:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081111BC @ =0x0811108D
	str r0, [r4, #0x4C]
_081111B6:
	pop {r4}
	pop {r0}
	bx r0
_081111BC: .4byte sub_811108C
	thumb_func_start sub_81111C0
sub_81111C0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08111208
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	movs r1, #0x04
	cmp r0, #0x01
	beq _081111E4
	movs r1, #0x07
_081111E4:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08111210 @ =0x08110CB1
	str r0, [r4, #0x4C]
	movs r0, #0x89
	bl MusicPlayerStopSfx
_08111208:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111210: .4byte sub_8110CB0
	thumb_func_start sub_8111214
sub_8111214:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0811122E
	ldr r0, [r4, #0x30]
	bl sub_807C298
	adds r0, r4, #0x0
	bl sub_807C298
_0811122E:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_8111234
sub_8111234:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081112B4
	adds r2, r4, #0x0
	adds r2, #0xAE
	movs r1, #0x00
	movs r0, #0x17
	strh r0, [r2, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	movs r1, #0x60
	subs r1, r1, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r2, #0x6C
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08111292
	adds r1, #0xFF
_08111292:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0811129C
	adds r2, #0xFF
_0811129C:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081112A6
	adds r3, #0xFF
_081112A6:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _081112BC @ =0x00002669
	bl sub_80DF024
	ldr r0, _081112C0 @ =0x081112C5
	str r0, [r4, #0x4C]
_081112B4:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081112BC: .4byte 0x00002669
_081112C0: .4byte sub_81112C4
	thumb_func_start sub_81112C4
sub_81112C4:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08111328
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08111330 @ =0x081123B1
	str r0, [r4, #0x58]
	ldr r0, _08111334 @ =0x08112395
	str r0, [r4, #0x60]
	adds r0, r4, #0x0
	adds r0, #0x98
	str r5, [r0, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x94
	ldr r1, _08111338 @ =0x083BA964
	adds r0, #0x04
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x03
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x01
	subs r0, #0x01
	muls r0, r1
	str r0, [r2, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xB0
	strh r5, [r0, #0x00]
	subs r0, #0x34
	strh r5, [r0, #0x00]
	adds r0, #0x30
	strh r5, [r0, #0x00]
	ldr r0, _0811133C @ =0x08111345
	str r0, [r4, #0x4C]
	ldr r1, _08111340 @ =0x083BA994
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _08111328
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08111328:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111330: .4byte 0x081123B1
_08111334: .4byte sub_8112394
_08111338: .4byte 0x083BA964
_0811133C: .4byte sub_8111344
_08111340: .4byte 0x083BA994
	thumb_func_start sub_8111344
sub_8111344:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_811160C
	movs r0, #0xA0
	adds r0, r0, r4
	mov r9, r0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08111382
	adds r5, r4, #0x0
	adds r5, #0xB0
	movs r1, #0x00
	ldsh r0, [r5, r1]
	movs r2, #0x98
	adds r2, r2, r4
	mov r8, r2
	cmp r0, #0x02
	bgt _0811140C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r3, #0x00
	ldsh r1, [r0, r3]
	lsls r1, r1, #0x10
	ldr r0, [r2, #0x00]
	adds r1, r1, r0
	b _081113A4
_08111382:
	adds r5, r4, #0x0
	adds r5, #0xB0
	movs r3, #0x00
	ldsh r0, [r5, r3]
	movs r1, #0x98
	adds r1, r1, r4
	mov r8, r1
	cmp r0, #0x02
	bgt _0811140C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	lsls r1, r1, #0x10
	mov r3, r8
	ldr r0, [r3, #0x00]
	subs r1, r1, r0
_081113A4:
	ldr r2, _08111508 @ =0x083BA97C
	movs r3, #0x00
	ldsh r0, [r5, r3]
	lsls r3, r0, #0x01
	adds r7, r4, #0x0
	adds r7, #0x9C
	ldr r0, [r7, #0x00]
	lsls r0, r0, #0x03
	adds r0, r3, r0
	adds r0, r0, r2
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x08
	cmp r1, r0
	ble _0811140C
	ldr r6, _0811150C @ =0x083BA994
	adds r1, r3, r6
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _081113CE
	bl MusicPlayerStopSfx
_081113CE:
	ldrh r0, [r5, #0x00]
	adds r0, #0x01
	strh r0, [r5, #0x00]
	movs r1, #0x00
	ldsh r0, [r5, r1]
	lsls r0, r0, #0x01
	adds r1, r0, r6
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _081113EA
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_081113EA:
	adds r3, r4, #0x0
	adds r3, #0x94
	ldr r2, _08111510 @ =0x083BA964
	movs r1, #0x00
	ldsh r0, [r5, r1]
	lsls r0, r0, #0x01
	ldr r1, [r7, #0x00]
	lsls r1, r1, #0x03
	adds r0, r0, r1
	adds r0, r0, r2
	ldrh r1, [r0, #0x00]
	mov r2, r9
	ldr r0, [r2, #0x00]
	lsls r0, r0, #0x01
	subs r0, #0x01
	muls r0, r1
	str r0, [r3, #0x00]
_0811140C:
	mov r3, r8
	ldr r1, [r3, #0x00]
	ldr r0, _08111514 @ =0x0000FFFF
	adds r2, r1, r0
	ldr r0, _08111518 @ =0x0001FFFE
	cmp r2, r0
	bls _081114A0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _08111422
	adds r0, r2, #0x0
_08111422:
	asrs r0, r0, #0x10
	lsls r0, r0, #0x10
	subs r0, r1, r0
	mov r1, r8
	str r0, [r1, #0x00]
	adds r5, r4, #0x0
	adds r5, #0xAC
	ldrh r0, [r5, #0x00]
	adds r0, #0x01
	movs r6, #0x00
	strh r0, [r5, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x05
	ble _081114A0
	ldr r0, _0811151C @ =0x00002697
	adds r1, r4, #0x0
	adds r1, #0xAE
	movs r2, #0x00
	ldsh r1, [r1, r2]
	lsrs r2, r1, #0x1F
	adds r1, r1, r2
	asrs r1, r1, #0x01
	adds r1, #0x19
	str r6, [sp, #0x000]
	movs r2, #0x6C
	movs r3, #0x00
	bl sub_80DF024
	adds r0, r4, #0x0
	bl sub_807F47C
	adds r0, r4, #0x0
	adds r0, #0xA8
	str r6, [r0, #0x00]
	strh r6, [r5, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x94
	subs r0, #0x08
	ldr r1, [r0, #0x00]
	lsls r1, r1, #0x01
	subs r1, #0x01
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x08
	str r0, [r2, #0x00]
	ldr r0, _08111520 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r3, _08111524 @ =0x000002BF
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, _08111528 @ =0x0811152D
	str r0, [r4, #0x4C]
	movs r0, #0x8B
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_081114A0:
	adds r0, r4, #0x0
	adds r0, #0x7C
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r5, r0, #0x0
	cmp r1, #0x00
	bne _081114F2
	mov r3, r8
	ldr r0, [r3, #0x00]
	cmp r0, #0x00
	bge _081114B8
	adds r0, #0xFF
_081114B8:
	asrs r0, r0, #0x08
	movs r1, #0xFF
	ands r0, r1
	movs r6, #0x9A
	lsls r6, r6, #0x06
	cmp r0, #0x7F
	bgt _081114C8
	subs r6, #0x09
_081114C8:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081114D0
	adds r1, #0xFF
_081114D0:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081114DA
	adds r2, #0xFF
_081114DA:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081114E4
	adds r3, #0xFF
_081114E4:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	bl sub_80DF024
	movs r0, #0x04
	strh r0, [r5, #0x00]
_081114F2:
	ldrh r0, [r5, #0x00]
	subs r0, #0x01
	strh r0, [r5, #0x00]
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111508: .4byte 0x083BA97C
_0811150C: .4byte 0x083BA994
_08111510: .4byte 0x083BA964
_08111514: .4byte 0x0000FFFF
_08111518: .4byte 0x0001FFFE
_0811151C: .4byte 0x00002697
_08111520: .4byte 0x03000FD8
_08111524: .4byte 0x000002BF
_08111528: .4byte sub_811152C
	thumb_func_start sub_811152C
sub_811152C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_811160C
	adds r3, r4, #0x0
	adds r3, #0x98
	ldr r1, [r3, #0x00]
	ldr r0, _081115F8 @ =0x0000FFFF
	adds r2, r1, r0
	ldr r0, _081115FC @ =0x0001FFFE
	cmp r2, r0
	bls _08111584
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _0811154E
	adds r0, r2, #0x0
_0811154E:
	asrs r0, r0, #0x10
	lsls r0, r0, #0x10
	subs r0, r1, r0
	str r0, [r3, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x01
	ble _0811156C
	ldr r0, _08111600 @ =0x081123B5
	str r0, [r4, #0x4C]
_0811156C:
	ldr r1, _08111604 @ =0x083BA994
	adds r0, r4, #0x0
	adds r0, #0xB0
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x01
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _08111584
	bl MusicPlayerStopSfx
_08111584:
	adds r5, r4, #0x0
	adds r5, #0xA8
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08111598
	ldr r0, _08111608 @ =0x0811230D
	bl sub_8112350
	movs r0, #0x01
	str r0, [r5, #0x00]
_08111598:
	adds r0, r4, #0x0
	adds r0, #0x7C
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r5, r0, #0x0
	cmp r1, #0x00
	bne _081115EA
	adds r0, #0x1C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081115B0
	adds r0, #0xFF
_081115B0:
	asrs r0, r0, #0x08
	movs r1, #0xFF
	ands r0, r1
	movs r6, #0x9A
	lsls r6, r6, #0x06
	cmp r0, #0x7F
	bgt _081115C0
	subs r6, #0x09
_081115C0:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081115C8
	adds r1, #0xFF
_081115C8:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081115D2
	adds r2, #0xFF
_081115D2:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081115DC
	adds r3, #0xFF
_081115DC:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	bl sub_80DF024
	movs r0, #0x06
	strh r0, [r5, #0x00]
_081115EA:
	ldrh r0, [r5, #0x00]
	subs r0, #0x01
	strh r0, [r5, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081115F8: .4byte 0x0000FFFF
_081115FC: .4byte 0x0001FFFE
_08111600: .4byte sub_81123B4
_08111604: .4byte 0x083BA994
_08111608: .4byte sub_811230C
	thumb_func_start sub_811160C
sub_811160C:
	push {r4, r5, lr}
	mov r12, r0
	adds r0, #0x98
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0811161A
	adds r0, #0xFF
_0811161A:
	asrs r4, r0, #0x08
	movs r3, #0xFF
	ands r4, r3
	adds r2, r4, #0x0
	subs r2, #0x40
	ands r2, r3
	cmp r2, #0x7F
	bgt _08111644
	mov r0, r12
	adds r0, #0xAE
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ands r2, r3
	muls r0, r2
	cmp r0, #0x00
	bge _0811163C
	adds r0, #0x7F
_0811163C:
	asrs r0, r0, #0x07
	adds r2, r0, #0x0
	adds r2, #0x19
	b _08111660
_08111644:
	mov r0, r12
	adds r0, #0xAE
	movs r5, #0x00
	ldsh r1, [r0, r5]
	adds r0, r2, #0x0
	subs r0, #0x80
	ands r0, r3
	muls r0, r1
	cmp r0, #0x00
	bge _0811165A
	adds r0, #0x7F
_0811165A:
	asrs r1, r0, #0x07
	movs r0, #0x30
	subs r2, r0, r1
_08111660:
	ldr r0, _081116B8 @ =0x08198584
	lsls r3, r4, #0x01
	adds r0, r3, r0
	movs r4, #0x00
	ldsh r1, [r0, r4]
	cmp r1, #0x00
	bge _08111670
	adds r1, #0x3F
_08111670:
	asrs r1, r1, #0x06
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x04
	lsls r1, r2, #0x08
	adds r0, r0, r1
	mov r5, r12
	str r0, [r5, #0x10]
	ldr r0, _081116BC @ =0x08198504
	adds r0, r3, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0811168E
	adds r0, #0x3F
_0811168E:
	asrs r1, r0, #0x06
	lsls r0, r1, #0x03
	adds r0, r0, r1
	lsls r0, r0, #0x02
	movs r4, #0xD8
	lsls r4, r4, #0x07
	adds r0, r0, r4
	mov r5, r12
	str r0, [r5, #0x14]
	mov r2, r12
	adds r2, #0x98
	mov r1, r12
	adds r1, #0x94
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081116B8: .4byte 0x08198584
_081116BC: .4byte 0x08198504
	thumb_func_start sub_81116C0
sub_81116C0:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08111748
	adds r1, r4, #0x0
	adds r1, #0xA8
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
	cmp r0, #0x00
	beq _08111728
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r5, r0, #0x0
	cmp r1, #0x00
	bne _0811171A
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081116F6
	adds r1, #0xFF
_081116F6:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08111700
	adds r2, #0xFF
_08111700:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0811170A
	adds r3, #0xFF
_0811170A:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	movs r0, #0x9C
	lsls r0, r0, #0x06
	bl sub_80DF024
	ldr r0, _08111724 @ =0x000003E7
	strh r0, [r5, #0x00]
_0811171A:
	ldrh r0, [r5, #0x00]
	subs r0, #0x01
	strh r0, [r5, #0x00]
	b _08111748
	.byte 0x00, 0x00
_08111724: .4byte 0x000003E7
_08111728:
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08111750 @ =0x08111755
	str r0, [r4, #0x4C]
_08111748:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08111750: .4byte sub_8111754
	thumb_func_start sub_8111754
sub_8111754:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08111834
	adds r0, r5, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _0811178A
	adds r1, #0xFF
_0811178A:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _08111794
	adds r2, #0xFF
_08111794:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _0811179E
	adds r3, #0xFF
_0811179E:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	ldr r0, _081117FC @ =0x0000270E
	bl sub_80DF024
	ldr r1, _08111800 @ =0x00004040
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	ldr r0, [r4, #0x38]
	ldr r1, _08111804 @ =0xFFFFFC00
	adds r0, r0, r1
	str r0, [r4, #0x38]
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x3C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r0, r1
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x40]
	movs r1, #0xA0
	lsls r1, r1, #0x05
	adds r0, r0, r1
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	ldr r1, _08111808 @ =0x083BA9E4
	adds r0, r5, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0811180C
	subs r1, r0, #0x1
	adds r3, r4, #0x0
	adds r3, #0x78
	lsls r1, r1, #0x05
	ldrb r2, [r3, #0x00]
	movs r0, #0x1F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	b _08111818
_081117FC: .4byte 0x0000270E
_08111800: .4byte 0x00004040
_08111804: .4byte 0xFFFFFC00
_08111808: .4byte 0x083BA9E4
_0811180C:
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_08111818:
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _0811183C @ =0x08111A89
	str r0, [r4, #0x60]
	ldr r0, _08111840 @ =0x081119DD
	str r0, [r4, #0x4C]
	ldr r0, _08111844 @ =0x081122D1
	str r0, [r5, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x85
	bl MusicPlayerPlaySfx
_08111834:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_0811183C: .4byte sub_8111A88
_08111840: .4byte sub_81119DC
_08111844: .4byte sub_81122D0
	thumb_func_start sub_8111848
sub_8111848:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x30]
	cmp r2, #0x00
	bne _0811185C
	ldr r0, _08111858 @ =0x081121E9
	b _081118E2
	.byte 0x00, 0x00
_08111858: .4byte sub_81121E8
_0811185C:
	ldr r1, [r2, #0x38]
	ldr r0, [r2, #0x10]
	cmp r1, r0
	bgt _081118E4
	adds r0, r2, #0x0
	adds r0, #0x7E
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r0, #0x80
	lsls r0, r0, #0x07
	subs r3, r0, r1
	adds r0, r2, #0x0
	adds r0, #0x7A
	movs r5, #0x00
	ldsh r1, [r0, r5]
	adds r0, #0x02
	movs r2, #0x00
	ldsh r0, [r0, r2]
	muls r0, r1
	cmp r0, #0x00
	bge _08111888
	adds r0, #0xFF
_08111888:
	asrs r0, r0, #0x08
	lsls r0, r0, #0x02
	cmp r3, r0
	bgt _081118E4
	bl genrand_int32__Fv
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	ldr r2, _081118D8 @ =0x083BA99C
	adds r5, r4, #0x0
	adds r5, #0xA8
	ldr r1, [r5, #0x00]
	lsls r1, r1, #0x01
	adds r1, r1, r2
	ldrh r1, [r1, #0x00]
	cmp r0, r1
	bcs _081118E0
	adds r0, r4, #0x0
	movs r1, #0x0F
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081118DC @ =0x081118F1
	str r0, [r4, #0x4C]
	ldr r0, [r5, #0x00]
	adds r0, #0x01
	str r0, [r5, #0x00]
	b _081118E4
	.byte 0x00, 0x00
_081118D8: .4byte 0x083BA99C
_081118DC: .4byte sub_81118F0
_081118E0:
	ldr r0, _081118EC @ =0x08112269
_081118E2:
	str r0, [r4, #0x4C]
_081118E4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081118EC: .4byte sub_8112268
	thumb_func_start sub_81118F0
sub_81118F0:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	movs r1, #0x10
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r4, [r5, #0x30]
	cmp r4, #0x00
	bne _08111980
	ldr r1, _0811196C @ =0x00004040
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	ldr r0, [r4, #0x38]
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r0, r1
	str r0, [r4, #0x38]
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x3C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r0, r1
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x40]
	movs r1, #0xA0
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	ldr r1, _08111970 @ =0x083BA9E4
	adds r0, r5, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08111974
	subs r1, r0, #0x1
	adds r3, r4, #0x0
	adds r3, #0x78
	lsls r1, r1, #0x05
	ldrb r2, [r3, #0x00]
	movs r0, #0x1F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	b _08111980
_0811196C: .4byte 0x00004040
_08111970: .4byte 0x083BA9E4
_08111974:
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_08111980:
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _081119CC @ =0x08111A89
	str r0, [r4, #0x60]
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _08111992
	adds r1, #0xFF
_08111992:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _0811199C
	adds r2, #0xFF
_0811199C:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _081119A6
	adds r3, #0xFF
_081119A6:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	ldr r0, _081119D0 @ =0x00002716
	bl sub_80DF024
	ldr r0, _081119D4 @ =0x081119DD
	str r0, [r4, #0x4C]
	ldr r0, _081119D8 @ =0x081122D1
	str r0, [r5, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x6A
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081119CC: .4byte sub_8111A88
_081119D0: .4byte 0x00002716
_081119D4: .4byte sub_81119DC
_081119D8: .4byte sub_81122D0
	thumb_func_start sub_81119DC
sub_81119DC:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, [r5, #0x2C]
	ldr r3, [r0, #0x28]
	ldr r0, [r5, #0x28]
	adds r0, #0xB0
	ldr r6, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081119F8
	adds r0, #0xFF
_081119F8:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08111A0A
	adds r0, #0xFF
_08111A0A:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08111A18
	adds r0, #0xFF
_08111A18:
	asrs r3, r0, #0x08
	adds r3, #0x10
	movs r0, #0x01
	negs r0, r0
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	bl sub_808843C
	ldr r0, _08111A78 @ =0x083BA9A8
	lsls r4, r6, #0x02
	adds r0, r4, r0
	ldr r1, [r0, #0x00]
	adds r0, r5, #0x0
	movs r2, #0x50
	bl sub_808842C
	ldr r1, [r5, #0x28]
	ldr r0, _08111A7C @ =0x083BA9CC
	adds r4, r4, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x92
	lsls r2, r2, #0x01
	adds r1, r1, r2
	movs r3, #0x00
	strh r0, [r1, #0x00]
	ldr r2, [r5, #0x08]
	ldr r1, _08111A80 @ =0x083BA9C0
	lsls r0, r6, #0x01
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	strh r1, [r2, #0x06]
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x04]
	ldr r2, [r5, #0x08]
	ldrb r0, [r2, #0x11]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x11]
	adds r0, r5, #0x0
	adds r0, #0xA8
	str r3, [r0, #0x00]
	ldr r0, _08111A84 @ =0x08112175
	str r0, [r5, #0x4C]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111A78: .4byte 0x083BA9A8
_08111A7C: .4byte 0x083BA9CC
_08111A80: .4byte 0x083BA9C0
_08111A84: .4byte sub_8112174
	thumb_func_start sub_8111A88
sub_8111A88:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	bl sub_8086D80
	adds r6, r0, #0x0
	cmp r6, #0x00
	bne _08111B22
	ldr r7, [r4, #0x28]
	adds r3, r7, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x38]
	cmp r0, #0x00
	bge _08111AA8
	adds r0, #0xFF
_08111AA8:
	asrs r0, r0, #0x08
	adds r1, r0, #0x4
	ldr r0, [r3, #0x3C]
	cmp r0, #0x00
	bge _08111AB4
	adds r0, #0xFF
_08111AB4:
	asrs r0, r0, #0x08
	adds r2, r0, #0x1
	ldr r3, [r3, #0x40]
	cmp r3, #0x00
	bge _08111AC0
	adds r3, #0xFF
_08111AC0:
	asrs r3, r3, #0x08
	adds r3, #0x28
	movs r0, #0x01
	negs r0, r0
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	ldr r1, _08111B2C @ =0x083BA9A8
	adds r0, r7, #0x0
	adds r0, #0xB0
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	movs r2, #0x50
	bl sub_808842C
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _08111AEE
	adds r1, #0xFF
_08111AEE:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _08111AF8
	adds r2, #0xFF
_08111AF8:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _08111B02
	adds r3, #0xFF
_08111B02:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	ldr r0, _08111B30 @ =0x00002661
	bl sub_80DF024
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	adds r0, r4, #0x0
	adds r0, #0xA8
	str r6, [r0, #0x00]
	ldr r0, _08111B34 @ =0x08112175
	str r0, [r4, #0x4C]
_08111B22:
	adds r0, r6, #0x0
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08111B2C: .4byte 0x083BA9A8
_08111B30: .4byte 0x00002661
_08111B34: .4byte sub_8112174
	thumb_func_start sub_8111B38
sub_8111B38:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08111C12
	adds r0, r6, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r6, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08111BB4 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x80
	ldr r2, [r1, #0x00]
	adds r0, #0x84
	ldr r7, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r0, [r0, #0x00]
	movs r3, #0x06
	adds r5, r3, #0x0
	ands r5, r0
	cmp r5, #0x02
	bne _08111BDC
	adds r0, r7, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08111BBC
	adds r1, r2, #0x0
	adds r1, #0x08
	movs r2, #0x08
	negs r2, r2
	subs r3, #0x08
	movs r4, #0x0A
	str r4, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r0, _08111BB8 @ =0x081120E5
	str r0, [sp, #0x008]
	adds r0, r6, #0x0
	bl sub_8111D0C
	adds r1, r7, #0x0
	adds r1, #0x08
	str r4, [sp, #0x000]
	b _08111BC4
_08111BB4: .4byte 0x03000FD8
_08111BB8: .4byte sub_81120E4
_08111BBC:
	adds r1, r2, #0x0
	adds r1, #0x08
	movs r0, #0x0A
	str r0, [sp, #0x000]
_08111BC4:
	str r5, [sp, #0x004]
	ldr r0, _08111BD8 @ =0x0811208D
	str r0, [sp, #0x008]
	adds r0, r6, #0x0
	movs r2, #0x08
	movs r3, #0x02
	bl sub_8111D0C
	b _08111BFA
	.byte 0x00, 0x00
_08111BD8: .4byte sub_811208C
_08111BDC:
	adds r1, r7, #0x0
	adds r1, #0x08
	movs r2, #0x08
	negs r2, r2
	movs r3, #0x02
	negs r3, r3
	movs r0, #0x0A
	str r0, [sp, #0x000]
	movs r0, #0x02
	str r0, [sp, #0x004]
	ldr r0, _08111C1C @ =0x081120E5
	str r0, [sp, #0x008]
	adds r0, r6, #0x0
	bl sub_8111D0C
_08111BFA:
	adds r1, r6, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r0, _08111C20 @ =0x0811213D
	str r0, [r6, #0x4C]
	movs r0, #0x87
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08111C12:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111C1C: .4byte sub_81120E4
_08111C20: .4byte sub_811213C
	thumb_func_start sub_8111C24
sub_8111C24:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x0E
	ands r0, r1
	cmp r0, #0x0A
	bne _08111C4A
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08111C9C @ =0x0810DD7D
	str r0, [r4, #0x5C]
_08111C4A:
	ldr r0, [r4, #0x2C]
	adds r0, #0x75
	movs r2, #0x00
	ldsb r2, [r0, r2]
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	adds r1, r2, #0x2
	cmp r0, #0x00
	beq _08111C60
	subs r1, r2, #0x2
_08111C60:
	adds r0, r4, #0x0
	adds r0, #0x75
	strb r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8111F3C
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08111C94
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r0, [r4, #0x28]
	ldr r2, _08111CA0 @ =0x00000113
	adds r1, r0, r2
	ldrb r0, [r1, #0x00]
	subs r0, #0x01
	strb r0, [r1, #0x00]
	ldr r0, _08111CA4 @ =0x08112065
	str r0, [r4, #0x4C]
_08111C94:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111C9C: .4byte sub_810DD7C
_08111CA0: .4byte 0x00000113
_08111CA4: .4byte sub_8112064
	thumb_func_start sub_8111CA8
sub_8111CA8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	adds r0, #0xB4
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x01
	beq _08111D00
	cmp r0, #0x00
	bne _08111CD6
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08111D00
	ldr r0, [r4, #0x28]
	adds r0, #0xB4
	movs r1, #0x01
	strh r1, [r0, #0x00]
	b _08111D00
_08111CD6:
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08111D08 @ =0x08112031
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x88
	bl MusicPlayerPlaySfx
_08111D00:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08111D08: .4byte sub_8112030
	thumb_func_start sub_8111D0C
sub_8111D0C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r8, r0
	mov r9, r1
	adds r5, r2, #0x0
	adds r6, r3, #0x0
	ldr r3, [sp, #0x024]
	ldr r0, [sp, #0x028]
	lsls r5, r5, #0x10
	lsrs r5, r5, #0x10
	lsls r6, r6, #0x10
	lsrs r6, r6, #0x10
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r10, r0
	ldr r1, _08111DFC @ =0x00004041
	mov r0, r8
	movs r2, #0x00
	str r3, [sp, #0x000]
	bl sub_807C0D0
	adds r4, r0, #0x0
	ldr r1, _08111E00 @ =0x00004042
	mov r0, r8
	movs r2, #0x00
	bl sub_807C0D0
	adds r7, r0, #0x0
	lsls r5, r5, #0x10
	asrs r5, r5, #0x08
	ldr r0, [r4, #0x38]
	adds r0, r0, r5
	str r0, [r4, #0x38]
	str r0, [r7, #0x38]
	str r0, [r4, #0x10]
	str r0, [r7, #0x10]
	lsls r6, r6, #0x10
	asrs r6, r6, #0x08
	ldr r0, [r4, #0x3C]
	adds r0, r0, r6
	str r0, [r4, #0x3C]
	str r0, [r7, #0x3C]
	str r0, [r4, #0x14]
	str r0, [r7, #0x14]
	ldr r3, [sp, #0x000]
	lsls r3, r3, #0x10
	asrs r3, r3, #0x08
	ldr r0, [r4, #0x40]
	adds r0, r0, r3
	str r0, [r4, #0x40]
	str r0, [r7, #0x40]
	str r0, [r4, #0x18]
	str r0, [r7, #0x18]
	mov r0, r9
	str r0, [r4, #0x2C]
	str r0, [r7, #0x2C]
	ldr r5, [r7, #0x08]
	ldr r3, [r4, #0x08]
	ldrb r2, [r3, #0x12]
	movs r1, #0x07
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	movs r2, #0x02
	orrs r0, r2
	strb r0, [r3, #0x12]
	ldrb r0, [r5, #0x12]
	ands r1, r0
	orrs r1, r2
	strb r1, [r5, #0x12]
	ldr r1, [sp, #0x02C]
	str r1, [r4, #0x4C]
	str r1, [r7, #0x4C]
	mov r3, r8
	adds r3, #0x75
	ldrb r0, [r3, #0x00]
	adds r0, #0x01
	adds r2, r7, #0x0
	adds r2, #0x75
	movs r1, #0x00
	strb r0, [r2, #0x00]
	ldrb r0, [r3, #0x00]
	subs r0, #0x01
	adds r2, r4, #0x0
	adds r2, #0x75
	strb r0, [r2, #0x00]
	adds r0, r7, #0x0
	adds r0, #0xA8
	str r1, [r0, #0x00]
	adds r4, #0xA8
	movs r0, #0x01
	str r0, [r4, #0x00]
	mov r2, r8
	ldr r0, [r2, #0x28]
	ldr r2, _08111E04 @ =0x00000113
	adds r1, r0, r2
	ldrb r0, [r1, #0x00]
	adds r0, #0x02
	strb r0, [r1, #0x00]
	mov r0, r10
	cmp r0, #0x00
	beq _08111E08
	mov r1, r10
	subs r1, #0x01
	adds r3, r7, #0x0
	adds r3, #0x78
	lsls r1, r1, #0x05
	ldrb r2, [r3, #0x00]
	movs r0, #0x1F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	adds r3, #0x01
	b _08111E16
_08111DFC: .4byte 0x00004041
_08111E00: .4byte 0x00004042
_08111E04: .4byte 0x00000113
_08111E08:
	adds r0, r7, #0x0
	adds r0, #0x79
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	orrs r1, r2
	strb r1, [r0, #0x00]
	adds r3, r0, #0x0
_08111E16:
	ldrb r0, [r3, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r3, #0x00]
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8111E30
sub_8111E30:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r5, r0, #0x0
	mov r10, r1
	adds r6, r2, #0x0
	adds r0, #0x88
	str r0, [sp, #0x00C]
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0x02
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	add r1, sp, #0x008
	lsls r0, r6, #0x08
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	bl sub_8087878
	adds r1, r5, #0x0
	adds r1, #0x92
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	asrs r6, r0, #0x10
	adds r0, r5, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	asrs r1, r0, #0x10
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	subs r1, r1, r0
	mov r8, r1
	adds r0, r5, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	asrs r1, r0, #0x10
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	subs r4, r1, r0
	ldr r7, _08111EF8 @ =0x03001038
	ldr r1, _08111EFC @ =0x0819832C
	ldr r0, _08111F00 @ =0x08198220
	subs r1, r1, r0
	mov r9, r1
	ldr r0, [r7, #0x00]
	adds r3, r0, r1
	ldr r2, [sp, #0x00C]
	movs r1, #0x00
	ldsh r0, [r2, r1]
	subs r0, r6, r0
	ldr r2, [sp, #0x004]
	muls r0, r2
	cmp r0, #0x00
	bge _08111EA6
	adds r0, #0x3F
_08111EA6:
	asrs r0, r0, #0x06
	muls r2, r0
	ldr r1, [sp, #0x008]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _08111EB4
	adds r0, #0x3F
_08111EB4:
	asrs r0, r0, #0x06
	muls r1, r0
	adds r0, r2, #0x0
	bl _call_via_r3
	adds r1, r0, #0x0
	mov r2, r8
	mov r0, r8
	muls r0, r2
	adds r2, r1, #0x0
	muls r2, r1
	adds r1, r2, #0x0
	adds r0, r0, r1
	adds r1, r4, #0x0
	muls r1, r4
	adds r0, r0, r1
	ldr r1, [r7, #0x00]
	bl _call_via_r1
	adds r3, r0, #0x0
	cmp r3, #0x00
	beq _08111F04
	ldr r2, [r7, #0x00]
	add r2, r9
	mov r1, r10
	lsls r0, r1, #0x06
	lsrs r1, r3, #0x1F
	adds r1, r3, r1
	asrs r1, r1, #0x01
	adds r0, r0, r1
	adds r1, r3, #0x0
	bl _call_via_r2
	b _08111F0A
_08111EF8: .4byte 0x03001038
_08111EFC: .4byte 0x0819832C
_08111F00: .4byte 0x08198220
_08111F04:
	movs r2, #0x80
	lsls r2, r2, #0x07
	adds r0, r2, #0x0
_08111F0A:
	adds r1, r5, #0x0
	adds r1, #0x7A
	strh r0, [r1, #0x00]
	adds r2, r5, #0x0
	adds r2, #0x79
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x94
	ldr r0, [sp, #0x004]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [sp, #0x008]
	str r0, [r1, #0x00]
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8111F3C
sub_8111F3C:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	adds r2, r4, #0x0
	adds r2, #0x7E
	movs r0, #0x00
	ldsh r3, [r2, r0]
	adds r0, r4, #0x0
	adds r0, #0x7A
	movs r1, #0x00
	ldsh r0, [r0, r1]
	adds r1, r4, #0x0
	adds r1, #0x7C
	movs r5, #0x00
	ldsh r1, [r1, r5]
	muls r0, r1
	cmp r0, #0x00
	bge _08111F60
	adds r0, #0xFF
_08111F60:
	asrs r0, r0, #0x08
	adds r5, r3, r0
	ldrh r1, [r2, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xAC
	strh r1, [r0, #0x00]
	strh r5, [r2, #0x00]
	ldr r0, _08111FD8 @ =0x00003FFF
	cmp r5, r0
	bgt _08111FF6
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	asrs r1, r0, #0x10
	adds r2, r1, #0x0
	muls r2, r5
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x07
	subs r3, r1, r5
	muls r0, r3
	adds r0, r2, r0
	cmp r0, #0x00
	bge _08111F94
	adds r0, #0x3F
_08111F94:
	asrs r0, r0, #0x06
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	asrs r1, r0, #0x10
	muls r1, r5
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	muls r0, r3
	adds r0, r1, r0
	cmp r0, #0x00
	bge _08111FB0
	adds r0, #0x3F
_08111FB0:
	asrs r0, r0, #0x06
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	adds r0, #0x98
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	bne _08111FDC
	subs r0, #0x10
	ldr r0, [r0, #0x00]
	asrs r1, r0, #0x10
	muls r1, r5
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	muls r0, r3
	adds r0, r1, r0
	cmp r0, #0x00
	bge _08111FD4
	adds r0, #0x3F
_08111FD4:
	asrs r0, r0, #0x06
	b _08111FF0
_08111FD8: .4byte 0x00003FFF
_08111FDC:
	adds r0, r4, #0x0
	adds r0, #0x94
	ldr r1, [r0, #0x00]
	subs r0, #0x02
	movs r6, #0x00
	ldsh r3, [r0, r6]
	lsls r3, r3, #0x08
	adds r0, r5, #0x0
	bl sub_80877FC
_08111FF0:
	str r0, [r4, #0x14]
	movs r0, #0x01
	b _08112028
_08111FF6:
	adds r0, r4, #0x0
	adds r0, #0x84
	movs r1, #0x02
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x08
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0x88
	movs r5, #0x02
	ldsh r0, [r0, r5]
	lsls r0, r0, #0x08
	str r0, [r4, #0x14]
	adds r0, r4, #0x0
	adds r0, #0x8C
	movs r6, #0x02
	ldsh r0, [r0, r6]
	lsls r0, r0, #0x08
	str r0, [r4, #0x18]
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x00
_08112028:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8112030
sub_8112030:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112058
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r1, #0x20
	strh r1, [r0, #0x00]
	ldr r0, _08112060 @ =0x08112451
	str r0, [r4, #0x4C]
_08112058:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112060: .4byte sub_8112450
	thumb_func_start sub_8112064
sub_8112064:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, [r2, #0x28]
	ldr r1, _08112084 @ =0x00000113
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08112080
	adds r0, r2, #0x0
	adds r0, #0xAC
	movs r1, #0x10
	strh r1, [r0, #0x00]
	ldr r0, _08112088 @ =0x08111CA9
	str r0, [r2, #0x4C]
_08112080:
	pop {r0}
	bx r0
_08112084: .4byte 0x00000113
_08112088: .4byte sub_8111CA8
	thumb_func_start sub_811208C
sub_811208C:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r2, [r0, #0x28]
	adds r0, r2, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081120A2
	adds r0, #0xFF
_081120A2:
	asrs r1, r0, #0x08
	adds r0, r2, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081120B0
	adds r0, #0xFF
_081120B0:
	asrs r2, r0, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081120BA
	adds r3, #0xFF
_081120BA:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xE0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	movs r2, #0xA4
	bl sub_8111E30
	ldr r0, _081120E0 @ =0x08111C25
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081120E0: .4byte sub_8111C24
	thumb_func_start sub_81120E4
sub_81120E4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r2, [r0, #0x28]
	adds r0, r2, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081120FA
	adds r0, #0xFF
_081120FA:
	asrs r1, r0, #0x08
	adds r0, r2, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112108
	adds r0, #0xFF
_08112108:
	asrs r2, r0, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08112112
	adds r3, #0xFF
_08112112:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xA0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	movs r2, #0x3C
	bl sub_8111E30
	ldr r0, _08112138 @ =0x08111C25
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08112138: .4byte sub_8111C24
	thumb_func_start sub_811213C
sub_811213C:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r0, #0xAC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _0811216A
	adds r0, r4, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08112170 @ =0x08112499
	str r0, [r4, #0x4C]
_0811216A:
	pop {r4}
	pop {r0}
	bx r0
_08112170: .4byte sub_8112498
	thumb_func_start sub_8112174
sub_8112174:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r4, #0x0
	adds r5, #0xA8
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _081121B2
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0811218C
	adds r1, #0xFF
_0811218C:
	asrs r1, r1, #0x08
	ldr r0, [r4, #0x3C]
	cmp r0, #0x00
	bge _08112196
	adds r0, #0xFF
_08112196:
	asrs r0, r0, #0x08
	subs r2, r0, #0x1
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081121A2
	adds r3, #0xFF
_081121A2:
	asrs r3, r3, #0x08
	subs r3, #0x01
	str r4, [sp, #0x000]
	ldr r0, _081121E4 @ =0x0000264C
	bl sub_80DF024
	movs r0, #0x04
	str r0, [r5, #0x00]
_081121B2:
	adds r1, r4, #0x0
	adds r1, #0xA8
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	bl sub_8087CE4
	adds r0, r4, #0x0
	adds r0, #0x79
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _081121DA
	adds r0, r4, #0x0
	bl sub_807C298
	movs r0, #0x00
	str r0, [r4, #0x4C]
_081121DA:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081121E4: .4byte 0x0000264C
	thumb_func_start sub_81121E8
sub_81121E8:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, _0811225C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
	cmp r0, #0x00
	bne _08112254
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112206
	adds r0, #0xFF
_08112206:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112214
	adds r0, #0xFF
_08112214:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112222
	adds r0, #0xFF
_08112222:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08112260 @ =0x0811251D
	str r0, [r4, #0x4C]
	ldr r0, _08112264 @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08112254:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0811225C: .4byte 0x03000FD8
_08112260: .4byte sub_811251C
_08112264: .4byte 0x0000011B
	thumb_func_start sub_8112268
sub_8112268:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _081122C0
	ldr r5, [r4, #0x2C]
	ldr r2, [r4, #0x10]
	cmp r2, #0x00
	bge _0811227E
	adds r2, #0xFF
_0811227E:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x18]
	cmp r3, #0x00
	bge _08112288
	adds r3, #0xFF
_08112288:
	asrs r3, r3, #0x08
	ldr r0, [r5, #0x28]
	adds r0, #0xEC
	movs r6, #0x00
	ldsh r1, [r0, r6]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	beq _0811229E
	movs r0, #0x13
	b _081122A0
_0811229E:
	movs r0, #0x12
_081122A0:
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_810D738
	adds r1, r4, #0x0
	adds r1, #0xB8
	ldr r0, _081122C8 @ =0x00001B45
	strh r0, [r1, #0x00]
	ldr r0, _081122CC @ =0x081121E9
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xAD
	bl MusicPlayerPlaySfx
_081122C0:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081122C8: .4byte 0x00001B45
_081122CC: .4byte sub_81121E8
	thumb_func_start sub_81122D0
sub_81122D0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112300
	adds r0, r4, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08112308 @ =0x0811254D
	str r0, [r4, #0x4C]
_08112300:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112308: .4byte sub_811254C
	thumb_func_start sub_811230C
sub_811230C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	negs r0, r0
	cmp r0, #0x01
	beq _08112330
	ldr r2, _0811232C @ =0x00002057
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r3, #0x00
	bl sub_8082E1C
	b _0811233C
_0811232C: .4byte 0x00002057
_08112330:
	ldr r2, _08112348 @ =0x00002028
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r3, #0x00
	bl sub_8082E1C
_0811233C:
	ldr r0, _0811234C @ =0x081125C9
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112348: .4byte 0x00002028
_0811234C: .4byte 0x081125C9
	thumb_func_start sub_8112350
sub_8112350:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	ldr r4, _08112390 @ =0x03000FD8
	ldr r0, [r4, #0x00]
	adds r0, #0x80
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r5, #0x06
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _0811236E
	str r3, [r2, #0x54]
_0811236E:
	ldr r0, [r4, #0x00]
	adds r0, #0x84
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _08112388
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x02
	bne _08112388
	str r3, [r2, #0x54]
_08112388:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112390: .4byte 0x03000FD8
	thumb_func_start sub_8112394
sub_8112394:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087124
	cmp r0, #0x00
	bne _081123A6
	ldr r0, _081123AC @ =0x081125CD
	str r0, [r4, #0x4C]
	movs r0, #0x00
_081123A6:
	pop {r4}
	pop {r1}
	bx r1
_081123AC: .4byte sub_81125CC
	.byte 0x00, 0x20, 0x70, 0x47
	thumb_func_start sub_81123B4
sub_81123B4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081123C8
	adds r0, #0xFF
_081123C8:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081123D6
	adds r0, #0xFF
_081123D6:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081123E4
	adds r0, #0xFF
_081123E4:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r1, r4, #0x0
	adds r1, #0xA8
	movs r0, #0x00
	str r0, [r1, #0x00]
	ldr r0, _08112410 @ =0x08112631
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08112410: .4byte sub_8112630
	.byte 0x04, 0x49, 0xC1, 0x64, 0x80, 0x6A, 0x04, 0x4A, 0x81, 0x18, 0x00, 0x20, 0x08, 0x70, 0x01, 0x20
	.byte 0x70, 0x47, 0x00, 0x00, 0xD1, 0x24, 0x11, 0x08, 0x13, 0x01, 0x00, 0x00, 0x03, 0x49, 0xC1, 0x64
	.byte 0x7C, 0x30, 0x80, 0x21, 0x49, 0x00, 0x01, 0x80, 0x01, 0x20, 0x70, 0x47, 0x79, 0x25, 0x11, 0x08
	.byte 0x01, 0x49, 0xC1, 0x64, 0x01, 0x20, 0x70, 0x47, 0xBD, 0x26, 0x11, 0x08
	thumb_func_start sub_8112450
sub_8112450:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0811248E
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08112494 @ =0x081126E5
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xA3
	bl MusicPlayerPlaySfx
_0811248E:
	pop {r4}
	pop {r0}
	bx r0
_08112494: .4byte sub_81126E4
	thumb_func_start sub_8112498
sub_8112498:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081124C4
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081124CC @ =0x08112741
	str r0, [r4, #0x4C]
_081124C4:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081124CC: .4byte sub_8112740
	thumb_func_start sub_81124D0
sub_81124D0:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x8A
	movs r2, #0x6C
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0xE0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08112514 @ =0x081127B9
	str r0, [r4, #0x4C]
	ldr r0, _08112518 @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08112514: .4byte sub_81127B8
_08112518: .4byte 0x0000011B
	thumb_func_start sub_811251C
sub_811251C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08112542
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
	ldr r0, _08112548 @ =0x0000011B
	bl MusicPlayerStopSfx
_08112542:
	pop {r4, r5}
	pop {r0}
	bx r0
_08112548: .4byte 0x0000011B
	thumb_func_start sub_811254C
sub_811254C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0811256C
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08112574 @ =0x08111849
	str r0, [r4, #0x4C]
_0811256C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112574: .4byte sub_8111848
	thumb_func_start sub_8112578
sub_8112578:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r0, #0x9C
	ldr r1, [r0, #0x00]
	adds r0, #0x04
	ldr r2, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081125C0 @ =0x081127FD
	str r0, [r4, #0x4C]
	ldr r0, _081125C4 @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081125C0: .4byte sub_81127FC
_081125C4: .4byte 0x0000011B
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_81125CC
sub_81125CC:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081125E0
	adds r0, #0xFF
_081125E0:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081125EE
	adds r0, #0xFF
_081125EE:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081125FC
	adds r0, #0xFF
_081125FC:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xC0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _0811262C @ =0x08112871
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0811262C: .4byte sub_8112870
	thumb_func_start sub_8112630
sub_8112630:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081126A4
	adds r0, r4, #0x0
	movs r1, #0x0B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081126AC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
	cmp r0, #0x00
	bne _0811267A
	adds r5, r4, #0x0
	adds r5, #0xA8
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _0811267A
	ldr r0, _081126B0 @ =0x08112841
	bl sub_8112350
	movs r0, #0x01
	str r0, [r5, #0x00]
_0811267A:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08112682
	adds r1, #0xFF
_08112682:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0811268C
	adds r2, #0xFF
_0811268C:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08112696
	adds r3, #0xFF
_08112696:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _081126B4 @ =0x00002689
	bl sub_80DF024
	ldr r0, _081126B8 @ =0x08112899
	str r0, [r4, #0x4C]
_081126A4:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_081126AC: .4byte 0x03000FD8
_081126B0: .4byte sub_8112840
_081126B4: .4byte 0x00002689
_081126B8: .4byte sub_8112898
	thumb_func_start sub_81126BC
sub_81126BC:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x09
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081126E0 @ =0x08111235
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x86
	bl MusicPlayerPlaySfx
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081126E0: .4byte sub_8111234
	thumb_func_start sub_81126E4
sub_81126E4:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112734
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r4, #0x2C]
	movs r3, #0x00
	ldr r0, [r2, #0x28]
	adds r0, #0xF6
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bne _08112722
	movs r3, #0x01
_08112722:
	adds r2, #0x76
	lsls r3, r3, #0x07
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r0, _0811273C @ =0x08112905
	str r0, [r4, #0x4C]
_08112734:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811273C: .4byte sub_8112904
	thumb_func_start sub_8112740
sub_8112740:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _081127A8
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0811275A
	adds r0, #0xFF
_0811275A:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112768
	adds r0, #0xFF
_08112768:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112776
	adds r0, #0xFF
_08112776:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081127B0 @ =0x08112985
	str r0, [r4, #0x4C]
	ldr r0, _081127B4 @ =0x0000011B
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_081127A8:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081127B0: .4byte sub_8112984
_081127B4: .4byte 0x0000011B
	thumb_func_start sub_81127B8
sub_81127B8:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081127EC
	adds r0, r4, #0x0
	movs r1, #0x0B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081127F4 @ =0x08111B39
	str r0, [r4, #0x4C]
	ldr r0, _081127F8 @ =0x0000011B
	bl MusicPlayerStopSfx
_081127EC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081127F4: .4byte sub_8111B38
_081127F8: .4byte 0x0000011B
	thumb_func_start sub_81127FC
sub_81127FC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08112830
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08112838 @ =0x081129B5
	str r0, [r4, #0x4C]
	ldr r0, _0811283C @ =0x0000011B
	bl MusicPlayerStopSfx
_08112830:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112838: .4byte sub_81129B4
_0811283C: .4byte 0x0000011B
	thumb_func_start sub_8112840
sub_8112840:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r2, #0x01
	negs r2, r2
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
	ldr r0, _0811286C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x58]
	adds r0, #0x08
	adds r1, r4, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811286C: .4byte 0x03000FD8
	thumb_func_start sub_8112870
sub_8112870:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08112890
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
_08112890:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8112898
sub_8112898:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, _081128FC @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x40]
	cmp r0, #0x00
	bne _081128C4
	adds r4, r5, #0x0
	adds r4, #0xA8
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _081128C4
	ldr r0, _08112900 @ =0x08112841
	bl sub_8112350
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	orrs r0, r1
	str r0, [r4, #0x00]
_081128C4:
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	adds r4, r5, #0x0
	adds r4, #0xA8
	cmp r0, #0x00
	beq _081128EA
	movs r2, #0x01
	negs r2, r2
	adds r0, r5, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x00]
	movs r1, #0x02
	orrs r0, r1
	str r0, [r4, #0x00]
_081128EA:
	ldr r0, [r4, #0x00]
	cmp r0, #0x02
	ble _081128F4
	movs r0, #0x00
	str r0, [r5, #0x4C]
_081128F4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081128FC: .4byte 0x03000FD8
_08112900: .4byte sub_8112840
	thumb_func_start sub_8112904
sub_8112904:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r2, [r4, #0x2C]
	adds r0, r2, #0x0
	adds r0, #0x76
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0811292C
	ldr r1, [r2, #0x40]
	ldr r0, [r4, #0x40]
	cmp r1, r0
	bgt _0811292C
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
_0811292C:
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112978
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08112940
	adds r1, #0xFF
_08112940:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0811294A
	adds r2, #0xFF
_0811294A:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08112954
	adds r3, #0xFF
_08112954:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08112980 @ =0x00002764
	bl sub_80DF024
	adds r0, r4, #0x0
	bl sub_807C298
	movs r4, #0x01
	negs r4, r4
	movs r0, #0x88
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
	movs r0, #0xA3
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
_08112978:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08112980: .4byte 0x00002764
	thumb_func_start sub_8112984
sub_8112984:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _081129AA
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
	ldr r0, _081129B0 @ =0x0000011B
	bl MusicPlayerStopSfx
_081129AA:
	pop {r4, r5}
	pop {r0}
	bx r0
_081129B0: .4byte 0x0000011B
	thumb_func_start sub_81129B4
sub_81129B4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112A18
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081129DA
	adds r1, #0xFF
_081129DA:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081129E4
	adds r2, #0xFF
_081129E4:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081129EE
	adds r3, #0xFF
_081129EE:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	movs r0, #0x9C
	lsls r0, r0, #0x06
	bl sub_80DF024
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	subs r1, #0x04
	movs r0, #0x04
	str r0, [r1, #0x00]
	ldr r0, _08112A20 @ =0x081116C1
	str r0, [r4, #0x4C]
	movs r0, #0x8B
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08112A18:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08112A20: .4byte sub_81116C0
	thumb_func_start sub_8112A24
sub_8112A24:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	ldr r0, [r4, #0x28]
	ldr r1, _08112A8C @ =0x00000113
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08112A90
	adds r2, r3, #0x0
	adds r2, #0xD8
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _08112A46
	adds r0, #0xFF
_08112A46:
	asrs r0, r0, #0x08
	adds r0, #0x2E
	adds r1, r4, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _08112A58
	adds r0, #0xFF
_08112A58:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x2E
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112A6A
	adds r0, #0xFF
_08112A6A:
	asrs r0, r0, #0x08
	subs r2, r0, #0x2
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112A7A
	adds r0, #0xFF
_08112A7A:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	b _08112ADC
	.byte 0x00, 0x00
_08112A8C: .4byte 0x00000113
_08112A90:
	adds r2, r3, #0x0
	adds r2, #0xD8
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _08112A9C
	adds r0, #0xFF
_08112A9C:
	asrs r0, r0, #0x08
	adds r0, #0x40
	adds r1, r4, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _08112AAE
	adds r0, #0xFF
_08112AAE:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x40
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112AC0
	adds r0, #0xFF
_08112AC0:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112ACE
	adds r0, #0xFF
_08112ACE:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
_08112ADC:
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x19
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r4, #0x0
	adds r1, #0xA8
	movs r0, #0x00
	str r0, [r1, #0x00]
	ldr r0, _08112B08 @ =0x08112B0D
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112B08: .4byte sub_8112B0C
	thumb_func_start sub_8112B0C
sub_8112B0C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r0, #0x84
	ldr r1, [r0, #0x00]
	ldr r2, _08112BAC @ =0xFFFFFF00
	ands r1, r2
	ldr r3, [r4, #0x38]
	adds r0, r3, #0x0
	ands r0, r2
	cmp r1, r0
	beq _08112B70
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r1, [r0, #0x00]
	adds r5, r0, #0x0
	cmp r1, #0x00
	bne _08112B6A
	adds r1, r3, #0x0
	cmp r3, #0x00
	bge _08112B38
	adds r1, #0xFF
_08112B38:
	asrs r1, r1, #0x08
	adds r0, r4, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r0, [r0, r2]
	ldr r6, _08112BB0 @ =0x00002971
	cmp r1, r0
	bge _08112B4A
	adds r6, #0x09
_08112B4A:
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08112B52
	adds r2, #0xFF
_08112B52:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08112B5C
	adds r3, #0xFF
_08112B5C:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	bl sub_80DF024
	movs r0, #0x0A
	str r0, [r5, #0x00]
_08112B6A:
	ldr r0, [r5, #0x00]
	subs r0, #0x01
	str r0, [r5, #0x00]
_08112B70:
	adds r0, r4, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08112BA4
	ldr r0, [r4, #0x28]
	ldr r1, _08112BB4 @ =0x00000113
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	adds r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08112BB8 @ =0x08113385
	str r0, [r4, #0x4C]
_08112BA4:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08112BAC: .4byte 0xFFFFFF00
_08112BB0: .4byte 0x00002971
_08112BB4: .4byte 0x00000113
_08112BB8: .4byte sub_8113384
	thumb_func_start sub_8112BBC
sub_8112BBC:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112C34
	adds r1, r5, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08112C34
	ldr r0, [r5, #0x28]
	ldr r4, _08112C3C @ =0x00000113
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	adds r1, #0x06
	adds r0, r5, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r5, #0x08]
	adds r0, #0x20
	movs r1, #0x06
	strb r1, [r0, #0x00]
	ldr r0, [r5, #0x28]
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	ldr r1, _08112C40 @ =0x000018A6
	cmp r0, #0x00
	beq _08112C16
	adds r1, #0x14
_08112C16:
	adds r0, r5, #0x0
	bl sub_8086858
	ldr r0, _08112C44 @ =0x081132D5
	str r0, [r5, #0x60]
	ldr r0, _08112C48 @ =0x08112C51
	str r0, [r5, #0x4C]
	movs r0, #0x8A
	bl MusicPlayerStopSfx
	ldr r0, _08112C4C @ =0x00000119
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08112C34:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112C3C: .4byte 0x00000113
_08112C40: .4byte 0x000018A6
_08112C44: .4byte sub_81132D4
_08112C48: .4byte sub_8112C50
_08112C4C: .4byte 0x00000119
	thumb_func_start sub_8112C50
sub_8112C50:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112CD0
	ldr r0, [r5, #0x28]
	ldr r4, _08112CD8 @ =0x00000113
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	adds r1, #0x07
	adds r0, r5, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r5, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, [r5, #0x28]
	adds r0, r0, r4
	ldrb r0, [r0, #0x00]
	ldr r4, _08112CDC @ =0x000027F5
	cmp r0, #0x00
	beq _08112C9C
	adds r4, #0x0E
_08112C9C:
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _08112CA4
	adds r1, #0xFF
_08112CA4:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _08112CAE
	adds r2, #0xFF
_08112CAE:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _08112CB8
	adds r3, #0xFF
_08112CB8:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_80DF024
	ldr r0, _08112CE0 @ =0x08112CE5
	str r0, [r5, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x55
	bl MusicPlayerPlaySfx
_08112CD0:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08112CD8: .4byte 0x00000113
_08112CDC: .4byte 0x000027F5
_08112CE0: .4byte sub_8112CE4
	thumb_func_start sub_8112CE4
sub_8112CE4:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112D70
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r5, [r0, #0x00]
	cmp r5, #0x00
	beq _08112D60
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112D0E
	adds r0, #0xFF
_08112D0E:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112D1C
	adds r0, #0xFF
_08112D1C:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08112D2A
	adds r0, #0xFF
_08112D2A:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x19
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r4, #0x0
	adds r1, #0xA8
	movs r0, #0x00
	str r0, [r1, #0x00]
	ldr r0, _08112D5C @ =0x08113315
	str r0, [r4, #0x4C]
	b _08112D70
_08112D5C: .4byte sub_8113314
_08112D60:
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
_08112D70:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_8112D78
sub_8112D78:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08112E20
	adds r0, r5, #0x0
	movs r1, #0x18
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, _08112E28 @ =0x0000403E
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	ldr r0, [r4, #0x38]
	ldr r1, _08112E2C @ =0xFFFFF400
	adds r0, r0, r1
	str r0, [r4, #0x38]
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x3C]
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x40]
	movs r1, #0xC0
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	adds r1, r4, #0x0
	adds r1, #0x7C
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	ldr r0, _08112E30 @ =0x08112E41
	str r0, [r4, #0x4C]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08112E34 @ =0x0811313D
	str r0, [r4, #0x5C]
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _08112DF4
	adds r1, #0xFF
_08112DF4:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _08112DFE
	adds r2, #0xFF
_08112DFE:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _08112E08
	adds r3, #0xFF
_08112E08:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	ldr r0, _08112E38 @ =0x000028F8
	bl sub_80DF024
	ldr r0, _08112E3C @ =0x081132AD
	str r0, [r5, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xA0
	bl MusicPlayerPlaySfx
_08112E20:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08112E28: .4byte 0x0000403E
_08112E2C: .4byte 0xFFFFF400
_08112E30: .4byte sub_8112E40
_08112E34: .4byte sub_811313C
_08112E38: .4byte 0x000028F8
_08112E3C: .4byte sub_81132AC
	thumb_func_start sub_8112E40
sub_8112E40:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	ldr r0, [r0, #0x34]
	ldr r0, [r0, #0x28]
	mov r8, r0
	adds r5, r4, #0x0
	adds r5, #0x84
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x00]
	adds r3, r4, #0x0
	adds r3, #0x88
	mov r0, r8
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x8C
	movs r0, #0x80
	lsls r0, r0, #0x04
	str r0, [r1, #0x00]
	ldr r2, [r4, #0x38]
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _08112E7A
	adds r0, #0xFF
_08112E7A:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x1C]
	ldr r1, [r4, #0x3C]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _08112E88
	adds r0, #0xFF
_08112E88:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x1E]
	ldr r0, [r4, #0x40]
	cmp r0, #0x00
	bge _08112E94
	adds r0, #0xFF
_08112E94:
	asrs r0, r0, #0x08
	strh r0, [r4, #0x20]
	ldr r0, [r5, #0x00]
	subs r5, r0, r2
	ldr r0, [r3, #0x00]
	subs r7, r0, r1
	ldr r2, _08112EE0 @ =0x03001038
	adds r0, r5, #0x0
	muls r0, r5
	adds r1, r7, #0x0
	muls r1, r7
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r1, #0xE6
	lsls r1, r1, #0x01
	bl __divsi3
	adds r6, r0, #0x0
	adds r1, r6, #0x0
	muls r1, r6
	ldr r0, [r4, #0x40]
	bl __divsi3
	adds r1, r0, #0x0
	adds r2, r4, #0x0
	adds r2, #0xA8
	cmp r1, #0x01
	bgt _08112EEA
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bge _08112EE4
	negs r0, r1
	str r0, [r2, #0x00]
	b _08112EEC
	.byte 0x00, 0x00
_08112EE0: .4byte 0x03001038
_08112EE4:
	movs r0, #0x02
	str r0, [r2, #0x00]
	b _08112EEC
_08112EEA:
	str r1, [r2, #0x00]
_08112EEC:
	adds r0, r5, #0x0
	cmp r0, #0x00
	bge _08112EF4
	adds r0, #0xFF
_08112EF4:
	asrs r0, r0, #0x08
	adds r1, r4, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _08112F04
	adds r0, #0xFF
_08112F04:
	asrs r1, r0, #0x08
	adds r0, r4, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r6, [r0, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	subs r1, #0x1A
	movs r0, #0x80
	lsls r0, r0, #0x03
	strh r0, [r1, #0x00]
	mov r0, r8
	adds r0, #0x7D
	ldrb r0, [r0, #0x00]
	subs r0, #0x0A
	subs r1, #0x1D
	strb r0, [r1, #0x00]
	ldr r0, _08112F3C @ =0x08112F41
	str r0, [r4, #0x4C]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08112F3C: .4byte sub_8112F40
	thumb_func_start sub_8112F40
sub_8112F40:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r4, r5, #0x0
	adds r4, #0xAC
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	adds r6, r5, #0x0
	adds r6, #0xB2
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	movs r2, #0x1C
	ldsh r1, [r5, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	adds r0, #0xB0
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	movs r2, #0x1E
	ldsh r1, [r5, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x14]
	subs r6, #0x20
	movs r0, #0x00
	ldsh r1, [r6, r0]
	ldr r0, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r5, #0x18]
	ldrh r0, [r6, #0x00]
	subs r0, #0xCC
	strh r0, [r6, #0x00]
	ldr r1, [r5, #0x08]
	ldr r2, _08112FF8 @ =0x00000B4C
	adds r0, r2, #0x0
	ldrh r2, [r1, #0x0C]
	adds r0, r0, r2
	strh r0, [r1, #0x0C]
	ldrh r0, [r4, #0x00]
	adds r0, #0x01
	strh r0, [r4, #0x00]
	ldr r0, [r5, #0x18]
	movs r1, #0x80
	lsls r1, r1, #0x04
	cmp r0, r1
	bgt _08112FDA
	str r1, [r5, #0x18]
	movs r1, #0x00
	ldsh r0, [r6, r1]
	lsls r0, r0, #0x08
	negs r0, r0
	movs r1, #0xC0
	lsls r1, r1, #0x01
	bl __divsi3
	strh r0, [r6, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x2F
	bl MusicPlayerPlaySfx
_08112FDA:
	ldr r1, [r5, #0x10]
	cmp r1, #0x00
	bge _08112FE2
	adds r1, #0xFF
_08112FE2:
	asrs r1, r1, #0x08
	movs r0, #0x20
	negs r0, r0
	cmp r1, r0
	bgt _08112FF2
	adds r0, r5, #0x0
	bl sub_807C298
_08112FF2:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08112FF8: .4byte 0x00000B4C
	thumb_func_start sub_8112FFC
sub_8112FFC:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	adds r4, r5, #0x0
	adds r4, #0xAC
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	adds r6, r5, #0x0
	adds r6, #0xB2
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	movs r2, #0x1C
	ldsh r1, [r5, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	adds r0, #0xB0
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r2, #0x00
	ldsh r0, [r4, r2]
	muls r0, r1
	lsls r0, r0, #0x08
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl __divsi3
	movs r2, #0x1E
	ldsh r1, [r5, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x14]
	ldr r1, [r5, #0x08]
	ldr r2, _08113084 @ =0xFFFFF4B4
	adds r0, r2, #0x0
	ldrh r2, [r1, #0x0C]
	adds r0, r0, r2
	strh r0, [r1, #0x0C]
	ldrh r0, [r4, #0x00]
	adds r0, #0x01
	strh r0, [r4, #0x00]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r1, r0
	bgt _0811307C
	adds r0, r5, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	adds r0, #0x88
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x14]
	ldr r0, _08113088 @ =0x0811308D
	str r0, [r5, #0x4C]
_0811307C:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113084: .4byte 0xFFFFF4B4
_08113088: .4byte sub_811308C
	thumb_func_start sub_811308C
sub_811308C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, _08113138 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r1, [r1, #0x00]
	mov r12, r1
	mov r4, r12
	adds r4, #0x08
	mov r0, r12
	ldr r3, [r0, #0x04]
	movs r0, #0x88
	lsls r0, r0, #0x01
	add r0, r12
	ldrb r0, [r0, #0x00]
	movs r1, #0x40
	ands r1, r0
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	mov r0, r12
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x10]
	mov r0, r12
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x14]
	mov r0, r12
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x18]
	movs r6, #0x01
	negs r6, r6
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	adds r2, r6, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	bl sub_807BC90
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _081130FC
	adds r1, #0xFF
_081130FC:
	asrs r1, r1, #0x08
	ldr r2, [r5, #0x3C]
	cmp r2, #0x00
	bge _08113106
	adds r2, #0xFF
_08113106:
	asrs r2, r2, #0x08
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _08113110
	adds r3, #0xFF
_08113110:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	movs r0, #0xA4
	lsls r0, r0, #0x06
	bl sub_80DF024
	adds r0, r5, #0x0
	bl sub_807C298
	movs r0, #0x00
	str r0, [r5, #0x4C]
	movs r0, #0xAD
	adds r1, r6, #0x0
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113138: .4byte 0x03000FD8
	thumb_func_start sub_811313C
sub_811313C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	bl sub_80871A8
	adds r7, r0, #0x0
	cmp r7, #0x00
	beq _08113152
	b _08113298
_08113152:
	movs r0, #0x80
	lsls r0, r0, #0x04
	str r0, [r6, #0x18]
	adds r0, r6, #0x0
	adds r0, #0x92
	strh r7, [r0, #0x00]
	adds r0, #0x0A
	ldr r5, [r0, #0x00]
	cmp r5, #0x02
	bgt _08113168
	b _08113296
_08113168:
	ldr r0, _08113248 @ =0x03000FD8
	mov r8, r0
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x1C]
	ldrb r0, [r1, #0x01]
	lsls r4, r0, #0x01
	adds r4, r4, r0
	lsls r4, r4, #0x03
	lsls r2, r5, #0x02
	ldr r0, _0811324C @ =0x08502B14
	adds r0, r2, r0
	adds r4, r4, r0
	adds r1, r1, r2
	ldrh r1, [r1, #0x08]
	ldrh r2, [r4, #0x00]
	lsls r2, r2, #0x16
	asrs r2, r2, #0x16
	ldr r3, [r4, #0x00]
	lsls r3, r3, #0x0C
	asrs r3, r3, #0x16
	ldrh r0, [r4, #0x02]
	lsls r0, r0, #0x12
	asrs r0, r0, #0x16
	str r0, [sp, #0x000]
	ldr r0, [r4, #0x00]
	lsls r0, r0, #0x01
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	str r7, [sp, #0x008]
	adds r0, r5, #0x0
	bl sub_807AFD4
	adds r3, r0, #0x0
	adds r2, r3, #0x0
	adds r2, #0x7E
	ldrb r0, [r2, #0x00]
	movs r1, #0x06
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r2, r8
	ldr r1, [r2, #0x00]
	ldrb r0, [r1, #0x05]
	subs r0, #0x01
	strb r0, [r1, #0x05]
	adds r4, r6, #0x0
	adds r4, #0x84
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x00]
	adds r5, r6, #0x0
	adds r5, #0x88
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x00]
	adds r1, r6, #0x0
	adds r1, #0x8C
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	ldr r2, [r6, #0x38]
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _081131EE
	adds r0, #0xFF
_081131EE:
	asrs r0, r0, #0x08
	strh r0, [r6, #0x1C]
	ldr r1, [r6, #0x3C]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _081131FC
	adds r0, #0xFF
_081131FC:
	asrs r0, r0, #0x08
	strh r0, [r6, #0x1E]
	ldr r0, [r4, #0x00]
	subs r4, r0, r2
	ldr r0, [r5, #0x00]
	subs r7, r0, r1
	ldr r2, _08113250 @ =0x03001038
	adds r0, r4, #0x0
	muls r0, r4
	adds r1, r7, #0x0
	muls r1, r7
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r1, #0xA0
	lsls r1, r1, #0x02
	bl __divsi3
	adds r5, r0, #0x0
	adds r1, r5, #0x0
	muls r1, r5
	ldr r0, [r6, #0x40]
	bl __divsi3
	adds r1, r0, #0x0
	adds r2, r6, #0x0
	adds r2, #0xA8
	cmp r1, #0x01
	bgt _0811325A
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bge _08113254
	negs r0, r1
	str r0, [r2, #0x00]
	b _0811325C
	.byte 0x00, 0x00
_08113248: .4byte 0x03000FD8
_0811324C: .4byte 0x08502B14
_08113250: .4byte 0x03001038
_08113254:
	movs r0, #0x02
	str r0, [r2, #0x00]
	b _0811325C
_0811325A:
	str r1, [r2, #0x00]
_0811325C:
	adds r0, r4, #0x0
	cmp r0, #0x00
	bge _08113264
	adds r0, #0xFF
_08113264:
	asrs r0, r0, #0x08
	adds r1, r6, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	adds r0, r7, #0x0
	cmp r0, #0x00
	bge _08113274
	adds r0, #0xFF
_08113274:
	asrs r1, r0, #0x08
	adds r0, r6, #0x0
	adds r0, #0xB0
	strh r1, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xAC
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r0, [r6, #0x28]
	ldr r2, _081132A4 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x01
	strb r0, [r1, #0x00]
	ldr r0, _081132A8 @ =0x08112FFD
	str r0, [r6, #0x4C]
_08113296:
	movs r0, #0x00
_08113298:
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_081132A4: .4byte 0x00000113
_081132A8: .4byte sub_8112FFC
	thumb_func_start sub_81132AC
sub_81132AC:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081132CE
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_081132CE:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81132D4
sub_81132D4:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	bl sub_8087124
	cmp r0, #0x00
	bne _08113308
	ldr r2, [r5, #0x28]
	adds r3, r2, #0x0
	adds r3, #0x7E
	ldrb r0, [r3, #0x00]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r3, #0x00]
	adds r2, #0x7F
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08113310 @ =0x08112CE5
	str r0, [r4, #0x4C]
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	movs r0, #0x00
_08113308:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08113310: .4byte sub_8112CE4
	thumb_func_start sub_8113314
sub_8113314:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r4, #0x0
	adds r5, #0xA8
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _0811334E
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0811332C
	adds r1, #0xFF
_0811332C:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08113336
	adds r2, #0xFF
_08113336:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113340
	adds r3, #0xFF
_08113340:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08113380 @ =0x0000297A
	bl sub_80DF024
	movs r0, #0x0A
	str r0, [r5, #0x00]
_0811334E:
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldr r1, [r0, #0x00]
	subs r1, #0x01
	str r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08113376
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
_08113376:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113380: .4byte 0x0000297A
	thumb_func_start sub_8113384
sub_8113384:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081133BE
	ldr r0, [r4, #0x28]
	ldr r1, _081133C4 @ =0x00000113
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	adds r1, #0x05
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x03
	strh r0, [r1, #0x00]
	ldr r0, _081133C8 @ =0x08112BBD
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8A
	bl MusicPlayerPlaySfx
_081133BE:
	pop {r4}
	pop {r0}
	bx r0
_081133C4: .4byte 0x00000113
_081133C8: .4byte sub_8112BBC
	.byte 0x04, 0x49, 0xC1, 0x64, 0x80, 0x6A, 0x04, 0x4A, 0x81, 0x18, 0x00, 0x20, 0x08, 0x70, 0x01, 0x20
	.byte 0x70, 0x47, 0x00, 0x00, 0x21, 0x34, 0x11, 0x08, 0x13, 0x01, 0x00, 0x00, 0x04, 0x49, 0xC1, 0x64
	.byte 0x80, 0x6A, 0x04, 0x4A, 0x81, 0x18, 0x04, 0x20, 0x08, 0x70, 0x01, 0x20, 0x70, 0x47, 0x00, 0x00
	.byte 0x25, 0x2A, 0x11, 0x08, 0x13, 0x01, 0x00, 0x00, 0x04, 0x49, 0xC1, 0x64, 0x80, 0x6A, 0x04, 0x4A
	.byte 0x81, 0x18, 0x00, 0x20, 0x08, 0x70, 0x01, 0x20, 0x70, 0x47, 0x00, 0x00, 0x25, 0x2A, 0x11, 0x08
	.byte 0x13, 0x01, 0x00, 0x00
	thumb_func_start sub_8113420
sub_8113420:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	ldrh r0, [r0, #0x00]
	mvns r0, r0
	lsls r0, r0, #0x10
	movs r1, #0x15
	cmp r0, #0x00
	beq _08113438
	movs r1, #0x16
_08113438:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r1, #0x02
	strh r1, [r0, #0x00]
	ldr r0, _08113454 @ =0x08113459
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
_08113454: .4byte sub_8113458
	thumb_func_start sub_8113458
sub_8113458:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0811349C
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r2, [r1, #0x00]
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r0, #0x00
	beq _0811347C
	subs r0, r2, #0x1
	strh r0, [r1, #0x00]
	b _0811349C
_0811347C:
	adds r0, r4, #0x0
	movs r1, #0x17
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _081134A4 @ =0x08112D79
	str r0, [r4, #0x4C]
_0811349C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081134A4: .4byte sub_8112D78
	thumb_func_start sub_81134A8
sub_81134A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081135A2
	adds r0, r4, #0x0
	movs r1, #0x1C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081135B4 @ =0x03000FD8
	mov r10, r0
	ldr r0, [r0, #0x00]
	ldr r2, [r0, #0x60]
	adds r3, r2, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x28]
	ldr r1, _081135B8 @ =0x00000113
	mov r9, r1
	add r0, r9
	movs r5, #0x00
	strb r5, [r0, #0x00]
	ldr r0, [r4, #0x2C]
	str r0, [r3, #0x2C]
	adds r1, r2, #0x0
	adds r1, #0xA4
	movs r6, #0x9C
	adds r6, r6, r4
	mov r8, r6
	ldr r0, [r6, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r7, r4, #0x0
	adds r7, #0xA0
	str r7, [sp, #0x000]
	ldr r0, [r7, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r6, r4, #0x0
	adds r6, #0xA4
	ldr r0, [r6, #0x00]
	str r0, [r1, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _0811352E
	ldr r0, [r4, #0x28]
	ldr r1, _081135B8 @ =0x00000113
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x01
	ands r1, r0
	adds r0, r3, #0x0
	bl sub_8113708
_0811352E:
	mov r7, r10
	ldr r0, [r7, #0x00]
	ldr r2, [r0, #0x64]
	adds r3, r2, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x28]
	add r0, r9
	strb r5, [r0, #0x00]
	ldr r5, [r4, #0x2C]
	str r5, [r3, #0x2C]
	adds r1, r2, #0x0
	adds r1, #0xA4
	mov r7, r8
	ldr r0, [r7, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r7, [sp, #0x000]
	ldr r0, [r7, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r6, #0x00]
	str r0, [r1, #0x00]
	ldr r0, [r4, #0x28]
	add r0, r9
	ldrb r0, [r0, #0x00]
	cmp r0, #0x03
	bne _0811357E
	mov r0, r10
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x28]
	adds r0, #0xEC
	movs r5, #0x00
	ldsh r0, [r0, r5]
	adds r0, #0x02
	lsls r0, r0, #0x02
	adds r1, #0x80
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	str r0, [r3, #0x2C]
_0811357E:
	adds r0, r2, #0x0
	adds r0, #0x7E
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x04
	bne _0811359E
	ldr r0, [r4, #0x28]
	add r0, r9
	ldrb r1, [r0, #0x00]
	lsrs r1, r1, #0x01
	movs r0, #0x01
	ands r1, r0
	adds r0, r3, #0x0
	bl sub_81138B0
_0811359E:
	ldr r0, _081135BC @ =0x081141F9
	str r0, [r4, #0x4C]
_081135A2:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081135B4: .4byte 0x03000FD8
_081135B8: .4byte 0x00000113
_081135BC: .4byte sub_81141F8
	thumb_func_start sub_81135C0
sub_81135C0:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	ldr r2, _081135E4 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r2, [r1, #0x00]
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r0, #0x00
	beq _081135E8
	subs r0, r2, #0x1
	strh r0, [r1, #0x00]
	b _08113658
_081135E4: .4byte 0x00000113
_081135E8:
	ldr r0, _08113660 @ =0x08114111
	str r0, [r4, #0x4C]
	ldr r0, [r4, #0x30]
	ldr r4, [r0, #0x30]
	ldr r0, [r4, #0x2C]
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08113622
	adds r1, #0xFF
_08113622:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _0811362C
	adds r2, #0xFF
_0811362C:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113636
	adds r3, #0xFF
_08113636:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08113664 @ =0x00002ABF
	bl sub_80DF024
	ldr r1, _08113668 @ =0x000018CE
	adds r0, r4, #0x0
	bl sub_8086858
	ldr r0, _0811366C @ =0x08113F31
	str r0, [r4, #0x58]
	ldr r0, _08113670 @ =0x08113EA1
	str r0, [r4, #0x60]
	movs r0, #0x90
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
_08113658:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08113660: .4byte sub_8114110
_08113664: .4byte 0x00002ABF
_08113668: .4byte 0x000018CE
_0811366C: .4byte sub_8113F30
_08113670: .4byte sub_8113EA0
	thumb_func_start sub_8113674
sub_8113674:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r12, r0
	mov r3, r12
	adds r3, #0x0C
	ldr r1, [r0, #0x30]
	adds r2, r1, #0x0
	adds r2, #0x0C
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x0C
	adds r1, #0x75
	strb r0, [r1, #0x00]
	ldr r6, [r3, #0x04]
	ldr r5, [r3, #0x08]
	ldr r4, [r3, #0x0C]
	movs r0, #0x10
	ldsh r1, [r3, r0]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x04]
	adds r0, r0, r1
	subs r0, r0, r6
	mov r8, r0
	movs r0, #0x12
	ldsh r1, [r3, r0]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x08]
	adds r0, r0, r1
	subs r7, r0, r5
	movs r0, #0x14
	ldsh r1, [r3, r0]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	subs r2, r0, r4
	mov r0, r12
	ldr r3, [r0, #0x0C]
	movs r1, #0x01
	cmp r3, #0x00
	beq _081136FE
_081136C6:
	mov r0, r8
	muls r0, r1
	cmp r0, #0x00
	bge _081136D0
	adds r0, #0x03
_081136D0:
	asrs r0, r0, #0x02
	adds r0, r0, r6
	str r0, [r3, #0x04]
	adds r0, r7, #0x0
	muls r0, r1
	cmp r0, #0x00
	bge _081136E0
	adds r0, #0x03
_081136E0:
	asrs r0, r0, #0x02
	adds r0, r0, r5
	str r0, [r3, #0x08]
	adds r0, r2, #0x0
	muls r0, r1
	cmp r0, #0x00
	bge _081136F0
	adds r0, #0x03
_081136F0:
	asrs r0, r0, #0x02
	adds r0, r0, r4
	str r0, [r3, #0x0C]
	ldr r3, [r3, #0x00]
	adds r1, #0x01
	cmp r3, #0x00
	bne _081136C6
_081136FE:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8113708
sub_8113708:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x00C
	adds r7, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	mov r9, r1
	ldr r1, _08113878 @ =0x00004031
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	adds r0, r7, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	movs r1, #0x03
	cmp r0, #0x00
	beq _08113732
	movs r1, #0x02
_08113732:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r7, #0x38]
	cmp r0, #0x00
	bge _08113744
	adds r0, #0xFF
_08113744:
	asrs r0, r0, #0x08
	subs r0, #0x1C
	movs r1, #0x00
	mov r8, r1
	strh r0, [r4, #0x1C]
	ldr r0, [r7, #0x3C]
	cmp r0, #0x00
	bge _08113756
	adds r0, #0xFF
_08113756:
	asrs r0, r0, #0x08
	subs r0, #0x08
	strh r0, [r4, #0x1E]
	ldr r0, [r7, #0x40]
	cmp r0, #0x00
	bge _08113764
	adds r0, #0xFF
_08113764:
	asrs r0, r0, #0x08
	adds r0, #0x20
	strh r0, [r4, #0x20]
	ldr r0, [r7, #0x38]
	ldr r1, _0811387C @ =0xFFFFEC00
	adds r0, r0, r1
	str r0, [r4, #0x38]
	str r0, [r4, #0x10]
	ldr r0, [r7, #0x3C]
	ldr r1, _08113880 @ =0xFFFFF800
	adds r0, r0, r1
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r7, #0x40]
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	adds r0, r7, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	mov r0, r8
	str r0, [r4, #0x4C]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x60
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r7, #0x28]
	ldr r0, [r7, #0x38]
	cmp r0, #0x00
	bge _081137B6
	adds r0, #0xFF
_081137B6:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x08
	ldr r0, [r7, #0x3C]
	cmp r0, #0x00
	bge _081137C4
	adds r0, #0xFF
_081137C4:
	asrs r0, r0, #0x08
	subs r3, r0, #0x4
	ldr r0, [r7, #0x40]
	cmp r0, #0x00
	bge _081137D0
	adds r0, #0xFF
_081137D0:
	asrs r0, r0, #0x08
	adds r0, #0x28
	str r0, [sp, #0x000]
	ldr r0, [r7, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r5, #0x01
	str r5, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _08113884 @ =0x00004033
	bl sub_807BF34
	adds r4, r0, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08113888 @ =0x08113675
	str r0, [r4, #0x4C]
	ldr r0, [r7, #0x30]
	str r0, [r4, #0x30]
	str r4, [r7, #0x30]
	adds r6, r4, #0x0
	adds r6, #0x0C
	movs r0, #0x08
	strh r0, [r6, #0x10]
	ldr r0, _0811388C @ =0x0000FFFE
	strh r0, [r6, #0x12]
	mov r1, r8
	strh r1, [r6, #0x14]
	bl sub_807FA50
	str r0, [r4, #0x04]
	ldr r1, [r4, #0x08]
	str r1, [r0, #0x04]
	str r6, [r0, #0x08]
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r4, #0x0C]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	mov r1, r8
	str r1, [r0, #0x00]
	ldr r0, [r7, #0x28]
	ldr r1, _08113890 @ =0x00000113
	adds r0, r0, r1
	strb r5, [r0, #0x00]
	mov r0, r9
	cmp r0, #0x00
	beq _08113898
	ldr r0, _08113894 @ =0x0811416D
	b _0811389A
	.byte 0x00, 0x00
_08113878: .4byte 0x00004031
_0811387C: .4byte 0xFFFFEC00
_08113880: .4byte 0xFFFFF800
_08113884: .4byte 0x00004033
_08113888: .4byte sub_8113674
_0811388C: .4byte 0x0000FFFE
_08113890: .4byte 0x00000113
_08113894: .4byte sub_811416C
_08113898:
	ldr r0, _081138AC @ =0x08114151
_0811389A:
	str r0, [r7, #0x4C]
	add sp, #0x00C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081138AC: .4byte 0x08114151
	thumb_func_start sub_81138B0
sub_81138B0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x00C
	adds r7, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	mov r9, r1
	ldr r1, _08113A24 @ =0x00004032
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	adds r0, r7, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	movs r1, #0x03
	cmp r0, #0x00
	beq _081138DA
	movs r1, #0x02
_081138DA:
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r7, #0x38]
	cmp r0, #0x00
	bge _081138EC
	adds r0, #0xFF
_081138EC:
	asrs r0, r0, #0x08
	adds r0, #0x20
	movs r1, #0x00
	mov r8, r1
	strh r0, [r4, #0x1C]
	ldr r0, [r7, #0x3C]
	cmp r0, #0x00
	bge _081138FE
	adds r0, #0xFF
_081138FE:
	asrs r0, r0, #0x08
	adds r0, #0x08
	strh r0, [r4, #0x1E]
	ldr r0, [r7, #0x40]
	cmp r0, #0x00
	bge _0811390C
	adds r0, #0xFF
_0811390C:
	asrs r0, r0, #0x08
	adds r0, #0x20
	strh r0, [r4, #0x20]
	ldr r0, [r7, #0x38]
	movs r1, #0xC0
	lsls r1, r1, #0x05
	adds r0, r0, r1
	str r0, [r4, #0x38]
	str r0, [r4, #0x10]
	ldr r0, [r7, #0x3C]
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r0, r0, r1
	str r0, [r4, #0x3C]
	str r0, [r4, #0x14]
	ldr r0, [r7, #0x40]
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r4, #0x40]
	str r0, [r4, #0x18]
	adds r0, r7, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	adds r1, r4, #0x0
	adds r1, #0x75
	strb r0, [r1, #0x00]
	mov r0, r8
	str r0, [r4, #0x4C]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x60
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r7, #0x28]
	ldr r0, [r7, #0x38]
	cmp r0, #0x00
	bge _08113962
	adds r0, #0xFF
_08113962:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	adds r2, #0x08
	ldr r0, [r7, #0x3C]
	cmp r0, #0x00
	bge _08113970
	adds r0, #0xFF
_08113970:
	asrs r0, r0, #0x08
	adds r3, r0, #0x4
	ldr r0, [r7, #0x40]
	cmp r0, #0x00
	bge _0811397C
	adds r0, #0xFF
_0811397C:
	asrs r0, r0, #0x08
	adds r0, #0x28
	str r0, [sp, #0x000]
	ldr r0, [r7, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r5, #0x01
	str r5, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _08113A28 @ =0x00004033
	bl sub_807BF34
	adds r4, r0, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08113A2C @ =0x08113675
	str r0, [r4, #0x4C]
	ldr r0, [r7, #0x30]
	str r0, [r4, #0x30]
	str r4, [r7, #0x30]
	adds r6, r4, #0x0
	adds r6, #0x0C
	movs r0, #0x08
	strh r0, [r6, #0x10]
	ldr r0, _08113A30 @ =0x0000FFFE
	strh r0, [r6, #0x12]
	mov r1, r8
	strh r1, [r6, #0x14]
	bl sub_807FA50
	str r0, [r4, #0x04]
	ldr r1, [r4, #0x08]
	str r1, [r0, #0x04]
	str r6, [r0, #0x08]
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r4, #0x0C]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	adds r6, r0, #0x0
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	ldr r2, [r4, #0x18]
	bl sub_807FABC
	str r0, [r6, #0x00]
	mov r1, r8
	str r1, [r0, #0x00]
	ldr r0, [r7, #0x28]
	ldr r1, _08113A34 @ =0x00000113
	adds r0, r0, r1
	strb r5, [r0, #0x00]
	mov r0, r9
	cmp r0, #0x00
	beq _08113A3C
	ldr r0, _08113A38 @ =0x0811416D
	b _08113A3E
	.byte 0x00, 0x00
_08113A24: .4byte 0x00004032
_08113A28: .4byte 0x00004033
_08113A2C: .4byte sub_8113674
_08113A30: .4byte 0x0000FFFE
_08113A34: .4byte 0x00000113
_08113A38: .4byte sub_811416C
_08113A3C:
	ldr r0, _08113A50 @ =0x08114151
_08113A3E:
	str r0, [r7, #0x4C]
	add sp, #0x00C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113A50: .4byte 0x08114151
	thumb_func_start sub_8113A54
sub_8113A54:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	movs r1, #0x1E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r1, r4, #0x0
	adds r1, #0xAE
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r2, [r4, #0x28]
	movs r3, #0x00
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xDC
	ldr r1, [r0, #0x00]
	movs r0, #0xD8
	lsls r0, r0, #0x07
	cmp r1, r0
	ble _08113A92
	movs r3, #0x01
_08113A92:
	ldr r1, _08113AD4 @ =0x00000113
	adds r0, r2, r1
	strb r3, [r0, #0x00]
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08113AA0
	adds r1, #0xFF
_08113AA0:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08113AAA
	adds r2, #0xFF
_08113AAA:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113AB4
	adds r3, #0xFF
_08113AB4:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08113AD8 @ =0x00002AE3
	bl sub_80DF024
	ldr r0, _08113ADC @ =0x08113AE1
	str r0, [r4, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xD5
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08113AD4: .4byte 0x00000113
_08113AD8: .4byte 0x00002AE3
_08113ADC: .4byte sub_8113AE0
	thumb_func_start sub_8113AE0
sub_8113AE0:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08113B7C
	adds r0, r6, #0x0
	movs r1, #0x1F
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r6, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, _08113B84 @ =0x00004036
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_807C0D0
	adds r4, r0, #0x0
	ldr r1, _08113B88 @ =0x08201140
	ldr r0, [r6, #0x28]
	ldr r2, _08113B8C @ =0x00000113
	adds r3, r0, r2
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r2, [r0, #0x00]
	lsls r2, r2, #0x08
	str r2, [r4, #0x38]
	str r2, [r4, #0x10]
	ldr r1, _08113B90 @ =0x08201144
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	lsls r5, r0, #0x08
	str r5, [r4, #0x3C]
	str r5, [r4, #0x14]
	ldr r1, _08113B94 @ =0x08201148
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	lsls r3, r0, #0x08
	str r3, [r4, #0x40]
	str r3, [r4, #0x18]
	ldr r0, _08113B98 @ =0x08113E45
	str r0, [r4, #0x4C]
	asrs r1, r2, #0x08
	adds r0, r5, #0x0
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	asrs r3, r0, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08113B9C @ =0x00002AED
	bl sub_80DF024
	ldr r0, _08113BA0 @ =0x08113E79
	str r0, [r6, #0x4C]
	movs r0, #0xD5
	bl MusicPlayerStopSfx
	movs r0, #0x8C
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08113B7C:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08113B84: .4byte 0x00004036
_08113B88: .4byte 0x08201140
_08113B8C: .4byte 0x00000113
_08113B90: .4byte 0x08201144
_08113B94: .4byte 0x08201148
_08113B98: .4byte sub_8113E44
_08113B9C: .4byte 0x00002AED
_08113BA0: .4byte sub_8113E78
	thumb_func_start sub_8113BA4
sub_8113BA4:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08113BCE
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08113BCE
	adds r0, r4, #0x0
	bl sub_807C298
	movs r0, #0x86
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	b _08113CBA
_08113BCE:
	adds r0, r4, #0x0
	adds r0, #0x98
	ldr r2, [r0, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x08
	adds r1, r2, r3
	adds r5, r0, #0x0
	cmp r1, #0x00
	bge _08113BE4
	ldr r6, _08113C48 @ =0x000080FF
	adds r1, r2, r6
_08113BE4:
	asrs r0, r1, #0x08
	movs r2, #0xFF
	ldr r1, _08113C4C @ =0x08198584
	ands r0, r2
	lsls r2, r0, #0x01
	adds r1, r2, r1
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r0, #0x00
	bge _08113BFA
	adds r0, #0x3F
_08113BFA:
	asrs r0, r0, #0x06
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	movs r6, #0xA0
	lsls r6, r6, #0x07
	adds r1, r1, r6
	str r1, [r4, #0x10]
	ldr r0, _08113C50 @ =0x08198504
	adds r0, r2, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08113C18
	adds r0, #0x3F
_08113C18:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x04
	movs r2, #0xD8
	lsls r2, r2, #0x07
	adds r0, r0, r2
	str r0, [r4, #0x14]
	adds r7, r5, #0x0
	ldr r3, [r5, #0x00]
	ldr r0, [r4, #0x28]
	ldr r6, _08113C54 @ =0x00000113
	adds r0, r0, r6
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08113C5C
	ldr r1, _08113C58 @ =0x08201164
	adds r2, r4, #0x0
	adds r2, #0xAE
	movs r6, #0x00
	ldsh r0, [r2, r6]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	adds r0, r3, r0
	b _08113C6E
_08113C48: .4byte 0x000080FF
_08113C4C: .4byte 0x08198584
_08113C50: .4byte 0x08198504
_08113C54: .4byte 0x00000113
_08113C58: .4byte 0x08201164
_08113C5C:
	ldr r1, _08113CC4 @ =0x08201164
	adds r2, r4, #0x0
	adds r2, #0xAE
	movs r6, #0x00
	ldsh r0, [r2, r6]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	subs r0, r3, r0
_08113C6E:
	adds r6, r2, #0x0
	str r0, [r7, #0x00]
	ldr r0, [r5, #0x00]
	ldr r1, _08113CC8 @ =0xFFFFC000
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	cmp r0, r1
	bls _08113CBA
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08113C88
	adds r2, #0xFF
_08113C88:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113C92
	adds r3, #0xFF
_08113C92:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x20
	negs r1, r1
	bl sub_808843C
	ldr r1, _08113CCC @ =0x0820114C
	movs r2, #0x00
	ldsh r0, [r6, r2]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	ldr r0, _08113CD0 @ =0x08113E21
	str r0, [r4, #0x4C]
_08113CBA:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113CC4: .4byte 0x08201164
_08113CC8: .4byte 0xFFFFC000
_08113CCC: .4byte 0x0820114C
_08113CD0: .4byte sub_8113E20
	thumb_func_start sub_8113CD4
sub_8113CD4:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r2, [r1, #0x28]
	ldr r0, [r2, #0x38]
	cmp r1, r0
	beq _08113CE6
	movs r0, #0x01
	b _08113DA4
_08113CE6:
	ldr r1, [r4, #0x38]
	ldr r0, [r2, #0x40]
	cmp r1, r0
	blt _08113DA0
	ldr r0, [r4, #0x10]
	cmp r1, r0
	blt _08113DA0
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08113CFC
	adds r2, #0xFF
_08113CFC:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113D06
	adds r3, #0xFF
_08113D06:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x50
	bl sub_808843C
	ldr r1, _08113DAC @ =0x0820114C
	adds r5, r4, #0x0
	adds r5, #0xAE
	movs r2, #0x00
	ldsh r0, [r5, r2]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	ldr r0, [r4, #0x28]
	ldr r1, _08113DB0 @ =0x00000113
	adds r2, r0, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	eors r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08113DB4 @ =0x08113DC1
	str r0, [r4, #0x4C]
	ldrh r0, [r5, #0x00]
	adds r0, #0x01
	strh r0, [r5, #0x00]
	movs r2, #0x00
	ldsh r1, [r5, r2]
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r1, r0
	blt _08113D6E
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
_08113D6E:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08113D76
	adds r1, #0xFF
_08113D76:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08113D80
	adds r2, #0xFF
_08113D80:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08113D8A
	adds r3, #0xFF
_08113D8A:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08113DB8 @ =0x00002AFB
	bl sub_80DF024
	ldr r0, _08113DBC @ =0x00000119
	movs r4, #0x01
	negs r4, r4
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
_08113DA0:
	movs r0, #0x01
	negs r0, r0
_08113DA4:
	add sp, #0x004
	pop {r4, r5}
	pop {r1}
	bx r1
_08113DAC: .4byte 0x0820114C
_08113DB0: .4byte 0x00000113
_08113DB4: .4byte sub_8113DC0
_08113DB8: .4byte 0x00002AFB
_08113DBC: .4byte 0x00000119
	thumb_func_start sub_8113DC0
sub_8113DC0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x02
	bne _08113DE8
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08113DE8
	adds r0, r4, #0x0
	bl sub_807C298
	movs r0, #0x86
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	b _08113E12
_08113DE8:
	adds r0, r4, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08113E12
	adds r2, r4, #0x0
	adds r2, #0x98
	ldr r0, [r4, #0x28]
	ldr r1, _08113E18 @ =0x00000113
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x08
	cmp r0, #0x00
	beq _08113E0C
	movs r1, #0x80
	lsls r1, r1, #0x07
_08113E0C:
	str r1, [r2, #0x00]
	ldr r0, _08113E1C @ =0x08113BA5
	str r0, [r4, #0x4C]
_08113E12:
	pop {r4}
	pop {r0}
	bx r0
_08113E18: .4byte 0x00000113
_08113E1C: .4byte sub_8113BA4
	thumb_func_start sub_8113E20
sub_8113E20:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08113E3C
	adds r0, r4, #0x0
	bl sub_807C298
	movs r0, #0x86
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
_08113E3C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8113E44
sub_8113E44:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08113E6C
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r1, #0x28
	strh r1, [r0, #0x00]
	ldr r0, _08113E74 @ =0x08114405
	str r0, [r4, #0x4C]
_08113E6C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08113E74: .4byte sub_8114404
	thumb_func_start sub_8113E78
sub_8113E78:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08113E9A
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_08113E9A:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_8113EA0
sub_8113EA0:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	ldr r0, [r5, #0x28]
	ldr r0, [r0, #0x38]
	cmp r5, r0
	beq _08113EB4
	movs r0, #0x01
	b _08113F18
_08113EB4:
	movs r4, #0x01
	negs r4, r4
	movs r0, #0x7D
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
	ldr r0, [r5, #0x28]
	adds r0, #0xEC
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, r4
	bne _08113ED4
	ldr r0, _08113ED0 @ =0x08032012
	b _08113ED6
_08113ED0: .4byte 0x08032012
_08113ED4:
	ldr r0, _08113F20 @ =0x08032013
_08113ED6:
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	movs r2, #0x00
	movs r3, #0x00
	bl sub_810D738
	adds r1, r6, #0x0
	adds r1, #0xB8
	movs r2, #0x00
	ldr r0, _08113F24 @ =0x00001B58
	strh r0, [r1, #0x00]
	adds r0, r6, #0x0
	adds r0, #0xA8
	movs r3, #0x01
	str r3, [r0, #0x00]
	str r2, [r6, #0x4C]
	str r2, [r6, #0x54]
	ldr r0, [r6, #0x28]
	ldr r1, _08113F28 @ =0x081140C1
	str r1, [r0, #0x54]
	str r2, [r0, #0x5C]
	ldr r1, _08113F2C @ =0x00000113
	adds r0, r0, r1
	strb r3, [r0, #0x00]
	movs r0, #0xD5
	bl MusicPlayerStopSfx
	movs r0, #0x90
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	movs r0, #0x00
_08113F18:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_08113F20: .4byte 0x08032013
_08113F24: .4byte 0x00001B58
_08113F28: .4byte sub_81140C0
_08113F2C: .4byte 0x00000113
	thumb_func_start sub_8113F30
sub_8113F30:
	push {r4, r5, lr}
	adds r2, r0, #0x0
	adds r3, r1, #0x0
	adds r0, #0xA8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08113F98
	str r2, [r3, #0x2C]
	ldr r0, _08113FA4 @ =0x0811403D
	str r0, [r3, #0x4C]
	ldr r0, [r2, #0x28]
	ldr r2, _08113FA8 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x01
	strb r0, [r1, #0x00]
	ldr r2, _08113FAC @ =0x03000FD8
	ldr r4, [r2, #0x00]
	ldrb r1, [r4, #0x0C]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08113F8C
	ldr r0, [r3, #0x28]
	adds r0, #0xEC
	movs r5, #0x00
	ldsh r1, [r0, r5]
	adds r1, #0x02
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	adds r0, #0x80
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x75
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	adds r3, r1, #0x0
	adds r3, #0x7D
	strb r0, [r3, #0x00]
	ldr r0, _08113FB0 @ =0x08113FB5
	str r0, [r1, #0x54]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x0C]
	movs r0, #0x7F
	ands r0, r1
	strb r0, [r2, #0x0C]
_08113F8C:
	movs r4, #0x01
	negs r4, r4
	movs r0, #0x85
	adds r1, r4, #0x0
	bl MusicPlayerPlaySfx
_08113F98:
	movs r0, #0x01
	negs r0, r0
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08113FA4: .4byte sub_811403C
_08113FA8: .4byte 0x00000113
_08113FAC: .4byte 0x03000FD8
_08113FB0: .4byte sub_8113FB4
	thumb_func_start sub_8113FB4
sub_8113FB4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	ldr r2, _08114034 @ =0x0000204D
	cmp r1, r0
	bne _08113FCE
	subs r2, #0x4D
_08113FCE:
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0xF0
	strb r1, [r0, #0x00]
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08113FEE
	adds r0, #0xFF
_08113FEE:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	subs r1, #0x0C
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114000
	adds r0, #0xFF
_08114000:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0811400E
	adds r0, #0xFF
_0811400E:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x50
	bl sub_808842C
	ldr r0, _08114038 @ =0x0811448D
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08114034: .4byte 0x0000204D
_08114038: .4byte sub_811448C
	thumb_func_start sub_811403C
sub_811403C:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x28]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r1, [r0, r2]
	movs r0, #0x01
	negs r0, r0
	ldr r2, _081140B8 @ =0x0000204D
	cmp r1, r0
	bne _08114056
	subs r2, #0x4D
_08114056:
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0xF0
	strb r1, [r0, #0x00]
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114076
	adds r0, #0xFF
_08114076:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114084
	adds r0, #0xFF
_08114084:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114092
	adds r0, #0xFF
_08114092:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x50
	bl sub_808842C
	ldr r0, _081140BC @ =0x081144CD
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081140B8: .4byte 0x0000204D
_081140BC: .4byte sub_81144CC
	thumb_func_start sub_81140C0
sub_81140C0:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r0, [r5, #0x30]
	ldr r4, [r0, #0x30]
	movs r0, #0x1C
	ldsh r1, [r4, r0]
	movs r0, #0x1E
	ldsh r2, [r4, r0]
	movs r0, #0x20
	ldsh r3, [r4, r0]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r0, _0811410C @ =0x08114529
	str r0, [r5, #0x4C]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811410C: .4byte sub_8114528
	thumb_func_start sub_8114110
sub_8114110:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, [r5, #0x30]
	ldr r4, [r0, #0x30]
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08114144
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0811414C @ =0x08114559
	str r0, [r5, #0x4C]
_08114144:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811414C: .4byte sub_8114558
	.byte 0x81, 0x6A, 0x04, 0x4B, 0xCA, 0x18, 0x00, 0x21, 0x11, 0x70, 0x03, 0x49, 0x01, 0x65, 0xC1, 0x64
	.byte 0x70, 0x47, 0x00, 0x00, 0x13, 0x01, 0x00, 0x00, 0xF5, 0x41, 0x11, 0x08
	thumb_func_start sub_811416C
sub_811416C:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, _081141E8 @ =0x081145C9
	str r0, [r4, #0x4C]
	ldr r0, [r4, #0x30]
	ldr r4, [r0, #0x30]
	ldr r0, [r4, #0x2C]
	ldr r5, [r0, #0x28]
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _081141EC @ =0x08113F31
	str r0, [r4, #0x58]
	ldr r0, _081141F0 @ =0x08113EA1
	str r0, [r4, #0x60]
	adds r0, r5, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114198
	adds r0, #0xFF
_08114198:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x1C
	adds r0, r5, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081141AA
	adds r0, #0xFF
_081141AA:
	asrs r0, r0, #0x08
	adds r2, r0, #0x1
	adds r0, r5, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081141BA
	adds r0, #0xFF
_081141BA:
	asrs r3, r0, #0x08
	adds r3, #0x18
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r0, r4, #0x0
	bl sub_80880C4
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xD5
	bl MusicPlayerPlaySfx
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081141E8: .4byte sub_81145C8
_081141EC: .4byte sub_8113F30
_081141F0: .4byte sub_8113EA0
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_81141F8
sub_81141F8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, _0811424C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x60]
	adds r3, r0, #0x0
	adds r3, #0x08
	ldr r0, [r3, #0x28]
	ldr r2, _08114250 @ =0x00000113
	adds r0, r0, r2
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08114260
	ldr r0, [r1, #0x64]
	adds r2, r0, #0x0
	adds r2, #0x08
	ldr r0, [r2, #0x28]
	ldr r1, _08114250 @ =0x00000113
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	cmp r1, #0x00
	bne _08114260
	ldr r0, [r3, #0x50]
	str r0, [r3, #0x4C]
	ldr r0, [r2, #0x50]
	str r0, [r2, #0x4C]
	str r1, [r3, #0x50]
	str r1, [r2, #0x50]
	ldr r1, [r3, #0x4C]
	cmp r1, #0x00
	beq _0811423C
	ldr r0, _08114254 @ =0x081141F5
	cmp r1, r0
	bne _08114248
_0811423C:
	ldr r1, [r2, #0x4C]
	cmp r1, #0x00
	beq _0811425C
	ldr r0, _08114254 @ =0x081141F5
	cmp r1, r0
	beq _0811425C
_08114248:
	ldr r0, _08114258 @ =0x081141F9
	b _0811425E
_0811424C: .4byte 0x03000FD8
_08114250: .4byte 0x00000113
_08114254: .4byte 0x081141F5
_08114258: .4byte sub_81141F8
_0811425C:
	ldr r0, _08114268 @ =0x081145F9
_0811425E:
	str r0, [r4, #0x4C]
_08114260:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08114268: .4byte sub_81145F8
	.byte 0x01, 0x49, 0xC1, 0x64, 0x01, 0x20, 0x70, 0x47, 0x55, 0x3A, 0x11, 0x08, 0x10, 0xB5, 0x03, 0x1C
	.byte 0x9C, 0x30, 0x00, 0x68, 0x00, 0x28, 0x0F, 0xD0, 0x06, 0x4A, 0x11, 0x68, 0xD8, 0x6A, 0x80, 0x6A
	.byte 0xEC, 0x30, 0x00, 0x24, 0x00, 0x5F, 0x02, 0x30, 0x80, 0x00, 0x80, 0x31, 0x09, 0x18, 0x08, 0x68
	.byte 0x08, 0x30, 0x03, 0xE0, 0xD8, 0x0F, 0x00, 0x03, 0xD8, 0x6A, 0x11, 0x4A, 0xD8, 0x62, 0x11, 0x48
	.byte 0xD8, 0x64, 0x10, 0x68, 0x82, 0x6D, 0x10, 0x48, 0x11, 0x18, 0x02, 0x20, 0x08, 0x70, 0xD8, 0x6A
	.byte 0x50, 0x63, 0x11, 0x1C, 0xA4, 0x31, 0x18, 0x1C, 0x9C, 0x30, 0x00, 0x68, 0x08, 0x60, 0x04, 0x31
	.byte 0x18, 0x1C, 0xA0, 0x30, 0x00, 0x68, 0x08, 0x60, 0x04, 0x31, 0x18, 0x1C, 0xA4, 0x30, 0x00, 0x68
	.byte 0x08, 0x60, 0x06, 0x48, 0x50, 0x65, 0x01, 0x20, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0xD8, 0x0F, 0x00, 0x03, 0xF5, 0x41, 0x11, 0x08, 0x13, 0x01, 0x00, 0x00, 0x81, 0x46, 0x11, 0x08
	.byte 0x10, 0xB5, 0x03, 0x1C, 0x9C, 0x30, 0x00, 0x68, 0x00, 0x28, 0x0F, 0xD0, 0x06, 0x4A, 0x11, 0x68
	.byte 0xD8, 0x6A, 0x80, 0x6A, 0xEC, 0x30, 0x00, 0x24, 0x00, 0x5F, 0x02, 0x30, 0x80, 0x00, 0x80, 0x31
	.byte 0x09, 0x18, 0x08, 0x68, 0x08, 0x30, 0x03, 0xE0, 0xD8, 0x0F, 0x00, 0x03, 0xD8, 0x6A, 0x11, 0x4A
	.byte 0xD8, 0x62, 0x11, 0x48, 0xD8, 0x64, 0x10, 0x68, 0x82, 0x6D, 0x10, 0x48, 0x11, 0x18, 0x01, 0x20
	.byte 0x08, 0x70, 0xD8, 0x6A, 0x50, 0x63, 0x11, 0x1C, 0xA4, 0x31, 0x18, 0x1C, 0x9C, 0x30, 0x00, 0x68
	.byte 0x08, 0x60, 0x04, 0x31, 0x18, 0x1C, 0xA0, 0x30, 0x00, 0x68, 0x08, 0x60, 0x04, 0x31, 0x18, 0x1C
	.byte 0xA4, 0x30, 0x00, 0x68, 0x08, 0x60, 0x06, 0x48, 0x50, 0x65, 0x01, 0x20, 0x10, 0xBC, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00, 0xD8, 0x0F, 0x00, 0x03, 0xF5, 0x41, 0x11, 0x08, 0x13, 0x01, 0x00, 0x00
	.byte 0x81, 0x46, 0x11, 0x08
	thumb_func_start sub_8114380
sub_8114380:
	push {r4, lr}
	adds r3, r0, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081143AC
	ldr r2, _081143A8 @ =0x03000FD8
	ldr r1, [r2, #0x00]
	ldr r0, [r3, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r4, #0x00
	ldsh r0, [r0, r4]
	adds r0, #0x02
	lsls r0, r0, #0x02
	adds r1, #0x80
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	b _081143B0
_081143A8: .4byte 0x03000FD8
_081143AC:
	ldr r0, [r3, #0x2C]
	ldr r2, _081143F4 @ =0x03000FD8
_081143B0:
	str r0, [r3, #0x2C]
	ldr r0, _081143F8 @ =0x081141F5
	str r0, [r3, #0x4C]
	ldr r0, [r2, #0x00]
	ldr r2, [r0, #0x58]
	ldr r0, _081143FC @ =0x00000113
	adds r1, r2, r0
	movs r0, #0x03
	strb r0, [r1, #0x00]
	ldr r0, [r3, #0x2C]
	str r0, [r2, #0x34]
	adds r1, r2, #0x0
	adds r1, #0xA4
	adds r0, r3, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r0, r3, #0x0
	adds r0, #0xA0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r0, r3, #0x0
	adds r0, #0xA4
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	ldr r0, _08114400 @ =0x08114681
	str r0, [r2, #0x54]
	movs r0, #0x01
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081143F4: .4byte 0x03000FD8
_081143F8: .4byte 0x081141F5
_081143FC: .4byte 0x00000113
_08114400: .4byte sub_8114680
	thumb_func_start sub_8114404
sub_8114404:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08114472
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08114422
	adds r2, #0xFF
_08114422:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0811442C
	adds r3, #0xFF
_0811442C:
	asrs r3, r3, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x20
	negs r1, r1
	bl sub_808843C
	ldr r1, _0811447C @ =0x0820114C
	adds r0, r4, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	bl sub_807F4FC
	ldr r0, _08114480 @ =0x081146DD
	str r0, [r4, #0x58]
	ldr r0, _08114484 @ =0x08113CD5
	str r0, [r4, #0x60]
	ldr r0, _08114488 @ =0x08113E21
	str r0, [r4, #0x4C]
	movs r0, #0x86
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
_08114472:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811447C: .4byte 0x0820114C
_08114480: .4byte sub_81146DC
_08114484: .4byte sub_8113CD4
_08114488: .4byte sub_8113E20
	thumb_func_start sub_811448C
sub_811448C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _081144C0
	ldr r0, _081144C8 @ =0x03000FD8
	ldr r2, [r0, #0x00]
	ldrb r0, [r2, #0x0C]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x0C]
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	str r5, [r4, #0x4C]
_081144C0:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081144C8: .4byte 0x03000FD8
	thumb_func_start sub_81144CC
sub_81144CC:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	cmp r6, #0x00
	bne _08114514
	ldr r5, [r4, #0x2C]
	ldr r0, _0811451C @ =0x08114791
	str r0, [r4, #0x4C]
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	ldr r0, [r4, #0x28]
	adds r0, #0xF6
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bne _0811450E
	ldr r0, [r5, #0x28]
	ldr r1, _08114520 @ =0x081140C1
	str r1, [r0, #0x54]
	ldr r2, _08114524 @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0811450E:
	adds r0, r5, #0x0
	adds r0, #0xA8
	str r6, [r0, #0x00]
_08114514:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811451C: .4byte sub_8114790
_08114520: .4byte sub_81140C0
_08114524: .4byte 0x00000113
	thumb_func_start sub_8114528
sub_8114528:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	ldr r0, [r0, #0x30]
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r1, r0, #0x18
	cmp r1, #0x00
	bne _0811454A
	ldr r0, [r4, #0x28]
	ldr r2, _08114550 @ =0x00000113
	adds r0, r0, r2
	strb r1, [r0, #0x00]
	ldr r0, _08114554 @ =0x081141F5
	str r0, [r4, #0x50]
	str r0, [r4, #0x4C]
_0811454A:
	pop {r4}
	pop {r0}
	bx r0
_08114550: .4byte 0x00000113
_08114554: .4byte 0x081141F5
	thumb_func_start sub_8114558
sub_8114558:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, [r2, #0x30]
	ldr r0, [r0, #0x30]
	ldr r0, [r0, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08114580
	adds r1, r2, #0x0
	adds r1, #0xA0
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
	ldr r1, _08114584 @ =0x081140C1
	cmp r0, #0x00
	beq _0811457E
	ldr r1, _08114588 @ =0x0811458D
_0811457E:
	str r1, [r2, #0x4C]
_08114580:
	pop {r0}
	bx r0
_08114584: .4byte sub_81140C0
_08114588: .4byte sub_811458C
	thumb_func_start sub_811458C
sub_811458C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	ldr r0, [r0, #0x30]
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x20
	strh r0, [r1, #0x00]
	ldr r0, _081145C0 @ =0x081135C1
	str r0, [r4, #0x50]
	ldr r0, _081145C4 @ =0x081141F5
	str r0, [r4, #0x4C]
	movs r0, #0x90
	lsls r0, r0, #0x01
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	pop {r4}
	pop {r0}
	bx r0
_081145C0: .4byte sub_81135C0
_081145C4: .4byte 0x081141F5
	thumb_func_start sub_81145C8
sub_81145C8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	ldr r0, [r0, #0x30]
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081145EA
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	ldr r1, _081145F0 @ =0x081147B5
	cmp r0, #0x00
	beq _081145E8
	ldr r1, _081145F4 @ =0x081147D1
_081145E8:
	str r1, [r4, #0x4C]
_081145EA:
	pop {r4}
	pop {r0}
	bx r0
_081145F0: .4byte sub_81147B4
_081145F4: .4byte sub_81147D0
	thumb_func_start sub_81145F8
sub_81145F8:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	movs r1, #0x1D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r5, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08114624 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x60]
	adds r4, r0, #0x0
	adds r4, #0x08
	b _0811462E
	.byte 0x00, 0x00
_08114624: .4byte 0x03000FD8
_08114628:
	ldr r0, [r4, #0x30]
	bl sub_807C298
_0811462E:
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _08114628
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08114650 @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x64]
	adds r4, r0, #0x0
	adds r4, #0x08
	b _0811465A
_08114650: .4byte 0x03000FD8
_08114654:
	ldr r0, [r4, #0x30]
	bl sub_807C298
_0811465A:
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _08114654
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0811467C @ =0x08114855
	str r0, [r5, #0x4C]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0811467C: .4byte sub_8114854
	thumb_func_start sub_8114680
sub_8114680:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	movs r1, #0x1B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081146A8
	adds r1, #0xFF
_081146A8:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081146B2
	adds r2, #0xFF
_081146B2:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081146BC
	adds r3, #0xFF
_081146BC:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _081146D4 @ =0x00002AAF
	bl sub_80DF024
	ldr r0, _081146D8 @ =0x081134A9
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081146D4: .4byte 0x00002AAF
_081146D8: .4byte sub_81134A8
	thumb_func_start sub_81146DC
sub_81146DC:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	cmp r0, #0x00
	bne _0811474E
	adds r1, r4, #0x0
	adds r1, #0xAE
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r1, r0
	blt _08114726
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08114758 @ =0x08114761
	str r0, [r4, #0x4C]
_08114726:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _0811472E
	adds r1, #0xFF
_0811472E:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08114738
	adds r2, #0xFF
_08114738:
	asrs r2, r2, #0x08
	ldr r0, [r4, #0x40]
	cmp r0, #0x00
	bge _08114742
	adds r0, #0xFF
_08114742:
	asrs r3, r0, #0x08
	str r5, [sp, #0x000]
	ldr r0, _0811475C @ =0x00002B03
	bl sub_80DF024
	movs r0, #0x00
_0811474E:
	add sp, #0x004
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08114758: .4byte sub_8114760
_0811475C: .4byte 0x00002B03
	thumb_func_start sub_8114760
sub_8114760:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0811477A
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08114788
_0811477A:
	movs r0, #0x86
	lsls r0, r0, #0x01
	bl MusicPlayerStopSfx
	adds r0, r4, #0x0
	bl sub_807C298
_08114788:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8114790
sub_8114790:
	push {lr}
	adds r1, r0, #0x0
	adds r0, #0x76
	ldrb r0, [r0, #0x00]
	movs r2, #0x38
	ands r2, r0
	cmp r2, #0x00
	bne _081147AC
	str r2, [r1, #0x4C]
	ldr r0, [r1, #0x2C]
	ldr r0, [r0, #0x28]
	ldr r1, _081147B0 @ =0x00000113
	adds r0, r0, r1
	strb r2, [r0, #0x00]
_081147AC:
	pop {r0}
	bx r0
_081147B0: .4byte 0x00000113
	thumb_func_start sub_81147B4
sub_81147B4:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_811458C
	ldr r0, [r4, #0x28]
	ldr r2, _081147CC @ =0x00000113
	adds r1, r0, r2
	movs r0, #0x00
	strb r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_081147CC: .4byte 0x00000113
	thumb_func_start sub_81147D0
sub_81147D0:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, _0811484C @ =0x0811488D
	str r0, [r4, #0x4C]
	ldr r0, [r4, #0x30]
	ldr r4, [r0, #0x30]
	ldr r0, _08114850 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x2C]
	ldr r0, [r0, #0x28]
	adds r0, #0xEC
	movs r2, #0x00
	ldsh r0, [r0, r2]
	adds r0, #0x02
	lsls r0, r0, #0x02
	adds r1, #0x80
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	str r0, [r4, #0x2C]
	ldr r3, [r0, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08114808
	adds r0, #0xFF
_08114808:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x1C
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0811481A
	adds r0, #0xFF
_0811481A:
	asrs r0, r0, #0x08
	adds r2, r0, #0x1
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0811482A
	adds r0, #0xFF
_0811482A:
	asrs r3, r0, #0x08
	adds r3, #0x18
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0811484C: .4byte sub_811488C
_08114850: .4byte 0x03000FD8
	thumb_func_start sub_8114854
sub_8114854:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08114882
	ldr r0, _08114888 @ =0x03000FD8
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x60]
	movs r4, #0x00
	str r4, [r0, #0x54]
	ldr r0, [r1, #0x64]
	str r4, [r0, #0x54]
	movs r2, #0x01
	negs r2, r2
	adds r0, r5, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r4, [r5, #0x4C]
_08114882:
	pop {r4, r5}
	pop {r0}
	bx r0
_08114888: .4byte 0x03000FD8
	thumb_func_start sub_811488C
sub_811488C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	ldr r0, [r0, #0x30]
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081148AE
	movs r0, #0xD5
	bl MusicPlayerStopSfx
	ldr r1, _081148B4 @ =0x081147B5
	str r1, [r4, #0x4C]
	adds r0, r4, #0x0
	bl _call_via_r1
_081148AE:
	pop {r4}
	pop {r0}
	bx r0
_081148B4: .4byte sub_81147B4
	thumb_func_start sub_81148B8
sub_81148B8:
	push {r4, lr}
	add sp, #-0x010
	adds r4, r0, #0x0
	ldrb r0, [r4, #0x1D]
	cmp r0, #0x01
	bne _081148C6
	b _08114A30
_081148C6:
	cmp r0, #0x01
	bgt _081148D0
	cmp r0, #0x00
	beq _081148D8
	b _08114A74
_081148D0:
	cmp r0, #0x02
	bne _081148D6
	b _08114A42
_081148D6:
	b _08114A74
_081148D8:
	ldr r1, _081148F8 @ =0x0300034C
	ldrh r2, [r1, #0x2A]
	movs r0, #0x01
	ands r0, r2
	adds r3, r1, #0x0
	cmp r0, #0x00
	beq _081149C0
	movs r2, #0x1C
	ldsb r2, [r4, r2]
	cmp r2, #0x01
	beq _08114928
	cmp r2, #0x01
	bgt _081148FC
	cmp r2, #0x00
	beq _08114902
	b _08114A74
_081148F8: .4byte 0x0300034C
_081148FC:
	cmp r2, #0x02
	beq _08114970
	b _08114A74
_08114902:
	movs r0, #0x01
	strb r0, [r4, #0x1D]
	ldr r0, [r4, #0x24]
	ldr r1, _08114920 @ =0x00007FFF
	str r1, [sp, #0x000]
	ldr r1, _08114924 @ =0x0000FFFF
	str r1, [sp, #0x004]
	str r2, [sp, #0x008]
	str r2, [sp, #0x00C]
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x10
	bl sub_81151E4
	b _08114A74
_08114920: .4byte 0x00007FFF
_08114924: .4byte 0x0000FFFF
_08114928:
	cmp r4, #0x00
	beq _08114950
	ldr r0, _08114968 @ =0x08CDC348
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _0811493C
	movs r1, #0x03
	bl _._7Process
_0811493C:
	ldr r0, [r4, #0x24]
	cmp r0, #0x00
	beq _08114948
	movs r1, #0x03
	bl sub_81166AC
_08114948:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl _._7Process
_08114950:
	ldr r4, _0811496C @ =0x0820118C
	movs r0, #0x54
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	movs r1, #0x08
	adds r2, r4, #0x0
	bl sub_8116728
	b _08114A74
_08114968: .4byte 0x08CDC348
_0811496C: .4byte 0x0820118C
_08114970:
	cmp r4, #0x00
	beq _08114998
	ldr r0, _081149B4 @ =0x08CDC348
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _08114984
	movs r1, #0x03
	bl _._7Process
_08114984:
	ldr r0, [r4, #0x24]
	cmp r0, #0x00
	beq _08114990
	movs r1, #0x03
	bl sub_81166AC
_08114990:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl _._7Process
_08114998:
	movs r0, #0xB2
	lsls r0, r0, #0x01
	ldr r4, _081149B8 @ =0x08201194
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	ldr r3, _081149BC @ =0x0000FFFF
	movs r1, #0x08
	adds r2, r4, #0x0
	bl __8LoadMenuUcPcUs
	b _08114A74
_081149B4: .4byte 0x08CDC348
_081149B8: .4byte 0x08201194
_081149BC: .4byte 0x0000FFFF
_081149C0:
	movs r0, #0x04
	ands r0, r2
	cmp r0, #0x00
	beq _081149F8
	cmp r4, #0x00
	beq _08114A74
	ldr r0, _081149F4 @ =0x08CDC348
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _081149DC
	movs r1, #0x03
	bl _._7Process
_081149DC:
	ldr r0, [r4, #0x24]
	cmp r0, #0x00
	beq _081149E8
	movs r1, #0x03
	bl sub_81166AC
_081149E8:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl _._7Process
	b _08114A74
	.byte 0x00, 0x00
_081149F4: .4byte 0x08CDC348
_081149F8:
	ldrh r1, [r3, #0x2E]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08114A12
	ldrb r0, [r4, #0x1C]
	subs r0, #0x01
	strb r0, [r4, #0x1C]
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bge _08114A12
	movs r0, #0x02
	strb r0, [r4, #0x1C]
_08114A12:
	ldrh r1, [r3, #0x2E]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08114A74
	ldrb r0, [r4, #0x1C]
	adds r0, #0x01
	strb r0, [r4, #0x1C]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x02
	ble _08114A74
	movs r0, #0x00
	strb r0, [r4, #0x1C]
	b _08114A74
_08114A30:
	ldr r0, [r4, #0x24]
	bl sub_8116620
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08114A74
	movs r0, #0x02
	strb r0, [r4, #0x1D]
	b _08114A74
_08114A42:
	cmp r4, #0x00
	beq _08114A6A
	ldr r0, _08114A7C @ =0x08CDC348
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _08114A56
	movs r1, #0x03
	bl _._7Process
_08114A56:
	ldr r0, [r4, #0x24]
	cmp r0, #0x00
	beq _08114A62
	movs r1, #0x03
	bl sub_81166AC
_08114A62:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl _._7Process
_08114A6A:
	movs r0, #0x01
	negs r0, r0
	movs r1, #0x00
	bl createMenu
_08114A74:
	add sp, #0x010
	pop {r4}
	pop {r0}
	bx r0
_08114A7C: .4byte 0x08CDC348
	.byte 0x70, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x04, 0x1C, 0x0D, 0x1C, 0x0A, 0x48, 0xA0, 0x61, 0x20, 0x6A
	.byte 0x00, 0x28, 0x02, 0xD0, 0x03, 0x21, 0x05, 0xF7, 0xD1, 0xF8, 0x60, 0x6A, 0x00, 0x28, 0x02, 0xD0
	.byte 0x03, 0x21, 0x01, 0xF0, 0x03, 0xFE, 0x20, 0x1C, 0x29, 0x1C, 0x05, 0xF7, 0xC7, 0xF8, 0x30, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x48, 0xC3, 0xCD, 0x08, 0x70, 0xB5, 0x05, 0x1C, 0x09, 0x06, 0x09, 0x0E
	.byte 0x04, 0xF7, 0x72, 0xFF, 0x16, 0x48, 0xA8, 0x61, 0x00, 0x20, 0x28, 0x77, 0x68, 0x77, 0x15, 0x4E
	.byte 0x1C, 0x20, 0x00, 0x21, 0x32, 0x1C, 0x00, 0x23, 0x04, 0xF7, 0x88, 0xF9, 0x04, 0x1C, 0x08, 0x21
	.byte 0x32, 0x1C, 0x04, 0xF7, 0x61, 0xFF, 0x10, 0x48, 0xA0, 0x61, 0x2C, 0x62, 0x0F, 0x4C, 0x5C, 0x20
	.byte 0x00, 0x21, 0x22, 0x1C, 0x00, 0x23, 0x04, 0xF7, 0x79, 0xF9, 0x08, 0x21, 0x22, 0x1C, 0x01, 0x23
	.byte 0x00, 0xF0, 0x24, 0xF8, 0x68, 0x62, 0x28, 0x6A, 0x45, 0x61, 0x80, 0x21, 0x89, 0x04, 0x8A, 0x22
	.byte 0x52, 0x01, 0x10, 0x1C, 0x08, 0x80, 0x28, 0x1C, 0x70, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0x48, 0xC3, 0xCD, 0x08, 0x7C, 0x11, 0x20, 0x08, 0x58, 0xC3, 0xCD, 0x08, 0x84, 0x11, 0x20, 0x08
	.byte 0x10, 0xB5, 0x04, 0x1C, 0x09, 0x06, 0x09, 0x0E, 0x04, 0xF7, 0x36, 0xFF, 0x02, 0x48, 0xA0, 0x61
	.byte 0x20, 0x1C, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x58, 0xC3, 0xCD, 0x08
	thumb_func_start __4PANMUcPcUc
__4PANMUcPcUc:
	thumb_func_start init_ybpa_process_8114B4C
init_ybpa_process_8114B4C: @ 08114B4C
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r7, r0, #0x0
	adds r6, r3, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	lsls r6, r6, #0x18
	lsrs r6, r6, #0x18
	bl __7ProcessUcPc
	ldr r0, _08114C00 @ =0x08CDC368
	str r0, [r7, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x03
	ldr r2, _08114C04 @ =0x0820119C
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r7, #0x1C]
	movs r0, #0x96
	lsls r0, r0, #0x02
	ldr r2, _08114C08 @ =0x082011A4
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	adds r1, r0, #0x0
	str r1, [r7, #0x20]
	ldr r0, _08114C0C @ =0x08001AF8
	ldr r2, _08114C10 @ =0x04000096
	bl CpuSet
	ldr r0, [r7, #0x20]
	str r0, [r7, #0x50]
	adds r1, r0, #0x0
	adds r1, #0x88
	str r1, [r7, #0x54]
	movs r1, #0x9E
	lsls r1, r1, #0x01
	adds r0, r0, r1
	str r0, [r7, #0x58]
	adds r0, r7, #0x0
	adds r0, #0x24
	movs r5, #0x00
	strb r6, [r0, #0x00]
	str r5, [r7, #0x28]
	lsls r4, r6, #0x03
	subs r4, r4, r6
	lsls r0, r4, #0x02
	ldr r2, _08114C14 @ =0x082011AC
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	adds r1, r0, #0x0
	str r1, [r7, #0x2C]
	mov r0, sp
	movs r6, #0x00
	strh r5, [r0, #0x00]
	lsls r4, r4, #0x01
	ldr r0, _08114C18 @ =0x001FFFFF
	ands r4, r0
	movs r0, #0x80
	lsls r0, r0, #0x11
	orrs r4, r0
	mov r0, sp
	adds r2, r4, #0x0
	bl CpuSet
	adds r0, r7, #0x0
	adds r0, #0x32
	strb r6, [r0, #0x00]
	strh r5, [r7, #0x30]
	strh r5, [r7, #0x34]
	adds r0, #0x14
	strh r5, [r0, #0x00]
	adds r0, #0x02
	strb r6, [r0, #0x00]
	adds r0, #0x02
	strh r5, [r0, #0x00]
	strh r5, [r7, #0x36]
	strh r5, [r7, #0x38]
	subs r0, #0x06
	strh r5, [r0, #0x00]
	adds r0, r7, #0x0
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08114C00: .4byte 0x08CDC368
_08114C04: .4byte 0x0820119C
_08114C08: .4byte 0x082011A4
_08114C0C: .4byte 0x08001AF8
_08114C10: .4byte 0x04000096
_08114C14: .4byte 0x082011AC
_08114C18: .4byte 0x001FFFFF
	thumb_func_start sub_8114C1C
sub_8114C1C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x03C
	adds r6, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	mov r9, r1
	lsls r2, r2, #0x10
	lsrs r2, r2, #0x10
	lsls r3, r3, #0x18
	lsrs r3, r3, #0x18
	mov r8, r3
	ldr r3, [r6, #0x2C]
	mov r1, sp
	ldr r0, _08114C74 @ =0x082011B4
	ldm r0!, {r4, r5, r7}
	stm r1!, {r4, r5, r7}
	ldm r0!, {r4, r5, r7}
	stm r1!, {r4, r5, r7}
	ldm r0!, {r4, r5, r7}
	stm r1!, {r4, r5, r7}
	ldm r0!, {r4, r5}
	stm r1!, {r4, r5}
	mov r7, r9
	cmp r7, #0xFF
	bne _08114C9C
	movs r4, #0x00
	adds r0, r6, #0x0
	adds r0, #0x24
	adds r5, r0, #0x0
	ldrb r0, [r5, #0x00]
	cmp r4, r0
	bge _08114C92
	ldrb r1, [r3, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	bne _08114C78
	movs r1, #0x00
	str r1, [sp, #0x02C]
	b _08114C92
_08114C74: .4byte 0x082011B4
_08114C78:
	adds r4, #0x01
	adds r3, #0x1C
	ldrb r7, [r5, #0x00]
	cmp r4, r7
	bge _08114C92
	ldrb r1, [r3, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	bne _08114C78
	lsls r0, r4, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x02C]
_08114C92:
	ldrb r5, [r5, #0x00]
	cmp r4, r5
	bne _08114CA0
_08114C98:
	movs r0, #0xFF
	b _08115034
_08114C9C:
	mov r0, r9
	str r0, [sp, #0x02C]
_08114CA0:
	lsrs r0, r2, #0x0C
	ldr r4, _08114D2C @ =0x00000FFF
	ands r4, r2
	cmp r0, #0x0A
	bhi _08114C98
	lsls r0, r0, #0x02
	add r0, sp
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x030]
	ldr r1, [r6, #0x2C]
	ldr r2, [sp, #0x02C]
	lsls r5, r2, #0x03
	subs r0, r5, r2
	lsls r7, r0, #0x02
	adds r1, r7, r1
	ldrb r2, [r1, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r2
	movs r3, #0x01
	mov r9, r3
	mov r2, r9
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r3, [r6, #0x2C]
	adds r3, r7, r3
	lsls r4, r4, #0x02
	ldr r0, [sp, #0x030]
	adds r0, r0, r4
	mov r12, r0
	ldr r0, [r0, #0x00]
	ldrh r0, [r0, #0x00]
	movs r1, #0x70
	ands r1, r0
	lsrs r1, r1, #0x01
	ldrb r2, [r3, #0x00]
	movs r0, #0x39
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	str r5, [sp, #0x034]
	str r4, [sp, #0x038]
	mov r1, r8
	cmp r1, #0xFF
	bne _08114D30
	ldr r3, [r6, #0x2C]
	adds r3, r7, r3
	mov r2, r12
	ldr r0, [r2, #0x00]
	ldrh r0, [r0, #0x00]
	movs r1, #0x80
	ands r1, r0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x17
	lsls r1, r1, #0x02
	ldrb r2, [r3, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r2, [r6, #0x2C]
	adds r2, r7, r2
	mov r3, r12
	ldr r0, [r3, #0x00]
	ldrb r0, [r0, #0x00]
	movs r1, #0x0F
	ands r1, r0
	b _08114D58
_08114D2C: .4byte 0x00000FFF
_08114D30:
	ldr r3, [r6, #0x2C]
	adds r3, r7, r3
	movs r0, #0x10
	mov r4, r8
	ands r0, r4
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x1C
	mov r5, r9
	ands r0, r5
	lsls r0, r0, #0x02
	ldrb r2, [r3, #0x00]
	movs r1, #0x05
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldr r2, [r6, #0x2C]
	adds r2, r7, r2
	movs r1, #0x0F
	ands r1, r4
_08114D58:
	ldrb r3, [r2, #0x01]
	movs r0, #0x10
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x01]
	ldr r2, [r6, #0x2C]
	ldr r7, [sp, #0x034]
	ldr r1, [sp, #0x02C]
	subs r0, r7, r1
	lsls r5, r0, #0x02
	adds r2, r5, r2
	ldr r3, [sp, #0x038]
	ldr r4, [sp, #0x030]
	adds r3, r3, r4
	mov r8, r3
	ldr r0, [r3, #0x00]
	ldrh r0, [r0, #0x02]
	movs r1, #0xF0
	ands r1, r0
	ldrb r3, [r2, #0x01]
	movs r4, #0x0F
	adds r0, r4, #0x0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x01]
	ldr r2, [r6, #0x2C]
	adds r2, r5, r2
	mov r7, r8
	ldr r0, [r7, #0x00]
	ldrb r0, [r0, #0x02]
	adds r1, r4, #0x0
	ands r1, r0
	ldrb r3, [r2, #0x02]
	movs r7, #0x10
	negs r7, r7
	adds r0, r7, #0x0
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x02]
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
	mov r2, r8
	ldr r0, [r2, #0x00]
	ldrh r0, [r0, #0x04]
	movs r3, #0x00
	mov r9, r3
	strb r0, [r1, #0x03]
	ldr r3, [r6, #0x2C]
	adds r3, r5, r3
	ldr r0, [r2, #0x00]
	ldrh r0, [r0, #0x06]
	movs r1, #0xF0
	ands r1, r0
	lsrs r1, r1, #0x04
	ands r1, r4
	ldrb r2, [r3, #0x04]
	adds r0, r7, #0x0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x04]
	ldr r3, [r6, #0x2C]
	adds r3, r5, r3
	mov r1, r8
	ldr r0, [r1, #0x00]
	ldrb r0, [r0, #0x06]
	adds r1, r4, #0x0
	ands r1, r0
	lsls r1, r1, #0x04
	ldrb r2, [r3, #0x04]
	adds r0, r4, #0x0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x04]
	mov r2, r8
	ldr r1, [r2, #0x00]
	ldrh r0, [r1, #0x06]
	cmp r0, #0x00
	beq _08114DFE
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	ldrh r1, [r1, #0x08]
	strb r1, [r0, #0x05]
_08114DFE:
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	mov r3, r9
	strh r3, [r0, #0x06]
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	strh r3, [r0, #0x08]
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	movs r1, #0x01
	strb r1, [r0, #0x18]
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
	ldrb r2, [r1, #0x19]
	adds r0, r7, #0x0
	ands r0, r2
	strb r0, [r1, #0x19]
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
	ldrb r2, [r1, #0x19]
	adds r0, r4, #0x0
	ands r0, r2
	strb r0, [r1, #0x19]
	ldr r4, [r6, #0x2C]
	adds r4, r5, r4
	ldr r2, _08114EE0 @ =0x082011E0
	movs r0, #0x20
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r4, #0x0C]
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x08
	ldrb r0, [r0, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x18
	adds r1, r1, r0
	adds r4, r6, #0x0
	adds r4, #0x4C
	strh r1, [r4, #0x00]
	ldrh r2, [r4, #0x00]
	lsls r2, r2, #0x01
	ldr r7, _08114EE4 @ =0x02000080
	mov r10, r7
	mov r1, r10
	adds r0, r2, r1
	ldr r1, [r6, #0x1C]
	adds r1, r1, r2
	ldr r2, _08114EE8 @ =0x04000008
	mov r9, r2
	bl CpuSet
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
	ldr r1, [r1, #0x0C]
	mov r2, r9
	bl CpuSet
	ldr r0, [r6, #0x2C]
	adds r7, r5, r0
	ldrb r1, [r7, #0x00]
	lsls r1, r1, #0x1A
	lsrs r1, r1, #0x1D
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _08114E96
	b _08114FF8
_08114E96:
	ldr r2, _08114EEC @ =0x082011E8
	movs r0, #0x20
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r7, #0x10]
	ldr r0, [r6, #0x2C]
	adds r3, r5, r0
	ldrb r0, [r3, #0x02]
	lsls r1, r0, #0x1C
	ldrb r0, [r3, #0x01]
	lsls r0, r0, #0x1C
	cmp r1, r0
	beq _08114EBE
	ldrb r2, [r3, #0x00]
	movs r0, #0x04
	ands r0, r2
	cmp r0, #0x00
	beq _08114F72
_08114EBE:
	ldr r0, _08114EF0 @ =0x0300034C
	ldr r4, _08114EF4 @ =0x00000888
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _08114EF8
	mov r5, r8
	ldr r0, [r5, #0x00]
	adds r0, #0x0C
	ldr r1, [r3, #0x10]
	mov r2, r9
	bl CpuSet
	b _08114F06
	.byte 0x00, 0x00
_08114EE0: .4byte 0x082011E0
_08114EE4: .4byte 0x02000080
_08114EE8: .4byte 0x04000008
_08114EEC: .4byte 0x082011E8
_08114EF0: .4byte 0x0300034C
_08114EF4: .4byte 0x00000888
_08114EF8:
	mov r7, r8
	ldr r0, [r7, #0x00]
	adds r0, #0x2C
	ldr r1, [r3, #0x10]
	mov r2, r9
	bl CpuSet
_08114F06:
	ldr r1, [r6, #0x2C]
	ldr r2, [sp, #0x034]
	ldr r3, [sp, #0x02C]
	subs r0, r2, r3
	lsls r7, r0, #0x02
	adds r4, r7, r1
	ldrb r1, [r4, #0x01]
	ldrb r0, [r4, #0x02]
	lsls r0, r0, #0x1C
	lsrs r1, r1, #0x04
	lsrs r0, r0, #0x1C
	cmp r1, r0
	bne _08114F6C
	ldr r2, _08114F50 @ =0x082011F0
	movs r0, #0x20
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r4, #0x14]
	ldr r0, _08114F54 @ =0x0300034C
	ldr r4, _08114F58 @ =0x00000888
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _08114F5C
	ldr r5, [sp, #0x038]
	ldr r1, [sp, #0x030]
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x4C
	ldr r1, [r6, #0x2C]
	adds r1, r7, r1
	b _08114FD6
	.byte 0x00, 0x00
_08114F50: .4byte 0x082011F0
_08114F54: .4byte 0x0300034C
_08114F58: .4byte 0x00000888
_08114F5C:
	ldr r2, [sp, #0x038]
	ldr r3, [sp, #0x030]
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	adds r0, #0x6C
	ldr r1, [r6, #0x2C]
	adds r1, r7, r1
	b _08114FD6
_08114F6C:
	movs r0, #0x00
	str r0, [r4, #0x14]
	b _08114FF8
_08114F72:
	lsls r0, r2, #0x1D
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x08
	lsrs r1, r1, #0x18
	adds r0, r0, r1
	strh r0, [r4, #0x00]
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
	ldr r1, [r1, #0x10]
	mov r2, r9
	bl CpuSet
	ldr r0, [r6, #0x2C]
	adds r7, r5, r0
	ldrb r1, [r7, #0x01]
	movs r0, #0xF0
	ands r0, r1
	cmp r0, #0xF0
	beq _08114FE8
	lsls r0, r1, #0x1C
	lsrs r1, r1, #0x04
	lsrs r0, r0, #0x1C
	cmp r1, r0
	beq _08114FE8
	ldr r2, _08114FE0 @ =0x082011F0
	movs r0, #0x20
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r7, #0x14]
	ldr r0, [r6, #0x2C]
	adds r0, r5, r0
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x08
	ldrb r0, [r0, #0x01]
	lsrs r0, r0, #0x04
	lsls r0, r0, #0x04
	adds r1, r1, r0
	strh r1, [r4, #0x00]
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldr r1, [r6, #0x2C]
	adds r1, r5, r1
_08114FD6:
	ldr r1, [r1, #0x14]
	ldr r2, _08114FE4 @ =0x04000008
	bl CpuSet
	b _08114FF8
_08114FE0: .4byte 0x082011F0
_08114FE4: .4byte 0x04000008
_08114FE8:
	ldr r0, [r6, #0x2C]
	ldr r4, [sp, #0x034]
	ldr r5, [sp, #0x02C]
	subs r1, r4, r5
	lsls r1, r1, #0x02
	adds r1, r1, r0
	movs r0, #0x00
	str r0, [r1, #0x14]
_08114FF8:
	ldr r1, [r6, #0x2C]
	ldr r7, [sp, #0x034]
	ldr r2, [sp, #0x02C]
	subs r0, r7, r2
	lsls r0, r0, #0x02
	adds r5, r0, r1
	ldrb r0, [r5, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	movs r1, #0x01
	lsls r1, r0
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x04
	lsls r1, r0
	ldr r0, [r6, #0x28]
	orrs r0, r1
	str r0, [r6, #0x28]
	ldrb r1, [r5, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x00
	bne _08115032
	ldrb r0, [r5, #0x05]
	cmp r0, #0x00
	beq _08115032
	ldr r0, _08115044 @ =0x0000FFFF
	strh r0, [r5, #0x08]
_08115032:
	ldr r0, [sp, #0x02C]
_08115034:
	add sp, #0x03C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08115044: .4byte 0x0000FFFF
	thumb_func_start sub_8115048
sub_8115048:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r6, r1, #0x18
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	ldr r1, [r7, #0x2C]
	lsls r0, r6, #0x03
	subs r0, r0, r6
	lsls r4, r0, #0x02
	adds r3, r4, r1
	ldrb r0, [r3, #0x03]
	cmp r0, #0x00
	bne _08115068
	movs r0, #0x00
	b _081151DA
_08115068:
	ldrb r0, [r3, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	movs r5, #0x01
	adds r1, r5, #0x0
	lsls r1, r0
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x04
	lsls r1, r0
	ldr r0, [r7, #0x28]
	eors r0, r1
	str r0, [r7, #0x28]
	ldrb r1, [r3, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x08
	ldrb r0, [r3, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x18
	adds r1, r1, r0
	adds r3, r7, #0x0
	adds r3, #0x4C
	strh r1, [r3, #0x00]
	cmp r2, #0x00
	beq _081150F2
	ldr r0, [r7, #0x2C]
	adds r0, r4, r0
	ldr r0, [r0, #0x0C]
	ldrh r1, [r3, #0x00]
	lsls r1, r1, #0x01
	ldr r2, _081150D4 @ =0x02000080
	adds r1, r1, r2
	ldr r2, _081150D8 @ =0x04000008
	bl CpuSet
	ldr r0, [r7, #0x2C]
	adds r3, r4, r0
	ldrb r1, [r3, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _081150E0
	ldr r2, _081150DC @ =0x0300034C
	ldrb r0, [r3, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	adds r1, r5, #0x0
	lsls r1, r0
	ldrh r0, [r2, #0x00]
	orrs r1, r0
	strh r1, [r2, #0x00]
	b _081150F2
_081150D4: .4byte 0x02000080
_081150D8: .4byte 0x04000008
_081150DC: .4byte 0x0300034C
_081150E0:
	ldr r2, _081151E0 @ =0x0300034C
	ldrb r0, [r3, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	adds r1, r5, #0x0
	lsls r1, r0
	ldrh r0, [r2, #0x02]
	orrs r1, r0
	strh r1, [r2, #0x02]
_081150F2:
	ldr r1, [r7, #0x2C]
	lsls r2, r6, #0x03
	subs r0, r2, r6
	lsls r4, r0, #0x02
	adds r3, r4, r1
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1D
	movs r1, #0x06
	ands r1, r0
	adds r5, r2, #0x0
	cmp r1, #0x00
	beq _08115124
	ldr r0, [r3, #0x14]
	cmp r0, #0x00
	beq _08115116
	bl __builtin_vec_delete
_08115116:
	ldr r0, [r7, #0x2C]
	adds r0, r4, r0
	ldr r0, [r0, #0x10]
	cmp r0, #0x00
	beq _08115124
	bl __builtin_vec_delete
_08115124:
	ldr r0, [r7, #0x2C]
	subs r1, r5, r6
	lsls r6, r1, #0x02
	adds r0, r6, r0
	ldr r0, [r0, #0x0C]
	cmp r0, #0x00
	beq _08115136
	bl __builtin_vec_delete
_08115136:
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x00]
	movs r0, #0x39
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x01]
	movs r3, #0x10
	negs r3, r3
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x01]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x01]
	movs r4, #0x0F
	adds r0, r4, #0x0
	ands r0, r2
	strb r0, [r1, #0x01]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x02]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x02]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	movs r5, #0x00
	strb r5, [r0, #0x03]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x04]
	adds r0, r3, #0x0
	ands r0, r2
	strb r0, [r1, #0x04]
	ldr r1, [r7, #0x2C]
	adds r1, r6, r1
	ldrb r2, [r1, #0x04]
	adds r0, r4, #0x0
	ands r0, r2
	strb r0, [r1, #0x04]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	strb r5, [r0, #0x05]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	movs r1, #0x00
	strh r5, [r0, #0x06]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	strh r5, [r0, #0x08]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	strb r1, [r0, #0x18]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	ldrb r1, [r0, #0x19]
	ands r3, r1
	strb r3, [r0, #0x19]
	ldr r0, [r7, #0x2C]
	adds r0, r6, r0
	ldrb r1, [r0, #0x19]
	ands r4, r1
	strb r4, [r0, #0x19]
	movs r0, #0x01
_081151DA:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_081151E0: .4byte 0x0300034C
	thumb_func_start sub_81151E4
sub_81151E4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r5, r0, #0x0
	ldr r0, [sp, #0x02C]
	ldr r4, [sp, #0x030]
	lsls r1, r1, #0x18
	lsrs r6, r1, #0x18
	lsls r2, r2, #0x10
	lsrs r7, r2, #0x10
	lsls r3, r3, #0x10
	mov r12, r3
	lsrs r3, r3, #0x10
	mov r10, r3
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r9, r0
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	mov r8, r4
	ldrh r2, [r5, #0x34]
	cmp r2, #0x00
	bne _081152DC
	adds r0, r5, #0x0
	adds r0, #0x32
	strb r6, [r0, #0x00]
	adds r4, r0, #0x0
	mov r0, r8
	cmp r0, #0x00
	bne _0811522E
	movs r1, #0x01
	adds r0, r6, #0x0
	orrs r0, r1
	strb r0, [r4, #0x00]
_0811522E:
	mov r1, r9
	cmp r1, #0x00
	bne _0811523C
	ldrb r0, [r4, #0x00]
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r4, #0x00]
_0811523C:
	adds r0, r5, #0x0
	adds r0, #0x44
	strh r2, [r0, #0x00]
	strh r7, [r5, #0x30]
	strh r3, [r5, #0x34]
	mov r1, r12
	lsrs r0, r1, #0x14
	adds r1, r5, #0x0
	adds r1, #0x46
	strh r0, [r1, #0x00]
	ldrb r1, [r4, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _0811526A
	adds r1, r5, #0x0
	adds r1, #0x48
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x4A
	strh r2, [r0, #0x00]
	b _0811527A
_0811526A:
	adds r1, r5, #0x0
	adds r1, #0x48
	movs r0, #0xFF
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x4A
	mov r1, r10
	strh r1, [r0, #0x00]
_0811527A:
	mov r0, r9
	strh r0, [r5, #0x36]
	mov r1, r8
	strh r1, [r5, #0x38]
	ldr r0, [sp, #0x034]
	str r0, [r5, #0x3C]
	ldr r0, [sp, #0x038]
	str r0, [r5, #0x40]
	ldr r6, _081152EC @ =0x02000080
	ldr r1, [r5, #0x1C]
	ldr r2, _081152F0 @ =0x04000100
	adds r0, r6, #0x0
	bl CpuSet
	ldrb r1, [r4, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _081152DC
	ldrh r0, [r5, #0x36]
	str r0, [sp, #0x000]
	str r7, [sp, #0x004]
	movs r4, #0x01
	str r4, [sp, #0x008]
	adds r0, r5, #0x0
	movs r1, #0x00
	adds r2, r6, #0x0
	movs r3, #0x00
	bl sub_8116488
	ldr r2, _081152F4 @ =0x02000280
	ldrh r0, [r5, #0x38]
	str r0, [sp, #0x000]
	str r7, [sp, #0x004]
	str r4, [sp, #0x008]
	adds r0, r5, #0x0
	movs r1, #0x00
	movs r3, #0x00
	bl sub_8116488
	ldr r2, _081152F8 @ =0x0300034C
	ldrh r0, [r2, #0x02]
	ldrh r1, [r5, #0x36]
	orrs r0, r1
	strh r0, [r2, #0x02]
	ldrh r0, [r2, #0x00]
	ldrh r1, [r5, #0x38]
	orrs r0, r1
	strh r0, [r2, #0x00]
_081152DC:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081152EC: .4byte 0x02000080
_081152F0: .4byte 0x04000100
_081152F4: .4byte 0x02000280
_081152F8: .4byte 0x0300034C
	thumb_func_start sub_81152FC
sub_81152FC:
	push {r4, r5, lr}
	lsls r1, r1, #0x10
	lsrs r4, r1, #0x10
	lsrs r1, r1, #0x1C
	subs r1, #0x01
	lsls r1, r1, #0x10
	lsrs r0, r1, #0x10
	cmp r0, #0x0A
	bhi _081153BE
	lsls r0, r0, #0x02
	ldr r1, _08115318 @ =0x0811531C
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_08115318: .4byte 0x0811531C
	.byte 0x90, 0x53, 0x11, 0x08, 0x54, 0x53, 0x11, 0x08, 0x6C, 0x53, 0x11, 0x08, 0x48, 0x53, 0x11, 0x08
	.byte 0xA8, 0x53, 0x11, 0x08, 0xBE, 0x53, 0x11, 0x08, 0xBE, 0x53, 0x11, 0x08, 0x78, 0x53, 0x11, 0x08
	.byte 0x84, 0x53, 0x11, 0x08, 0x9C, 0x53, 0x11, 0x08, 0x60, 0x53, 0x11, 0x08, 0x01, 0x48, 0x30, 0x23
	.byte 0x39, 0xE0, 0x00, 0x00, 0x0C, 0x91, 0x3C, 0x08, 0x01, 0x48, 0x1A, 0x23, 0x01, 0x25, 0x33, 0xE0
	.byte 0xF4, 0x96, 0x3C, 0x08, 0x01, 0x48, 0x01, 0x23, 0x09, 0x25, 0x2D, 0xE0, 0x84, 0x97, 0x3C, 0x08
	.byte 0x01, 0x48, 0x09, 0x23, 0x02, 0x25, 0x27, 0xE0, 0x78, 0x99, 0x3C, 0x08, 0x01, 0x48, 0x0B, 0x23
	.byte 0x07, 0x25, 0x21, 0xE0, 0x90, 0x9E, 0x3C, 0x08, 0x01, 0x48, 0x01, 0x23, 0x08, 0x25, 0x1B, 0xE0
	.byte 0x14, 0x9F, 0x3C, 0x08, 0x01, 0x48, 0x01, 0x23, 0x03, 0x25, 0x15, 0xE0, 0xB4, 0x99, 0x3C, 0x08
	.byte 0x01, 0x48, 0x02, 0x23, 0x0A, 0x25, 0x0F, 0xE0, 0xB4, 0x9F, 0x3C, 0x08, 0x01, 0x48, 0x01, 0x23
	.byte 0x06, 0x25, 0x09, 0xE0, 0x44, 0x9D, 0x3C, 0x08
_081153B4:
	lsls r0, r5, #0x0C
	orrs r0, r2
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	b _08115434
_081153BE:
	movs r0, #0x00
	movs r3, #0x00
	movs r5, #0x00
	movs r2, #0x00
	cmp r2, r3
	bge _08115432
	adds r1, r0, #0x0
	movs r0, #0x03
	ands r0, r3
	cmp r3, #0x00
	ble _081153F8
	cmp r0, #0x00
	beq _08115404
	cmp r0, #0x01
	ble _081153F8
	cmp r0, #0x02
	ble _081153EC
	ldr r0, [r1, #0x00]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r1, #0x04
	movs r2, #0x01
_081153EC:
	ldr r0, [r1, #0x00]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r1, #0x04
	adds r2, #0x01
_081153F8:
	ldr r0, [r1, #0x00]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r1, #0x04
	b _0811542C
_08115404:
	ldr r0, [r1, #0x00]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r2, #0x01
	ldr r0, [r1, #0x04]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r2, #0x01
	ldr r0, [r1, #0x08]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r2, #0x01
	ldr r0, [r1, #0x0C]
	ldrh r0, [r0, #0x0A]
	cmp r0, r4
	beq _081153B4
	adds r1, #0x10
_0811542C:
	adds r2, #0x01
	cmp r2, r3
	blt _08115404
_08115432:
	ldr r0, _0811543C @ =0x0000FFFF
_08115434:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0811543C: .4byte 0x0000FFFF
	thumb_func_start panm_update
panm_update: @ 08115440
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	movs r0, #0x00
	mov r10, r0
	ldr r5, [r7, #0x2C]
	ldrh r0, [r7, #0x34]
	cmp r0, #0x00
	bne _08115464
	ldr r0, [r7, #0x28]
	cmp r0, #0x00
	bne _08115464
	bl _08116476
_08115464:
	movs r1, #0x00
	str r1, [sp, #0x010]
	adds r0, r7, #0x0
	adds r0, #0x24
	str r0, [sp, #0x014]
	ldrb r2, [r0, #0x00]
	cmp r1, r2
	blt _08115478
	bl _08116252
_08115478:
	movs r0, #0x18
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bne _08115484
	bl _0811623E
_08115484:
	ldrb r1, [r5, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x01
	beq _08115492
	bl _0811623E
_08115492:
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1F
	lsls r1, r1, #0x08
	ldrb r0, [r5, #0x01]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x18
	adds r1, r1, r0
	adds r2, r7, #0x0
	adds r2, #0x4C
	strh r1, [r2, #0x00]
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1D
	mov r8, r2
	cmp r0, #0x05
	bls _081154B6
	bl _081161FE
_081154B6:
	lsls r0, r0, #0x02
	ldr r1, _081154C0 @ =0x081154C4
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_081154C0: .4byte 0x081154C4
	.byte 0xDC, 0x54, 0x11, 0x08, 0xA4, 0x55, 0x11, 0x08, 0xD4, 0x56, 0x11, 0x08, 0xD4, 0x56, 0x11, 0x08
	.byte 0x9C, 0x5B, 0x11, 0x08, 0x9C, 0x5B, 0x11, 0x08, 0x29, 0x89, 0x09, 0x48, 0x81, 0x42, 0x63, 0xD0
	.byte 0x68, 0x79, 0x00, 0x28, 0x0E, 0xD0, 0x2A, 0x79, 0x10, 0x07, 0x00, 0x0F, 0x81, 0x42, 0x04, 0xD0
	.byte 0x29, 0x89, 0x10, 0x09, 0x01, 0x38, 0x81, 0x42, 0x04, 0xD1, 0x03, 0xA9, 0x68, 0x79, 0x03, 0xE0
	.byte 0xFF, 0xFF, 0x00, 0x00, 0x03, 0xA9, 0xE8, 0x78, 0x08, 0x80, 0x20, 0x4A, 0x20, 0x49, 0x21, 0x48
	.byte 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x03, 0xA9, 0x09, 0x88, 0xC5, 0xF0, 0xA6, 0xFA
	.byte 0x06, 0x1C, 0x00, 0x2E, 0x01, 0xD0, 0x00, 0xF0, 0x68, 0xFE, 0x43, 0x46, 0x19, 0x88, 0x49, 0x00
	.byte 0xF8, 0x69, 0x40, 0x18, 0xE9, 0x68, 0x6A, 0x78, 0x12, 0x09, 0xAB, 0x78, 0x1B, 0x07, 0x1B, 0x0F
	.byte 0x10, 0x24, 0x00, 0x94, 0x2C, 0x89, 0x01, 0x94, 0xBC, 0x6D, 0xC5, 0xF0, 0x93, 0xFA, 0x28, 0x89
	.byte 0x01, 0x30, 0x28, 0x81, 0xA9, 0x78, 0x09, 0x07, 0x09, 0x0F, 0x00, 0x04, 0x00, 0x0C, 0x81, 0x42
	.byte 0x02, 0xD2, 0x68, 0x78, 0x00, 0x09, 0x28, 0x81, 0xEE, 0x80, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00
	.byte 0xF8, 0x69, 0x40, 0x18, 0x08, 0x4A, 0x89, 0x18, 0x08, 0x4A, 0xC5, 0xF0, 0x8D, 0xF8, 0x29, 0x78
	.byte 0x04, 0x20, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD0, 0x82, 0xE0, 0x93, 0xE0, 0x38, 0x10, 0x00, 0x03
	.byte 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x80, 0x00, 0x00, 0x02, 0x08, 0x00, 0x00, 0x04
	.byte 0x29, 0x89, 0x04, 0x48, 0x81, 0x42, 0x07, 0xD1, 0x68, 0x78, 0x00, 0x09, 0x01, 0x30, 0x28, 0x81
	.byte 0x00, 0xF0, 0x23, 0xFE, 0xFF, 0xFF, 0x00, 0x00, 0x68, 0x79, 0x00, 0x28, 0x0C, 0xD0, 0x2A, 0x79
	.byte 0x10, 0x07, 0x00, 0x0F, 0x81, 0x42, 0x04, 0xD0, 0x29, 0x89, 0x10, 0x09, 0x01, 0x38, 0x81, 0x42
	.byte 0x02, 0xD1, 0x03, 0xA9, 0x68, 0x79, 0x01, 0xE0, 0x03, 0xA9, 0xE8, 0x78, 0x08, 0x80, 0x16, 0x4A
	.byte 0x16, 0x49, 0x17, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x03, 0xA9, 0x09, 0x88
	.byte 0xC5, 0xF0, 0x3C, 0xFA, 0x00, 0x28, 0x01, 0xD0, 0x00, 0xF0, 0xFF, 0xFD, 0x43, 0x46, 0x19, 0x88
	.byte 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0xE9, 0x68, 0x6A, 0x78, 0x12, 0x09, 0xAB, 0x78, 0x1B, 0x07
	.byte 0x1B, 0x0F, 0x10, 0x24, 0x00, 0x94, 0x2C, 0x89, 0x01, 0x94, 0xBC, 0x6D, 0xC5, 0xF0, 0x2A, 0xFA
	.byte 0x18, 0x21, 0x69, 0x56, 0x01, 0x20, 0x40, 0x42, 0x81, 0x42, 0x0B, 0xD1, 0x28, 0x89, 0x03, 0x1C
	.byte 0x00, 0x2B, 0x07, 0xD1, 0x01, 0x20, 0x15, 0xE0, 0x38, 0x10, 0x00, 0x03, 0x50, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0x2C, 0x7E, 0x18, 0x20, 0x28, 0x56, 0x2B, 0x89, 0x01, 0x28, 0x0A, 0xD1
	.byte 0x2A, 0x89, 0xA9, 0x78, 0x09, 0x07, 0x09, 0x0F, 0x68, 0x78, 0x00, 0x09, 0x09, 0x1A, 0x8A, 0x42
	.byte 0x01, 0xD1, 0xFF, 0x20, 0x28, 0x76, 0x18, 0x20, 0x28, 0x56, 0x18, 0x18, 0x00, 0x21, 0x28, 0x81
	.byte 0xE9, 0x80, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x0A, 0x4A, 0x89, 0x18
	.byte 0x0A, 0x4A, 0xC5, 0xF0, 0x09, 0xF8, 0x29, 0x78, 0x04, 0x20, 0x08, 0x40, 0x00, 0x28, 0x11, 0xD0
	.byte 0x07, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40, 0x10, 0x88, 0x01, 0x43
	.byte 0x11, 0x80, 0x00, 0xF0, 0xAA, 0xFD, 0x00, 0x00, 0x80, 0x00, 0x00, 0x02, 0x08, 0x00, 0x00, 0x04
	.byte 0x4C, 0x03, 0x00, 0x03, 0x05, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40
	.byte 0x50, 0x88, 0x01, 0x43, 0x51, 0x80, 0x00, 0xF0, 0x98, 0xFD, 0x00, 0x00, 0x4C, 0x03, 0x00, 0x03
	.byte 0x20, 0x4A, 0x21, 0x49, 0x21, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0xE9, 0x78
	.byte 0xC5, 0xF0, 0xC4, 0xF9, 0x00, 0x28, 0x00, 0xD0, 0x06, 0xE1, 0x68, 0x79, 0x00, 0x28, 0x1F, 0xD0
	.byte 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0A, 0xD0, 0x03, 0xAB, 0x42, 0x46, 0x10, 0x88
	.byte 0x09, 0x07, 0xFA, 0x69, 0xC9, 0x0E, 0x40, 0x00, 0x80, 0x18, 0x09, 0x18, 0x08, 0x88, 0x18, 0x80
	.byte 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0A, 0xD0, 0x03, 0xAB, 0x42, 0x46, 0x10, 0x88
	.byte 0x09, 0x09, 0xFA, 0x69, 0x49, 0x00, 0x40, 0x00, 0x80, 0x18, 0x09, 0x18, 0x08, 0x88, 0x58, 0x80
	.byte 0x08, 0x4A, 0x0B, 0x49, 0x09, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0xE9, 0x78
	.byte 0xC5, 0xF0, 0x94, 0xF9, 0x01, 0x28, 0x12, 0xD0, 0x01, 0x28, 0x0B, 0xDC, 0x00, 0x28, 0x2D, 0xD0
	.byte 0x37, 0xE0, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x2C, 0x83, 0x19, 0x08, 0x02, 0x28, 0x06, 0xD0, 0x03, 0x28, 0x1F, 0xD0, 0x29, 0xE0, 0x28, 0x69
	.byte 0x43, 0x46, 0x1A, 0x88, 0x05, 0xE0, 0x6B, 0x69, 0x00, 0x2B, 0x0B, 0xD1, 0xE8, 0x68, 0x41, 0x46
	.byte 0x0A, 0x88, 0x52, 0x00, 0xF9, 0x69, 0x89, 0x18, 0x01, 0x4A, 0xC4, 0xF0, 0x85, 0xFF, 0x18, 0xE0
	.byte 0x08, 0x00, 0x00, 0x04, 0x42, 0x46, 0x10, 0x88, 0x40, 0x00, 0xF9, 0x69, 0x09, 0x18, 0x02, 0x4A
	.byte 0x18, 0x1C, 0xC4, 0xF0, 0x79, 0xFF, 0x0C, 0xE0, 0x08, 0x00, 0x00, 0x04, 0xE8, 0x68, 0x43, 0x46
	.byte 0x1A, 0x88, 0x52, 0x00, 0xF9, 0x69, 0x89, 0x18, 0x1F, 0x4A, 0xC4, 0xF0, 0x6D, 0xFF, 0x00, 0x20
	.byte 0xE8, 0x80, 0x68, 0x79, 0xFA, 0x69, 0x00, 0x28, 0x1D, 0xD0, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40
	.byte 0x00, 0x28, 0x09, 0xD0, 0x43, 0x46, 0x18, 0x88, 0x09, 0x07, 0xC9, 0x0E, 0x40, 0x00, 0x80, 0x18
	.byte 0x09, 0x18, 0x03, 0xA8, 0x00, 0x88, 0x08, 0x80, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x09, 0xD0, 0x43, 0x46, 0x18, 0x88, 0x09, 0x09, 0x49, 0x00, 0x40, 0x00, 0x80, 0x18, 0x09, 0x18
	.byte 0x03, 0xA8, 0x40, 0x88, 0x08, 0x80, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0x50, 0x18, 0x0B, 0x4A
	.byte 0x89, 0x18, 0x09, 0x4A, 0xC4, 0xF0, 0x40, 0xFF, 0x29, 0x78, 0x04, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x10, 0xD0, 0x07, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40, 0x10, 0x88
	.byte 0x01, 0x43, 0x11, 0x80, 0x0F, 0xE0, 0x00, 0x00, 0x08, 0x00, 0x00, 0x04, 0x80, 0x00, 0x00, 0x02
	.byte 0x4C, 0x03, 0x00, 0x03, 0x13, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40
	.byte 0x50, 0x88, 0x01, 0x43, 0x51, 0x80, 0x10, 0x4E, 0x10, 0x49, 0x11, 0x48, 0x0C, 0x1A, 0x32, 0x68
	.byte 0x12, 0x19, 0xE8, 0x88, 0xE9, 0x78, 0xC5, 0xF0, 0x01, 0xF9, 0x01, 0x28, 0x21, 0xD1, 0x29, 0x78
	.byte 0x38, 0x20, 0x08, 0x40, 0x18, 0x28, 0x3F, 0xD1, 0x68, 0x69, 0x00, 0x28, 0x3C, 0xD1, 0x68, 0x79
	.byte 0x00, 0x28, 0x13, 0xD0, 0x29, 0x89, 0x07, 0x48, 0x81, 0x42, 0x35, 0xD0, 0x06, 0x48, 0xE8, 0x80
	.byte 0x32, 0xE0, 0x00, 0x00, 0x4C, 0x03, 0x00, 0x03, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0xFF, 0xFF, 0x00, 0x00, 0xFF, 0x0F, 0x00, 0x00, 0x01, 0x23, 0x9A, 0x46
	.byte 0x22, 0xE0, 0x32, 0x68, 0x12, 0x19, 0xE8, 0x88, 0xE9, 0x78, 0xC5, 0xF0, 0xD7, 0xF8, 0x02, 0x28
	.byte 0x1A, 0xD1, 0x68, 0x69, 0x00, 0x28, 0x01, 0xD1, 0xE8, 0x80, 0x15, 0xE0, 0x29, 0x78, 0x38, 0x20
	.byte 0x08, 0x40, 0x18, 0x28, 0x10, 0xD1, 0x68, 0x79, 0x00, 0x28, 0x0B, 0xD0, 0x28, 0x89, 0x04, 0x4A
	.byte 0x90, 0x42, 0x07, 0xD0, 0xE9, 0x88, 0x10, 0x1C, 0x08, 0x43, 0xE8, 0x80, 0x04, 0xE0, 0x00, 0x00
	.byte 0xFF, 0xFF, 0x00, 0x00, 0x01, 0x20, 0x82, 0x46, 0x68, 0x79, 0x00, 0x28, 0x01, 0xD1, 0x00, 0xF0
	.byte 0x7C, 0xFC, 0x0F, 0x4E, 0x0F, 0x48, 0x10, 0x4C, 0x00, 0x1B, 0x32, 0x68, 0x12, 0x18, 0x28, 0x89
	.byte 0x69, 0x79, 0xC5, 0xF0, 0xAB, 0xF8, 0x00, 0x28, 0x01, 0xD0, 0x00, 0xF0, 0x6E, 0xFC, 0x0B, 0x48
	.byte 0x00, 0x1B, 0x32, 0x68, 0x12, 0x18, 0x28, 0x89, 0x69, 0x79, 0xC5, 0xF0, 0x9F, 0xF8, 0x01, 0x28
	.byte 0x13, 0xD0, 0x01, 0x28, 0x0C, 0xDC, 0x00, 0x28, 0x00, 0xD1, 0x81, 0xE0, 0xA7, 0xE0, 0x00, 0x00
	.byte 0x38, 0x10, 0x00, 0x03, 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x2C, 0x83, 0x19, 0x08
	.byte 0x02, 0x28, 0x28, 0xD0, 0x03, 0x28, 0x73, 0xD0, 0x99, 0xE0, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40
	.byte 0x00, 0x28, 0x0C, 0xD0, 0x42, 0x46, 0x10, 0x88, 0x09, 0x07, 0xFB, 0x69, 0xCA, 0x0E, 0x40, 0x00
	.byte 0xC0, 0x18, 0x12, 0x18, 0x28, 0x69, 0xC9, 0x0E, 0x09, 0x18, 0x08, 0x88, 0x10, 0x80, 0x2A, 0x79
	.byte 0xF0, 0x20, 0x10, 0x40, 0x00, 0x28, 0x00, 0xD1, 0x81, 0xE0, 0x43, 0x46, 0x19, 0x88, 0x10, 0x06
	.byte 0x02, 0x0F, 0xFB, 0x69, 0x52, 0x00, 0x49, 0x00, 0xC9, 0x18, 0x52, 0x18, 0x00, 0x0F, 0x29, 0x69
	.byte 0x40, 0x00, 0x40, 0x18, 0x49, 0xE0, 0x6C, 0x69, 0x00, 0x2C, 0x24, 0xD1, 0x29, 0x79, 0x0F, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x0C, 0xD0, 0x42, 0x46, 0x10, 0x88, 0x09, 0x07, 0xFB, 0x69, 0xCA, 0x0E
	.byte 0x40, 0x00, 0xC0, 0x18, 0x12, 0x18, 0xE8, 0x68, 0xC9, 0x0E, 0x09, 0x18, 0x08, 0x88, 0x10, 0x80
	.byte 0x2A, 0x79, 0xF0, 0x20, 0x10, 0x40, 0x00, 0x28, 0x59, 0xD0, 0x43, 0x46, 0x19, 0x88, 0x10, 0x06
	.byte 0x02, 0x0F, 0xFB, 0x69, 0x52, 0x00, 0x49, 0x00, 0xC9, 0x18, 0x52, 0x18, 0x00, 0x0F, 0xE9, 0x68
	.byte 0x40, 0x00, 0x40, 0x18, 0x21, 0xE0, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0B, 0xD0
	.byte 0x42, 0x46, 0x10, 0x88, 0x09, 0x07, 0xFB, 0x69, 0xCA, 0x0E, 0x40, 0x00, 0xC0, 0x18, 0x12, 0x18
	.byte 0xC9, 0x0E, 0x09, 0x19, 0x08, 0x88, 0x10, 0x80, 0x2A, 0x79, 0xF0, 0x20, 0x10, 0x40, 0x00, 0x28
	.byte 0x35, 0xD0, 0x43, 0x46, 0x19, 0x88, 0x10, 0x06, 0x02, 0x0F, 0xFB, 0x69, 0x52, 0x00, 0x49, 0x00
	.byte 0xC9, 0x18, 0x52, 0x18, 0x00, 0x0F, 0x40, 0x00, 0x00, 0x19, 0x00, 0x88, 0x10, 0x80, 0x26, 0xE0
	.byte 0x29, 0x79, 0x0F, 0x26, 0x30, 0x1C, 0x08, 0x40, 0x00, 0x28, 0x1E, 0xD0, 0x42, 0x46, 0x10, 0x88
	.byte 0x09, 0x07, 0xFC, 0x69, 0xCA, 0x0E, 0x40, 0x00, 0x00, 0x19, 0x12, 0x18, 0xEB, 0x68, 0xC9, 0x0E
	.byte 0xC9, 0x18, 0x08, 0x88, 0x10, 0x80, 0x2A, 0x79, 0x30, 0x1C, 0x10, 0x40, 0x00, 0x28, 0x0C, 0xD0
	.byte 0x40, 0x46, 0x01, 0x88, 0x10, 0x06, 0x02, 0x0F, 0x52, 0x00, 0x49, 0x00, 0x09, 0x19, 0x52, 0x18
	.byte 0x00, 0x0F, 0x40, 0x00, 0xC0, 0x18, 0x00, 0x88, 0x10, 0x80, 0x00, 0x20, 0x28, 0x81, 0x29, 0x79
	.byte 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0D, 0xD0, 0x42, 0x46, 0x10, 0x88, 0x09, 0x07, 0x40, 0x00
	.byte 0xCA, 0x0E, 0x82, 0x18, 0x15, 0x4B, 0xD2, 0x18, 0xFB, 0x69, 0xC9, 0x0E, 0xC0, 0x18, 0x09, 0x18
	.byte 0x08, 0x88, 0x10, 0x80, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0F, 0xD0, 0x40, 0x46
	.byte 0x03, 0x88, 0x08, 0x06, 0x01, 0x0F, 0x5B, 0x00, 0x49, 0x00, 0x59, 0x18, 0x0B, 0x4A, 0x89, 0x18
	.byte 0x00, 0x0F, 0xFA, 0x69, 0x40, 0x00, 0x9B, 0x18, 0xC0, 0x18, 0x00, 0x88, 0x08, 0x80, 0x29, 0x78
	.byte 0x04, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0D, 0xD0, 0x05, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F
	.byte 0x01, 0x21, 0x81, 0x40, 0x10, 0x88, 0x01, 0x43, 0x11, 0x80, 0x0C, 0xE0, 0x80, 0x00, 0x00, 0x02
	.byte 0x4C, 0x03, 0x00, 0x03, 0x12, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40
	.byte 0x50, 0x88, 0x01, 0x43, 0x51, 0x80, 0x0F, 0x4E, 0x0F, 0x49, 0x10, 0x48, 0x0C, 0x1A, 0x32, 0x68
	.byte 0x12, 0x19, 0x28, 0x89, 0x69, 0x79, 0xC4, 0xF0, 0xA1, 0xFF, 0x01, 0x28, 0x1F, 0xD1, 0x29, 0x78
	.byte 0x38, 0x20, 0x08, 0x40, 0x18, 0x28, 0x00, 0xD0, 0x5F, 0xE3, 0x68, 0x69, 0x00, 0x28, 0x00, 0xD0
	.byte 0x5B, 0xE3, 0xE9, 0x88, 0x06, 0x48, 0x81, 0x42, 0x0E, 0xD0, 0x06, 0x48, 0x28, 0x81, 0x54, 0xE3
	.byte 0x4C, 0x03, 0x00, 0x03, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0xFF, 0xFF, 0x00, 0x00, 0xFF, 0x0F, 0x00, 0x00, 0x01, 0x23, 0x9A, 0x46, 0x45, 0xE3, 0x32, 0x68
	.byte 0x12, 0x19, 0x28, 0x89, 0x69, 0x79, 0xC4, 0xF0, 0x79, 0xFF, 0x02, 0x28, 0x00, 0xD0, 0x3C, 0xE3
	.byte 0x68, 0x69, 0x00, 0x28, 0x01, 0xD1, 0x28, 0x81, 0x37, 0xE3, 0x29, 0x78, 0x38, 0x20, 0x08, 0x40
	.byte 0x18, 0x28, 0x00, 0xD0, 0x31, 0xE3, 0x03, 0xE3, 0x1D, 0x4A, 0x1E, 0x49, 0x1E, 0x48, 0x09, 0x1A
	.byte 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x40, 0x01, 0xE9, 0x78, 0xC4, 0xF0, 0x5F, 0xFF, 0x00, 0x28
	.byte 0x00, 0xD0, 0x3F, 0xE1, 0x68, 0x79, 0x00, 0x28, 0x1F, 0xD0, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40
	.byte 0x00, 0x28, 0x0A, 0xD0, 0x03, 0xAB, 0x42, 0x46, 0x10, 0x88, 0x09, 0x07, 0xFA, 0x69, 0xC9, 0x0E
	.byte 0x40, 0x00, 0x80, 0x18, 0x09, 0x18, 0x08, 0x88, 0x18, 0x80, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40
	.byte 0x00, 0x28, 0x0A, 0xD0, 0x03, 0xAB, 0x42, 0x46, 0x10, 0x88, 0x09, 0x09, 0xFA, 0x69, 0x49, 0x00
	.byte 0x40, 0x00, 0x80, 0x18, 0x09, 0x18, 0x08, 0x88, 0x58, 0x80, 0x68, 0x7E, 0x00, 0x07, 0x00, 0x0F
	.byte 0x01, 0x28, 0x2B, 0xD0, 0x01, 0x28, 0x09, 0xDC, 0x00, 0x28, 0x0C, 0xD0, 0x78, 0xE0, 0x00, 0x00
	.byte 0x38, 0x10, 0x00, 0x03, 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x02, 0x28, 0x37, 0xD0
	.byte 0x03, 0x28, 0x55, 0xD0, 0x6C, 0xE0, 0x0A, 0x4A, 0x0A, 0x49, 0x0B, 0x48, 0x09, 0x1A, 0x12, 0x68
	.byte 0x52, 0x18, 0xE8, 0x88, 0x40, 0x01, 0xE9, 0x78, 0xC4, 0xF0, 0x18, 0xFF, 0x03, 0x1C, 0x40, 0x46
	.byte 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0xE9, 0x68, 0x2A, 0x69, 0x33, 0xE0, 0x00, 0x00
	.byte 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x09, 0x4A, 0x0A, 0x49
	.byte 0x0A, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x40, 0x01, 0xE9, 0x78, 0xC4, 0xF0
	.byte 0xFD, 0xFE, 0x03, 0x1C, 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x29, 0x69
	.byte 0x6A, 0x69, 0x18, 0xE0, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x0C, 0x4A, 0x0D, 0x49, 0x0D, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x40, 0x01
	.byte 0xE9, 0x78, 0xC4, 0xF0, 0xE3, 0xFE, 0x03, 0x1C, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69
	.byte 0x40, 0x18, 0x69, 0x69, 0xEA, 0x68, 0x00, 0x93, 0x3C, 0x6D, 0x10, 0x23, 0xC4, 0xF0, 0xDA, 0xFE
	.byte 0x1E, 0xE0, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x28, 0x4A, 0x29, 0x49, 0x29, 0x48, 0x09, 0x1A, 0x12, 0x68, 0x52, 0x18, 0xE8, 0x88, 0x40, 0x01
	.byte 0xE9, 0x78, 0xC4, 0xF0, 0xC3, 0xFE, 0x03, 0x1C, 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69
	.byte 0x40, 0x18, 0x29, 0x69, 0xEA, 0x68, 0x00, 0x93, 0x3C, 0x6D, 0x10, 0x23, 0xC4, 0xF0, 0xBA, 0xFE
	.byte 0x68, 0x79, 0xFA, 0x69, 0x00, 0x28, 0x1D, 0xD0, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x09, 0xD0, 0x43, 0x46, 0x18, 0x88, 0x09, 0x07, 0xC9, 0x0E, 0x40, 0x00, 0x80, 0x18, 0x09, 0x18
	.byte 0x03, 0xA8, 0x00, 0x88, 0x08, 0x80, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x09, 0xD0
	.byte 0x43, 0x46, 0x18, 0x88, 0x09, 0x09, 0x49, 0x00, 0x40, 0x00, 0x80, 0x18, 0x09, 0x18, 0x03, 0xA8
	.byte 0x40, 0x88, 0x08, 0x80, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0x50, 0x18, 0x0C, 0x4A, 0x89, 0x18
	.byte 0x0C, 0x4A, 0xC4, 0xF0, 0xA1, 0xFC, 0x29, 0x78, 0x04, 0x20, 0x08, 0x40, 0x00, 0x28, 0x15, 0xD0
	.byte 0x09, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40, 0x10, 0x88, 0x01, 0x43
	.byte 0x11, 0x80, 0x14, 0xE0, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x80, 0x00, 0x00, 0x02, 0x08, 0x00, 0x00, 0x04, 0x4C, 0x03, 0x00, 0x03, 0x16, 0x4A, 0x68, 0x78
	.byte 0x00, 0x07, 0x00, 0x0F, 0x01, 0x21, 0x81, 0x40, 0x50, 0x88, 0x01, 0x43, 0x51, 0x80, 0xE8, 0x78
	.byte 0xEB, 0x88, 0x98, 0x42, 0x46, 0xD8, 0x00, 0x20, 0xE8, 0x80, 0x29, 0x78, 0x38, 0x20, 0x08, 0x40
	.byte 0x28, 0x28, 0x22, 0xD1, 0x68, 0x69, 0x00, 0x28, 0x0C, 0xD0, 0x6A, 0x7E, 0x11, 0x07, 0x09, 0x0F
	.byte 0x01, 0x31, 0x0F, 0x20, 0x01, 0x40, 0x10, 0x20, 0x40, 0x42, 0x10, 0x40, 0x08, 0x43, 0x68, 0x76
	.byte 0x01, 0x29, 0x2F, 0xD9, 0x28, 0x89, 0x05, 0x4A, 0x90, 0x42, 0x02, 0xD0, 0x68, 0x79, 0x00, 0x28
	.byte 0x06, 0xD1, 0x01, 0x20, 0x82, 0x46, 0x25, 0xE0, 0x4C, 0x03, 0x00, 0x03, 0xFF, 0xFF, 0x00, 0x00
	.byte 0xE9, 0x88, 0x10, 0x1C, 0x08, 0x43, 0xE8, 0x80, 0x1C, 0xE0, 0x68, 0x69, 0x00, 0x28, 0x09, 0xD1
	.byte 0x6A, 0x7E, 0x10, 0x07, 0x00, 0x0F, 0x03, 0x21, 0x41, 0x40, 0x10, 0x20, 0x40, 0x42, 0x10, 0x40
	.byte 0x08, 0x43, 0x0E, 0xE0, 0x6A, 0x7E, 0x11, 0x07, 0x09, 0x0F, 0x01, 0x31, 0x0F, 0x20, 0x01, 0x40
	.byte 0x10, 0x23, 0x5B, 0x42, 0x18, 0x1C, 0x10, 0x40, 0x08, 0x43, 0x68, 0x76, 0x02, 0x29, 0x01, 0xD9
	.byte 0x18, 0x40, 0x68, 0x76, 0x68, 0x79, 0x00, 0x28, 0x00, 0xD1, 0xDE, 0xE1, 0x0B, 0x49, 0x89, 0x46
	.byte 0x0B, 0x48, 0x0C, 0x4E, 0x80, 0x1B, 0x0A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79
	.byte 0xC4, 0xF0, 0x0C, 0xFE, 0x00, 0x28, 0x00, 0xD0, 0x87, 0xE1, 0x68, 0x7E, 0x00, 0x09, 0x01, 0x28
	.byte 0x5A, 0xD0, 0x01, 0x28, 0x08, 0xDC, 0x00, 0x28, 0x0D, 0xD0, 0x38, 0xE1, 0x38, 0x10, 0x00, 0x03
	.byte 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x02, 0x28, 0x00, 0xD1, 0x96, 0xE0, 0x03, 0x28
	.byte 0x00, 0xD1, 0xE1, 0xE0, 0x2B, 0xE1, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28, 0x1E, 0xD0
	.byte 0x20, 0x48, 0x80, 0x1B, 0x4B, 0x46, 0x1A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79
	.byte 0xC4, 0xF0, 0xE4, 0xFD, 0x04, 0x1C, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18
	.byte 0x2B, 0x79, 0x1B, 0x07, 0xD9, 0x0E, 0x40, 0x18, 0x0A, 0x1C, 0xE9, 0x68, 0x89, 0x18, 0x13, 0x1C
	.byte 0x2A, 0x69, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23, 0xC4, 0xF0, 0xD3, 0xFD, 0x29, 0x79
	.byte 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD1, 0x01, 0xE1, 0x0E, 0x48, 0x80, 0x1B, 0x49, 0x46
	.byte 0x0A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79, 0xC4, 0xF0, 0xBF, 0xFD, 0x04, 0x1C
	.byte 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x06, 0x19, 0x0F
	.byte 0x49, 0x00, 0x40, 0x18, 0x1A, 0x0F, 0x52, 0x00, 0xE9, 0x68, 0x89, 0x18, 0x1B, 0x0F, 0x5B, 0x00
	.byte 0x2A, 0x69, 0x90, 0xE0, 0x2C, 0x83, 0x19, 0x08, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x1E, 0xD0, 0x21, 0x48, 0x80, 0x1B, 0x4B, 0x46, 0x1A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01
	.byte 0x69, 0x79, 0xC4, 0xF0, 0x9B, 0xFD, 0x04, 0x1C, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69
	.byte 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x07, 0xD9, 0x0E, 0x40, 0x18, 0x0A, 0x1C, 0x29, 0x69, 0x89, 0x18
	.byte 0x13, 0x1C, 0x6A, 0x69, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23, 0xC4, 0xF0, 0x8A, 0xFD
	.byte 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD1, 0xB8, 0xE0, 0x0E, 0x48, 0x80, 0x1B
	.byte 0x49, 0x46, 0x0A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79, 0xC4, 0xF0, 0x76, 0xFD
	.byte 0x04, 0x1C, 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x06
	.byte 0x19, 0x0F, 0x49, 0x00, 0x40, 0x18, 0x1A, 0x0F, 0x52, 0x00, 0x29, 0x69, 0x89, 0x18, 0x1B, 0x0F
	.byte 0x5B, 0x00, 0x6A, 0x69, 0x47, 0xE0, 0x00, 0x00, 0x2C, 0x83, 0x19, 0x08, 0x29, 0x79, 0x0F, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x1E, 0xD0, 0x23, 0x48, 0x80, 0x1B, 0x4B, 0x46, 0x1A, 0x68, 0x12, 0x18
	.byte 0x28, 0x89, 0x40, 0x01, 0x69, 0x79, 0xC4, 0xF0, 0x51, 0xFD, 0x04, 0x1C, 0x40, 0x46, 0x01, 0x88
	.byte 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x07, 0xD9, 0x0E, 0x40, 0x18, 0x0A, 0x1C
	.byte 0x69, 0x69, 0x89, 0x18, 0x13, 0x1C, 0xEA, 0x68, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23
	.byte 0xC4, 0xF0, 0x40, 0xFD, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x6F, 0xD0, 0x11, 0x48
	.byte 0x80, 0x1B, 0x49, 0x46, 0x0A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79, 0xC4, 0xF0
	.byte 0x2D, 0xFD, 0x04, 0x1C, 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x2B, 0x79
	.byte 0x1B, 0x06, 0x19, 0x0F, 0x49, 0x00, 0x40, 0x18, 0x1A, 0x0F, 0x52, 0x00, 0x69, 0x69, 0x89, 0x18
	.byte 0x1B, 0x0F, 0x5B, 0x00, 0xEA, 0x68, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23, 0xC4, 0xF0
	.byte 0x19, 0xFD, 0x4C, 0xE0, 0x2C, 0x83, 0x19, 0x08, 0x29, 0x79, 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x1E, 0xD0, 0x3E, 0x48, 0x80, 0x1B, 0x4B, 0x46, 0x1A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01
	.byte 0x69, 0x79, 0xC4, 0xF0, 0x03, 0xFD, 0x04, 0x1C, 0x40, 0x46, 0x01, 0x88, 0x49, 0x00, 0xF8, 0x69
	.byte 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x07, 0xD9, 0x0E, 0x40, 0x18, 0x0A, 0x1C, 0x29, 0x69, 0x89, 0x18
	.byte 0x13, 0x1C, 0xEA, 0x68, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23, 0xC4, 0xF0, 0xF2, 0xFC
	.byte 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x21, 0xD0, 0x2C, 0x48, 0x80, 0x1B, 0x49, 0x46
	.byte 0x0A, 0x68, 0x12, 0x18, 0x28, 0x89, 0x40, 0x01, 0x69, 0x79, 0xC4, 0xF0, 0xDF, 0xFC, 0x04, 0x1C
	.byte 0x42, 0x46, 0x11, 0x88, 0x49, 0x00, 0xF8, 0x69, 0x40, 0x18, 0x2B, 0x79, 0x1B, 0x06, 0x19, 0x0F
	.byte 0x49, 0x00, 0x40, 0x18, 0x1A, 0x0F, 0x52, 0x00, 0x29, 0x69, 0x89, 0x18, 0x1B, 0x0F, 0x5B, 0x00
	.byte 0xEA, 0x68, 0xD2, 0x18, 0x00, 0x94, 0x3C, 0x6D, 0x01, 0x23, 0xC4, 0xF0, 0xCB, 0xFC, 0x29, 0x79
	.byte 0x0F, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0D, 0xD0, 0x43, 0x46, 0x18, 0x88, 0x09, 0x07, 0x40, 0x00
	.byte 0xCA, 0x0E, 0x82, 0x18, 0x16, 0x4B, 0xD2, 0x18, 0xFB, 0x69, 0xC9, 0x0E, 0xC0, 0x18, 0x09, 0x18
	.byte 0x08, 0x88, 0x10, 0x80, 0x29, 0x79, 0xF0, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0F, 0xD0, 0x40, 0x46
	.byte 0x03, 0x88, 0x08, 0x06, 0x01, 0x0F, 0x5B, 0x00, 0x49, 0x00, 0x59, 0x18, 0x0C, 0x4A, 0x89, 0x18
	.byte 0x00, 0x0F, 0xFA, 0x69, 0x40, 0x00, 0x9B, 0x18, 0xC0, 0x18, 0x00, 0x88, 0x08, 0x80, 0x29, 0x78
	.byte 0x04, 0x20, 0x08, 0x40, 0x00, 0x28, 0x0F, 0xD0, 0x06, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F
	.byte 0x01, 0x21, 0x81, 0x40, 0x10, 0x88, 0x01, 0x43, 0x11, 0x80, 0x0E, 0xE0, 0x2C, 0x83, 0x19, 0x08
	.byte 0x80, 0x00, 0x00, 0x02, 0x4C, 0x03, 0x00, 0x03, 0x15, 0x4A, 0x68, 0x78, 0x00, 0x07, 0x00, 0x0F
	.byte 0x01, 0x21, 0x81, 0x40, 0x50, 0x88, 0x01, 0x43, 0x51, 0x80, 0x68, 0x79, 0x2B, 0x89, 0x98, 0x42
	.byte 0x43, 0xD8, 0x00, 0x20, 0x28, 0x81, 0x29, 0x78, 0x38, 0x20, 0x08, 0x40, 0x28, 0x28, 0x20, 0xD1
	.byte 0x68, 0x69, 0x00, 0x28, 0x0C, 0xD0, 0x6A, 0x7E, 0x11, 0x07, 0x09, 0x0F, 0x01, 0x31, 0x0F, 0x20
	.byte 0x01, 0x40, 0x10, 0x20, 0x40, 0x42, 0x10, 0x40, 0x08, 0x43, 0x68, 0x76, 0x01, 0x29, 0x2C, 0xD9
	.byte 0xE8, 0x88, 0x04, 0x4A, 0x90, 0x42, 0x07, 0xD1, 0x01, 0x20, 0x82, 0x46, 0x25, 0xE0, 0x00, 0x00
	.byte 0x4C, 0x03, 0x00, 0x03, 0xFF, 0xFF, 0x00, 0x00, 0x29, 0x89, 0x10, 0x1C, 0x08, 0x43, 0x28, 0x81
	.byte 0x1B, 0xE0, 0x68, 0x69, 0x00, 0x28, 0x09, 0xD1, 0x6A, 0x7E, 0x11, 0x09, 0x03, 0x20, 0x41, 0x40
	.byte 0x09, 0x01, 0x0F, 0x20, 0x10, 0x40, 0x08, 0x43, 0x68, 0x76, 0x0E, 0xE0, 0x69, 0x7E, 0x08, 0x09
	.byte 0x01, 0x30, 0x02, 0x01, 0x0F, 0x23, 0x0F, 0x26, 0x34, 0x1C, 0x0C, 0x40, 0x14, 0x43, 0x6C, 0x76
	.byte 0x18, 0x40, 0x02, 0x28, 0x01, 0xD9, 0x34, 0x40, 0x6C, 0x76
_081161FE:
	.byte 0x29, 0x78, 0x38, 0x20, 0x08, 0x40, 0x00, 0x28, 0x08, 0xD0, 0x68, 0x79, 0x00, 0x28, 0x05, 0xD0
	.byte 0x29, 0x89, 0x47, 0x48, 0x81, 0x42, 0x01, 0xD0, 0x48, 0x1C, 0x28, 0x81, 0xE9, 0x88, 0x44, 0x48
	.byte 0x81, 0x42, 0x01, 0xD0, 0x48, 0x1C, 0xE8, 0x80, 0x51, 0x46, 0x00, 0x29, 0x08, 0xD0, 0x04, 0x9A
	.byte 0x11, 0x06, 0x09, 0x0E, 0x38, 0x1C, 0x00, 0x22, 0xFE, 0xF7, 0x07, 0xFF, 0x00, 0x23, 0x9A, 0x46
_0811623E:
	.byte 0x04, 0x98, 0x01, 0x30, 0x04, 0x90, 0x1C, 0x35, 0x05, 0x99, 0x09, 0x78, 0x88, 0x42, 0x01, 0xDA
	.byte 0xFF, 0xF7, 0x13, 0xF9
_08116252:
	.byte 0xB8, 0x8E, 0x00, 0x28, 0x00, 0xD1, 0x0D, 0xE1, 0x3D, 0x1C, 0x4A, 0x35, 0x3C, 0x1C, 0x48, 0x34
	.byte 0x00, 0x20, 0x20, 0x56, 0x2A, 0x88, 0x80, 0x18, 0x28, 0x80, 0x31, 0x4B, 0x98, 0x46, 0x31, 0x48
	.byte 0x32, 0x49, 0x89, 0x46, 0x40, 0x1A, 0x1A, 0x68, 0x12, 0x18, 0x28, 0x88, 0x40, 0x01, 0xB9, 0x8E
	.byte 0xC4, 0xF0, 0xF5, 0xFB, 0x06, 0x1C, 0xA2, 0x46, 0x00, 0x2E, 0x38, 0xD1, 0x2C, 0x4C, 0x4A, 0x46
	.byte 0xA4, 0x1A, 0x43, 0x46, 0x1A, 0x68, 0x12, 0x19, 0x28, 0x88, 0x40, 0x01, 0xB9, 0x8E, 0xC4, 0xF0
	.byte 0xE6, 0xFB, 0x03, 0x1C, 0x1B, 0x04, 0x1B, 0x0C, 0xF9, 0x69, 0x25, 0x4A, 0xF8, 0x8E, 0x00, 0x90
	.byte 0x38, 0x8E, 0x01, 0x90, 0x02, 0x96, 0x38, 0x1C, 0x00, 0xF0, 0xE5, 0xF8, 0x40, 0x46, 0x02, 0x68
	.byte 0x12, 0x19, 0x28, 0x88, 0x40, 0x01, 0xB9, 0x8E, 0xC4, 0xF0, 0xD1, 0xFB, 0x03, 0x1C, 0x1B, 0x04
	.byte 0x1B, 0x0C, 0xF9, 0x69, 0x80, 0x22, 0x92, 0x00, 0x89, 0x18, 0x1A, 0x4A, 0x38, 0x8F, 0x00, 0x90
	.byte 0x38, 0x8E, 0x01, 0x90, 0x02, 0x96, 0x38, 0x1C, 0x00, 0xF0, 0xCD, 0xF8, 0x17, 0x4A, 0x50, 0x88
	.byte 0xF9, 0x8E, 0x08, 0x43, 0x50, 0x80, 0x10, 0x88, 0x39, 0x8F, 0x08, 0x43, 0x10, 0x80, 0x39, 0x1C
	.byte 0x32, 0x31, 0x0A, 0x78, 0x08, 0x20, 0x10, 0x40, 0x0C, 0x1C, 0x00, 0x28, 0x59, 0xD0, 0x53, 0x46
	.byte 0x19, 0x78, 0x00, 0x20, 0x18, 0x56, 0x01, 0x28, 0x19, 0xD1, 0xB8, 0x8E, 0x2A, 0x88, 0x90, 0x42
	.byte 0x15, 0xD8, 0xFF, 0x20, 0x18, 0x70, 0xB8, 0x8E, 0x28, 0x80, 0xA3, 0xE0, 0x00, 0x00, 0xFF, 0xFF
	.byte 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x50, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x2C, 0x83
	.byte 0x19, 0x08, 0x80, 0x00, 0x00, 0x02, 0x80, 0x02, 0x00, 0x02, 0x4C, 0x03, 0x00, 0x03, 0xB8, 0x6C
	.byte 0x1A, 0x49, 0x08, 0x40, 0xFF, 0x28, 0x00, 0xD0, 0x8C, 0xE0, 0x21, 0x78, 0x10, 0x20, 0x08, 0x40
	.byte 0x00, 0x06, 0x03, 0x0E, 0x00, 0x2B, 0x7C, 0xD0, 0x00, 0x2F, 0x00, 0xD1, 0x82, 0xE0, 0x13, 0x48
	.byte 0xB8, 0x61, 0xFC, 0x6A, 0x00, 0x25, 0x05, 0x9B, 0x1B, 0x78, 0x9D, 0x42, 0x5A, 0xDA, 0x21, 0x78
	.byte 0x03, 0x20, 0x08, 0x40, 0x00, 0x28, 0x10, 0xD0, 0x89, 0x06, 0x49, 0x0F, 0x06, 0x20, 0x08, 0x40
	.byte 0x00, 0x28, 0x07, 0xD0, 0x60, 0x69, 0x00, 0x28, 0x01, 0xD0, 0x02, 0xF7, 0x04, 0xFD, 0x20, 0x69
	.byte 0x02, 0xF7, 0x01, 0xFD, 0xE0, 0x68, 0x02, 0xF7, 0xFE, 0xFC, 0x01, 0x35, 0x1C, 0x34, 0x05, 0x98
	.byte 0x00, 0x78, 0x85, 0x42, 0xE3, 0xDB, 0x3D, 0xE0, 0x00, 0x00, 0xFF, 0x00, 0xFF, 0xFF, 0x68, 0xC3
	.byte 0xCD, 0x08, 0x04, 0x20, 0x10, 0x40, 0x00, 0x28, 0x04, 0xD0, 0xB8, 0x8E, 0x2D, 0x88, 0xA8, 0x42
	.byte 0x03, 0xD9, 0x4F, 0xE0, 0x28, 0x88, 0x00, 0x28, 0x4C, 0xD1, 0x21, 0x78, 0x10, 0x20, 0x08, 0x40
	.byte 0x00, 0x06, 0x03, 0x0E, 0x00, 0x2B, 0x3C, 0xD0, 0x00, 0x2F, 0x43, 0xD0, 0x1C, 0x48, 0xB8, 0x61
	.byte 0xFC, 0x6A, 0x00, 0x25, 0x05, 0x9B, 0x1B, 0x78, 0x9D, 0x42, 0x1B, 0xDA, 0x21, 0x78, 0x03, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x10, 0xD0, 0x89, 0x06, 0x49, 0x0F, 0x06, 0x20, 0x08, 0x40, 0x00, 0x28
	.byte 0x07, 0xD0, 0x60, 0x69, 0x00, 0x28, 0x01, 0xD0, 0x02, 0xF7, 0xC5, 0xFC, 0x20, 0x69, 0x02, 0xF7
	.byte 0xC2, 0xFC, 0xE0, 0x68, 0x02, 0xF7, 0xBF, 0xFC, 0x01, 0x35, 0x1C, 0x34, 0x05, 0x98, 0x00, 0x78
	.byte 0x85, 0x42, 0xE3, 0xDB, 0xF8, 0x6A, 0x00, 0x28, 0x01, 0xD0, 0x02, 0xF7, 0xAE, 0xFC, 0x38, 0x6A
	.byte 0x00, 0x28, 0x01, 0xD0, 0x02, 0xF7, 0xA9, 0xFC, 0xF8, 0x69, 0x00, 0x28, 0x01, 0xD0, 0x02, 0xF7
	.byte 0xA4, 0xFC, 0x38, 0x1C, 0x03, 0x21, 0x03, 0xF7, 0xF0, 0xFB, 0x0B, 0xE0, 0x00, 0x00, 0x68, 0xC3
	.byte 0xCD, 0x08, 0x23, 0x70, 0x00, 0x21, 0x3B, 0x86, 0xBB, 0x86, 0x38, 0x1C, 0x46, 0x30, 0x03, 0x80
	.byte 0x52, 0x46, 0x11, 0x70
_08116476:
	.byte 0x06, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47
	.byte 0x00, 0x00
	thumb_func_start sub_8116488
sub_8116488:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	mov r9, r0
	str r1, [sp, #0x008]
	mov r8, r2
	ldr r0, [sp, #0x038]
	ldr r1, [sp, #0x03C]
	ldr r2, [sp, #0x040]
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	str r3, [sp, #0x00C]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x010]
	lsls r1, r1, #0x10
	lsrs r6, r1, #0x10
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	mov r10, r2
	movs r2, #0x00
	movs r4, #0x00
	movs r5, #0x00
	lsls r0, r6, #0x10
	str r0, [sp, #0x014]
_081164C0:
	ldr r0, [sp, #0x010]
	asrs r0, r5
	movs r1, #0x01
	ands r1, r0
	adds r7, r0, #0x0
	adds r3, r5, #0x1
	cmp r1, #0x00
	bne _08116524
	cmp r2, r5
	beq _08116524
	cmp r4, #0x01
	bne _08116524
	mov r3, r10
	cmp r3, #0x00
	beq _081164F8
	lsls r1, r2, #0x05
	add r1, r8
	subs r2, r5, r2
	lsls r2, r2, #0x05
	ldr r0, _081164F4 @ =0x03001034
	ldr r3, [r0, #0x00]
	ldr r0, [sp, #0x014]
	orrs r0, r6
	bl _call_via_r3
	b _08116516
_081164F4: .4byte 0x03001034
_081164F8:
	lsls r1, r2, #0x05
	mov r3, r8
	adds r0, r3, r1
	ldr r3, [sp, #0x008]
	adds r1, r3, r1
	subs r3, r5, r2
	lsls r3, r3, #0x14
	lsrs r3, r3, #0x10
	ldr r2, [sp, #0x00C]
	str r2, [sp, #0x000]
	mov r2, r9
	ldr r4, [r2, #0x54]
	adds r2, r6, #0x0
	bl _call_via_r4
_08116516:
	movs r4, #0x00
	adds r1, r5, #0x1
	lsls r0, r1, #0x10
	lsrs r2, r0, #0x10
	adds r3, r1, #0x0
	cmp r5, #0x0F
	beq _0811653C
_08116524:
	movs r0, #0x01
	ands r0, r7
	cmp r0, #0x00
	beq _08116536
	cmp r4, #0x00
	bne _08116536
	lsls r0, r5, #0x10
	lsrs r2, r0, #0x10
	movs r4, #0x01
_08116536:
	adds r5, r3, #0x0
	cmp r5, #0x0F
	ble _081164C0
_0811653C:
	cmp r5, #0x10
	bne _08116582
	cmp r4, #0x01
	bne _08116582
	mov r3, r10
	cmp r3, #0x00
	beq _08116564
	ldr r3, _08116560 @ =0x03001034
	lsls r0, r6, #0x10
	orrs r0, r6
	lsls r1, r2, #0x05
	add r1, r8
	subs r2, r5, r2
	lsls r2, r2, #0x05
	ldr r3, [r3, #0x00]
	bl _call_via_r3
	b _08116582
_08116560: .4byte 0x03001034
_08116564:
	lsls r1, r2, #0x05
	mov r3, r8
	adds r0, r3, r1
	ldr r3, [sp, #0x008]
	adds r1, r3, r1
	subs r3, r5, r2
	lsls r3, r3, #0x14
	lsrs r3, r3, #0x10
	ldr r2, [sp, #0x00C]
	str r2, [sp, #0x000]
	mov r2, r9
	ldr r4, [r2, #0x54]
	adds r2, r6, #0x0
	bl _call_via_r4
_08116582:
	mov r3, r9
	ldr r2, [r3, #0x3C]
	cmp r2, #0x00
	beq _081165BC
	ldr r1, [r3, #0x40]
	cmp r1, #0x00
	beq _081165BC
	mov r0, r10
	cmp r0, #0x00
	beq _081165A8
	add r0, sp, #0x004
	strh r6, [r0, #0x00]
	ldr r2, _081165A4 @ =0x010000A0
	bl CpuSet
	b _081165BC
	.byte 0x00, 0x00
_081165A4: .4byte 0x010000A0
_081165A8:
	ldr r3, [sp, #0x00C]
	str r3, [sp, #0x000]
	mov r0, r9
	ldr r4, [r0, #0x54]
	adds r0, r1, #0x0
	adds r1, r2, #0x0
	adds r2, r6, #0x0
	movs r3, #0xA0
	bl _call_via_r4
_081165BC:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_81165CC
sub_81165CC:
	push {r4, lr}
	mov r12, r0
	mov r3, r12
	adds r3, #0x44
	ldrh r0, [r3, #0x00]
	movs r2, #0x00
	mov r4, r12
	strh r0, [r4, #0x34]
	strh r2, [r3, #0x00]
	cmp r1, #0x00
	beq _0811660A
	mov r2, r12
	adds r2, #0x32
	ldrb r1, [r2, #0x00]
	movs r3, #0x04
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _08116600
	mov r0, r12
	adds r0, #0x48
	movs r1, #0xFF
	strb r1, [r0, #0x00]
	movs r0, #0x00
	strb r0, [r2, #0x00]
	b _0811660A
_08116600:
	mov r1, r12
	adds r1, #0x48
	movs r0, #0x01
	strb r0, [r1, #0x00]
	strb r3, [r2, #0x00]
_0811660A:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_8116610
sub_8116610:
	ldrh r3, [r0, #0x34]
	adds r1, r0, #0x0
	adds r1, #0x44
	movs r2, #0x00
	strh r3, [r1, #0x00]
	strh r2, [r0, #0x34]
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_8116620
sub_8116620:
	push {lr}
	adds r1, r0, #0x0
	adds r0, #0x44
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08116630
	movs r0, #0x04
	b _0811664E
_08116630:
	ldrh r0, [r1, #0x34]
	cmp r0, #0x00
	bne _0811663A
	movs r0, #0x00
	b _0811664E
_0811663A:
	adds r0, r1, #0x0
	adds r0, #0x32
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _0811664C
	movs r0, #0x01
	b _0811664E
_0811664C:
	movs r0, #0x02
_0811664E:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8116654
sub_8116654:
	push {lr}
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	ldr r2, [r0, #0x2C]
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r0, r2
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x02
	bne _0811667A
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_0811667A:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8116680
sub_8116680:
	push {lr}
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	ldr r2, [r0, #0x2C]
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r0, r2
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x01
	bne _081166A6
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
_081166A6:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81166AC
sub_81166AC:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r7, r1, #0x0
	ldr r0, _081166BC @ =0x08CDC368
	str r0, [r5, #0x18]
	ldr r4, [r5, #0x2C]
	movs r6, #0x00
	b _081166F0
_081166BC: .4byte 0x08CDC368
_081166C0:
	ldrb r1, [r4, #0x00]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x00
	beq _081166EC
	lsls r1, r1, #0x1A
	lsrs r1, r1, #0x1D
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	beq _081166E6
	ldr r0, [r4, #0x14]
	cmp r0, #0x00
	beq _081166E0
	bl __builtin_delete
_081166E0:
	ldr r0, [r4, #0x10]
	bl __builtin_delete
_081166E6:
	ldr r0, [r4, #0x0C]
	bl __builtin_delete
_081166EC:
	adds r6, #0x01
	adds r4, #0x1C
_081166F0:
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	cmp r6, r0
	blt _081166C0
	ldr r0, [r5, #0x2C]
	cmp r0, #0x00
	beq _08116704
	bl __builtin_vec_delete
_08116704:
	ldr r0, [r5, #0x20]
	cmp r0, #0x00
	beq _0811670E
	bl __builtin_vec_delete
_0811670E:
	ldr r0, [r5, #0x1C]
	cmp r0, #0x00
	beq _08116718
	bl __builtin_vec_delete
_08116718:
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	bl _._7Process
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8116728
sub_8116728:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x00C
	adds r5, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	bl __7ProcessUcPc
	ldr r0, _0811682C @ =0x08CDC378
	str r0, [r5, #0x18]
	movs r0, #0x00
	mov r8, r0
	movs r6, #0x00
	strh r6, [r5, #0x20]
	adds r0, r5, #0x0
	adds r0, #0x46
	mov r1, r8
	strb r1, [r0, #0x00]
	strh r6, [r5, #0x24]
	strh r6, [r5, #0x22]
	ldr r2, _08116830 @ =0x082011F8
	movs r0, #0x20
	movs r1, #0x00
	movs r3, #0x00
	bl __nw__FUliPcUc
	adds r4, r0, #0x0
	ldr r2, _08116834 @ =0x08201200
	movs r1, #0x08
	bl __7ProcessUcPc
	ldr r0, _08116838 @ =0x08CDC388
	str r0, [r4, #0x18]
	mov r2, r8
	strb r2, [r4, #0x1C]
	str r4, [r5, #0x4C]
	ldr r4, _0811683C @ =0x08201208
	movs r0, #0x5C
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	movs r1, #0x08
	adds r2, r4, #0x0
	movs r3, #0x10
	bl init_ybpa_process_8114B4C
	str r0, [r5, #0x50]
	ldr r0, [r5, #0x4C]
	str r5, [r0, #0x14]
	movs r0, #0x00
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sprite_context_init__FUsUcUcUc
	ldr r1, _08116840 @ =0x00001001
	movs r4, #0x01
	negs r4, r4
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	str r4, [sp, #0x008]
	movs r0, #0x00
	movs r2, #0x00
	adds r3, r4, #0x0
	bl sprite_create__Fiiiiiii
	str r0, [r5, #0x1C]
	str r6, [sp, #0x000]
	movs r1, #0x04
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r5, #0x1C]
	bl sprite_show__FP6Sprite
	ldr r2, [r5, #0x1C]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r5, #0x1C]
	movs r0, #0x50
	strh r0, [r1, #0x00]
	ldr r1, [r5, #0x1C]
	movs r0, #0x78
	strh r0, [r1, #0x02]
	ldr r0, _08116844 @ =0x082017B0
	movs r1, #0xC0
	lsls r1, r1, #0x13
	movs r2, #0xF0
	lsls r2, r2, #0x01
	bl CpuFastSet
	ldr r0, _08116848 @ =0x08201210
	ldr r1, _0811684C @ =0x06001000
	movs r2, #0xB0
	lsls r2, r2, #0x01
	bl CpuFastSet
	ldr r0, _08116850 @ =0x08201790
	ldr r1, _08116854 @ =0x02000080
	ldr r2, _08116858 @ =0x04000008
	bl CpuSet
	ldr r1, _0811685C @ =0x0300034C
	movs r0, #0xFF
	strh r0, [r1, #0x02]
	ldr r1, _08116860 @ =0x0200000A
	ldr r2, _08116864 @ =0x00000201
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
	subs r1, #0x0A
	movs r2, #0x9A
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_0811682C: .4byte 0x08CDC378
_08116830: .4byte 0x082011F8
_08116834: .4byte 0x08201200
_08116838: .4byte 0x08CDC388
_0811683C: .4byte 0x08201208
_08116840: .4byte 0x00001001
_08116844: .4byte 0x082017B0
_08116848: .4byte 0x08201210
_0811684C: .4byte 0x06001000
_08116850: .4byte 0x08201790
_08116854: .4byte 0x02000080
_08116858: .4byte 0x04000008
_0811685C: .4byte 0x0300034C
_08116860: .4byte 0x0200000A
_08116864: .4byte 0x00000201
	thumb_func_start sub_8116868
sub_8116868:
	push {r4, r5, r6, lr}
	add sp, #-0x010
	adds r4, r0, #0x0
	ldr r1, _0811688C @ =0x0300034C
	ldrh r2, [r1, #0x2A]
	movs r0, #0x40
	ands r0, r2
	adds r6, r1, #0x0
	cmp r0, #0x00
	beq _08116890
	adds r1, r4, #0x0
	adds r1, #0x46
	ldrb r0, [r1, #0x00]
	cmp r0, #0x07
	beq _081168A6
	adds r0, #0x01
	b _081168A4
	.byte 0x00, 0x00
_0811688C: .4byte 0x0300034C
_08116890:
	movs r0, #0x80
	ands r0, r2
	cmp r0, #0x00
	beq _081168A6
	adds r1, r4, #0x0
	adds r1, #0x46
	ldrb r0, [r1, #0x00]
	cmp r0, #0x00
	beq _081168A6
	subs r0, #0x01
_081168A4:
	strb r0, [r1, #0x00]
_081168A6:
	ldrh r1, [r6, #0x2A]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _081168F0
	ldrh r0, [r4, #0x20]
	cmp r0, #0x00
	bne _081168DC
	ldr r0, [r4, #0x50]
	adds r5, r4, #0x0
	adds r5, #0x46
	ldrb r2, [r5, #0x00]
	ldr r1, _081168D8 @ =0x0000FFFF
	str r1, [sp, #0x000]
	str r1, [sp, #0x004]
	movs r1, #0x00
	movs r3, #0xFF
	bl sub_8114C1C
	ldrb r0, [r5, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x47
	strb r0, [r1, #0x00]
	b _081168E6
	.byte 0x00, 0x00
_081168D8: .4byte 0x0000FFFF
_081168DC:
	ldr r0, [r4, #0x50]
	movs r1, #0x00
	movs r2, #0x01
	bl sub_8115048
_081168E6:
	ldrh r0, [r4, #0x20]
	movs r1, #0x01
	eors r0, r1
	strh r0, [r4, #0x20]
	ldr r6, _08116968 @ =0x0300034C
_081168F0:
	adds r5, r6, #0x0
	ldrh r1, [r5, #0x2A]
	movs r0, #0x80
	lsls r0, r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08116918
	ldr r0, [r4, #0x50]
	ldr r1, _0811696C @ =0x00007FFF
	str r1, [sp, #0x000]
	ldr r1, _08116970 @ =0x0000FFFF
	str r1, [sp, #0x004]
	movs r1, #0x00
	str r1, [sp, #0x008]
	str r1, [sp, #0x00C]
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x08
	bl sub_81151E4
_08116918:
	ldrh r1, [r5, #0x2A]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08116928
	ldr r0, [r4, #0x4C]
	bl sub_81169C8
_08116928:
	ldrh r1, [r6, #0x2A]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0811695E
	cmp r4, #0x00
	beq _0811695E
	ldr r0, _08116974 @ =0x08CDC378
	str r0, [r4, #0x18]
	bl sprite_context_release__Fv
	ldr r0, [r4, #0x50]
	cmp r0, #0x00
	beq _0811694A
	movs r1, #0x03
	bl sub_81166AC
_0811694A:
	ldr r0, [r4, #0x4C]
	cmp r0, #0x00
	beq _08116956
	movs r1, #0x03
	bl _._7Process
_08116956:
	adds r0, r4, #0x0
	movs r1, #0x03
	bl _._7Process
_0811695E:
	add sp, #0x010
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08116968: .4byte 0x0300034C
_0811696C: .4byte 0x00007FFF
_08116970: .4byte 0x0000FFFF
_08116974: .4byte 0x08CDC378
	thumb_func_start sub_8116978
sub_8116978:
	push {r4, r5, r6, lr}
	ldr r4, _081169B4 @ =0x0300034C
	movs r0, #0x88
	lsls r0, r0, #0x04
	adds r4, r4, r0
	ldr r6, [r4, #0x00]
	bl sprites_update__Fv
	bl sprites_draw__Fv
	ldr r2, _081169B8 @ =0x03000D48
	ldr r5, _081169BC @ =0x0203FFB8
	ldr r0, [r5, #0x3C]
	ldr r3, _081169C0 @ =0x00000A14
	adds r1, r0, r3
	ldr r2, [r2, #0x00]
	bl _call_via_r2
	ldr r1, _081169C4 @ =0x03000D4C
	ldr r0, [r5, #0x3C]
	ldr r2, [r1, #0x00]
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r6, r0, #0x0
	str r6, [r4, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081169B4: .4byte 0x0300034C
_081169B8: .4byte 0x03000D48
_081169BC: .4byte 0x0203FFB8
_081169C0: .4byte 0x00000A14
_081169C4: .4byte 0x03000D4C
	thumb_func_start sub_81169C8
sub_81169C8:
	ldrb r1, [r0, #0x1C]
	movs r2, #0x01
	eors r1, r2
	strb r1, [r0, #0x1C]
	bx lr
	.byte 0x00, 0x00, 0x30, 0xB5, 0x04, 0x1C, 0x0D, 0x1C, 0x0B, 0x48, 0xA0, 0x61, 0x0B, 0xF7, 0xF9, 0xFA
	.byte 0x20, 0x6D, 0x00, 0x28, 0x02, 0xD0, 0x03, 0x21, 0xFF, 0xF7, 0x5F, 0xFE, 0xE0, 0x6C, 0x00, 0x28
	.byte 0x02, 0xD0, 0x03, 0x21, 0x03, 0xF7, 0x21, 0xF9, 0x20, 0x1C, 0x29, 0x1C, 0x03, 0xF7, 0x1D, 0xF9
	.byte 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x78, 0xC3, 0xCD, 0x08, 0x10, 0xB5, 0x04, 0x1C, 0x09, 0x06
	.byte 0x09, 0x0E, 0x02, 0xF7, 0xC8, 0xFF, 0x03, 0x48, 0xA0, 0x61, 0x00, 0x20, 0x20, 0x77, 0x20, 0x1C
	.byte 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x88, 0xC3, 0xCD, 0x08
