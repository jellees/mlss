	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_81368AC
sub_81368AC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r5, r1, #0x0
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r6, r5, r1
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r3, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	lsls r2, r0, #0x01
	movs r4, #0x84
	lsls r4, r4, #0x01
	adds r1, r5, r4
	adds r1, r1, r2
	ldrh r4, [r1, #0x00]
	ldr r7, _08136978 @ =0x00000239
	adds r1, r5, r7
	strb r4, [r1, #0x00]
	adds r3, #0x20
	strb r4, [r3, #0x00]
	adds r2, r6, r2
	ldrh r2, [r2, #0x00]
	ldr r3, _0813697C @ =0x0000023E
	adds r1, r5, r3
	strh r2, [r1, #0x00]
	movs r4, #0xE8
	lsls r4, r4, #0x01
	adds r1, r5, r4
	strh r0, [r1, #0x00]
	movs r7, #0x98
	lsls r7, r7, #0x01
	adds r4, r5, r7
	ldrb r2, [r4, #0x00]
	lsls r0, r2, #0x1C
	lsrs r0, r0, #0x1F
	movs r1, #0x01
	eors r1, r0
	lsls r1, r1, #0x03
	movs r3, #0x09
	negs r3, r3
	ands r3, r2
	orrs r3, r1
	strb r3, [r4, #0x00]
	movs r0, #0x0C
	ands r0, r3
	cmp r0, #0x00
	beq _08136942
	movs r0, #0x04
	ands r3, r0
	cmp r3, #0x00
	beq _081369B0
	bl sub_8199F30
	adds r1, r0, #0x0
	ldr r0, _08136980 @ =0x00002710
	bl sub_81DD77C
	ldr r1, _08136984 @ =0x00001387
	cmp r0, r1
	bhi _081369B0
_08136942:
	ldr r1, _08136988 @ =0x00000193
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	adds r1, #0x01
	strb r1, [r0, #0x00]
	ldr r3, _0813698C @ =0x00000131
	adds r2, r5, r3
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	ldrb r7, [r2, #0x00]
	ldrb r2, [r2, #0x00]
	lsls r2, r2, #0x18
	asrs r2, r2, #0x18
	adds r3, r0, #0x0
	cmp r1, r2
	bne _08136A08
	ldrb r1, [r4, #0x00]
	lsls r0, r1, #0x1E
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _0813699C
	cmp r0, #0x01
	bgt _08136990
	cmp r0, #0x00
	beq _08136996
	b _08136A08
	.byte 0x00, 0x00
_08136978: .4byte 0x00000239
_0813697C: .4byte 0x0000023E
_08136980: .4byte 0x00002710
_08136984: .4byte 0x00001387
_08136988: .4byte 0x00000193
_0813698C: .4byte 0x00000131
_08136990:
	cmp r0, #0x02
	beq _081369AA
	b _08136A08
_08136996:
	movs r0, #0x00
	strb r0, [r3, #0x00]
	b _08136A08
_0813699C:
	movs r0, #0x08
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldrb r0, [r3, #0x00]
	subs r0, #0x02
	strb r0, [r3, #0x00]
	b _08136A08
_081369AA:
	subs r0, r7, #0x1
	strb r0, [r3, #0x00]
	b _08136A08
_081369B0:
	adds r1, r6, #0x0
	adds r1, #0x93
	ldrb r0, [r1, #0x00]
	subs r0, #0x01
	strb r0, [r1, #0x00]
	lsls r0, r0, #0x18
	adds r3, r1, #0x0
	cmp r0, #0x00
	bge _08136A08
	adds r2, r6, #0x0
	adds r2, #0x30
	ldrb r1, [r2, #0x00]
	lsls r0, r1, #0x1E
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _081369EC
	cmp r0, #0x01
	bgt _081369DA
	cmp r0, #0x00
	beq _081369E0
	b _08136A08
_081369DA:
	cmp r0, #0x02
	beq _081369FC
	b _08136A08
_081369E0:
	adds r0, r6, #0x0
	adds r0, #0x31
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	strb r0, [r3, #0x00]
	b _08136A08
_081369EC:
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldrb r0, [r3, #0x00]
	adds r0, #0x02
	strb r0, [r3, #0x00]
	b _08136A08
_081369FC:
	movs r0, #0x00
	strb r0, [r3, #0x00]
	ldrb r1, [r2, #0x00]
	subs r0, #0x05
	ands r0, r1
	strb r0, [r2, #0x00]
_08136A08:
	ldrb r0, [r3, #0x00]
	adds r2, r6, #0x0
	adds r2, #0x92
	strb r0, [r2, #0x00]
	movs r1, #0x00
	ldsb r1, [r2, r1]
	lsls r1, r1, #0x01
	adds r0, r6, #0x0
	adds r0, #0x32
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	movs r4, #0xB0
	lsls r4, r4, #0x01
	add r4, r8
	strh r0, [r4, #0x00]
	movs r1, #0x00
	ldsb r1, [r2, r1]
	lsls r1, r1, #0x01
	adds r0, r6, #0x0
	adds r0, #0x52
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	movs r3, #0xB1
	lsls r3, r3, #0x01
	add r3, r8
	strh r0, [r3, #0x00]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _08136A48
	adds r1, #0xFF
_08136A48:
	asrs r1, r1, #0x08
	movs r0, #0xB2
	lsls r0, r0, #0x01
	add r0, r8
	strh r1, [r0, #0x00]
	movs r7, #0x00
	ldsh r2, [r4, r7]
	lsls r2, r2, #0x08
	movs r0, #0x00
	ldsh r3, [r3, r0]
	lsls r3, r3, #0x08
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_8137A4C
	adds r0, r5, #0x0
	bl sub_81382A8
	ldr r0, _08136A80 @ =0x08139759
	mov r1, r9
	str r0, [r1, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08136A80: .4byte sub_8139758
	thumb_func_start sub_8136A84
sub_8136A84:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r5, #0x00
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08136AA0
	adds r0, r4, #0x0
	bl sub_81381D4
	b _08136AB4
_08136AA0:
	movs r1, #0x00
	movs r2, #0xDF
	lsls r2, r2, #0x01
	adds r0, r4, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bne _08136AB2
	movs r1, #0x01
_08136AB2:
	adds r5, r1, #0x0
_08136AB4:
	ldr r1, _08136ACC @ =0x000002B5
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08136AD0
	adds r0, r4, #0x0
	bl sub_81385A8
	b _08136ADE
	.byte 0x00, 0x00
_08136ACC: .4byte 0x000002B5
_08136AD0:
	movs r2, #0xDF
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	orrs r5, r0
	lsls r0, r5, #0x18
	lsrs r5, r0, #0x18
_08136ADE:
	cmp r5, #0x00
	beq _08136B28
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r2, #0xAA
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _08136B24
	ldr r1, _08136B1C @ =0x00000137
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1D
	adds r0, r4, #0x0
	bl sub_8047364__11FieldObjectUc
	ldr r0, _08136B20 @ =0x0813B1E9
	b _08136B26
	.byte 0x00, 0x00
_08136B1C: .4byte 0x00000137
_08136B20: .4byte sub_813B1E8
_08136B24:
	ldr r0, [r6, #0x04]
_08136B26:
	str r0, [r6, #0x00]
_08136B28:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8136B30
sub_8136B30:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r7, r4, #0x0
	adds r7, #0x58
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08136B5A
	mov r1, sp
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_08136B5A:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r3, [r0, #0x28]
	ldr r2, _08136B94 @ =0x083A05EC
	ldr r1, _08136B98 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _08136BCC
	cmp r0, #0x01
	bgt _08136B9C
	cmp r0, #0x00
	beq _08136BA0
	b _08136BCC
	.byte 0x00, 0x00
_08136B94: .4byte 0x083A05EC
_08136B98: .4byte 0x00000216
_08136B9C:
	cmp r0, #0x02
	bne _08136BCC
_08136BA0:
	ldr r1, [r4, #0x0C]
	ldr r0, [r3, #0x0C]
	cmp r1, r0
	ble _08136BAE
	movs r2, #0x80
	lsls r2, r2, #0x18
	b _08136BB4
_08136BAE:
	cmp r1, r0
	bge _08136BC4
	ldr r2, _08136BC0 @ =0x000FFFFF
_08136BB4:
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r3, #0x00
	bl sub_81378CC
	b _08136C0E
_08136BC0: .4byte 0x000FFFFF
_08136BC4:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r7, r0
	b _08136BEE
_08136BCC:
	ldr r1, [r4, #0x10]
	ldr r0, [r3, #0x10]
	cmp r1, r0
	ble _08136BE4
	movs r3, #0x80
	lsls r3, r3, #0x18
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	bl sub_81378CC
	b _08136C0E
_08136BE4:
	cmp r1, r0
	blt _08136C02
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r7, r1
_08136BEE:
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r6, #0x04]
	str r0, [r6, #0x00]
	b _08136C2C
_08136C02:
	ldr r3, _08136C34 @ =0x000FFFFF
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	bl sub_81378CC
_08136C0E:
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _08136C38 @ =0x08136D81
	str r0, [r6, #0x00]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x02
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
_08136C2C:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08136C34: .4byte 0x000FFFFF
_08136C38: .4byte sub_8136D80
	thumb_func_start sub_8136C3C
sub_8136C3C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r6, r1, #0x0
	mov r8, r2
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r5, [r0, #0x00]
	ldrb r4, [r5, #0x11]
	lsls r4, r4, #0x19
	lsrs r4, r4, #0x1F
	adds r0, r6, #0x0
	movs r1, #0x01
	bl sub_8047364__11FieldObjectUc
	adds r0, r6, #0x0
	movs r1, #0x00
	bl sub_8047258__11FieldObjecti
	adds r0, r5, #0x0
	adds r0, #0x21
	ldrb r1, [r0, #0x00]
	adds r1, #0x04
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r7, #0x01
	lsls r4, r4, #0x06
	ldrb r1, [r5, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	orrs r0, r4
	strb r0, [r5, #0x11]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r6, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r2, #0xAA
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _08136CD4
	ldr r0, _08136CCC @ =0x0813B1A5
	mov r1, r8
	str r0, [r1, #0x00]
	subs r2, #0x26
	adds r1, r6, r2
	ldr r0, _08136CD0 @ =0x081392CD
	str r0, [r1, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x02
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	b _08136CF2
_08136CCC: .4byte sub_813B1A4
_08136CD0: .4byte sub_81392CC
_08136CD4:
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	orrs r0, r7
	strb r0, [r2, #0x00]
	adds r2, r6, #0x0
	adds r2, #0xF8
	ldrh r1, [r2, #0x00]
	ldr r0, _08136CFC @ =0x0000FBFF
	ands r0, r1
	strh r0, [r2, #0x00]
_08136CF2:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08136CFC: .4byte 0x0000FBFF
	thumb_func_start sub_8136D00
sub_8136D00:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	bl sub_81390AC
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r3, r4, r1
	strh r0, [r3, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	orrs r1, r0
	movs r0, #0x02
	negs r0, r0
	ands r1, r0
	strb r1, [r2, #0x00]
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _08136D5C
	ldr r0, _08136D58 @ =0x0813B1E9
	str r0, [r5, #0x00]
	movs r2, #0xD6
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, [r5, #0x04]
	str r0, [r1, #0x00]
	b _08136D74
	.byte 0x00, 0x00
_08136D58: .4byte sub_813B1E8
_08136D5C:
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r2, r4, #0x0
	adds r2, #0xF8
	ldrh r1, [r2, #0x00]
	ldr r0, _08136D7C @ =0x0000FBFF
	ands r0, r1
	strh r0, [r2, #0x00]
_08136D74:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08136D7C: .4byte 0x0000FBFF
	thumb_func_start sub_8136D80
sub_8136D80:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	beq _08136D98
	b _08136EDC
_08136D98:
	adds r0, r4, #0x0
	bl sub_81381D4
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08136DBC
	mov r1, sp
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_08136DBC:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r3, [r0, #0x28]
	ldr r2, _08136DF4 @ =0x083A05EC
	ldr r1, _08136DF8 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _08136E6C
	cmp r0, #0x01
	bgt _08136DFC
	cmp r0, #0x00
	beq _08136E00
	b _08136E6C
_08136DF4: .4byte 0x083A05EC
_08136DF8: .4byte 0x00000216
_08136DFC:
	cmp r0, #0x02
	bne _08136E6C
_08136E00:
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r4, r2
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	blt _08136E1C
	ldr r0, [r4, #0x0C]
	ldr r3, [r3, #0x0C]
	cmp r0, r3
	blt _08136EF4
	movs r0, #0x00
	ldsh r2, [r1, r0]
	b _08136E2A
_08136E1C:
	ldr r0, [r4, #0x0C]
	ldr r3, [r3, #0x0C]
	cmp r0, r3
	bge _08136EF4
	movs r2, #0x00
	ldsh r0, [r1, r2]
	negs r2, r0
_08136E2A:
	ldr r0, [r4, #0x34]
	subs r1, r0, r2
	adds r5, r0, #0x0
	cmp r1, r3
	bge _08136E44
	adds r0, r5, r2
	cmp r0, r3
	ble _08136E44
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	b _08136E56
_08136E44:
	movs r2, #0xB3
	lsls r2, r2, #0x02
	adds r1, r4, r2
	adds r2, #0x0C
	adds r0, r4, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	subs r0, r5, r0
	str r0, [r1, #0x00]
_08136E56:
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x0C]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	b _08136EF4
_08136E6C:
	ldr r0, _08136E88 @ =0x000002DA
	adds r1, r4, r0
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	blt _08136E8C
	ldr r0, [r4, #0x10]
	ldr r3, [r3, #0x10]
	cmp r0, r3
	blt _08136EF4
	movs r0, #0x00
	ldsh r2, [r1, r0]
	b _08136E9A
	.byte 0x00, 0x00
_08136E88: .4byte 0x000002DA
_08136E8C:
	ldr r0, [r4, #0x10]
	ldr r3, [r3, #0x10]
	cmp r0, r3
	bge _08136EF4
	movs r2, #0x00
	ldsh r0, [r1, r2]
	negs r2, r0
_08136E9A:
	ldr r0, [r4, #0x38]
	subs r1, r0, r2
	adds r5, r0, #0x0
	cmp r1, r3
	bge _08136EB4
	adds r0, r5, r2
	cmp r0, r3
	ble _08136EB4
	movs r1, #0xB4
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	b _08136EC6
_08136EB4:
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r1, r4, r2
	adds r2, #0x0A
	adds r0, r4, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	subs r0, r5, r0
	str r0, [r1, #0x00]
_08136EC6:
	movs r0, #0xB3
	lsls r0, r0, #0x02
	adds r1, r4, r0
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	movs r1, #0xB4
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x10]
	b _08136EF4
_08136EDC:
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r6, #0x04]
	str r0, [r6, #0x00]
_08136EF4:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8136EFC
sub_8136EFC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r7, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r7, r0
	movs r1, #0xE2
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrh r0, [r0, #0x00]
	movs r2, #0xDC
	lsls r2, r2, #0x01
	adds r5, r7, r2
	strh r0, [r5, #0x00]
	movs r3, #0xE3
	lsls r3, r3, #0x01
	adds r0, r7, r3
	ldrh r0, [r0, #0x00]
	movs r6, #0xDD
	lsls r6, r6, #0x01
	adds r6, r6, r7
	mov r8, r6
	strh r0, [r6, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r7, r2
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0F
	movs r3, #0x84
	lsls r3, r3, #0x01
	adds r1, r7, r3
	adds r1, r1, r0
	ldrh r3, [r1, #0x00]
	ldr r6, _08136FA8 @ =0x00000239
	adds r1, r7, r6
	strb r3, [r1, #0x00]
	adds r2, #0x20
	strb r3, [r2, #0x00]
	adds r4, r4, r0
	ldrh r1, [r4, #0x00]
	ldr r2, _08136FAC @ =0x0000023E
	adds r0, r7, r2
	strh r1, [r0, #0x00]
	movs r3, #0x00
	ldsh r2, [r5, r3]
	lsls r2, r2, #0x08
	mov r6, r8
	movs r0, #0x00
	ldsh r3, [r6, r0]
	lsls r3, r3, #0x08
	adds r0, r7, #0x0
	movs r1, #0x00
	bl sub_8137A4C
	adds r0, r7, #0x0
	bl sub_81382A8
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08136FB0 @ =0x08139365
	mov r2, r9
	str r0, [r2, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08136FA8: .4byte 0x00000239
_08136FAC: .4byte 0x0000023E
_08136FB0: .4byte sub_8139364
	thumb_func_start sub_8136FB4
sub_8136FB4:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r9, r0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081370B4
	adds r0, r4, #0x0
	bl sub_80473DC__11FieldObject
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813704C @ =0x08139261
	str r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x54
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x2C]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	mov r8, r0
	ands r0, r1
	cmp r0, #0x00
	bne _08137050
	movs r1, #0xCF
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	movs r6, #0x06
	ands r6, r0
	cmp r6, #0x00
	bne _08137050
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x05
	adds r3, r3, r0
	mov r0, r8
	str r0, [sp, #0x000]
	str r6, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	b _081370AA
_0813704C: .4byte sub_8139260
_08137050:
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x30]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r7, #0x01
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _081370AA
	movs r1, #0xCF
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	movs r6, #0x06
	ands r6, r0
	cmp r6, #0x00
	bne _081370AA
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x05
	adds r3, r3, r0
	str r7, [sp, #0x000]
	str r6, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
_081370AA:
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	movs r0, #0x78
	strh r0, [r1, #0x00]
_081370B4:
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81370C4
sub_81370C4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	mov r8, r0
	lsls r1, r1, #0x10
	lsrs r5, r1, #0x10
	movs r0, #0x58
	add r0, r8
	mov r10, r0
	movs r4, #0x80
	lsls r4, r4, #0x01
	add r4, r8
	mov r1, r8
	ldr r0, [r1, #0x0C]
	cmp r0, #0x00
	bge _081370EC
	adds r0, #0xFF
_081370EC:
	asrs r6, r0, #0x08
	mov r2, r8
	ldr r0, [r2, #0x10]
	cmp r0, #0x00
	bge _081370F8
	adds r0, #0xFF
_081370F8:
	asrs r7, r0, #0x08
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r1, #0x98
	lsls r1, r1, #0x01
	add r1, r8
	adds r1, r1, r0
	ldrh r1, [r1, #0x00]
	mov r9, r1
	cmp r5, #0x03
	bls _081371AA
	movs r0, #0x9B
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r0, [r0, #0x00]
	movs r3, #0x01
	adds r1, r3, #0x0
	ands r1, r0
	mov r2, r9
	lsls r0, r2, #0x10
	asrs r0, r0, #0x10
	muls r0, r1
	movs r5, #0x00
	lsls r0, r0, #0x10
	asrs r2, r0, #0x10
	subs r0, r7, r2
	mov r12, r0
	movs r1, #0x38
	ldsh r0, [r4, r1]
	cmp r12, r0
	ble _08137146
	movs r0, #0x00
	movs r5, #0x01
	str r0, [sp, #0x000]
_08137146:
	adds r0, r7, r2
	mov r12, r0
	movs r1, #0x3A
	ldsh r0, [r4, r1]
	cmp r12, r0
	bge _08137160
	adds r0, r5, #0x0
	adds r1, r0, #0x1
	lsls r1, r1, #0x10
	lsrs r5, r1, #0x10
	lsls r0, r0, #0x02
	add r0, sp
	str r3, [r0, #0x00]
_08137160:
	subs r1, r6, r2
	movs r3, #0x3C
	ldsh r0, [r4, r3]
	cmp r1, r0
	ble _0813717A
	adds r1, r5, #0x0
	adds r0, r1, #0x1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r1, #0x02
	add r1, sp
	movs r0, #0x02
	str r0, [r1, #0x00]
_0813717A:
	adds r1, r6, r2
	movs r2, #0x3E
	ldsh r0, [r4, r2]
	cmp r1, r0
	bge _08137194
	adds r1, r5, #0x0
	adds r0, r1, #0x1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r1, #0x02
	add r1, sp
	movs r0, #0x03
	str r0, [r1, #0x00]
_08137194:
	cmp r5, #0x00
	beq _08137282
	bl sub_8199F30
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	bl sub_81DD77C
	lsls r0, r0, #0x02
	add r0, sp
	ldrh r5, [r0, #0x00]
_081371AA:
	lsrs r0, r5, #0x01
	muls r6, r0
	cmp r0, #0x00
	beq _081371B4
	movs r7, #0x00
_081371B4:
	cmp r5, #0x01
	beq _081371E2
	cmp r5, #0x01
	bgt _081371C2
	cmp r5, #0x00
	beq _081371CC
	b _08137222
_081371C2:
	cmp r5, #0x02
	beq _081371F8
	cmp r5, #0x03
	beq _0813720E
	b _08137222
_081371CC:
	mov r3, r9
	lsls r0, r3, #0x10
	asrs r2, r0, #0x10
	subs r1, r7, r2
	movs r3, #0x38
	ldsh r0, [r4, r3]
	subs r7, r0, r7
	cmp r1, r0
	blt _08137222
	negs r7, r2
	b _08137222
_081371E2:
	mov r1, r9
	lsls r0, r1, #0x10
	asrs r2, r0, #0x10
	adds r1, r7, r2
	movs r3, #0x3A
	ldsh r0, [r4, r3]
	subs r7, r0, r7
	cmp r1, r0
	bgt _08137222
	adds r7, r2, #0x0
	b _08137222
_081371F8:
	mov r1, r9
	lsls r0, r1, #0x10
	asrs r2, r0, #0x10
	subs r1, r6, r2
	movs r3, #0x3C
	ldsh r0, [r4, r3]
	subs r6, r0, r6
	cmp r1, r0
	blt _08137222
	negs r6, r2
	b _08137222
_0813720E:
	mov r1, r9
	lsls r0, r1, #0x10
	asrs r2, r0, #0x10
	adds r1, r6, r2
	movs r3, #0x3E
	ldsh r0, [r4, r3]
	subs r6, r0, r6
	cmp r1, r0
	bgt _08137222
	adds r6, r2, #0x0
_08137222:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	add r1, r8
	ldr r1, [r1, #0x00]
	mov r12, r1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r5, #0x01
	adds r0, r4, #0x0
	adds r0, #0x08
	adds r0, r0, r1
	ldrh r3, [r0, #0x00]
	ldr r0, _08137294 @ =0x00000239
	add r0, r8
	movs r2, #0x00
	mov r9, r2
	strb r3, [r0, #0x00]
	mov r2, r12
	adds r2, #0x20
	strb r3, [r2, #0x00]
	adds r1, r4, r1
	ldrh r1, [r1, #0x00]
	ldr r0, _08137298 @ =0x0000023E
	add r0, r8
	strh r1, [r0, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r10
	strh r5, [r0, #0x00]
	movs r0, #0xB0
	lsls r0, r0, #0x01
	add r0, r10
	strh r6, [r0, #0x00]
	movs r0, #0xB1
	lsls r0, r0, #0x01
	add r0, r10
	strh r7, [r0, #0x00]
	movs r0, #0xB2
	lsls r0, r0, #0x01
	add r0, r10
	mov r3, r9
	strh r3, [r0, #0x00]
_08137282:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08137294: .4byte 0x00000239
_08137298: .4byte 0x0000023E
	thumb_func_start sub_813729C
sub_813729C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r5, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r5
	mov r8, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r3, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	lsls r2, r0, #0x01
	movs r4, #0x84
	lsls r4, r4, #0x01
	adds r1, r5, r4
	adds r1, r1, r2
	ldrh r4, [r1, #0x00]
	ldr r6, _081373A0 @ =0x00000239
	adds r1, r5, r6
	strb r4, [r1, #0x00]
	adds r3, #0x20
	strb r4, [r3, #0x00]
	add r2, r8
	ldrh r2, [r2, #0x00]
	ldr r3, _081373A4 @ =0x0000023E
	adds r1, r5, r3
	strh r2, [r1, #0x00]
	movs r4, #0xE8
	lsls r4, r4, #0x01
	adds r1, r5, r4
	strh r0, [r1, #0x00]
	subs r6, #0xA7
	adds r4, r5, r6
	ldrb r0, [r4, #0x00]
	ldr r2, _081373A8 @ =0x00000193
	adds r1, r5, r2
	strb r0, [r1, #0x00]
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x01
	movs r3, #0x99
	lsls r3, r3, #0x01
	adds r0, r5, r3
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	adds r6, #0x26
	adds r0, r5, r6
	strh r1, [r0, #0x00]
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x01
	subs r2, #0x41
	adds r0, r5, r2
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	adds r3, #0x88
	adds r1, r5, r3
	strh r0, [r1, #0x00]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _0813732E
	adds r1, #0xFF
_0813732E:
	asrs r1, r1, #0x08
	movs r6, #0xDE
	lsls r6, r6, #0x01
	adds r0, r5, r6
	strh r1, [r0, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r7, r5, r0
	ldrb r1, [r7, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r7, #0x00]
	movs r2, #0x98
	lsls r2, r2, #0x01
	adds r6, r5, r2
	ldrb r1, [r6, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	beq _08137372
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _081373E0
	bl sub_8199F30
	adds r1, r0, #0x0
	ldr r0, _081373AC @ =0x00002710
	bl sub_81DD77C
	ldr r1, _081373B0 @ =0x00001387
	cmp r0, r1
	bhi _081373E0
_08137372:
	ldrb r0, [r4, #0x00]
	adds r0, #0x01
	strb r0, [r4, #0x00]
	ldr r3, _081373B4 @ =0x00000131
	adds r1, r5, r3
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	ldrb r2, [r1, #0x00]
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	cmp r0, r1
	bne _08137436
	ldrb r1, [r6, #0x00]
	lsls r0, r1, #0x1E
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _081373C4
	cmp r0, #0x01
	bgt _081373B8
	cmp r0, #0x00
	beq _081373BE
	b _08137436
_081373A0: .4byte 0x00000239
_081373A4: .4byte 0x0000023E
_081373A8: .4byte 0x00000193
_081373AC: .4byte 0x00002710
_081373B0: .4byte 0x00001387
_081373B4: .4byte 0x00000131
_081373B8:
	cmp r0, #0x02
	beq _081373D2
	b _08137436
_081373BE:
	movs r0, #0x00
	strb r0, [r4, #0x00]
	b _08137436
_081373C4:
	movs r0, #0x08
	orrs r0, r1
	strb r0, [r6, #0x00]
	ldrb r0, [r4, #0x00]
	subs r0, #0x02
	strb r0, [r4, #0x00]
	b _08137436
_081373D2:
	subs r0, r2, #0x1
	strb r0, [r4, #0x00]
	ldrb r0, [r7, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r7, #0x00]
	b _08137436
_081373E0:
	mov r1, r8
	adds r1, #0x92
	ldrb r0, [r1, #0x00]
	subs r0, #0x01
	strb r0, [r1, #0x00]
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bge _08137436
	mov r2, r8
	adds r2, #0x30
	ldrb r3, [r2, #0x00]
	lsls r0, r3, #0x1E
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _0813741A
	cmp r0, #0x01
	bgt _08137408
	cmp r0, #0x00
	beq _0813740E
	b _08137436
_08137408:
	cmp r0, #0x02
	beq _0813742A
	b _08137436
_0813740E:
	mov r0, r8
	adds r0, #0x31
	ldrb r0, [r0, #0x00]
	subs r0, #0x01
	strb r0, [r1, #0x00]
	b _08137436
_0813741A:
	movs r0, #0x09
	negs r0, r0
	ands r0, r3
	strb r0, [r2, #0x00]
	ldrb r0, [r1, #0x00]
	adds r0, #0x02
	strb r0, [r1, #0x00]
	b _08137436
_0813742A:
	movs r0, #0x00
	strb r0, [r1, #0x00]
	ldrb r1, [r2, #0x00]
	subs r0, #0x05
	ands r0, r1
	strb r0, [r2, #0x00]
_08137436:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8137440
sub_8137440:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r5, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r1, #0xE6
	lsls r1, r1, #0x01
	adds r2, r5, r1
	lsls r0, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r1, r5, r3
	adds r1, r1, r0
	movs r4, #0x00
	ldsh r0, [r1, r4]
	lsls r0, r0, #0x08
	str r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r3, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	lsls r2, r0, #0x01
	movs r4, #0x84
	lsls r4, r4, #0x01
	adds r1, r5, r4
	adds r1, r1, r2
	ldrh r4, [r1, #0x00]
	adds r3, #0x20
	strb r4, [r3, #0x00]
	ldr r3, _081374CC @ =0x00000239
	adds r1, r5, r3
	strb r4, [r1, #0x00]
	adds r2, r6, r2
	ldrh r2, [r2, #0x00]
	ldr r4, _081374D0 @ =0x0000023E
	adds r1, r5, r4
	strh r2, [r1, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _081374D4
	mov r1, sp
	movs r0, #0x00
	strb r0, [r1, #0x00]
	movs r0, #0x04
	b _081374DC
_081374CC: .4byte 0x00000239
_081374D0: .4byte 0x0000023E
_081374D4:
	mov r0, sp
	strb r1, [r0, #0x00]
	mov r1, sp
	movs r0, #0x06
_081374DC:
	strb r0, [r1, #0x01]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	add r0, sp
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_80478AC__11FieldObjectUc
	movs r3, #0xB3
	lsls r3, r3, #0x02
	adds r2, r5, r3
	ldr r0, [r5, #0x0C]
	str r0, [r2, #0x00]
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r1, r5, r4
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, #0x02
	beq _08137530
	cmp r0, #0x02
	bhi _08137520
	cmp r0, #0x00
	beq _0813752A
	b _08137548
_08137520:
	cmp r0, #0x04
	beq _08137536
	cmp r0, #0x06
	beq _08137540
	b _08137548
_0813752A:
	movs r2, #0x38
	ldsh r0, [r6, r2]
	b _0813753A
_08137530:
	movs r3, #0x3E
	ldsh r0, [r6, r3]
	b _08137544
_08137536:
	movs r4, #0x3A
	ldsh r0, [r6, r4]
_0813753A:
	lsls r0, r0, #0x08
	str r0, [r1, #0x00]
	b _08137548
_08137540:
	movs r1, #0x3C
	ldsh r0, [r6, r1]
_08137544:
	lsls r0, r0, #0x08
	str r0, [r2, #0x00]
_08137548:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8137550
sub_8137550:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	mov r9, r0
	adds r0, #0x58
	str r0, [sp, #0x010]
	movs r2, #0x80
	lsls r2, r2, #0x01
	add r2, r9
	str r2, [sp, #0x014]
	mov r3, r9
	ldr r0, [r3, #0x0C]
	cmp r0, #0x00
	bge _08137574
	adds r0, #0xFF
_08137574:
	asrs r6, r0, #0x08
	mov r4, r9
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08137580
	adds r0, #0xFF
_08137580:
	asrs r7, r0, #0x08
	ldr r2, [r1, #0x10]
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0813758C
	adds r0, #0xFF
_0813758C:
	asrs r3, r0, #0x08
	ldr r4, [sp, #0x014]
	ldrh r0, [r4, #0x38]
	subs r0, r3, r0
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r8, r0
	ldr r2, [sp, #0x014]
	ldrh r0, [r2, #0x3A]
	adds r0, r0, r3
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r10, r0
	ldr r1, [r1, #0x0C]
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _081375B0
	adds r0, #0xFF
_081375B0:
	asrs r2, r0, #0x08
	ldr r3, [sp, #0x014]
	ldrh r0, [r3, #0x3C]
	subs r0, r2, r0
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x018]
	ldr r4, [sp, #0x014]
	ldrh r0, [r4, #0x3E]
	adds r0, r0, r2
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x01C]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r1, #0x98
	lsls r1, r1, #0x01
	add r1, r9
	adds r1, r1, r0
	movs r0, #0x9B
	lsls r0, r0, #0x01
	add r0, r9
	ldrb r2, [r0, #0x00]
	movs r3, #0x01
	adds r0, r3, #0x0
	ands r0, r2
	movs r2, #0x00
	ldsh r4, [r1, r2]
	muls r0, r4
	movs r5, #0x00
	lsls r0, r0, #0x10
	asrs r2, r0, #0x10
	subs r0, r7, r2
	mov r12, r0
	mov r1, r8
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	str r0, [sp, #0x020]
	cmp r12, r0
	ble _08137610
	movs r0, #0x00
	movs r5, #0x01
	str r0, [sp, #0x000]
_08137610:
	adds r0, r7, r2
	mov r8, r0
	mov r1, r10
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	str r0, [sp, #0x024]
	cmp r8, r0
	bge _0813762E
	adds r0, r5, #0x0
	adds r1, r0, #0x1
	lsls r1, r1, #0x10
	lsrs r5, r1, #0x10
	lsls r0, r0, #0x02
	add r0, sp
	str r3, [r0, #0x00]
_0813762E:
	subs r1, r6, r2
	ldr r3, [sp, #0x018]
	lsls r0, r3, #0x10
	asrs r0, r0, #0x10
	mov r10, r0
	cmp r1, r10
	ble _0813764C
	adds r1, r5, #0x0
	adds r0, r1, #0x1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r1, #0x02
	add r1, sp
	movs r0, #0x02
	str r0, [r1, #0x00]
_0813764C:
	adds r1, r6, r2
	ldr r2, [sp, #0x01C]
	lsls r0, r2, #0x10
	asrs r0, r0, #0x10
	mov r8, r0
	cmp r1, r8
	bge _0813766A
	adds r1, r5, #0x0
	adds r0, r1, #0x1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r1, #0x02
	add r1, sp
	movs r0, #0x03
	str r0, [r1, #0x00]
_0813766A:
	cmp r5, #0x00
	beq _08137734
	bl sub_8199F30
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	bl sub_81DD77C
	lsls r0, r0, #0x02
	add r0, sp
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsrs r0, r0, #0x11
	muls r6, r0
	cmp r0, #0x00
	beq _0813768E
	movs r7, #0x00
_0813768E:
	cmp r5, #0x01
	beq _081376B4
	cmp r5, #0x01
	bgt _0813769C
	cmp r5, #0x00
	beq _081376A6
	b _081376DC
_0813769C:
	cmp r5, #0x02
	beq _081376C2
	cmp r5, #0x03
	beq _081376D0
	b _081376DC
_081376A6:
	subs r0, r7, r4
	ldr r3, [sp, #0x020]
	subs r7, r3, r7
	cmp r0, r3
	blt _081376DC
	negs r7, r4
	b _081376DC
_081376B4:
	adds r0, r7, r4
	ldr r1, [sp, #0x024]
	subs r7, r1, r7
	cmp r0, r1
	bgt _081376DC
	adds r7, r4, #0x0
	b _081376DC
_081376C2:
	subs r0, r6, r4
	mov r2, r10
	subs r6, r2, r6
	cmp r0, r10
	blt _081376DC
	negs r6, r4
	b _081376DC
_081376D0:
	adds r0, r6, r4
	mov r3, r8
	subs r6, r3, r6
	cmp r0, r8
	bgt _081376DC
	adds r6, r4, #0x0
_081376DC:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	add r1, r9
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	lsls r1, r5, #0x01
	ldr r0, [sp, #0x014]
	adds r0, #0x08
	adds r0, r0, r1
	ldrh r3, [r0, #0x00]
	ldr r0, _08137744 @ =0x00000239
	add r0, r9
	movs r4, #0x00
	strb r3, [r0, #0x00]
	adds r2, #0x20
	strb r3, [r2, #0x00]
	ldr r0, [sp, #0x014]
	adds r1, r0, r1
	ldrh r1, [r1, #0x00]
	ldr r0, _08137748 @ =0x0000023E
	add r0, r9
	strh r1, [r0, #0x00]
	ldr r1, [sp, #0x010]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r1, r2
	strh r5, [r0, #0x00]
	movs r3, #0xB0
	lsls r3, r3, #0x01
	adds r0, r1, r3
	strh r6, [r0, #0x00]
	subs r2, #0x16
	adds r0, r1, r2
	strh r7, [r0, #0x00]
	adds r3, #0x04
	adds r0, r1, r3
	strh r4, [r0, #0x00]
_08137734:
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08137744: .4byte 0x00000239
_08137748: .4byte 0x0000023E
	thumb_func_start sub_813774C
sub_813774C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	mov r8, r1
	movs r0, #0x58
	adds r0, r0, r7
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r7
	mov r10, r1
	movs r2, #0xA3
	lsls r2, r2, #0x01
	adds r4, r7, r2
	adds r1, r4, #0x0
	movs r6, #0x08
	movs r5, #0x00
_08137776:
	movs r3, #0x00
	ldsh r0, [r1, r3]
	adds r5, r5, r0
	adds r1, #0x02
	lsls r0, r6, #0x10
	ldr r2, _081378B8 @ =0xFFFF0000
	adds r0, r0, r2
	lsrs r6, r0, #0x10
	cmp r0, #0x00
	bgt _08137776
	movs r6, #0x00
	bl sub_8199F30
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	bl sub_81DD77C
	adds r5, r0, #0x0
	movs r3, #0x00
	ldsh r0, [r4, r3]
	mov r1, r10
	adds r1, #0x3E
	str r1, [sp, #0x004]
	mov r2, r10
	adds r2, #0x08
	str r2, [sp, #0x000]
	cmp r5, r0
	ble _081377C4
_081377AE:
	subs r5, r5, r0
	adds r4, #0x02
	lsls r0, r6, #0x10
	movs r3, #0x80
	lsls r3, r3, #0x09
	adds r0, r0, r3
	lsrs r6, r0, #0x10
	movs r1, #0x00
	ldsh r0, [r4, r1]
	cmp r5, r0
	bgt _081377AE
_081377C4:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x20
	bl sub_81DD77C
	lsls r1, r6, #0x10
	asrs r1, r1, #0x0B
	subs r1, #0x40
	mov r2, r8
	ldrb r2, [r2, #0x02]
	adds r1, r1, r2
	adds r1, r1, r0
	subs r1, #0x10
	lsls r1, r1, #0x18
	lsrs r5, r1, #0x18
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r3, [sp, #0x004]
	adds r0, r3, r0
	movs r4, #0x00
	ldsh r0, [r0, r4]
	lsls r2, r0, #0x04
	adds r6, r2, #0x0
	mov r1, r8
	ldr r0, [r1, #0x0C]
	cmp r0, #0x00
	bge _08137808
	adds r0, #0xFF
_08137808:
	asrs r4, r0, #0x08
	ldr r0, _081378BC @ =0x08198584
	movs r1, #0xFF
	ands r1, r5
	lsls r3, r1, #0x01
	adds r0, r3, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	muls r0, r2
	cmp r0, #0x00
	bge _08137822
	ldr r2, _081378C0 @ =0x00003FFF
	adds r0, r0, r2
_08137822:
	asrs r0, r0, #0x0E
	adds r0, r4, r0
	movs r1, #0xB0
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	mov r4, r8
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08137838
	adds r0, #0xFF
_08137838:
	asrs r1, r0, #0x08
	ldr r0, _081378C4 @ =0x08198504
	adds r0, r3, r0
	movs r2, #0x00
	ldsh r0, [r0, r2]
	muls r0, r6
	cmp r0, #0x00
	bge _0813784C
	ldr r3, _081378C0 @ =0x00003FFF
	adds r0, r0, r3
_0813784C:
	asrs r0, r0, #0x0E
	adds r0, r1, r0
	movs r2, #0xB1
	lsls r2, r2, #0x01
	add r2, r9
	strh r0, [r2, #0x00]
	ldr r1, [r7, #0x14]
	cmp r1, #0x00
	bge _08137860
	adds r1, #0xFF
_08137860:
	asrs r1, r1, #0x08
	movs r0, #0xB2
	lsls r0, r0, #0x01
	add r0, r9
	strh r1, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xBC
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r1, r7, r4
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x0F
	ldr r3, [sp, #0x000]
	adds r1, r3, r0
	ldrh r3, [r1, #0x00]
	subs r4, #0x5B
	adds r1, r7, r4
	strb r3, [r1, #0x00]
	adds r2, #0x20
	strb r3, [r2, #0x00]
	add r0, r10
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x04
	ldr r2, _081378C8 @ =0x0000023E
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081378B8: .4byte 0xFFFF0000
_081378BC: .4byte 0x08198584
_081378C0: .4byte 0x00003FFF
_081378C4: .4byte 0x08198504
_081378C8: .4byte 0x0000023E
	thumb_func_start sub_81378CC
sub_81378CC:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r5, r1, #0x18
	adds r6, r4, #0x0
	adds r6, #0x58
	ldr r1, [r4, #0x0C]
	cmp r1, #0x00
	bge _081378E0
	adds r1, #0xFF
_081378E0:
	asrs r1, r1, #0x08
	movs r7, #0xE2
	lsls r7, r7, #0x01
	adds r0, r4, r7
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _081378F2
	adds r0, #0xFF
_081378F2:
	asrs r0, r0, #0x08
	movs r7, #0xE3
	lsls r7, r7, #0x01
	adds r1, r4, r7
	strh r0, [r1, #0x00]
	ldr r1, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _08137908
	adds r1, #0xFF
_08137908:
	asrs r1, r1, #0x08
	movs r7, #0xE4
	lsls r7, r7, #0x01
	adds r0, r4, r7
	strh r1, [r0, #0x00]
	cmp r5, #0x01
	bne _0813791E
	ldr r0, [r4, #0x0C]
	adds r2, r2, r0
	ldr r0, [r4, #0x10]
	adds r3, r3, r0
_0813791E:
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r4, r0
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r1, r4, r5
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	movs r7, #0xB3
	lsls r7, r7, #0x02
	adds r0, r4, r7
	str r2, [r0, #0x00]
	movs r1, #0xB4
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	cmp r2, r0
	ble _08137954
	ldr r2, _08137950 @ =0x0000023E
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	b _0813796A
_08137950: .4byte 0x0000023E
_08137954:
	cmp r2, r0
	bge _08137968
	ldr r5, _08137964 @ =0x0000023E
	adds r0, r4, r5
	ldrh r0, [r0, #0x00]
	negs r1, r0
	b _0813796A
	.byte 0x00, 0x00
_08137964: .4byte 0x0000023E
_08137968:
	movs r1, #0x00
_0813796A:
	ldr r7, _08137988 @ =0x00000242
	adds r0, r4, r7
	strh r1, [r0, #0x00]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	cmp r3, r0
	ble _08137990
	ldr r3, _0813798C @ =0x0000023E
	adds r0, r4, r3
	ldrh r2, [r0, #0x00]
	b _081379A6
	.byte 0x00, 0x00
_08137988: .4byte 0x00000242
_0813798C: .4byte 0x0000023E
_08137990:
	cmp r3, r0
	bge _081379A4
	ldr r5, _081379A0 @ =0x0000023E
	adds r0, r4, r5
	ldrh r0, [r0, #0x00]
	negs r2, r0
	b _081379A6
	.byte 0x00, 0x00
_081379A0: .4byte 0x0000023E
_081379A4:
	movs r2, #0x00
_081379A6:
	movs r7, #0x91
	lsls r7, r7, #0x02
	adds r0, r4, r7
	movs r1, #0x00
	strh r2, [r0, #0x00]
	ldr r0, _081379E4 @ =0x000002DA
	adds r3, r4, r0
	strh r2, [r3, #0x00]
	ldr r2, _081379E8 @ =0x000002DE
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r5, #0xB6
	lsls r5, r5, #0x02
	adds r2, r4, r5
	ldrh r0, [r2, #0x00]
	ldrh r1, [r3, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _081379EC
	movs r7, #0x00
	ldsh r0, [r2, r7]
	movs r2, #0x00
	ldsh r1, [r3, r2]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _081379EE
	.byte 0x00, 0x00
_081379E4: .4byte 0x000002DA
_081379E8: .4byte 0x000002DE
_081379EC:
	movs r0, #0xFF
_081379EE:
	strb r0, [r4, #0x02]
	ldr r3, _08137A48 @ =0x03001038
	movs r5, #0xB3
	lsls r5, r5, #0x02
	adds r0, r4, r5
	movs r7, #0xAF
	lsls r7, r7, #0x02
	adds r1, r4, r7
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	adds r1, r0, #0x0
	muls r1, r0
	adds r0, r1, #0x0
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r1, r4, r2
	subs r5, #0x0C
	adds r2, r4, r5
	ldr r1, [r1, #0x00]
	ldr r2, [r2, #0x00]
	subs r1, r1, r2
	adds r7, r1, #0x0
	muls r7, r1
	adds r1, r7, #0x0
	adds r0, r0, r1
	ldr r1, [r3, #0x00]
	bl _call_via_r1
	movs r2, #0xBA
	lsls r2, r2, #0x01
	adds r1, r6, r2
	str r0, [r1, #0x00]
	adds r2, r6, #0x0
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x04
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08137A48: .4byte 0x03001038
	thumb_func_start sub_8137A4C
sub_8137A4C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r6, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r4, r1, #0x18
	movs r0, #0x58
	adds r0, r0, r6
	mov r9, r0
	ldr r1, [r6, #0x0C]
	cmp r1, #0x00
	bge _08137A68
	adds r1, #0xFF
_08137A68:
	asrs r1, r1, #0x08
	movs r5, #0xE2
	lsls r5, r5, #0x01
	adds r0, r6, r5
	strh r1, [r0, #0x00]
	ldr r0, [r6, #0x10]
	cmp r0, #0x00
	bge _08137A7A
	adds r0, #0xFF
_08137A7A:
	asrs r0, r0, #0x08
	movs r5, #0xE3
	lsls r5, r5, #0x01
	adds r1, r6, r5
	strh r0, [r1, #0x00]
	ldr r1, [r6, #0x14]
	ldr r0, [r6, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _08137A90
	adds r1, #0xFF
_08137A90:
	asrs r1, r1, #0x08
	movs r5, #0xE4
	lsls r5, r5, #0x01
	adds r0, r6, r5
	strh r1, [r0, #0x00]
	cmp r4, #0x01
	bne _08137AA6
	ldr r0, [r6, #0x0C]
	adds r2, r2, r0
	ldr r0, [r6, #0x10]
	adds r3, r3, r0
_08137AA6:
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r6, r0
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x00]
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r1, r6, r5
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r6, r1
	str r2, [r0, #0x00]
	adds r5, #0x10
	adds r0, r6, r5
	str r3, [r0, #0x00]
	ldr r0, [r6, #0x0C]
	subs r0, r2, r0
	cmp r0, #0x00
	bge _08137AD2
	adds r0, #0x03
_08137AD2:
	asrs r0, r0, #0x02
	ldr r1, _08137B74 @ =0x00000242
	adds r1, r1, r6
	mov r8, r1
	strh r0, [r1, #0x00]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldr r0, [r6, #0x10]
	subs r1, r3, r0
	cmp r1, #0x00
	bge _08137AEE
	adds r1, #0x03
_08137AEE:
	asrs r1, r1, #0x02
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r7, r6, r3
	strh r1, [r7, #0x00]
	ldr r5, _08137B78 @ =0x000002DA
	adds r0, r6, r5
	strh r1, [r0, #0x00]
	ldr r5, _08137B7C @ =0x03001038
	mov r1, r8
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r3, r0, #0x0
	muls r3, r0
	adds r0, r3, #0x0
	movs r2, #0x00
	ldsh r1, [r7, r2]
	adds r3, r1, #0x0
	muls r3, r1
	adds r1, r3, #0x0
	adds r0, r0, r1
	ldr r1, [r5, #0x00]
	bl _call_via_r1
	adds r4, r0, #0x0
	ldr r0, _08137B80 @ =0x0819832C
	ldr r1, _08137B84 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r5, #0x00]
	adds r2, r2, r0
	ldr r5, _08137B88 @ =0x0000023E
	adds r0, r6, r5
	movs r3, #0x00
	ldsh r1, [r0, r3]
	adds r0, r4, #0x0
	bl _call_via_r2
	lsls r0, r0, #0x02
	adds r5, #0xA2
	adds r1, r6, r5
	strh r0, [r1, #0x00]
	movs r1, #0xE6
	lsls r1, r1, #0x01
	adds r0, r6, r1
	lsls r4, r4, #0x02
	str r4, [r0, #0x00]
	ldr r2, _08137B8C @ =0x000002DE
	adds r1, r6, r2
	movs r0, #0x00
	strh r0, [r1, #0x00]
	mov r3, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r7, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _08137B90
	movs r5, #0x00
	ldsh r0, [r3, r5]
	movs r2, #0x00
	ldsh r1, [r7, r2]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08137B92
_08137B74: .4byte 0x00000242
_08137B78: .4byte 0x000002DA
_08137B7C: .4byte 0x03001038
_08137B80: .4byte 0x0819832C
_08137B84: .4byte 0x08198220
_08137B88: .4byte 0x0000023E
_08137B8C: .4byte 0x000002DE
_08137B90:
	movs r0, #0xFF
_08137B92:
	strb r0, [r6, #0x02]
	mov r2, r9
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x04
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8137BB0
sub_8137BB0:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r4, r1, #0x18
	ldr r1, [r5, #0x0C]
	cmp r1, #0x00
	bge _08137BC0
	adds r1, #0xFF
_08137BC0:
	asrs r1, r1, #0x08
	movs r6, #0xE2
	lsls r6, r6, #0x01
	adds r0, r5, r6
	strh r1, [r0, #0x00]
	ldr r0, [r5, #0x10]
	cmp r0, #0x00
	bge _08137BD2
	adds r0, #0xFF
_08137BD2:
	asrs r0, r0, #0x08
	movs r6, #0xE3
	lsls r6, r6, #0x01
	adds r1, r5, r6
	strh r0, [r1, #0x00]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _08137BE8
	adds r1, #0xFF
_08137BE8:
	asrs r1, r1, #0x08
	movs r6, #0xE4
	lsls r6, r6, #0x01
	adds r0, r5, r6
	strh r1, [r0, #0x00]
	cmp r4, #0x01
	bne _08137BFE
	ldr r0, [r5, #0x0C]
	adds r2, r2, r0
	ldr r0, [r5, #0x10]
	adds r3, r3, r0
_08137BFE:
	movs r0, #0xB3
	lsls r0, r0, #0x02
	adds r1, r5, r0
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r6, #0xB4
	lsls r6, r6, #0x02
	adds r1, r5, r6
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xAF
	lsls r1, r1, #0x02
	adds r0, r5, r1
	str r2, [r0, #0x00]
	subs r6, #0x10
	adds r0, r5, r6
	str r3, [r0, #0x00]
	ldr r4, _08137CC4 @ =0x03001038
	ldr r0, [r5, #0x0C]
	subs r2, r2, r0
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _08137C2E
	adds r0, r2, #0x3
_08137C2E:
	asrs r0, r0, #0x02
	muls r0, r2
	cmp r0, #0x00
	bge _08137C38
	adds r0, #0x03
_08137C38:
	asrs r2, r0, #0x02
	ldr r0, [r5, #0x10]
	subs r3, r3, r0
	adds r0, r3, #0x0
	cmp r3, #0x00
	bge _08137C46
	adds r0, r3, #0x3
_08137C46:
	asrs r0, r0, #0x02
	muls r0, r3
	cmp r0, #0x00
	bge _08137C50
	adds r0, #0x03
_08137C50:
	asrs r0, r0, #0x02
	adds r0, r2, r0
	ldr r1, [r4, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	ldr r0, _08137CC8 @ =0x0000023E
	adds r2, r5, r0
	ldrh r3, [r2, #0x00]
	movs r6, #0xB6
	lsls r6, r6, #0x02
	adds r0, r5, r6
	strh r3, [r0, #0x00]
	ldrh r3, [r2, #0x00]
	subs r6, #0x96
	adds r0, r5, r6
	strh r3, [r0, #0x00]
	movs r0, #0x00
	ldsh r3, [r2, r0]
	lsls r1, r1, #0x03
	adds r1, r3, r1
	ldr r0, _08137CCC @ =0x0819832C
	ldr r2, _08137CD0 @ =0x08198220
	subs r0, r0, r2
	ldr r4, [r4, #0x00]
	adds r4, r4, r0
	negs r0, r3
	muls r0, r3
	lsrs r2, r1, #0x1F
	adds r2, r1, r2
	asrs r2, r2, #0x01
	adds r0, r0, r2
	bl _call_via_r4
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r1, r5, r2
	negs r0, r0
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08137CA6
	movs r0, #0x01
	str r0, [r1, #0x00]
_08137CA6:
	ldr r3, _08137CD4 @ =0x000002DE
	adds r1, r5, r3
	movs r0, #0x00
	strh r0, [r1, #0x00]
	adds r2, r5, #0x0
	adds r2, #0xF8
	ldrh r0, [r2, #0x00]
	movs r6, #0x80
	lsls r6, r6, #0x04
	adds r1, r6, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08137CC4: .4byte 0x03001038
_08137CC8: .4byte 0x0000023E
_08137CCC: .4byte 0x0819832C
_08137CD0: .4byte 0x08198220
_08137CD4: .4byte 0x000002DE
	thumb_func_start sub_8137CD8
sub_8137CD8:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	mov r12, r1
	adds r7, r4, #0x0
	adds r7, #0x58
	ldr r1, [r4, #0x0C]
	cmp r1, #0x00
	bge _08137CEE
	adds r1, #0xFF
_08137CEE:
	asrs r1, r1, #0x08
	movs r5, #0xE2
	lsls r5, r5, #0x01
	adds r0, r4, r5
	movs r5, #0x00
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08137D02
	adds r0, #0xFF
_08137D02:
	asrs r0, r0, #0x08
	movs r6, #0xE3
	lsls r6, r6, #0x01
	adds r1, r4, r6
	strh r0, [r1, #0x00]
	ldr r1, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _08137D18
	adds r1, #0xFF
_08137D18:
	asrs r1, r1, #0x08
	movs r6, #0xE4
	lsls r6, r6, #0x01
	adds r0, r4, r6
	strh r1, [r0, #0x00]
	mov r0, r12
	cmp r0, #0x01
	bne _08137D30
	ldr r0, [r4, #0x0C]
	adds r2, r2, r0
	ldr r0, [r4, #0x10]
	adds r3, r3, r0
_08137D30:
	movs r6, #0xAF
	lsls r6, r6, #0x02
	adds r1, r4, r6
	str r5, [r1, #0x00]
	adds r6, #0x04
	adds r0, r4, r6
	str r5, [r0, #0x00]
	adds r6, #0x0C
	adds r0, r4, r6
	str r2, [r0, #0x00]
	adds r6, #0x04
	adds r0, r4, r6
	str r3, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	cmp r2, r0
	ble _08137D5C
	ldr r1, _08137D58 @ =0x0000023E
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	b _08137D74
_08137D58: .4byte 0x0000023E
_08137D5C:
	cmp r2, r0
	bge _08137D70
	ldr r2, _08137D6C @ =0x0000023E
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	negs r1, r0
	b _08137D74
	.byte 0x00, 0x00
_08137D6C: .4byte 0x0000023E
_08137D70:
	str r5, [r1, #0x00]
	movs r1, #0x00
_08137D74:
	ldr r5, _08137D90 @ =0x00000242
	adds r0, r4, r5
	strh r1, [r0, #0x00]
	movs r6, #0xB6
	lsls r6, r6, #0x02
	adds r0, r4, r6
	strh r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	cmp r3, r0
	ble _08137D98
	ldr r1, _08137D94 @ =0x0000023E
	adds r0, r4, r1
	ldrh r2, [r0, #0x00]
	b _08137DB8
_08137D90: .4byte 0x00000242
_08137D94: .4byte 0x0000023E
_08137D98:
	cmp r3, r0
	bge _08137DAC
	ldr r2, _08137DA8 @ =0x0000023E
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	negs r2, r0
	b _08137DB8
	.byte 0x00, 0x00
_08137DA8: .4byte 0x0000023E
_08137DAC:
	movs r3, #0xB0
	lsls r3, r3, #0x02
	adds r1, r4, r3
	movs r0, #0x00
	str r0, [r1, #0x00]
	movs r2, #0x00
_08137DB8:
	movs r5, #0x91
	lsls r5, r5, #0x02
	adds r0, r4, r5
	movs r1, #0x00
	strh r2, [r0, #0x00]
	ldr r6, _08137DF4 @ =0x000002DA
	adds r3, r4, r6
	strh r2, [r3, #0x00]
	ldr r2, _08137DF8 @ =0x000002DE
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	adds r5, #0x94
	adds r2, r4, r5
	ldrh r0, [r2, #0x00]
	ldrh r1, [r3, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _08137DFC
	movs r6, #0x00
	ldsh r0, [r2, r6]
	movs r2, #0x00
	ldsh r1, [r3, r2]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08137DFE
	.byte 0x00, 0x00
_08137DF4: .4byte 0x000002DA
_08137DF8: .4byte 0x000002DE
_08137DFC:
	movs r0, #0xFF
_08137DFE:
	strb r0, [r4, #0x02]
	ldr r3, _08137E4C @ =0x03001038
	movs r5, #0xB3
	lsls r5, r5, #0x02
	adds r0, r4, r5
	ldr r0, [r0, #0x00]
	ldr r1, [r4, #0x0C]
	subs r0, r0, r1
	adds r6, r0, #0x0
	muls r6, r0
	adds r0, r6, #0x0
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	ldr r2, [r4, #0x10]
	subs r1, r1, r2
	adds r5, r1, #0x0
	muls r5, r1
	adds r1, r5, #0x0
	adds r0, r0, r1
	ldr r1, [r3, #0x00]
	bl _call_via_r1
	movs r6, #0xBA
	lsls r6, r6, #0x01
	adds r1, r7, r6
	str r0, [r1, #0x00]
	adds r2, r7, #0x0
	adds r2, #0xA0
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x04
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08137E4C: .4byte 0x03001038
	thumb_func_start sub_8137E50
sub_8137E50:
	push {r4, lr}
	adds r3, r0, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, #0x07
	bls _08137E62
	b _08137F5A
_08137E62:
	lsls r0, r0, #0x02
	ldr r1, _08137E6C @ =0x08137E70
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_08137E6C: .4byte 0x08137E70
	.byte 0x90, 0x7E, 0x13, 0x08, 0xA8, 0x7E, 0x13, 0x08, 0xBC, 0x7E, 0x13, 0x08, 0xD4, 0x7E, 0x13, 0x08
	.byte 0xE8, 0x7E, 0x13, 0x08, 0x00, 0x7F, 0x13, 0x08, 0x20, 0x7F, 0x13, 0x08, 0x40, 0x7F, 0x13, 0x08
	.byte 0xB6, 0x20, 0x80, 0x00, 0x19, 0x18, 0x00, 0x20, 0x08, 0x80, 0x02, 0x49, 0x58, 0x18, 0x00, 0x88
	.byte 0x57, 0xE0, 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00, 0x03, 0x4C, 0x1A, 0x19, 0x11, 0x88, 0x9A, 0x34
	.byte 0x18, 0x19, 0x01, 0x80, 0x4C, 0xE0, 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00, 0x04, 0x4C, 0x18, 0x19
	.byte 0x01, 0x88, 0xB6, 0x22, 0x92, 0x00, 0x98, 0x18, 0x00, 0x22, 0x01, 0x80, 0x31, 0xE0, 0x00, 0x00
	.byte 0x3E, 0x02, 0x00, 0x00, 0x03, 0x48, 0x1A, 0x18, 0x11, 0x88, 0xB6, 0x24, 0xA4, 0x00, 0x18, 0x19
	.byte 0x01, 0x80, 0x14, 0xE0, 0x3E, 0x02, 0x00, 0x00, 0xB6, 0x24, 0xA4, 0x00, 0x19, 0x19, 0x00, 0x20
	.byte 0x08, 0x80, 0x02, 0x49, 0x58, 0x18, 0x01, 0x88, 0x0A, 0xE0, 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00
	.byte 0x05, 0x4C, 0x1A, 0x19, 0x10, 0x88, 0x40, 0x42, 0x9A, 0x34, 0x19, 0x19, 0x08, 0x80, 0x11, 0x88
	.byte 0x02, 0x4A, 0x98, 0x18, 0x01, 0x80, 0x20, 0xE0, 0x3E, 0x02, 0x00, 0x00, 0xDA, 0x02, 0x00, 0x00
	.byte 0x06, 0x4C, 0x18, 0x19, 0x00, 0x88, 0x40, 0x42, 0xB6, 0x22, 0x92, 0x00, 0x99, 0x18, 0x00, 0x22
	.byte 0x08, 0x80, 0x9C, 0x34, 0x18, 0x19, 0x02, 0x80, 0x0F, 0xE0, 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00
	.byte 0x14, 0x48, 0x1A, 0x18, 0x10, 0x88, 0x40, 0x42, 0xB6, 0x24, 0xA4, 0x00, 0x19, 0x19, 0x08, 0x80
	.byte 0x10, 0x88, 0x40, 0x42, 0x10, 0x4A, 0x99, 0x18, 0x08, 0x80
_08137F5A:
	movs r4, #0xB6
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldrh r1, [r0, #0x00]
	ldr r2, _08137F9C @ =0x00000242
	adds r0, r3, r2
	movs r2, #0x00
	strh r1, [r0, #0x00]
	adds r4, #0x02
	adds r0, r3, r4
	ldrh r1, [r0, #0x00]
	subs r4, #0x96
	adds r0, r3, r4
	strh r1, [r0, #0x00]
	ldr r1, _08137FA0 @ =0x000002DE
	adds r0, r3, r1
	strh r2, [r0, #0x00]
	adds r2, r3, #0x0
	adds r2, #0xF8
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x04
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00, 0xDA, 0x02, 0x00, 0x00
_08137F9C: .4byte 0x00000242
_08137FA0: .4byte 0x000002DE
	thumb_func_start sub_8137FA4
sub_8137FA4:
	push {r4, r5, lr}
	mov r12, r0
	movs r0, #0xE8
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r1, [r0, #0x00]
	lsls r1, r1, #0x01
	movs r0, #0x90
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldrh r4, [r0, #0x00]
	movs r5, #0x97
	lsls r5, r5, #0x02
	add r5, r12
	ldr r1, [r5, #0x00]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08138050
	cmp r4, #0x00
	beq _08138040
	ldr r2, _08138034 @ =0x000002B6
	add r2, r12
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xDF
	lsls r0, r0, #0x01
	add r0, r12
	movs r3, #0x00
	strh r4, [r0, #0x00]
	movs r1, #0xE0
	lsls r1, r1, #0x01
	add r1, r12
	movs r0, #0xE6
	lsls r0, r0, #0x01
	add r0, r12
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	movs r2, #0x93
	lsls r2, r2, #0x02
	add r2, r12
	mov r1, r12
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0x94
	lsls r1, r1, #0x02
	add r1, r12
	mov r2, r12
	ldr r0, [r2, #0x18]
	str r0, [r1, #0x00]
	movs r1, #0x95
	lsls r1, r1, #0x02
	add r1, r12
	ldr r0, _08138038 @ =0x0000023E
	add r0, r12
	movs r4, #0x00
	ldsh r0, [r0, r4]
	str r0, [r1, #0x00]
	str r3, [r5, #0x00]
	ldr r2, _0813803C @ =0x000002B5
	add r2, r12
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	b _0813804C
_08138034: .4byte 0x000002B6
_08138038: .4byte 0x0000023E
_0813803C: .4byte 0x000002B5
_08138040:
	ldr r2, _08138058 @ =0x000002B6
	add r2, r12
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
_0813804C:
	orrs r0, r1
	strb r0, [r2, #0x00]
_08138050:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138058: .4byte 0x000002B6
	thumb_func_start sub_813805C
sub_813805C:
	push {r4, r5, r6, lr}
	adds r3, r0, #0x0
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrh r1, [r0, #0x00]
	lsls r1, r1, #0x01
	movs r2, #0x88
	lsls r2, r2, #0x01
	adds r0, r3, r2
	adds r0, r0, r1
	ldrh r4, [r0, #0x00]
	adds r2, #0x08
	adds r0, r3, r2
	adds r0, r0, r1
	ldrh r2, [r0, #0x00]
	movs r0, #0x97
	lsls r0, r0, #0x02
	adds r6, r3, r0
	ldr r1, [r6, #0x00]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	bne _08138104
	lsls r0, r4, #0x10
	asrs r4, r0, #0x10
	lsls r0, r2, #0x10
	asrs r5, r0, #0x10
	adds r0, r4, #0x0
	orrs r0, r5
	cmp r0, #0x00
	beq _081380F4
	ldr r1, _081380EC @ =0x000002B6
	adds r2, r3, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x93
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r0, [r3, #0x14]
	ldr r1, [r3, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r2, #0x94
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r0, [r3, #0x18]
	str r0, [r1, #0x00]
	movs r0, #0x95
	lsls r0, r0, #0x02
	adds r1, r3, r0
	adds r2, #0x08
	adds r0, r3, r2
	str r4, [r0, #0x00]
	str r4, [r1, #0x00]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r3, r1
	str r5, [r0, #0x00]
	movs r0, #0x00
	str r0, [r6, #0x00]
	ldr r0, _081380F0 @ =0x000002B5
	adds r2, r3, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	b _08138100
	.byte 0x00, 0x00
_081380EC: .4byte 0x000002B6
_081380F0: .4byte 0x000002B5
_081380F4:
	ldr r1, _0813810C @ =0x000002B6
	adds r2, r3, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
_08138100:
	orrs r0, r1
	strb r0, [r2, #0x00]
_08138104:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813810C: .4byte 0x000002B6
	.byte 0xF0, 0xB5, 0x05, 0x1C, 0x97, 0x20, 0x80, 0x00, 0x2F, 0x18, 0x39, 0x68, 0x01, 0x20, 0x40, 0x42
	.byte 0x81, 0x42, 0x51, 0xD1, 0xE6, 0x21, 0x49, 0x00, 0x6E, 0x18, 0x30, 0x68, 0x00, 0x28, 0x43, 0xD0
	.byte 0x1F, 0x4B, 0xEA, 0x18, 0x11, 0x78, 0x7F, 0x20, 0x08, 0x40, 0x41, 0x21, 0x49, 0x42, 0x08, 0x40
	.byte 0x10, 0x70, 0x69, 0x69, 0xA8, 0x69, 0x09, 0x18, 0x00, 0x29, 0x00, 0xDA, 0xFF, 0x31, 0x09, 0x12
	.byte 0xDE, 0x20, 0x40, 0x00, 0x2A, 0x18, 0x10, 0x88, 0x09, 0x1A, 0xDF, 0x23, 0x5B, 0x00, 0xE8, 0x18
	.byte 0x00, 0x23, 0x01, 0x80, 0xE0, 0x20, 0x40, 0x00, 0x2C, 0x18, 0x30, 0x68, 0x40, 0x00, 0x20, 0x60
	.byte 0x93, 0x26, 0xB6, 0x00, 0xA9, 0x19, 0x00, 0x26, 0x90, 0x5F, 0x00, 0x02, 0x08, 0x60, 0x94, 0x21
	.byte 0x89, 0x00, 0x68, 0x18, 0x03, 0x60, 0x95, 0x23, 0x9B, 0x00, 0xEA, 0x18, 0x09, 0x4E, 0xA8, 0x19
	.byte 0x00, 0x23, 0xC1, 0x5E, 0xC8, 0x0F, 0x09, 0x18, 0x49, 0x10, 0x11, 0x60, 0xC9, 0x00, 0x20, 0x68
	.byte 0xA2, 0xF0, 0x80, 0xFC, 0x38, 0x60, 0x77, 0x36, 0xAA, 0x19, 0x10, 0x78, 0x08, 0x21, 0x09, 0xE0
	.byte 0xB6, 0x02, 0x00, 0x00, 0x3E, 0x02, 0x00, 0x00, 0x05, 0x48, 0x2A, 0x18, 0x10, 0x78, 0x80, 0x21
	.byte 0x08, 0x43, 0x40, 0x21, 0x08, 0x43, 0x10, 0x70, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	.byte 0xB6, 0x02, 0x00, 0x00
	thumb_func_start sub_81381D4
sub_81381D4:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r1, _08138298 @ =0x00000216
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08138292
	movs r4, #0xB6
	lsls r4, r4, #0x02
	adds r2, r3, r4
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r3, #0x0C]
	adds r0, r0, r1
	str r0, [r3, #0x0C]
	ldr r1, _0813829C @ =0x000002DA
	adds r0, r3, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r3, #0x10]
	adds r0, r0, r1
	str r0, [r3, #0x10]
	ldr r0, _081382A0 @ =0x000002DE
	adds r1, r3, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0x00
	ldsh r2, [r2, r1]
	cmp r2, #0x00
	ble _0813822A
	ldr r0, [r3, #0x0C]
	movs r4, #0x80
	lsls r4, r4, #0x01
	adds r0, r0, r4
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r3, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _08138244
_0813822A:
	cmp r2, #0x00
	bge _08138240
	ldr r0, [r3, #0x0C]
	ldr r1, _081382A4 @ =0xFFFFFF00
	adds r0, r0, r1
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r3, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	blt _08138244
_08138240:
	cmp r2, #0x00
	bne _0813824E
_08138244:
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x0C]
_0813824E:
	ldr r4, _0813829C @ =0x000002DA
	adds r0, r3, r4
	movs r1, #0x00
	ldsh r2, [r0, r1]
	cmp r2, #0x00
	ble _0813826E
	ldr r0, [r3, #0x10]
	movs r4, #0x80
	lsls r4, r4, #0x01
	adds r0, r0, r4
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r1, r3, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _08138288
_0813826E:
	cmp r2, #0x00
	bge _08138284
	ldr r0, [r3, #0x10]
	ldr r1, _081382A4 @ =0xFFFFFF00
	adds r0, r0, r1
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r1, r3, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	blt _08138288
_08138284:
	cmp r2, #0x00
	bne _08138292
_08138288:
	movs r1, #0xB4
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x10]
_08138292:
	pop {r4}
	pop {r0}
	bx r0
_08138298: .4byte 0x00000216
_0813829C: .4byte 0x000002DA
_081382A0: .4byte 0x000002DE
_081382A4: .4byte 0xFFFFFF00
	thumb_func_start sub_81382A8
sub_81382A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r6, r0, #0x0
	ldr r1, _081382E8 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08138348
	ldr r2, _081382EC @ =0x000002DE
	adds r7, r6, r2
	ldrh r0, [r7, #0x00]
	adds r0, #0x01
	strh r0, [r7, #0x00]
	movs r3, #0xB8
	lsls r3, r3, #0x02
	adds r5, r6, r3
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	ldrh r1, [r5, #0x00]
	cmp r0, r1
	bcc _081382F0
	subs r2, #0x12
	adds r0, r6, r2
	ldr r0, [r0, #0x00]
	str r0, [r6, #0x0C]
	subs r3, #0x10
	adds r0, r6, r3
	ldr r0, [r0, #0x00]
	b _08138346
_081382E8: .4byte 0x00000216
_081382EC: .4byte 0x000002DE
_081382F0:
	ldr r0, _08138354 @ =0x03001038
	mov r8, r0
	ldr r4, _08138358 @ =0x0819832C
	ldr r0, _0813835C @ =0x08198220
	subs r4, r4, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldrh r1, [r7, #0x00]
	movs r3, #0xB6
	lsls r3, r3, #0x02
	adds r0, r6, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r1
	ldrh r1, [r5, #0x00]
	bl _call_via_r2
	lsls r0, r0, #0x02
	movs r2, #0xAF
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r6, #0x0C]
	mov r3, r8
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	ldrh r1, [r7, #0x00]
	ldr r3, _08138360 @ =0x000002DA
	adds r0, r6, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r1
	ldrh r1, [r5, #0x00]
	bl _call_via_r2
	lsls r0, r0, #0x02
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
_08138346:
	str r0, [r6, #0x10]
_08138348:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138354: .4byte 0x03001038
_08138358: .4byte 0x0819832C
_0813835C: .4byte 0x08198220
_08138360: .4byte 0x000002DA
	thumb_func_start sub_8138364
sub_8138364:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	ldr r1, _08138478 @ =0x00000216
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08138466
	ldr r2, _0813847C @ =0x000002DE
	adds r1, r7, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0xAF
	lsls r1, r1, #0x02
	adds r0, r7, r1
	subs r2, #0x12
	adds r2, r7, r2
	str r2, [sp, #0x000]
	ldr r1, [r0, #0x00]
	ldr r0, [r2, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _081383A2
	adds r0, #0x03
_081383A2:
	asrs r3, r0, #0x02
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r7, r1
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r2, r2, r7
	mov r10, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r2, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _081383BE
	adds r0, #0x03
_081383BE:
	asrs r5, r0, #0x02
	adds r0, r3, #0x0
	orrs r0, r5
	cmp r0, #0x00
	beq _08138420
	ldr r0, _08138480 @ =0x03001038
	mov r9, r0
	adds r0, r3, #0x0
	muls r0, r3
	adds r1, r5, #0x0
	muls r1, r5
	adds r0, r0, r1
	mov r2, r9
	ldr r1, [r2, #0x00]
	str r3, [sp, #0x004]
	bl _call_via_r1
	mov r8, r0
	ldr r4, _08138484 @ =0x0819832C
	ldr r0, _08138488 @ =0x08198220
	subs r4, r4, r0
	mov r0, r9
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r6, r7, r1
	movs r1, #0x00
	ldsh r0, [r6, r1]
	ldr r3, [sp, #0x004]
	muls r0, r3
	mov r1, r8
	bl _call_via_r2
	ldr r1, [r7, #0x0C]
	adds r1, r1, r0
	str r1, [r7, #0x0C]
	mov r0, r9
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	movs r1, #0x00
	ldsh r0, [r6, r1]
	muls r0, r5
	mov r1, r8
	bl _call_via_r2
	ldr r1, [r7, #0x10]
	adds r1, r1, r0
	str r1, [r7, #0x10]
_08138420:
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r3, r7, r2
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	subs r0, r0, r1
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _08138466
	ldr r0, _0813848C @ =0x0000020D
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x00
	ldsh r0, [r3, r1]
	negs r0, r0
	ldr r2, _08138490 @ =0x0000023E
	adds r1, r7, r2
	movs r2, #0x00
	ldsh r1, [r1, r2]
	cmp r0, r1
	blt _08138466
	ldr r1, [sp, #0x000]
	ldr r0, [r1, #0x00]
	str r0, [r7, #0x0C]
	mov r2, r10
	ldr r0, [r2, #0x00]
	str r0, [r7, #0x10]
_08138466:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138478: .4byte 0x00000216
_0813847C: .4byte 0x000002DE
_08138480: .4byte 0x03001038
_08138484: .4byte 0x0819832C
_08138488: .4byte 0x08198220
_0813848C: .4byte 0x0000020D
_08138490: .4byte 0x0000023E
	thumb_func_start sub_8138494
sub_8138494:
	push {r4, r5, lr}
	adds r2, r0, #0x0
	ldr r1, _08138598 @ =0x00000216
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08138590
	movs r4, #0xAF
	lsls r4, r4, #0x02
	adds r3, r2, r4
	ldr r0, [r2, #0x0C]
	ldr r1, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r5, #0xB0
	lsls r5, r5, #0x02
	adds r4, r2, r5
	ldr r0, [r2, #0x10]
	ldr r1, [r4, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldr r1, [r3, #0x00]
	subs r5, #0x7E
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	ldr r1, [r4, #0x00]
	adds r5, #0x02
	adds r0, r2, r5
	strh r1, [r0, #0x00]
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	ldr r1, _0813859C @ =0x000002DA
	adds r0, r2, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r4, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x00]
	ldr r0, [r3, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x03
	cmp r0, r1
	ble _081384FC
	str r1, [r3, #0x00]
_081384FC:
	ldr r0, [r4, #0x00]
	cmp r0, r1
	ble _08138504
	str r1, [r4, #0x00]
_08138504:
	ldr r0, _081385A0 @ =0x000002DE
	adds r1, r2, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	ldr r3, [r3, #0x00]
	cmp r3, #0x00
	ble _08138528
	ldr r0, [r2, #0x0C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r0, r1
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r2, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _08138542
_08138528:
	cmp r3, #0x00
	bge _0813853E
	ldr r0, [r2, #0x0C]
	ldr r5, _081385A4 @ =0xFFFFFF00
	adds r0, r0, r5
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r2, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	blt _08138542
_0813853E:
	cmp r3, #0x00
	bne _0813854C
_08138542:
	movs r5, #0xB3
	lsls r5, r5, #0x02
	adds r0, r2, r5
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x0C]
_0813854C:
	movs r1, #0xB0
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r3, [r0, #0x00]
	cmp r3, #0x00
	ble _0813856C
	ldr r0, [r2, #0x10]
	movs r4, #0x80
	lsls r4, r4, #0x01
	adds r0, r0, r4
	movs r5, #0xB4
	lsls r5, r5, #0x02
	adds r1, r2, r5
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _08138586
_0813856C:
	cmp r3, #0x00
	bge _08138582
	ldr r0, [r2, #0x10]
	ldr r1, _081385A4 @ =0xFFFFFF00
	adds r0, r0, r1
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r1, r2, r4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	blt _08138586
_08138582:
	cmp r3, #0x00
	bne _08138590
_08138586:
	movs r5, #0xB4
	lsls r5, r5, #0x02
	adds r0, r2, r5
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x10]
_08138590:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138598: .4byte 0x00000216
_0813859C: .4byte 0x000002DA
_081385A0: .4byte 0x000002DE
_081385A4: .4byte 0xFFFFFF00
	thumb_func_start sub_81385A8
sub_81385A8:
	push {r4, r5, r6, r7, lr}
	adds r4, r0, #0x0
	movs r0, #0x97
	lsls r0, r0, #0x02
	adds r5, r4, r0
	ldr r0, [r5, #0x00]
	movs r6, #0x01
	negs r6, r6
	cmp r0, r6
	beq _08138604
	adds r0, #0x01
	str r0, [r5, #0x00]
	movs r2, #0xE0
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	movs r3, #0xDF
	lsls r3, r3, #0x01
	adds r2, r4, r3
	movs r7, #0x00
	ldsh r2, [r2, r7]
	movs r7, #0x95
	lsls r7, r7, #0x02
	adds r3, r4, r7
	ldr r3, [r3, #0x00]
	bl sub_8138F1C
	movs r2, #0x93
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	ldr r1, [r4, #0x14]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	cmp r0, #0x00
	bgt _08138604
	movs r0, #0x00
	str r0, [r4, #0x18]
	str r6, [r5, #0x00]
	ldr r3, _0813860C @ =0x000002B5
	adds r2, r4, r3
	ldrb r1, [r2, #0x00]
	subs r0, #0x09
	ands r0, r1
	strb r0, [r2, #0x00]
_08138604:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813860C: .4byte 0x000002B5
	thumb_func_start sub_8138610
sub_8138610:
	push {r4, r5, r6, lr}
	adds r3, r0, #0x0
	movs r0, #0xB3
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r1, _081386B8 @ =0x08198584
	movs r6, #0xBD
	lsls r6, r6, #0x02
	adds r4, r3, r6
	movs r5, #0xFF
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r6, #0x00
	ldsh r1, [r0, r6]
	ldr r0, [r2, #0x00]
	muls r0, r1
	cmp r0, #0x00
	bge _08138638
	adds r0, #0x3F
_08138638:
	asrs r1, r0, #0x06
	movs r2, #0xAF
	lsls r2, r2, #0x02
	adds r0, r3, r2
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x08
	adds r1, r1, r0
	str r1, [r3, #0x0C]
	movs r6, #0xB4
	lsls r6, r6, #0x02
	adds r2, r3, r6
	ldr r1, _081386BC @ =0x08198504
	ldr r0, [r4, #0x00]
	ands r0, r5
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r6, #0x00
	ldsh r1, [r0, r6]
	ldr r0, [r2, #0x00]
	muls r0, r1
	cmp r0, #0x00
	bge _08138666
	adds r0, #0x3F
_08138666:
	asrs r1, r0, #0x06
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r0, r3, r2
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x08
	adds r1, r1, r0
	str r1, [r3, #0x10]
	movs r6, #0xB2
	lsls r6, r6, #0x02
	adds r0, r3, r6
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x08
	ldr r1, [r3, #0x14]
	subs r0, r0, r1
	str r0, [r3, #0x18]
	movs r1, #0xBE
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x00]
	adds r0, r0, r1
	ands r0, r5
	str r0, [r4, #0x00]
	ldr r0, [r3, #0x0C]
	ldr r1, [r3, #0x34]
	subs r0, r0, r1
	subs r6, #0x86
	adds r1, r3, r6
	strh r0, [r1, #0x00]
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0x38]
	subs r0, r0, r1
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r3, r2
	strh r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081386B8: .4byte 0x08198584
_081386BC: .4byte 0x08198504
	thumb_func_start sub_81386C0
sub_81386C0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r2, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r4, r0
	movs r1, #0xA0
	lsls r1, r1, #0x01
	adds r1, r1, r4
	mov r9, r1
	ldr r3, _08138760 @ =0x00000141
	adds r3, r4, r3
	str r3, [sp, #0x000]
	ldrb r0, [r1, #0x00]
	ldrb r1, [r3, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _081387B4
	adds r0, r2, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	adds r6, r0, #0x0
	ldr r0, [r4, #0x0C]
	cmp r0, #0x00
	bge _08138700
	adds r0, #0xFF
_08138700:
	asrs r0, r0, #0x08
	mov r8, r0
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _0813870C
	adds r0, #0xFF
_0813870C:
	asrs r0, r0, #0x08
	mov r10, r0
	movs r1, #0x9B
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	movs r2, #0x30
	ldsh r1, [r7, r2]
	muls r0, r1
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	cmp r6, #0x00
	beq _081387B4
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	mov r3, r9
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r1, r0
	ble _08138776
	ldr r1, [r4, #0x0C]
	ldr r0, [r6, #0x0C]
	cmp r1, r0
	blt _08138764
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	mov r1, r8
	subs r0, r1, r0
	movs r2, #0x3C
	ldsh r1, [r7, r2]
	cmp r0, r1
	ble _081387B4
	movs r0, #0x02
	b _081387B6
_08138760: .4byte 0x00000141
_08138764:
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	add r0, r8
	movs r3, #0x3E
	ldsh r1, [r7, r3]
	cmp r0, r1
	bge _081387B4
	movs r0, #0x03
	b _081387B6
_08138776:
	subs r0, r0, r1
	ldr r2, [sp, #0x000]
	movs r1, #0x00
	ldsb r1, [r2, r1]
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	cmp r1, r0
	ble _081387B4
	ldr r1, [r4, #0x10]
	ldr r0, [r6, #0x10]
	cmp r1, r0
	blt _081387A2
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	mov r3, r10
	subs r0, r3, r0
	movs r2, #0x38
	ldsh r1, [r7, r2]
	cmp r0, r1
	ble _081387B4
	movs r0, #0x00
	b _081387B6
_081387A2:
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	add r0, r10
	movs r3, #0x3A
	ldsh r1, [r7, r3]
	cmp r0, r1
	bge _081387B4
	movs r0, #0x01
	b _081387B6
_081387B4:
	movs r0, #0xFF
_081387B6:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_81387C8
sub_81387C8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	movs r6, #0x80
	lsls r6, r6, #0x01
	add r6, r8
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r8
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r3, r0, r1
	ldrh r5, [r3, #0x00]
	adds r3, #0x02
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	movs r1, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08138816
	movs r1, #0x00
	movs r4, #0x94
	lsls r4, r4, #0x01
	add r4, r8
_081387FC:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r4, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r3, #0x02
	adds r0, #0x01
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _081387FC
_08138816:
	lsls r0, r5, #0x10
	asrs r1, r0, #0x10
	movs r2, #0x02
	ands r1, r2
	mov r12, r0
	cmp r1, #0x00
	beq _08138840
	movs r1, #0x00
_08138826:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r6, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r3, #0x02
	adds r0, #0x01
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _08138826
_08138840:
	mov r1, r12
	asrs r0, r1, #0x10
	movs r1, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08138886
	adds r2, r3, #0x0
	movs r1, #0x00
	adds r7, r6, #0x0
	adds r7, #0x08
_08138854:
	lsls r0, r1, #0x10
	asrs r1, r0, #0x0F
	adds r5, r7, r1
	ldrb r3, [r2, #0x00]
	movs r1, #0x40
	ands r1, r3
	adds r4, r0, #0x0
	cmp r1, #0x00
	beq _0813886C
	movs r0, #0x0F
	ands r0, r3
	b _08138872
_0813886C:
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
_08138872:
	strh r0, [r5, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r0, r4, r1
	adds r2, #0x01
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _08138854
	adds r3, r2, #0x0
_08138886:
	mov r1, r12
	asrs r0, r1, #0x10
	movs r1, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081388B2
	movs r1, #0x00
	adds r4, r6, #0x0
	adds r4, #0x10
_08138898:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r4, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r3, #0x02
	adds r0, #0x01
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _08138898
_081388B2:
	mov r1, r12
	asrs r0, r1, #0x10
	movs r1, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _081388DE
	movs r1, #0x00
	adds r4, r6, #0x0
	adds r4, #0x18
_081388C4:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r4, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r3, #0x02
	adds r0, #0x01
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _081388C4
_081388DE:
	adds r2, r3, #0x0
	mov r0, r12
	asrs r3, r0, #0x10
	movs r0, #0x20
	ands r0, r3
	cmp r0, #0x00
	beq _08138900
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	strh r0, [r6, #0x30]
	adds r2, #0x01
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	strh r0, [r6, #0x32]
	adds r2, #0x01
_08138900:
	movs r0, #0x40
	ands r0, r3
	cmp r0, #0x00
	beq _08138916
	ldrb r1, [r2, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x40
	strb r1, [r0, #0x00]
	ldrb r1, [r2, #0x01]
	adds r0, #0x01
	strb r1, [r0, #0x00]
_08138916:
	movs r0, #0xF0
	lsls r0, r0, #0x08
	ands r3, r0
	cmp r3, #0x00
	beq _08138934
	mov r0, r12
	lsrs r1, r0, #0x1C
	ldr r3, _08138940 @ =0x0000033D
	add r3, r8
	lsls r1, r1, #0x04
	ldrb r2, [r3, #0x00]
	movs r0, #0x0F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
_08138934:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138940: .4byte 0x0000033D
	thumb_func_start sub_8138944
sub_8138944:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	movs r6, #0x80
	lsls r6, r6, #0x01
	add r6, r8
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r8
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r3, r0, r1
	ldrh r5, [r3, #0x00]
	adds r3, #0x02
	lsls r0, r5, #0x10
	asrs r0, r0, #0x10
	movs r1, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08138992
	movs r1, #0x00
	movs r4, #0x94
	lsls r4, r4, #0x01
	add r4, r8
_08138978:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r4, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r3, #0x02
	adds r0, #0x01
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _08138978
_08138992:
	lsls r0, r5, #0x10
	asrs r1, r0, #0x10
	movs r2, #0x02
	ands r1, r2
	mov r12, r0
	cmp r1, #0x00
	beq _081389D4
	movs r1, #0x00
_081389A2:
	lsls r0, r1, #0x10
	asrs r1, r0, #0x0F
	adds r5, r6, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x40
	ands r1, r2
	adds r4, r0, #0x0
	cmp r1, #0x00
	beq _081389BC
	movs r0, #0x0F
	ands r0, r2
	lsls r0, r0, #0x04
	b _081389C2
_081389BC:
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x08
_081389C2:
	strh r0, [r5, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r0, r4, r1
	adds r3, #0x01
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _081389A2
_081389D4:
	mov r1, r12
	asrs r0, r1, #0x10
	movs r1, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08138A16
	movs r1, #0x00
	adds r7, r6, #0x0
	adds r7, #0x08
_081389E6:
	lsls r0, r1, #0x10
	asrs r1, r0, #0x0F
	adds r5, r7, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x40
	ands r1, r2
	adds r4, r0, #0x0
	cmp r1, #0x00
	beq _081389FE
	movs r0, #0x0F
	ands r0, r2
	b _08138A04
_081389FE:
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
_08138A04:
	strh r0, [r5, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r0, r4, r1
	adds r3, #0x01
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _081389E6
_08138A16:
	mov r0, r12
	asrs r2, r0, #0x10
	movs r0, #0x20
	ands r0, r2
	cmp r0, #0x00
	beq _08138A36
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r6, #0x30]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r6, #0x32]
	adds r3, #0x01
_08138A36:
	movs r0, #0x40
	ands r0, r2
	cmp r0, #0x00
	beq _08138A4C
	ldrb r1, [r3, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x40
	strb r1, [r0, #0x00]
	ldrb r1, [r3, #0x01]
	adds r0, #0x01
	strb r1, [r0, #0x00]
_08138A4C:
	movs r0, #0xF0
	lsls r0, r0, #0x08
	ands r2, r0
	cmp r2, #0x00
	beq _08138A6A
	mov r0, r12
	lsrs r1, r0, #0x1C
	ldr r3, _08138A74 @ =0x0000033D
	add r3, r8
	lsls r1, r1, #0x04
	ldrb r2, [r3, #0x00]
	movs r0, #0x0F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
_08138A6A:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08138A74: .4byte 0x0000033D
	thumb_func_start sub_8138A78
sub_8138A78:
	push {r4, r5, r6, lr}
	mov r12, r0
	movs r5, #0x80
	lsls r5, r5, #0x01
	add r5, r12
	movs r0, #0xDA
	lsls r0, r0, #0x01
	add r0, r12
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	adds r4, r0, #0x0
	adds r3, r4, #0x4
	movs r0, #0x02
	ldsh r2, [r4, r0]
	ldrb r0, [r4, #0x00]
	movs r6, #0x01
	adds r1, r6, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _08138AA6
	lsls r2, r2, #0x04
_08138AA6:
	adds r0, r2, #0x0
	cmp r1, #0x00
	beq _08138AAE
	adds r0, #0x08
_08138AAE:
	strh r0, [r5, #0x3C]
	movs r1, #0x00
	ldsh r0, [r3, r1]
	adds r3, #0x02
	adds r2, r0, #0x0
	ldrb r0, [r4, #0x00]
	adds r1, r6, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _08138AC4
	lsls r2, r2, #0x04
_08138AC4:
	adds r0, r2, #0x0
	cmp r1, #0x00
	beq _08138ACC
	adds r0, #0x08
_08138ACC:
	strh r0, [r5, #0x38]
	movs r1, #0x00
	ldsh r0, [r3, r1]
	adds r3, #0x02
	adds r2, r0, #0x0
	ldrb r0, [r4, #0x00]
	adds r1, r6, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _08138AE2
	lsls r2, r2, #0x04
_08138AE2:
	adds r0, r2, #0x0
	cmp r1, #0x00
	beq _08138AEA
	adds r0, #0x08
_08138AEA:
	strh r0, [r5, #0x3E]
	movs r0, #0x00
	ldsh r2, [r3, r0]
	ldrb r0, [r4, #0x00]
	adds r1, r6, #0x0
	ands r1, r0
	cmp r1, #0x00
	beq _08138AFC
	lsls r2, r2, #0x04
_08138AFC:
	adds r0, r2, #0x0
	cmp r1, #0x00
	beq _08138B04
	adds r0, #0x08
_08138B04:
	strh r0, [r5, #0x3A]
	movs r1, #0x3C
	ldsh r2, [r5, r1]
	ldrb r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08138B22
	mov r1, r12
	ldr r0, [r1, #0x0C]
	cmp r0, #0x00
	bge _08138B1E
	adds r0, #0xFF
_08138B1E:
	asrs r0, r0, #0x08
	adds r2, r2, r0
_08138B22:
	strh r2, [r5, #0x3C]
	movs r0, #0x38
	ldsh r2, [r5, r0]
	ldrb r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08138B40
	mov r1, r12
	ldr r0, [r1, #0x10]
	cmp r0, #0x00
	bge _08138B3C
	adds r0, #0xFF
_08138B3C:
	asrs r0, r0, #0x08
	adds r2, r2, r0
_08138B40:
	strh r2, [r5, #0x38]
	movs r0, #0x3E
	ldsh r2, [r5, r0]
	ldrb r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08138B5E
	mov r1, r12
	ldr r0, [r1, #0x0C]
	cmp r0, #0x00
	bge _08138B5A
	adds r0, #0xFF
_08138B5A:
	asrs r0, r0, #0x08
	adds r2, r2, r0
_08138B5E:
	strh r2, [r5, #0x3E]
	movs r0, #0x3A
	ldsh r2, [r5, r0]
	ldrb r1, [r4, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08138B7C
	mov r1, r12
	ldr r0, [r1, #0x10]
	cmp r0, #0x00
	bge _08138B78
	adds r0, #0xFF
_08138B78:
	asrs r0, r0, #0x08
	adds r2, r2, r0
_08138B7C:
	strh r2, [r5, #0x3A]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8138B84
sub_8138B84:
	push {r4, r5, r6, lr}
	mov r12, r0
	movs r0, #0xDA
	lsls r0, r0, #0x01
	add r0, r12
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r2, [r0, #0x00]
	adds r2, r2, r1
	adds r5, r2, #0x2
	ldrb r0, [r2, #0x00]
	movs r4, #0x98
	lsls r4, r4, #0x01
	add r4, r12
	movs r1, #0x03
	ands r1, r0
	ldrb r3, [r4, #0x00]
	movs r0, #0x04
	negs r0, r0
	ands r0, r3
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldrb r2, [r2, #0x01]
	movs r1, #0x01
	ands r1, r2
	lsls r1, r1, #0x02
	movs r2, #0x05
	negs r2, r2
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x00]
	movs r6, #0x99
	lsls r6, r6, #0x01
	add r6, r12
	movs r3, #0xA9
	lsls r3, r3, #0x01
	add r3, r12
	ldrh r2, [r5, #0x00]
	ldr r1, _08138C14 @ =0x00000131
	add r1, r12
	movs r0, #0x00
	strb r2, [r1, #0x00]
	adds r5, #0x02
	ldr r1, _08138C18 @ =0x00000193
	add r1, r12
	strb r0, [r1, #0x00]
	movs r1, #0xC9
	lsls r1, r1, #0x01
	add r1, r12
	strb r0, [r1, #0x00]
	ldrb r1, [r4, #0x00]
	subs r0, #0x09
	ands r0, r1
	strb r0, [r4, #0x00]
_08138BF0:
	ldrh r0, [r5, #0x00]
	strh r0, [r6, #0x00]
	adds r5, #0x02
	adds r6, #0x02
	ldrh r0, [r5, #0x00]
	strh r0, [r3, #0x00]
	adds r5, #0x02
	adds r3, #0x02
	lsls r0, r2, #0x10
	ldr r1, _08138C1C @ =0xFFFF0000
	adds r0, r0, r1
	lsrs r2, r0, #0x10
	cmp r0, #0x00
	bgt _08138BF0
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08138C14: .4byte 0x00000131
_08138C18: .4byte 0x00000193
_08138C1C: .4byte 0xFFFF0000
	thumb_func_start sub_8138C20
sub_8138C20:
	push {r4, r5, r6, lr}
	adds r2, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r2
	mov r12, r0
	movs r3, #0xD8
	lsls r3, r3, #0x01
	adds r0, r2, r3
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r5, r0, r1
	adds r4, r5, #0x0
	adds r4, #0x08
	movs r0, #0x00
	movs r1, #0xA3
	lsls r1, r1, #0x01
	adds r6, r2, r1
_08138C46:
	lsls r2, r0, #0x10
	asrs r2, r2, #0x10
	lsls r3, r2, #0x01
	mov r0, r12
	adds r0, #0x36
	adds r0, r0, r3
	ldrh r1, [r5, #0x00]
	strh r1, [r0, #0x00]
	adds r5, #0x02
	mov r0, r12
	adds r0, #0x3E
	adds r0, r0, r3
	movs r1, #0x00
	ldsb r1, [r4, r1]
	strh r1, [r0, #0x00]
	adds r3, r6, r3
	movs r0, #0x04
	ldsb r0, [r4, r0]
	strh r0, [r3, #0x00]
	adds r0, r2, #0x4
	lsls r0, r0, #0x01
	adds r0, r6, r0
	movs r1, #0x08
	ldsb r1, [r4, r1]
	strh r1, [r0, #0x00]
	adds r2, #0x01
	lsls r2, r2, #0x10
	adds r4, #0x01
	lsrs r0, r2, #0x10
	asrs r2, r2, #0x10
	cmp r2, #0x03
	ble _08138C46
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8138C8C
sub_8138C8C:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0x0
	adds r2, r1, #0x0
	adds r3, r2, #0x0
	adds r3, #0x58
	movs r6, #0x00
	adds r4, r2, #0x0
	adds r4, #0xF8
	ldrh r1, [r4, #0x00]
	movs r5, #0x80
	lsls r5, r5, #0x04
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08138CAE
	movs r0, #0x00
	b _08138E18
_08138CAE:
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r1, [r2, #0x0C]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bne _08138CDC
	movs r1, #0xB4
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r1, [r2, #0x10]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bne _08138CDC
	adds r0, r2, #0x0
	bl sub_8046980__11FieldObject
	ldrh r1, [r4, #0x00]
	adds r0, r5, #0x0
	eors r0, r1
	strh r0, [r4, #0x00]
	movs r0, #0x00
	b _08138E18
_08138CDC:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r3, r3, r0
	ldrb r1, [r3, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	movs r1, #0x09
	negs r1, r1
	ands r0, r1
	subs r1, #0x08
	ands r0, r1
	subs r1, #0x10
	ands r0, r1
	strb r0, [r3, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	movs r0, #0x78
	ands r0, r1
	cmp r0, #0x00
	beq _08138D66
	ldr r1, _08138DCC @ =0x0000020E
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x38
	ands r0, r1
	cmp r0, #0x18
	bne _08138D38
	movs r1, #0x00
	ldsb r1, [r2, r1]
	movs r0, #0xFE
	ands r0, r1
	cmp r0, #0x00
	bne _08138D38
	movs r0, #0xE3
	lsls r0, r0, #0x02
	muls r0, r1
	adds r0, r0, r7
	ldr r3, _08138DD0 @ =0x0000037A
	adds r0, r0, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08138D66
_08138D38:
	ldr r1, _08138DD4 @ =0x00000213
	adds r0, r2, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x1E
	ands r1, r0
	cmp r1, #0x00
	bne _08138D62
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	subs r3, #0x02
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	ldr r1, _08138DD8 @ =0x000002B6
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08138DA0
_08138D62:
	movs r0, #0x01
	orrs r6, r0
_08138D66:
	adds r0, r2, #0x0
	adds r0, #0x25
	ldrb r1, [r0, #0x00]
	movs r0, #0x78
	ands r0, r1
	cmp r0, #0x00
	beq _08138DE4
	ldr r3, _08138DD4 @ =0x00000213
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1B
	lsrs r1, r0, #0x1C
	movs r0, #0x0C
	ands r1, r0
	cmp r1, #0x00
	bne _08138DE0
	adds r3, #0x31
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	subs r3, #0x02
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	ldr r1, _08138DD8 @ =0x000002B6
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08138DE0
_08138DA0:
	adds r3, #0x9C
	adds r1, r2, r3
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _08138DAE
	subs r0, #0x01
	strh r0, [r1, #0x00]
_08138DAE:
	movs r0, #0x97
	lsls r0, r0, #0x02
	adds r1, r2, r0
	movs r0, #0x01
	negs r0, r0
	str r0, [r1, #0x00]
	ldr r1, _08138DDC @ =0x000002B5
	adds r2, r2, r1
	ldrb r1, [r2, #0x00]
	subs r0, #0x08
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x00
	b _08138E18
	.byte 0x00, 0x00
_08138DCC: .4byte 0x0000020E
_08138DD0: .4byte 0x0000037A
_08138DD4: .4byte 0x00000213
_08138DD8: .4byte 0x000002B6
_08138DDC: .4byte 0x000002B5
_08138DE0:
	movs r0, #0x01
	orrs r6, r0
_08138DE4:
	cmp r6, #0x00
	beq _08138DFC
	ldr r3, _08138DF8 @ =0x000002DE
	adds r1, r2, r3
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _08138DFC
	subs r0, #0x01
	strh r0, [r1, #0x00]
	b _08138E16
_08138DF8: .4byte 0x000002DE
_08138DFC:
	movs r1, #0xB6
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrh r1, [r0, #0x00]
	ldr r3, _08138E20 @ =0x00000242
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	ldr r1, _08138E24 @ =0x000002DA
	adds r0, r2, r1
	ldrh r1, [r0, #0x00]
	adds r3, #0x02
	adds r0, r2, r3
	strh r1, [r0, #0x00]
_08138E16:
	movs r0, #0x01
_08138E18:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08138E20: .4byte 0x00000242
_08138E24: .4byte 0x000002DA
	thumb_func_start sub_8138E28
sub_8138E28:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r6, r0, #0x0
	str r1, [sp, #0x000]
	adds r4, r2, #0x0
	adds r5, r3, #0x0
	ldr r3, [sp, #0x024]
	ldr r2, [r6, #0x2C]
	ldr r0, [r2, #0x0C]
	cmp r0, #0x00
	bge _08138E48
	adds r0, #0xFF
_08138E48:
	asrs r0, r0, #0x08
	mov r8, r0
	ldr r0, [r2, #0x10]
	cmp r0, #0x00
	bge _08138E54
	adds r0, #0xFF
_08138E54:
	asrs r0, r0, #0x08
	mov r9, r0
	ldr r0, [r2, #0x14]
	cmp r0, #0x00
	bge _08138E60
	adds r0, #0xFF
_08138E60:
	asrs r0, r0, #0x08
	mov r12, r0
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrh r0, [r0, #0x00]
	lsrs r7, r0, #0x08
	adds r1, #0x04
	adds r0, r2, r1
	ldrh r0, [r0, #0x00]
	lsrs r0, r0, #0x08
	mov r10, r0
	adds r0, r4, #0x0
	cmp r4, #0x00
	bge _08138E80
	adds r0, #0xFF
_08138E80:
	asrs r4, r0, #0x08
	adds r0, r5, #0x0
	cmp r5, #0x00
	bge _08138E8A
	adds r0, #0xFF
_08138E8A:
	asrs r5, r0, #0x08
	adds r0, r3, #0x0
	cmp r3, #0x00
	bge _08138E94
	adds r0, #0xFF
_08138E94:
	asrs r3, r0, #0x08
	ldr r1, _08138F04 @ =0x00000246
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x1C
	ands r0, r1
	cmp r0, #0x0C
	bne _08138F08
	movs r6, #0x83
	lsls r6, r6, #0x02
	adds r0, r2, r6
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08138F08
	cmp r12, r3
	bne _08138F08
	lsrs r3, r7, #0x01
	mov r0, r8
	subs r1, r0, r3
	subs r1, #0x02
	ldr r2, [sp, #0x000]
	movs r6, #0x9E
	lsls r6, r6, #0x02
	adds r0, r2, r6
	ldrh r0, [r0, #0x00]
	lsrs r2, r0, #0x09
	adds r0, r4, r2
	cmp r1, r0
	bgt _08138F08
	mov r1, r8
	adds r0, r1, r3
	adds r0, #0x02
	subs r1, r4, r2
	cmp r0, r1
	blt _08138F08
	mov r2, r9
	mov r3, r10
	subs r0, r2, r3
	subs r0, #0x02
	cmp r0, r5
	bgt _08138F08
	mov r1, r9
	adds r1, #0x02
	ldr r6, [sp, #0x000]
	movs r2, #0x9F
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	subs r0, r5, r0
	cmp r1, r0
	blt _08138F08
	movs r0, #0x01
	b _08138F0A
	.byte 0x00, 0x00
_08138F04: .4byte 0x00000246
_08138F08:
	movs r0, #0x00
_08138F0A:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8138F1C
sub_8138F1C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r0, r4, #0x0
	cmp r4, #0x00
	bge _08138F2C
	adds r0, r4, #0x7
_08138F2C:
	asrs r4, r0, #0x03
	muls r5, r3
	subs r5, r5, r4
	ldr r2, _08138F58 @ =0x03001038
	ldr r0, _08138F5C @ =0x0819832C
	ldr r1, _08138F60 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	negs r0, r6
	muls r0, r5
	muls r0, r5
	adds r1, r4, #0x0
	muls r1, r4
	bl _call_via_r2
	adds r0, r0, r6
	lsls r0, r0, #0x08
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08138F58: .4byte 0x03001038
_08138F5C: .4byte 0x0819832C
_08138F60: .4byte 0x08198220
	thumb_func_start sub_8138F64
sub_8138F64:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r0, r1, #0x10
	ldr r1, _08138F94 @ =0x0000010B
	adds r2, r4, r1
	ldrb r2, [r2, #0x00]
	cmp r0, r2
	bcc _08138F8A
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08138F98
	mov r0, sp
	ldrb r0, [r0, #0x00]
_08138F8A:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	b _08138F9A
	.byte 0x00, 0x00
_08138F94: .4byte 0x0000010B
_08138F98:
	movs r0, #0x00
_08138F9A:
	add sp, #0x004
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8138FA4
sub_8138FA4:
	push {r4, lr}
	adds r3, r0, #0x0
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r0, r3, r2
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	movs r4, #0xBD
	lsls r4, r4, #0x02
	adds r2, r3, r4
	movs r4, #0x00
	ldsh r1, [r0, r4]
	str r1, [r2, #0x00]
	ldrh r1, [r0, #0x02]
	movs r2, #0xBE
	lsls r2, r2, #0x02
	adds r0, r3, r2
	strh r1, [r0, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8138FD4
sub_8138FD4:
	adds r2, r0, #0x0
	lsls r1, r1, #0x10
	movs r3, #0xD8
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldr r0, [r0, #0x00]
	asrs r1, r1, #0x0F
	adds r1, r1, r0
	ldrh r1, [r1, #0x00]
	adds r3, #0x24
	adds r0, r2, r3
	strh r1, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_8138FF0
sub_8138FF0:
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r3, r0, r2
	adds r2, #0xB0
	adds r0, r0, r2
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r2, [r0, #0x00]
	adds r2, r2, r1
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3C]
	adds r2, #0x01
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x38]
	adds r2, #0x01
	movs r0, #0x00
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3E]
	movs r0, #0x01
	ldsb r0, [r2, r0]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3A]
	bx lr
	thumb_func_start sub_8139030
sub_8139030:
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r3, r0, r2
	adds r2, #0xB4
	adds r0, r0, r2
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r2, [r0, #0x00]
	adds r2, r2, r1
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3C]
	adds r2, #0x02
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x38]
	adds r2, #0x02
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3E]
	movs r1, #0x02
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x3A]
	bx lr
	thumb_func_start sub_8139070
sub_8139070:
	push {r4, lr}
	adds r2, r0, #0x0
	movs r3, #0xD8
	lsls r3, r3, #0x01
	adds r0, r2, r3
	lsls r1, r1, #0x10
	asrs r1, r1, #0x0F
	ldr r0, [r0, #0x00]
	adds r3, r0, r1
	movs r1, #0x00
	movs r0, #0x94
	lsls r0, r0, #0x01
	adds r4, r2, r0
_0813908A:
	lsls r0, r1, #0x10
	asrs r0, r0, #0x10
	lsls r1, r0, #0x01
	adds r1, r4, r1
	ldrh r2, [r3, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x01
	lsls r0, r0, #0x10
	adds r3, #0x02
	lsrs r1, r0, #0x10
	asrs r0, r0, #0x10
	cmp r0, #0x03
	ble _0813908A
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81390AC
sub_81390AC:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r4, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r2, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0F
	movs r3, #0x84
	lsls r3, r3, #0x01
	adds r1, r4, r3
	adds r1, r1, r0
	ldrh r3, [r1, #0x00]
	ldr r6, _081390F4 @ =0x00000239
	adds r1, r4, r6
	strb r3, [r1, #0x00]
	adds r2, #0x20
	strb r3, [r2, #0x00]
	adds r5, r5, r0
	ldrh r0, [r5, #0x00]
	ldr r1, _081390F8 @ =0x0000023E
	adds r4, r4, r1
	strh r0, [r4, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081390F4: .4byte 0x00000239
_081390F8: .4byte 0x0000023E
	.byte 0x70, 0x47, 0x00, 0x00, 0x70, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x05, 0x1C, 0x8C, 0x46, 0x14, 0x1C
	.byte 0xD1, 0x20, 0x80, 0x00, 0x60, 0x44, 0x02, 0x68, 0xE9, 0x20, 0x40, 0x00, 0x11, 0x18, 0x08, 0x88
	.byte 0x01, 0x38, 0x08, 0x80, 0xE9, 0x20, 0x40, 0x00, 0x60, 0x44, 0x00, 0x88, 0x00, 0x28, 0x13, 0xD1
	.byte 0xEB, 0x23, 0x5B, 0x00, 0x63, 0x44, 0x18, 0x78, 0x01, 0x21, 0x08, 0x43, 0x03, 0x21, 0x49, 0x42
	.byte 0x08, 0x40, 0x18, 0x70, 0xD6, 0x21, 0x49, 0x00, 0x50, 0x18, 0x03, 0x68, 0x23, 0x60, 0x28, 0x1C
	.byte 0x61, 0x46, 0x22, 0x1C, 0xA1, 0xF0, 0x90, 0xFC, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_813915C
sub_813915C:
	push {lr}
	adds r3, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	mov r12, r0
	movs r1, #0xE9
	lsls r1, r1, #0x01
	add r1, r12
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0813919A
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r3, r3, r0
	ldrb r0, [r3, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0xD6
	lsls r0, r0, #0x01
	add r0, r12
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
_0813919A:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81391A0
sub_81391A0:
	push {r4, r5, lr}
	adds r2, r0, #0x0
	ldr r1, _081391F8 @ =0x08198504
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r3, r2, r0
	movs r4, #0xFF
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	cmp r1, #0x00
	bge _081391BE
	adds r1, #0x7F
_081391BE:
	asrs r1, r1, #0x07
	ldr r0, [r2, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x18]
	movs r1, #0xBE
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r5, _081391FC @ =0x00000239
	adds r0, r2, r5
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	bge _081391E6
	adds r0, #0x0F
_081391E6:
	asrs r0, r0, #0x04
	ldr r1, [r3, #0x00]
	adds r0, r0, r1
	ands r0, r4
	str r0, [r3, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081391F8: .4byte 0x08198504
_081391FC: .4byte 0x00000239
	thumb_func_start sub_8139200
sub_8139200:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	movs r0, #0x97
	lsls r0, r0, #0x02
	adds r4, r3, r0
	ldr r0, [r4, #0x00]
	movs r5, #0x01
	negs r5, r5
	cmp r0, r5
	beq _08139250
	movs r0, #0x96
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r0, [r3, #0x18]
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r3, #0x18]
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r1, r3, r0
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	adds r0, #0x01
	str r0, [r4, #0x00]
	ldr r0, [r3, #0x18]
	cmp r0, #0x00
	bgt _08139250
	movs r0, #0x00
	str r0, [r3, #0x18]
	str r5, [r4, #0x00]
	ldr r0, _08139258 @ =0x000002B5
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_08139250:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139258: .4byte 0x000002B5
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_8139260
sub_8139260:
	push {r4, lr}
	adds r4, r1, #0x0
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r1, [r1, #0x34]
	bl sub_8138F64
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_8047364__11FieldObjectUc
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8047258__11FieldObjecti
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r4, #0x0
	movs r1, #0x10
	bl sub_804790C__11FieldObjectSc
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _081392AC @ =0x08136FB5
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_081392AC: .4byte sub_8136FB4
	.byte 0xEB, 0x20, 0x40, 0x00, 0x0B, 0x18, 0x18, 0x78, 0x01, 0x21, 0x08, 0x43, 0x03, 0x21, 0x49, 0x42
	.byte 0x08, 0x40, 0x18, 0x70, 0x50, 0x68, 0x10, 0x60, 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_81392CC
sub_81392CC:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _081392E8
	adds r0, r3, #0x0
	bl sub_80473DC__11FieldObject
_081392E8:
	ldr r0, [r4, #0x04]
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81392F4
sub_81392F4:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813931A
	mov r1, sp
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_0813931A:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	ldr r2, [r0, #0x0C]
	ldr r3, [r0, #0x10]
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_8137A4C
	adds r0, r5, #0x0
	bl sub_81382A8
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x02
	negs r1, r1
	ands r0, r1
	subs r1, #0x07
	ands r0, r1
	adds r1, #0x04
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08139360 @ =0x08139365
	str r0, [r6, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139360: .4byte sub_8139364
	thumb_func_start sub_8139364
sub_8139364:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0813937E
	adds r0, r4, #0x0
	bl sub_81382A8
	b _08139396
_0813937E:
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r5, #0x04]
	str r0, [r5, #0x00]
_08139396:
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_813939C
sub_813939C:
	push {r4, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldr r3, [r2, #0x00]
	adds r1, r4, #0x0
	bl _call_via_r3
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _081393D2
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _081393D2
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	subs r2, #0x3A
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	str r1, [r0, #0x00]
_081393D2:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81393D8
sub_81393D8:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138B84
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _08139418 @ =0x0813B381
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813941C @ =0x081397CD
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139418: .4byte sub_813B380
_0813941C: .4byte sub_81397CC
	thumb_func_start sub_8139420
sub_8139420:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_81386C0
	adds r1, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r0, r4, #0x0
	bl sub_81370C4
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _08139468 @ =0x0813980D
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139468: .4byte sub_813980C
	thumb_func_start sub_813946C
sub_813946C:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_8138A78
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _081394C4 @ =0x081398C5
	str r0, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldr r1, _081394C8 @ =0x08139421
	str r1, [r2, #0x00]
	movs r3, #0xD2
	lsls r3, r3, #0x01
	adds r0, r5, r3
	str r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
	movs r1, #0xBE
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	beq _081394BC
	adds r0, r5, #0x0
	bl sub_81391A0
_081394BC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081394C4: .4byte sub_81398C4
_081394C8: .4byte sub_8139420
	thumb_func_start sub_81394CC
sub_81394CC:
	push {r4, lr}
	ldr r2, _081394E8 @ =0x000002B6
	adds r4, r1, r2
	ldrb r3, [r4, #0x00]
	movs r2, #0x41
	negs r2, r2
	ands r2, r3
	strb r2, [r4, #0x00]
	bl sub_81393D8
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081394E8: .4byte 0x000002B6
	thumb_func_start sub_81394EC
sub_81394EC:
	push {r4, lr}
	ldr r2, _08139504 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813946C
	pop {r4}
	pop {r0}
	bx r0
_08139504: .4byte 0x000002B6
	thumb_func_start sub_8139508
sub_8139508:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r1, [r1, #0x34]
	bl sub_8138F64
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_8137550
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_8137FA4
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _08139558 @ =0x08136A85
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_08139558: .4byte sub_8136A84
	thumb_func_start sub_813955C
sub_813955C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r1, [r1, #0x34]
	bl sub_8138F64
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_8137550
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _081395A8 @ =0x0813980D
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081395A8: .4byte sub_813980C
	thumb_func_start sub_81395AC
sub_81395AC:
	push {r4, lr}
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	bl sub_8138610
	ldr r1, [r4, #0x0C]
	ldr r0, [r4, #0x34]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0x38]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081395E2
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _081395E4
_081395E2:
	ldr r1, _0813960C @ =0x0000FFFF
_081395E4:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r1, r0
	beq _081395FC
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r4, #0x0
	bl sub_80478AC__11FieldObjectUc
_081395FC:
	ldr r0, _08139610 @ =0x00000242
	adds r1, r4, r0
	movs r0, #0x01
	strh r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813960C: .4byte 0x0000FFFF
_08139610: .4byte 0x00000242
	thumb_func_start sub_8139614
sub_8139614:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08139648
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r1, _08139644 @ =0x000002B5
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08139672
	adds r0, r4, #0x0
	bl sub_8137FA4
	b _08139672
	.byte 0x00, 0x00
_08139644: .4byte 0x000002B5
_08139648:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r2, #0xAA
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	ldr r1, _08139678 @ =0x0813B1E9
	cmp r0, #0x00
	bne _08139670
	ldr r1, [r5, #0x04]
_08139670:
	str r1, [r5, #0x00]
_08139672:
	pop {r4, r5}
	pop {r0}
	bx r0
_08139678: .4byte sub_813B1E8
	thumb_func_start sub_813967C
sub_813967C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	bl sub_8137440
	adds r0, r4, #0x0
	bl sub_8137E50
	adds r0, r4, #0x0
	bl sub_8137FA4
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _081396A4 @ =0x08139615
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_081396A4: .4byte sub_8139614
	thumb_func_start sub_81396A8
sub_81396A8:
	push {r4, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldr r3, [r2, #0x00]
	adds r1, r4, #0x0
	bl _call_via_r3
	ldr r1, _081396D4 @ =0x000002B5
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081396CE
	adds r0, r4, #0x0
	bl sub_81385A8
_081396CE:
	pop {r4}
	pop {r0}
	bx r0
_081396D4: .4byte 0x000002B5
	thumb_func_start sub_81396D8
sub_81396D8:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _081396F6
	adds r0, r4, #0x0
	bl sub_80473DC__11FieldObject
_081396F6:
	ldr r3, [r5, #0x04]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	bl _call_via_r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8139708
sub_8139708:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	movs r1, #0xFF
	bl sub_81370C4
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_8137FA4
	adds r0, r4, #0x0
	bl sub_81381D4
	adds r0, r4, #0x0
	bl sub_81385A8
	ldr r0, _08139754 @ =0x08136A85
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139754: .4byte sub_8136A84
	thumb_func_start sub_8139758
sub_8139758:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08139772
	adds r0, r4, #0x0
	bl sub_81382A8
	b _081397C4
_08139772:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r2, #0xAA
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _081397AC
	ldr r0, _081397A8 @ =0x0813B1E9
	str r0, [r5, #0x00]
	movs r0, #0xD6
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, [r5, #0x04]
	str r0, [r1, #0x00]
	b _081397C4
	.byte 0x00, 0x00
_081397A8: .4byte sub_813B1E8
_081397AC:
	ldr r0, [r5, #0x04]
	str r0, [r5, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_081397C4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81397CC
sub_81397CC:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	bl sub_813729C
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8137A4C
	adds r0, r4, #0x0
	bl sub_81382A8
	ldr r0, _08139808 @ =0x08139759
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_08139808: .4byte sub_8139758
	thumb_func_start sub_813980C
sub_813980C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08139826
	adds r0, r4, #0x0
	bl sub_81381D4
	b _08139878
_08139826:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r2, #0xAA
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _08139860
	ldr r0, _0813985C @ =0x0813B1E9
	str r0, [r5, #0x00]
	movs r0, #0xD6
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, [r5, #0x04]
	str r0, [r1, #0x00]
	b _08139878
	.byte 0x00, 0x00
_0813985C: .4byte sub_813B1E8
_08139860:
	ldr r0, [r5, #0x04]
	str r0, [r5, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_08139878:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8139880
sub_8139880:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	movs r1, #0xFF
	bl sub_81370C4
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_81381D4
	ldr r0, _081398C0 @ =0x0813980D
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081398C0: .4byte sub_813980C
	thumb_func_start sub_81398C4
sub_81398C4:
	push {r4, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldr r3, [r2, #0x00]
	adds r1, r4, #0x0
	bl _call_via_r3
	movs r1, #0xBE
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _081398EA
	adds r0, r4, #0x0
	bl sub_81391A0
_081398EA:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0xB5, 0xFF, 0xF7, 0xB5, 0xFC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_81398FC
sub_81398FC:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _08139930 @ =0x0813B381
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _08139934 @ =0x08139509
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	movs r2, #0xD6
	lsls r2, r2, #0x01
	add r2, r12
	ldr r1, _08139938 @ =0x081396D9
	str r1, [r2, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
_08139930: .4byte sub_813B380
_08139934: .4byte sub_8139508
_08139938: .4byte sub_81396D8
	thumb_func_start sub_813993C
sub_813993C:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _08139968 @ =0x081398C5
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _0813996C @ =0x0813955D
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139968: .4byte sub_81398C4
_0813996C: .4byte sub_813955C
	thumb_func_start sub_8139970
sub_8139970:
	push {lr}
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r2, r1, r3
	ldr r3, _08139984 @ =0x081395AD
	str r3, [r2, #0x00]
	bl _call_via_r3
	pop {r0}
	bx r0
_08139984: .4byte sub_81395AC
	thumb_func_start sub_8139988
sub_8139988:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _081399BC @ =0x081396A9
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _081399C0 @ =0x0813967D
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	movs r1, #0xD6
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081399BC: .4byte sub_81396A8
_081399C0: .4byte sub_813967C
	thumb_func_start sub_81399C4
sub_81399C4:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _081399F8 @ =0x0813B381
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _081399FC @ =0x08139709
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	movs r2, #0xD6
	lsls r2, r2, #0x01
	add r2, r12
	ldr r1, _08139A00 @ =0x081396D9
	str r1, [r2, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
_081399F8: .4byte sub_813B380
_081399FC: .4byte sub_8139708
_08139A00: .4byte sub_81396D8
	thumb_func_start sub_8139A04
sub_8139A04:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _08139A30 @ =0x0813B381
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _08139A34 @ =0x081368AD
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139A30: .4byte sub_813B380
_08139A34: .4byte sub_81368AC
	thumb_func_start sub_8139A38
sub_8139A38:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _08139A64 @ =0x0813B381
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _08139A68 @ =0x081397CD
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139A64: .4byte sub_813B380
_08139A68: .4byte sub_81397CC
	thumb_func_start sub_8139A6C
sub_8139A6C:
	push {lr}
	mov r12, r1
	movs r1, #0xCC
	lsls r1, r1, #0x01
	add r1, r12
	ldr r3, _08139A98 @ =0x081398C5
	str r3, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r2, _08139A9C @ =0x08139881
	str r2, [r1, #0x00]
	movs r1, #0xD2
	lsls r1, r1, #0x01
	add r1, r12
	str r2, [r1, #0x00]
	mov r1, r12
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08139A98: .4byte sub_81398C4
_08139A9C: .4byte sub_8139880
	thumb_func_start sub_8139AA0
sub_8139AA0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r8, r0
	movs r7, #0x80
	lsls r7, r7, #0x01
	add r7, r8
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r8
	ldr r4, [r0, #0x00]
	ldrh r0, [r4, #0x00]
	adds r4, #0x02
	lsls r0, r0, #0x10
	mov r9, r0
	asrs r6, r0, #0x10
	movs r0, #0x01
	ands r0, r6
	cmp r0, #0x00
	beq _08139ADA
	movs r1, #0x94
	lsls r1, r1, #0x01
	add r1, r8
	adds r0, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
_08139ADA:
	movs r0, #0x02
	ands r0, r6
	cmp r0, #0x00
	beq _08139AEE
	adds r0, r4, #0x0
	adds r1, r7, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
_08139AEE:
	movs r0, #0x04
	ands r0, r6
	cmp r0, #0x00
	beq _08139B1A
	adds r5, r4, #0x0
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x08]
	adds r5, #0x01
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x0A]
	adds r5, #0x01
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x0C]
	adds r5, #0x01
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x0E]
	adds r5, #0x01
	adds r4, r5, #0x0
_08139B1A:
	movs r0, #0x08
	ands r0, r6
	cmp r0, #0x00
	beq _08139B32
	movs r1, #0x88
	lsls r1, r1, #0x01
	add r1, r8
	adds r0, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
_08139B32:
	movs r0, #0x10
	ands r0, r6
	cmp r0, #0x00
	beq _08139B4A
	movs r1, #0x8C
	lsls r1, r1, #0x01
	add r1, r8
	adds r0, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
_08139B4A:
	movs r0, #0x20
	ands r0, r6
	cmp r0, #0x00
	beq _08139B64
	adds r5, r4, #0x0
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x30]
	adds r5, #0x01
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r7, #0x32]
	adds r5, #0x01
_08139B64:
	movs r0, #0x40
	ands r0, r6
	cmp r0, #0x00
	beq _08139B7E
	movs r0, #0xA0
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r1, [r5, #0x00]
	strb r1, [r0, #0x00]
	ldr r1, _08139BA8 @ =0x00000141
	add r1, r8
	ldrb r0, [r5, #0x01]
	strb r0, [r1, #0x00]
_08139B7E:
	movs r0, #0xF0
	lsls r0, r0, #0x08
	ands r0, r6
	cmp r0, #0x00
	beq _08139B9C
	mov r0, r9
	lsrs r1, r0, #0x1C
	ldr r3, _08139BAC @ =0x0000033D
	add r3, r8
	lsls r1, r1, #0x04
	ldrb r2, [r3, #0x00]
	movs r0, #0x0F
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
_08139B9C:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08139BA8: .4byte 0x00000141
_08139BAC: .4byte 0x0000033D
	thumb_func_start sub_8139BB0
sub_8139BB0:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	mov r12, r1
	lsls r2, r2, #0x10
	lsrs r5, r2, #0x10
	adds r6, r5, #0x0
	lsls r3, r3, #0x10
	lsrs r7, r3, #0x10
	mov r8, r7
	lsrs r2, r2, #0x14
	movs r1, #0x01
	adds r3, r1, #0x0
	bics r3, r2
	adds r2, r3, #0x0
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _08139C00
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	ldrb r0, [r1, #0x01]
	b _08139C9E
_08139C00:
	movs r0, #0x02
	ands r0, r5
	cmp r0, #0x00
	beq _08139C30
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	ldrh r0, [r1, #0x02]
	b _08139C9E
_08139C30:
	movs r0, #0x04
	ands r0, r5
	cmp r0, #0x00
	beq _08139C68
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x01
	ldsb r0, [r1, r0]
	b _08139C9E
_08139C68:
	movs r0, #0x08
	ands r6, r0
	cmp r6, #0x00
	beq _08139CA2
	lsls r1, r2, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	add r1, r8
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r2, #0x02
	ldsh r0, [r1, r2]
_08139C9E:
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
_08139CA2:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8139CAC
sub_8139CAC:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	mov r12, r1
	lsls r2, r2, #0x10
	lsrs r5, r2, #0x10
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	adds r6, r3, #0x0
	lsrs r2, r2, #0x14
	movs r1, #0x01
	bics r1, r2
	adds r2, r1, #0x0
	movs r0, #0x04
	ands r0, r5
	cmp r0, #0x00
	beq _08139D00
	lsls r1, r1, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r3
	movs r0, #0x00
	ldsb r0, [r1, r0]
	negs r0, r0
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	negs r0, r0
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x01
	ldsb r0, [r1, r0]
	b _08139D3A
_08139D00:
	movs r0, #0x08
	ands r0, r5
	cmp r0, #0x00
	beq _08139D3E
	lsls r1, r2, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r6
	movs r2, #0x00
	ldsh r0, [r1, r2]
	negs r0, r0
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	negs r0, r0
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r2, #0x02
	ldsh r0, [r1, r2]
_08139D3A:
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
_08139D3E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8139D44
sub_8139D44:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r4, r0, #0x0
	mov r12, r1
	lsls r2, r2, #0x10
	lsrs r5, r2, #0x10
	adds r6, r5, #0x0
	lsls r3, r3, #0x10
	lsrs r7, r3, #0x10
	mov r8, r7
	lsrs r2, r2, #0x14
	movs r1, #0x01
	adds r3, r1, #0x0
	bics r3, r2
	adds r2, r3, #0x0
	adds r0, r5, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _08139DA4
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r1, #0x01
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	ldrb r0, [r1, #0x01]
	b _08139E7A
_08139DA4:
	movs r0, #0x02
	ands r0, r5
	cmp r0, #0x00
	beq _08139DE4
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r1, #0x02
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	ldrh r0, [r1, #0x02]
	b _08139E7A
_08139DE4:
	movs r0, #0x04
	ands r0, r5
	cmp r0, #0x00
	beq _08139E30
	lsls r1, r3, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	adds r1, r1, r7
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r1, #0x01
	movs r0, #0x00
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r0, #0x01
	ldsb r0, [r1, r0]
	b _08139E7A
_08139E30:
	movs r0, #0x08
	ands r6, r0
	cmp r6, #0x00
	beq _08139E7E
	lsls r1, r2, #0x02
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	add r1, r8
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r1, #0x02
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r2, #0x02
	ldsh r0, [r1, r2]
_08139E7A:
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
_08139E7E:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8139E88
sub_8139E88:
	push {r4, r5, r6, lr}
	add sp, #-0x010
	adds r6, r0, #0x0
	movs r0, #0xDA
	lsls r0, r0, #0x01
	adds r1, r1, r0
	ldr r1, [r1, #0x00]
	movs r4, #0xFF
	mov r3, sp
	movs r5, #0x00
	ldsh r0, [r1, r5]
	lsls r0, r0, #0x04
	subs r0, r0, r2
	strh r0, [r3, #0x00]
	adds r1, #0x02
	movs r5, #0x00
	ldsh r0, [r1, r5]
	lsls r0, r0, #0x04
	subs r0, r0, r2
	strh r0, [r3, #0x06]
	adds r1, #0x02
	movs r5, #0x00
	ldsh r0, [r1, r5]
	lsls r0, r0, #0x04
	adds r0, r0, r2
	strh r0, [r3, #0x02]
	movs r5, #0x02
	ldsh r0, [r1, r5]
	lsls r0, r0, #0x04
	adds r0, r0, r2
	strh r0, [r3, #0x04]
	ldr r1, [r6, #0x28]
	ldr r5, _08139F04 @ =0x00007FFF
	mov r0, sp
	adds r2, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08139EDC
	movs r4, #0x00
_08139EDC:
	ldr r1, [r6, #0x2C]
	mov r0, sp
	adds r2, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08139EF8
	lsls r0, r4, #0x18
	movs r4, #0x01
	cmp r0, #0x00
	bne _08139EF8
	movs r4, #0x02
_08139EF8:
	lsls r0, r4, #0x18
	asrs r0, r0, #0x18
	add sp, #0x010
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_08139F04: .4byte 0x00007FFF
	thumb_func_start sub_8139F08
sub_8139F08:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r2, #0x01
	negs r2, r2
	cmp r0, r2
	beq _08139F4A
	cmp r0, #0x00
	bne _08139F2A
	ldr r0, [r4, #0x28]
	ldr r1, [r5, #0x14]
	b _08139F44
_08139F2A:
	cmp r0, #0x01
	bne _08139F34
	ldr r0, [r4, #0x2C]
	ldr r1, [r5, #0x14]
	b _08139F44
_08139F34:
	cmp r0, #0x02
	bne _08139F4E
	ldr r0, [r4, #0x28]
	ldr r1, [r5, #0x14]
	ldr r0, [r0, #0x14]
	cmp r1, r0
	beq _08139F4E
	ldr r0, [r4, #0x2C]
_08139F44:
	ldr r0, [r0, #0x14]
	cmp r1, r0
	beq _08139F4E
_08139F4A:
	adds r0, r2, #0x0
	b _08139FA8
_08139F4E:
	movs r6, #0xFF
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x28
	movs r3, #0x08
	bl sub_8139BB0
	add r1, sp, #0x004
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x00]
	negs r0, r0
	movs r7, #0x00
	strh r0, [r1, #0x00]
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x06]
	negs r0, r0
	strh r0, [r1, #0x06]
	ldr r2, [r4, #0x28]
	str r7, [sp, #0x000]
	adds r0, r1, #0x0
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08139F86
	movs r6, #0x00
_08139F86:
	ldr r2, [r4, #0x2C]
	str r7, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08139FA4
	lsls r0, r6, #0x18
	movs r6, #0x01
	cmp r0, #0x00
	bne _08139FA4
	movs r6, #0x02
_08139FA4:
	lsls r0, r6, #0x18
	asrs r0, r0, #0x18
_08139FA8:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8139FB0
sub_8139FB0:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	ldr r0, [sp, #0x028]
	lsls r2, r2, #0x10
	lsrs r2, r2, #0x10
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	adds r6, r4, #0x0
	cmp r4, #0x00
	beq _0813A05A
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_8139D44
	cmp r4, #0x02
	beq _0813A038
	cmp r4, #0x02
	bgt _08139FE2
	cmp r4, #0x01
	beq _08139FEC
	b _0813A05E
_08139FE2:
	cmp r6, #0x03
	beq _08139FF2
	cmp r6, #0x04
	beq _0813A016
	b _0813A05E
_08139FEC:
	movs r1, #0x80
	lsls r1, r1, #0x02
	b _0813A03C
_08139FF2:
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r2, [r0, #0x00]
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A05E
	b _0813A038
_0813A016:
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r2, [r0, #0x00]
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813A05A
_0813A038:
	movs r1, #0x81
	lsls r1, r1, #0x02
_0813A03C:
	adds r0, r7, r1
	ldr r2, [r0, #0x00]
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A05E
_0813A05A:
	movs r0, #0x00
	b _0813A060
_0813A05E:
	movs r0, #0x01
_0813A060:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_813A068
sub_813A068:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	str r0, [sp, #0x00C]
	adds r4, r1, #0x0
	mov r9, r2
	mov r10, r3
	ldr r0, [sp, #0x038]
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	str r5, [sp, #0x010]
	ldr r0, _0813A180 @ =0x0000027A
	adds r0, r0, r4
	mov r8, r0
	ldrh r0, [r0, #0x00]
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r1, [sp, #0x03C]
	str r1, [sp, #0x008]
	ldr r0, [sp, #0x00C]
	mov r1, r9
	mov r2, r10
	ldr r3, [sp, #0x034]
	bl sub_813B920
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A190
	ldr r1, _0813A184 @ =0x0819832C
	ldr r0, _0813A188 @ =0x08198220
	subs r7, r1, r0
	ldr r3, _0813A18C @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r7
	movs r0, #0x9E
	lsls r0, r0, #0x02
	adds r6, r4, r0
	ldrh r0, [r6, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r9
	subs r1, r2, r1
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r4, r4, r3
	ldrh r2, [r4, #0x00]
	mov r0, r10
	subs r2, r0, r2
	mov r3, r8
	ldrh r0, [r3, #0x00]
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r0, [sp, #0x03C]
	str r0, [sp, #0x008]
	ldr r0, [sp, #0x00C]
	ldr r3, [sp, #0x034]
	bl sub_813B920
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A190
	ldr r1, _0813A18C @ =0x03001038
	ldr r2, [r1, #0x00]
	adds r2, r2, r7
	ldrh r0, [r6, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	add r1, r9
	ldrh r2, [r4, #0x00]
	mov r3, r10
	subs r2, r3, r2
	mov r3, r8
	ldrh r0, [r3, #0x00]
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	ldr r0, [sp, #0x03C]
	str r0, [sp, #0x008]
	ldr r0, [sp, #0x00C]
	ldr r3, [sp, #0x034]
	bl sub_813B920
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A190
	ldr r1, _0813A18C @ =0x03001038
	ldr r2, [r1, #0x00]
	adds r2, r2, r7
	ldrh r0, [r6, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r9
	subs r1, r2, r1
	mov r3, r8
	ldrh r0, [r3, #0x00]
	str r0, [sp, #0x000]
	ldr r0, [sp, #0x010]
	str r0, [sp, #0x004]
	ldr r2, [sp, #0x03C]
	str r2, [sp, #0x008]
	ldr r0, [sp, #0x00C]
	mov r2, r10
	ldr r3, [sp, #0x034]
	bl sub_813B920
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813A190
	ldr r3, _0813A18C @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r7
	ldrh r0, [r6, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	add r1, r9
	mov r2, r8
	ldrh r0, [r2, #0x00]
	str r0, [sp, #0x000]
	ldr r3, [sp, #0x010]
	str r3, [sp, #0x004]
	ldr r0, [sp, #0x03C]
	str r0, [sp, #0x008]
	ldr r0, [sp, #0x00C]
	mov r2, r10
	ldr r3, [sp, #0x034]
	bl sub_813B920
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	b _0813A192
_0813A180: .4byte 0x0000027A
_0813A184: .4byte 0x0819832C
_0813A188: .4byte 0x08198220
_0813A18C: .4byte 0x03001038
_0813A190:
	movs r0, #0x01
_0813A192:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00, 0xF0, 0xB5, 0x4F, 0x46, 0x46, 0x46, 0xC0, 0xB4, 0x06, 0x1C, 0x0F, 0x1C, 0x00, 0x20
	.byte 0x81, 0x46, 0x2E, 0x49, 0x88, 0x46, 0x2E, 0x4C, 0x2F, 0x48, 0x24, 0x1A, 0x0A, 0x68, 0x12, 0x19
	.byte 0x2E, 0x49, 0x70, 0x18, 0x00, 0x88, 0x02, 0x21, 0xA0, 0xF0, 0x51, 0xFC, 0x00, 0x04, 0x05, 0x0C
	.byte 0x40, 0x46, 0x02, 0x68, 0x12, 0x19, 0x28, 0x49, 0x78, 0x18, 0x00, 0x88, 0x02, 0x21, 0xA0, 0xF0
	.byte 0x46, 0xFC, 0x00, 0x04, 0x04, 0x0C, 0x00, 0x20, 0x84, 0x46, 0xF3, 0x68, 0x59, 0x19, 0xFA, 0x68
	.byte 0x10, 0x1B, 0x81, 0x42, 0x05, 0xDB, 0x59, 0x1B, 0x10, 0x19, 0x81, 0x42, 0x01, 0xDC, 0x01, 0x21
	.byte 0x8C, 0x46, 0x64, 0x46, 0x00, 0x2C, 0x2B, 0xD0, 0x00, 0x23, 0x1C, 0x49, 0x78, 0x18, 0x00, 0x88
	.byte 0x3A, 0x69, 0x10, 0x1A, 0x31, 0x69, 0x81, 0x42, 0x06, 0xDB, 0x18, 0x4C, 0x30, 0x19, 0x00, 0x88
	.byte 0x08, 0x1A, 0x90, 0x42, 0x00, 0xDC, 0x01, 0x23, 0x00, 0x2B, 0x19, 0xD0, 0x71, 0x69, 0xB0, 0x69
	.byte 0x0B, 0x18, 0x79, 0x69, 0xB8, 0x69, 0x0A, 0x18, 0x9D, 0x21, 0x89, 0x00, 0x70, 0x18, 0x01, 0x88
	.byte 0x9D, 0x24, 0xA4, 0x00, 0x38, 0x19, 0x00, 0x88, 0x00, 0x24, 0x59, 0x18, 0x91, 0x42, 0x03, 0xDB
	.byte 0x10, 0x18, 0x83, 0x42, 0x00, 0xDC, 0x01, 0x24, 0x00, 0x2C, 0x01, 0xD0, 0x01, 0x20, 0x81, 0x46
	.byte 0x48, 0x46, 0x18, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x38, 0x10
	.byte 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x72, 0x02, 0x00, 0x00, 0x76, 0x02
	.byte 0x00, 0x00
	thumb_func_start sub_813A284
sub_813A284:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	adds r7, r3, #0x0
	add r0, sp, #0x01C
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813A2A4
	ldr r0, [r4, #0x0C]
	adds r5, r5, r0
	ldr r0, [r4, #0x10]
	adds r6, r6, r0
_0813A2A4:
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r4, r0
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r5, [r0, #0x00]
	adds r2, #0x10
	adds r0, r4, r2
	str r6, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r5, r5, r0
	ldr r0, [r4, #0x10]
	subs r6, r6, r0
	ldr r0, _0813A364 @ =0x03001038
	mov r9, r0
	ldr r1, _0813A368 @ =0x0819832C
	ldr r0, _0813A36C @ =0x08198220
	subs r1, r1, r0
	mov r8, r1
	mov r1, r9
	ldr r2, [r1, #0x00]
	add r2, r8
	adds r0, r5, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r5, r0, #0x0
	mov r0, r9
	ldr r2, [r0, #0x00]
	add r2, r8
	adds r0, r6, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r6, r0, #0x0
	adds r0, r5, #0x0
	muls r0, r5
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r0, r1
	mov r2, r9
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r2, #0xE0
	lsls r2, r2, #0x01
	adds r1, r4, r2
	lsls r0, r0, #0x04
	str r0, [r1, #0x00]
	mov r1, r9
	ldr r2, [r1, #0x00]
	add r2, r8
	adds r1, r7, #0x0
	bl _call_via_r2
	movs r2, #0xE6
	lsls r2, r2, #0x01
	adds r1, r4, r2
	str r0, [r1, #0x00]
	ldr r1, _0813A370 @ =0x000002DE
	adds r7, r4, r1
	strh r0, [r7, #0x00]
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	cmp r1, #0x00
	beq _0813A378
	mov r0, r9
	ldr r2, [r0, #0x00]
	add r2, r8
	lsls r0, r5, #0x04
	ldrh r1, [r7, #0x00]
	bl _call_via_r2
	ldr r2, _0813A374 @ =0x00000242
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	mov r0, r9
	ldr r2, [r0, #0x00]
	add r2, r8
	lsls r0, r6, #0x04
	ldrh r1, [r7, #0x00]
	bl _call_via_r2
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	b _0813A386
_0813A364: .4byte 0x03001038
_0813A368: .4byte 0x0819832C
_0813A36C: .4byte 0x08198220
_0813A370: .4byte 0x000002DE
_0813A374: .4byte 0x00000242
_0813A378:
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	subs r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
_0813A386:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0xF0, 0xB5, 0x47, 0x46, 0x80, 0xB4, 0x05, 0x1C, 0x0C, 0x1C, 0x90, 0x46, 0x1B, 0x06
	.byte 0x00, 0x2B, 0x03, 0xD0, 0x68, 0x69, 0xA9, 0x69, 0x40, 0x18, 0x24, 0x18, 0xB1, 0x20, 0x80, 0x00
	.byte 0x2A, 0x18, 0x68, 0x69, 0xA9, 0x69, 0x40, 0x18, 0x10, 0x60, 0xB5, 0x21, 0x89, 0x00, 0x68, 0x18
	.byte 0x04, 0x60, 0x10, 0x68, 0x24, 0x1A, 0x17, 0x4F, 0x18, 0x49, 0x18, 0x48, 0x0E, 0x1A, 0x3A, 0x68
	.byte 0x92, 0x19, 0x20, 0x1C, 0x10, 0x21, 0xA0, 0xF0, 0x4A, 0xFB, 0x04, 0x1C, 0x20, 0x1C, 0x60, 0x43
	.byte 0x39, 0x68, 0xA0, 0xF0, 0x42, 0xFB, 0xE0, 0x22, 0x52, 0x00, 0xA9, 0x18, 0x00, 0x01, 0x08, 0x60
	.byte 0x3A, 0x68, 0x92, 0x19, 0x41, 0x46, 0xA0, 0xF0, 0x3A, 0xFB, 0xE6, 0x22, 0x52, 0x00, 0xA9, 0x18
	.byte 0x08, 0x60, 0x0B, 0x49, 0x6B, 0x18, 0x18, 0x80, 0x00, 0x04, 0x01, 0x0C, 0x00, 0x29, 0x12, 0xD0
	.byte 0x3A, 0x68, 0x92, 0x19, 0x20, 0x01, 0x19, 0x88, 0xA0, 0xF0, 0x29, 0xFB, 0xB7, 0x22, 0x92, 0x00
	.byte 0xA9, 0x18, 0x08, 0x80, 0x0B, 0xE0, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82
	.byte 0x19, 0x08, 0xDE, 0x02, 0x00, 0x00, 0xB7, 0x22, 0x92, 0x00, 0xA8, 0x18, 0x01, 0x80, 0x08, 0xBC
	.byte 0x98, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_813A44C
sub_813A44C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r8, r2
	mov r9, r3
	add r0, sp, #0x024
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813A476
	ldr r0, [r4, #0x0C]
	adds r6, r6, r0
	ldr r0, [r4, #0x10]
	add r8, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	add r9, r0
_0813A476:
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r4, r0
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r6, [r0, #0x00]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r0, r4, r2
	mov r1, r8
	str r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r4, r2
	mov r1, r9
	str r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r6, r6, r0
	ldr r0, [r4, #0x10]
	mov r2, r8
	subs r2, r2, r0
	mov r8, r2
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	mov r1, r9
	subs r1, r1, r0
	mov r9, r1
	ldr r2, _0813A590 @ =0x03001038
	mov r10, r2
	ldr r1, _0813A594 @ =0x0819832C
	ldr r0, _0813A598 @ =0x08198220
	subs r5, r1, r0
	ldr r2, [r2, #0x00]
	adds r2, r2, r5
	adds r0, r6, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r6, r0, #0x0
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r5
	mov r0, r8
	movs r1, #0x10
	bl _call_via_r2
	mov r8, r0
	mov r1, r10
	ldr r2, [r1, #0x00]
	adds r2, r2, r5
	mov r0, r9
	movs r1, #0x10
	bl _call_via_r2
	mov r9, r0
	adds r0, r6, #0x0
	muls r0, r6
	mov r2, r8
	mov r1, r8
	muls r1, r2
	adds r0, r0, r1
	mov r2, r9
	mov r1, r9
	muls r1, r2
	adds r0, r0, r1
	mov r2, r10
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r2, #0xE0
	lsls r2, r2, #0x01
	adds r1, r4, r2
	lsls r0, r0, #0x04
	str r0, [r1, #0x00]
	mov r1, r10
	ldr r2, [r1, #0x00]
	adds r2, r2, r5
	ldr r1, [sp, #0x020]
	bl _call_via_r2
	movs r2, #0xE6
	lsls r2, r2, #0x01
	adds r1, r4, r2
	str r0, [r1, #0x00]
	ldr r1, _0813A59C @ =0x000002DE
	adds r7, r4, r1
	strh r0, [r7, #0x00]
	lsls r0, r0, #0x10
	lsrs r1, r0, #0x10
	cmp r1, #0x00
	beq _0813A5A4
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r5
	lsls r0, r6, #0x04
	ldrh r1, [r7, #0x00]
	bl _call_via_r2
	ldr r2, _0813A5A0 @ =0x00000242
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r5
	mov r1, r8
	lsls r0, r1, #0x04
	ldrh r1, [r7, #0x00]
	bl _call_via_r2
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r5
	mov r1, r9
	lsls r0, r1, #0x04
	ldrh r1, [r7, #0x00]
	bl _call_via_r2
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	b _0813A5B8
_0813A590: .4byte 0x03001038
_0813A594: .4byte 0x0819832C
_0813A598: .4byte 0x08198220
_0813A59C: .4byte 0x000002DE
_0813A5A0: .4byte 0x00000242
_0813A5A4:
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	subs r2, #0x98
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	subs r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
_0813A5B8:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813A5C8
sub_813A5C8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r6, r0, #0x0
	mov r10, r2
	lsls r1, r1, #0x10
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	ldr r3, [r6, #0x0C]
	ldr r4, [r6, #0x10]
	lsrs r7, r1, #0x08
	movs r5, #0x00
	mov r8, r5
	subs r0, r3, r7
	str r0, [sp, #0x004]
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x0C
	adds r2, #0x02
	ldr r5, [sp, #0x004]
	cmp r5, r0
	ble _0813A608
	movs r1, #0x00
	movs r0, #0x01
	mov r8, r0
	mov r0, sp
	strb r1, [r0, #0x00]
_0813A608:
	subs r1, r4, r7
	str r1, [sp, #0x008]
	movs r5, #0x00
	ldsh r0, [r2, r5]
	lsls r0, r0, #0x0C
	adds r2, #0x02
	cmp r1, r0
	ble _0813A630
	mov r1, r8
	lsls r0, r1, #0x18
	movs r5, #0x80
	lsls r5, r5, #0x11
	adds r0, r0, r5
	lsrs r0, r0, #0x18
	mov r8, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0813A630:
	adds r3, r3, r7
	str r3, [sp, #0x00C]
	movs r1, #0x00
	ldsh r0, [r2, r1]
	lsls r0, r0, #0x0C
	adds r2, #0x02
	cmp r3, r0
	bge _0813A658
	mov r1, r8
	lsls r0, r1, #0x18
	movs r3, #0x80
	lsls r3, r3, #0x11
	adds r0, r0, r3
	lsrs r0, r0, #0x18
	mov r8, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x02
	strb r0, [r1, #0x00]
_0813A658:
	adds r4, r4, r7
	mov r9, r4
	movs r4, #0x00
	ldsh r0, [r2, r4]
	lsls r0, r0, #0x0C
	cmp r9, r0
	bge _0813A67E
	mov r1, r8
	lsls r0, r1, #0x18
	movs r5, #0x80
	lsls r5, r5, #0x11
	adds r0, r0, r5
	lsrs r0, r0, #0x18
	mov r8, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x03
	strb r0, [r1, #0x00]
_0813A67E:
	mov r1, r8
	lsls r0, r1, #0x18
	asrs r4, r0, #0x18
	cmp r4, #0x00
	bne _0813A68E
	movs r0, #0x01
	negs r0, r0
	b _0813A7F8
_0813A68E:
	bl sub_8199F30
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_81DD77C
	add r0, sp
	ldrb r0, [r0, #0x00]
	mov r8, r0
	movs r3, #0xAF
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldr r0, [r6, #0x0C]
	str r0, [r2, #0x00]
	movs r4, #0xB0
	lsls r4, r4, #0x02
	adds r3, r6, r4
	ldr r0, [r6, #0x10]
	str r0, [r3, #0x00]
	mov r5, r8
	lsls r0, r5, #0x18
	asrs r5, r0, #0x18
	cmp r5, #0x01
	beq _0813A6E4
	cmp r5, #0x01
	bgt _0813A6C8
	cmp r5, #0x00
	beq _0813A6D2
	b _0813A79A
_0813A6C8:
	cmp r5, #0x02
	beq _0813A6F8
	cmp r5, #0x03
	beq _0813A754
	b _0813A79A
_0813A6D2:
	movs r0, #0xB3
	lsls r0, r0, #0x02
	adds r1, r6, r0
	ldr r3, [sp, #0x004]
	str r3, [r1, #0x00]
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r0, r6, r4
	b _0813A70A
_0813A6E4:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r0, r6, r4
	movs r2, #0x00
	str r2, [r0, #0x00]
	movs r5, #0xB4
	lsls r5, r5, #0x02
	adds r1, r6, r5
	ldr r0, [sp, #0x008]
	b _0813A766
_0813A6F8:
	movs r3, #0xB3
	lsls r3, r3, #0x02
	adds r1, r6, r3
	ldr r4, [sp, #0x00C]
	str r4, [r1, #0x00]
	movs r5, #0xB4
	lsls r5, r5, #0x02
	adds r0, r6, r5
	movs r5, #0x00
_0813A70A:
	str r5, [r0, #0x00]
	ldr r0, [r1, #0x00]
	ldr r1, [r2, #0x00]
	subs r0, r0, r1
	ldr r1, _0813A744 @ =0x00000242
	adds r4, r6, r1
	strh r0, [r4, #0x00]
	ldr r2, _0813A748 @ =0x03001038
	ldr r0, _0813A74C @ =0x0819832C
	ldr r1, _0813A750 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r7, #0x0
	mov r1, r10
	bl _call_via_r2
	adds r1, r0, #0x0
	movs r2, #0x00
	ldsh r0, [r4, r2]
	bl __divsi3
	strh r0, [r4, #0x00]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r6, r3
	strh r5, [r0, #0x00]
	b _0813A79A
	.byte 0x00, 0x00
_0813A744: .4byte 0x00000242
_0813A748: .4byte 0x03001038
_0813A74C: .4byte 0x0819832C
_0813A750: .4byte 0x08198220
_0813A754:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r0, r6, r4
	movs r2, #0x00
	str r2, [r0, #0x00]
	movs r5, #0xB4
	lsls r5, r5, #0x02
	adds r1, r6, r5
	mov r0, r9
_0813A766:
	str r0, [r1, #0x00]
	subs r4, #0x8A
	adds r0, r6, r4
	strh r2, [r0, #0x00]
	ldr r0, [r1, #0x00]
	ldr r1, [r3, #0x00]
	subs r0, r0, r1
	subs r5, #0x8C
	adds r4, r6, r5
	strh r0, [r4, #0x00]
	ldr r2, _0813A7C4 @ =0x03001038
	ldr r0, _0813A7C8 @ =0x0819832C
	ldr r1, _0813A7CC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r7, #0x0
	mov r1, r10
	bl _call_via_r2
	adds r1, r0, #0x0
	movs r2, #0x00
	ldsh r0, [r4, r2]
	bl __divsi3
	strh r0, [r4, #0x00]
_0813A79A:
	ldr r4, _0813A7D0 @ =0x00000242
	adds r3, r6, r4
	movs r5, #0x91
	lsls r5, r5, #0x02
	adds r2, r6, r5
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813A7D4
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813A7D6
_0813A7C4: .4byte 0x03001038
_0813A7C8: .4byte 0x0819832C
_0813A7CC: .4byte 0x08198220
_0813A7D0: .4byte 0x00000242
_0813A7D4:
	movs r0, #0xFF
_0813A7D6:
	strb r0, [r6, #0x02]
	ldr r2, _0813A808 @ =0x03001038
	ldr r0, _0813A80C @ =0x0819832C
	ldr r1, _0813A810 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r7, #0x0
	mov r1, r10
	bl _call_via_r2
	ldr r4, _0813A814 @ =0x000002DE
	adds r1, r6, r4
	strh r0, [r1, #0x00]
	mov r5, r8
	lsls r0, r5, #0x18
	asrs r0, r0, #0x18
_0813A7F8:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_0813A808: .4byte 0x03001038
_0813A80C: .4byte 0x0819832C
_0813A810: .4byte 0x08198220
_0813A814: .4byte 0x000002DE
	thumb_func_start sub_813A818
sub_813A818:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	str r2, [sp, #0x004]
	lsls r1, r1, #0x10
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	ldr r3, [r7, #0x0C]
	mov r10, r3
	ldr r6, [r7, #0x10]
	lsrs r5, r1, #0x08
	movs r4, #0x00
	ldsh r2, [r0, r4]
	lsls r2, r2, #0x0C
	adds r0, #0x02
	movs r3, #0x00
	ldsh r1, [r0, r3]
	lsls r3, r1, #0x0C
	adds r0, #0x02
	movs r4, #0x00
	ldsh r1, [r0, r4]
	lsls r1, r1, #0x0C
	mov r12, r1
	movs r1, #0x02
	ldsh r0, [r0, r1]
	lsls r4, r0, #0x0C
	movs r0, #0x00
	mov r9, r0
	mov r1, r10
	subs r0, r1, r5
	cmp r0, r2
	ble _0813A892
	subs r0, r6, r5
	cmp r0, r3
	ble _0813A874
	movs r1, #0x00
	movs r2, #0x01
	mov r9, r2
	mov r0, sp
	strb r1, [r0, #0x00]
_0813A874:
	adds r0, r6, r5
	cmp r0, r4
	bge _0813A892
	mov r1, r9
	lsls r0, r1, #0x18
	movs r2, #0x80
	lsls r2, r2, #0x11
	adds r0, r0, r2
	lsrs r0, r0, #0x18
	mov r9, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0813A892:
	mov r0, r10
	adds r0, r0, r5
	mov r8, r0
	cmp r8, r12
	bge _0813A8D8
	subs r0, r6, r5
	cmp r0, r3
	ble _0813A8BA
	mov r1, r9
	lsls r0, r1, #0x18
	movs r2, #0x80
	lsls r2, r2, #0x11
	adds r0, r0, r2
	lsrs r0, r0, #0x18
	mov r9, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x02
	strb r0, [r1, #0x00]
_0813A8BA:
	adds r0, r6, r5
	cmp r0, r4
	bge _0813A8D8
	mov r1, r9
	lsls r0, r1, #0x18
	movs r3, #0x80
	lsls r3, r3, #0x11
	adds r0, r0, r3
	lsrs r0, r0, #0x18
	mov r9, r0
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	add r1, sp
	movs r0, #0x03
	strb r0, [r1, #0x00]
_0813A8D8:
	mov r4, r9
	lsls r0, r4, #0x18
	asrs r4, r0, #0x18
	cmp r4, #0x00
	bne _0813A8E8
	movs r0, #0x01
	negs r0, r0
	b _0813AA3C
_0813A8E8:
	bl sub_8199F30
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_81DD77C
	add r0, sp
	ldrb r0, [r0, #0x00]
	mov r9, r0
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r7, r0
	ldr r0, [r7, #0x0C]
	str r0, [r1, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r7, r2
	ldr r0, [r7, #0x10]
	str r0, [r1, #0x00]
	mov r3, r9
	lsls r0, r3, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x01
	beq _0813A942
	cmp r0, #0x01
	bgt _0813A922
	cmp r0, #0x00
	beq _0813A92C
	b _0813A97E
_0813A922:
	cmp r0, #0x02
	beq _0813A956
	cmp r0, #0x03
	beq _0813A96A
	b _0813A97E
_0813A92C:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r7, r4
	mov r2, r10
	subs r0, r2, r5
	str r0, [r1, #0x00]
	movs r3, #0xB4
	lsls r3, r3, #0x02
	adds r1, r7, r3
	subs r0, r6, r5
	b _0813A97C
_0813A942:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r7, r4
	mov r2, r10
	subs r0, r2, r5
	str r0, [r1, #0x00]
	movs r3, #0xB4
	lsls r3, r3, #0x02
	adds r1, r7, r3
	b _0813A97A
_0813A956:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r0, r7, r4
	mov r1, r8
	str r1, [r0, #0x00]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r1, r7, r2
	subs r0, r6, r5
	b _0813A97C
_0813A96A:
	movs r3, #0xB3
	lsls r3, r3, #0x02
	adds r0, r7, r3
	mov r4, r8
	str r4, [r0, #0x00]
	movs r0, #0xB4
	lsls r0, r0, #0x02
	adds r1, r7, r0
_0813A97A:
	adds r0, r6, r5
_0813A97C:
	str r0, [r1, #0x00]
_0813A97E:
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r7, #0x0C]
	subs r0, r0, r1
	ldr r2, _0813AA08 @ =0x00000242
	adds r2, r2, r7
	mov r8, r2
	strh r0, [r2, #0x00]
	ldr r3, _0813AA0C @ =0x03001038
	mov r10, r3
	ldr r4, _0813AA10 @ =0x0819832C
	ldr r0, _0813AA14 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	adds r0, r5, #0x0
	ldr r1, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r8
	movs r3, #0x00
	ldsh r0, [r2, r3]
	bl __divsi3
	mov r1, r8
	strh r0, [r1, #0x00]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	ldr r1, [r7, #0x10]
	subs r0, r0, r1
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r6, r7, r3
	strh r0, [r6, #0x00]
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	adds r0, r5, #0x0
	ldr r1, [sp, #0x004]
	bl _call_via_r2
	adds r1, r0, #0x0
	movs r2, #0x00
	ldsh r0, [r6, r2]
	bl __divsi3
	strh r0, [r6, #0x00]
	mov r3, r8
	ldrh r1, [r3, #0x00]
	orrs r0, r1
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _0813AA18
	movs r4, #0x00
	ldsh r0, [r3, r4]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813AA1A
_0813AA08: .4byte 0x00000242
_0813AA0C: .4byte 0x03001038
_0813AA10: .4byte 0x0819832C
_0813AA14: .4byte 0x08198220
_0813AA18:
	movs r0, #0xFF
_0813AA1A:
	strb r0, [r7, #0x02]
	ldr r2, _0813AA4C @ =0x03001038
	ldr r0, _0813AA50 @ =0x0819832C
	ldr r1, _0813AA54 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	ldr r1, [sp, #0x004]
	bl _call_via_r2
	ldr r3, _0813AA58 @ =0x000002DE
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	mov r4, r9
	lsls r0, r4, #0x18
	asrs r0, r0, #0x18
_0813AA3C:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_0813AA4C: .4byte 0x03001038
_0813AA50: .4byte 0x0819832C
_0813AA54: .4byte 0x08198220
_0813AA58: .4byte 0x000002DE
	thumb_func_start sub_813AA5C
sub_813AA5C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x00C
	mov r8, r1
	adds r1, r2, #0x0
	ldr r0, [sp, #0x028]
	ldr r6, [sp, #0x02C]
	ldr r2, [sp, #0x030]
	ldr r4, [sp, #0x034]
	ldr r5, [sp, #0x038]
	lsls r3, r3, #0x10
	lsrs r7, r3, #0x10
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r9, r0
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	lsls r5, r5, #0x10
	lsrs r5, r5, #0x10
	lsls r6, r6, #0x18
	asrs r6, r6, #0x18
	lsls r2, r2, #0x18
	asrs r2, r2, #0x18
	str r2, [sp, #0x000]
	str r4, [sp, #0x004]
	str r5, [sp, #0x008]
	mov r0, r8
	adds r2, r7, #0x0
	adds r3, r6, #0x0
	bl sub_813AEAC
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0xFF
	bne _0813AAA8
	b _0813ABB8
_0813AAA8:
	lsls r0, r7, #0x18
	lsrs r7, r0, #0x10
	movs r0, #0x0A
	ands r0, r4
	cmp r0, #0x00
	beq _0813AB30
	movs r0, #0x05
	ands r0, r4
	cmp r0, #0x00
	beq _0813AAFC
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r3, #0x01
	ands r0, r3
	cmp r0, #0x00
	beq _0813AAE6
	movs r0, #0x02
	ands r4, r0
	cmp r4, #0x00
	beq _0813AADE
	mov r0, sp
	strb r3, [r0, #0x00]
	b _0813AB0A
_0813AADE:
	negs r1, r7
	mov r0, sp
	strb r3, [r0, #0x00]
	b _0813AB22
_0813AAE6:
	movs r0, #0x04
	ands r4, r0
	cmp r4, #0x00
	beq _0813AAF4
	mov r0, sp
	strb r3, [r0, #0x00]
	b _0813AB46
_0813AAF4:
	negs r2, r7
	mov r0, sp
	strb r3, [r0, #0x00]
	b _0813AB5E
_0813AAFC:
	movs r0, #0x02
	ands r4, r0
	cmp r4, #0x00
	beq _0813AB1A
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0813AB0A:
	mov r0, r8
	adds r1, r7, #0x0
	movs r2, #0x00
	mov r3, r9
	bl sub_813A284
	movs r4, #0x02
	b _0813AB6A
_0813AB1A:
	negs r1, r7
	mov r4, sp
	movs r0, #0x01
	strb r0, [r4, #0x00]
_0813AB22:
	mov r0, r8
	movs r2, #0x00
	mov r3, r9
	bl sub_813A284
	movs r4, #0x00
	b _0813AB6A
_0813AB30:
	movs r0, #0x05
	ands r0, r4
	cmp r0, #0x00
	beq _0813AB6A
	movs r0, #0x04
	ands r4, r0
	cmp r4, #0x00
	beq _0813AB56
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0813AB46:
	mov r0, r8
	movs r1, #0x00
	adds r2, r7, #0x0
	mov r3, r9
	bl sub_813A284
	movs r4, #0x01
	b _0813AB6A
_0813AB56:
	negs r2, r7
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
_0813AB5E:
	mov r0, r8
	movs r1, #0x00
	mov r3, r9
	bl sub_813A284
	movs r4, #0x03
_0813AB6A:
	ldr r3, _0813AB94 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813AB98
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813AB9A
_0813AB94: .4byte 0x00000242
_0813AB98:
	movs r0, #0xFF
_0813AB9A:
	mov r1, r8
	strb r0, [r1, #0x02]
	ldr r3, _0813ABB4 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	bne _0813AC0E
	b _0813AC30
_0813ABB4: .4byte 0x00000242
_0813ABB8:
	mov r0, r8
	adds r1, r7, #0x0
	mov r2, r9
	bl sub_813A5C8
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldr r3, _0813ABF0 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813ABF4
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813ABF6
_0813ABF0: .4byte 0x00000242
_0813ABF4:
	movs r0, #0xFF
_0813ABF6:
	mov r1, r8
	strb r0, [r1, #0x02]
	ldr r3, _0813AC2C @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813AC30
_0813AC0E:
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0813AC34
_0813AC2C: .4byte 0x00000242
_0813AC30:
	movs r3, #0x01
	negs r3, r3
_0813AC34:
	mov r2, r8
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	lsls r0, r4, #0x18
	asrs r0, r0, #0x18
	add sp, #0x00C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_813AC5C
sub_813AC5C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	mov r8, r1
	adds r1, r2, #0x0
	ldr r0, [sp, #0x02C]
	ldr r6, [sp, #0x030]
	ldr r2, [sp, #0x034]
	ldr r4, [sp, #0x038]
	ldr r5, [sp, #0x03C]
	lsls r3, r3, #0x10
	lsrs r7, r3, #0x10
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r9, r0
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	lsls r5, r5, #0x10
	lsrs r5, r5, #0x10
	movs r0, #0x01
	mov r10, r0
	lsls r6, r6, #0x18
	asrs r6, r6, #0x18
	lsls r2, r2, #0x18
	asrs r2, r2, #0x18
	str r2, [sp, #0x000]
	str r4, [sp, #0x004]
	str r5, [sp, #0x008]
	mov r0, r8
	adds r2, r7, #0x0
	adds r3, r6, #0x0
	bl sub_813AEAC
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0xFF
	beq _0813AD4A
	cmp r4, #0x02
	beq _0813ACB4
	cmp r4, #0x08
	bne _0813AD4A
_0813ACB4:
	cmp r4, #0x01
	beq _0813ACC0
	cmp r4, #0x04
	beq _0813ACC0
	movs r1, #0x00
	mov r10, r1
_0813ACC0:
	mov r3, r10
	cmp r3, #0x00
	beq _0813AD4A
	movs r0, #0x02
	ands r0, r4
	cmp r0, #0x00
	beq _0813AD08
	movs r1, #0x01
	adds r0, r4, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0813ACEC
	negs r2, r7
	mov r0, sp
	strb r1, [r0, #0x00]
	mov r0, r8
	adds r1, r7, #0x0
	mov r3, r9
	bl sub_813A284
	movs r4, #0x00
	b _0813AD58
_0813ACEC:
	movs r0, #0x04
	ands r0, r4
	cmp r0, #0x00
	beq _0813AD58
	mov r0, sp
	strb r1, [r0, #0x00]
	mov r0, r8
	adds r1, r7, #0x0
	adds r2, r7, #0x0
	mov r3, r9
	bl sub_813A284
	movs r4, #0x01
	b _0813AD58
_0813AD08:
	movs r0, #0x08
	ands r0, r4
	cmp r0, #0x00
	beq _0813AD58
	movs r3, #0x01
	adds r0, r4, #0x0
	ands r0, r3
	cmp r0, #0x00
	beq _0813AD2E
	negs r2, r7
	mov r0, sp
	strb r3, [r0, #0x00]
	mov r0, r8
	adds r1, r2, #0x0
	mov r3, r9
	bl sub_813A284
	movs r4, #0x03
	b _0813AD58
_0813AD2E:
	movs r0, #0x04
	ands r0, r4
	cmp r0, #0x00
	beq _0813AD58
	negs r1, r7
	mov r0, sp
	strb r3, [r0, #0x00]
	mov r0, r8
	adds r2, r7, #0x0
	mov r3, r9
	bl sub_813A284
	movs r4, #0x02
	b _0813AD58
_0813AD4A:
	mov r0, r8
	adds r1, r7, #0x0
	mov r2, r9
	bl sub_813A818
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
_0813AD58:
	ldr r3, _0813AD84 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813AD88
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813AD8A
	.byte 0x00, 0x00
_0813AD84: .4byte 0x00000242
_0813AD88:
	movs r0, #0xFF
_0813AD8A:
	mov r1, r8
	strb r0, [r1, #0x02]
	ldr r3, _0813ADC0 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813ADC4
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0813ADC8
_0813ADC0: .4byte 0x00000242
_0813ADC4:
	movs r3, #0x01
	negs r3, r3
_0813ADC8:
	mov r2, r8
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	lsls r0, r4, #0x18
	asrs r0, r0, #0x18
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_813ADF0
sub_813ADF0:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	ldr r6, _0813AE7C @ =0x03001038
	ldr r1, _0813AE80 @ =0x0819832C
	ldr r0, _0813AE84 @ =0x08198220
	subs r7, r1, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r3, #0xB1
	lsls r3, r3, #0x02
	adds r1, r5, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	movs r1, #0x04
	bl _call_via_r2
	adds r4, r0, #0x0
	cmp r4, #0x00
	beq _0813AE44
	adds r0, r4, #0x0
	muls r0, r4
	ldr r1, [r6, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r4
	bl _call_via_r2
	ldr r1, [r5, #0x18]
	adds r1, r1, r0
	str r1, [r5, #0x18]
_0813AE44:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r3, r5, r0
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldr r1, [r2, #0x00]
	cmp r1, #0x00
	bge _0813AE58
	negs r1, r1
_0813AE58:
	ldrh r0, [r3, #0x00]
	subs r1, r0, r1
	strh r1, [r3, #0x00]
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	ble _0813AE88
	lsls r0, r1, #0x10
	cmp r0, #0x00
	bgt _0813AEA2
	movs r3, #0xB2
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r1, [r5, #0x18]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bgt _0813AEA2
	b _0813AE9C
	.byte 0x00, 0x00
_0813AE7C: .4byte 0x03001038
_0813AE80: .4byte 0x0819832C
_0813AE84: .4byte 0x08198220
_0813AE88:
	lsls r0, r1, #0x10
	cmp r0, #0x00
	bgt _0813AEA2
	movs r1, #0xB2
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r5, #0x18]
	ldr r0, [r0, #0x00]
	cmp r1, r0
	blt _0813AEA2
_0813AE9C:
	str r0, [r5, #0x18]
	movs r0, #0x00
	b _0813AEA4
_0813AEA2:
	movs r0, #0x01
_0813AEA4:
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_813AEAC
sub_813AEAC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	mov r8, r0
	mov r10, r1
	adds r4, r3, #0x0
	ldr r0, [sp, #0x034]
	ldr r5, [sp, #0x038]
	ldr r6, [sp, #0x03C]
	lsls r2, r2, #0x10
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x010]
	lsls r5, r5, #0x10
	lsrs r5, r5, #0x10
	lsls r6, r6, #0x10
	lsrs r6, r6, #0x10
	lsrs r7, r2, #0x08
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r9, r0
	mov r0, sp
	mov r1, r8
	adds r2, r5, #0x0
	adds r3, r6, #0x0
	bl sub_8139BB0
	mov r0, sp
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r5, r0, #0x08
	mov r0, sp
	movs r3, #0x02
	ldsh r0, [r0, r3]
	lsls r3, r0, #0x08
	mov r0, sp
	movs r1, #0x06
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x08
	mov r12, r0
	mov r0, sp
	movs r1, #0x04
	ldsh r0, [r0, r1]
	lsls r6, r0, #0x08
	movs r2, #0x00
	mov r1, r9
	lsls r0, r1, #0x18
	lsls r4, r4, #0x18
	cmp r0, r4
	bge _0813AF44
	mov r4, r8
	ldr r1, [r4, #0x0C]
	mov r4, r10
	ldr r0, [r4, #0x0C]
	cmp r1, r0
	blt _0813AF3C
	subs r0, r1, r7
	cmp r0, r5
	blt _0813AF44
	movs r2, #0x08
	b _0813AF44
_0813AF3C:
	adds r0, r1, r7
	cmp r0, r3
	bgt _0813AF44
	movs r2, #0x02
_0813AF44:
	mov r0, r9
	lsls r1, r0, #0x18
	ldr r3, [sp, #0x010]
	lsls r0, r3, #0x18
	cmp r1, r0
	bge _0813AF76
	mov r4, r8
	ldr r1, [r4, #0x10]
	mov r3, r10
	ldr r0, [r3, #0x10]
	cmp r1, r0
	blt _0813AF68
	subs r0, r1, r7
	cmp r0, r12
	blt _0813AF76
	movs r0, #0x01
	orrs r2, r0
	b _0813AF76
_0813AF68:
	adds r0, r1, r7
	cmp r0, r6
	bgt _0813AF76
	movs r0, #0x04
	orrs r2, r0
	lsls r0, r2, #0x10
	lsrs r2, r0, #0x10
_0813AF76:
	cmp r2, #0x00
	beq _0813AF80
	lsls r0, r2, #0x18
	lsrs r0, r0, #0x18
	b _0813AF82
_0813AF80:
	movs r0, #0xFF
_0813AF82:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_813AF94
sub_813AF94:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	adds r5, r0, #0x0
	mov r8, r1
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r5, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r4, [r0, #0x30]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	movs r1, #0x00
	ldsh r2, [r0, r1]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r8
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _0813B038 @ =0x083A05EC
	ldr r1, _0813B03C @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0x85
	lsls r2, r2, #0x02
	adds r5, r5, r2
	ldrb r1, [r5, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r5, #0x00]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B038: .4byte 0x083A05EC
_0813B03C: .4byte 0x00000216
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x81, 0xB0, 0x07, 0x1C, 0x88, 0x46
	.byte 0x91, 0x46, 0x31, 0x4C, 0x31, 0x48, 0x24, 0x1A, 0x31, 0x48, 0x02, 0x68, 0x12, 0x19, 0xC8, 0x68
	.byte 0x80, 0x21, 0x49, 0x00, 0x9F, 0xF0, 0x04, 0xFD, 0x82, 0x46, 0x2D, 0x49, 0x0A, 0x68, 0x12, 0x19
	.byte 0x41, 0x46, 0x08, 0x69, 0x80, 0x21, 0x49, 0x00, 0x9F, 0xF0, 0xFA, 0xFC, 0x00, 0x90, 0x28, 0x48
	.byte 0x02, 0x68, 0x12, 0x19, 0x41, 0x46, 0x48, 0x69, 0x80, 0x21, 0x49, 0x00, 0x9F, 0xF0, 0xF0, 0xFC
	.byte 0x80, 0x46, 0x23, 0x48, 0x02, 0x68, 0x12, 0x19, 0x49, 0x46, 0xC8, 0x68, 0x80, 0x21, 0x49, 0x00
	.byte 0x9F, 0xF0, 0xE6, 0xFC, 0x06, 0x1C, 0x1E, 0x48, 0x02, 0x68, 0x12, 0x19, 0x49, 0x46, 0x08, 0x69
	.byte 0x80, 0x21, 0x49, 0x00, 0x9F, 0xF0, 0xDC, 0xFC, 0x05, 0x1C, 0x19, 0x48, 0x02, 0x68, 0x12, 0x19
	.byte 0x49, 0x46, 0x48, 0x69, 0x80, 0x21, 0x49, 0x00, 0x9F, 0xF0, 0xD2, 0xFC, 0x01, 0x1C, 0x00, 0x22
	.byte 0xB8, 0x5E, 0x52, 0x46, 0x10, 0x1A, 0xB0, 0x42, 0x24, 0xDC, 0x02, 0x22, 0xB8, 0x5E, 0x50, 0x44
	.byte 0xB0, 0x42, 0x1F, 0xDB, 0x06, 0x22, 0xB8, 0x5E, 0x00, 0x9A, 0x10, 0x1A, 0xA8, 0x42, 0x19, 0xDC
	.byte 0x04, 0x22, 0xB8, 0x5E, 0x00, 0x9A, 0x10, 0x18, 0xA8, 0x42, 0x13, 0xDB, 0x0A, 0x22, 0xB8, 0x5E
	.byte 0x42, 0x46, 0x10, 0x1A, 0x88, 0x42, 0x0D, 0xDC, 0x08, 0x22, 0xB8, 0x5E, 0x40, 0x44, 0x88, 0x42
	.byte 0x08, 0xDB, 0x01, 0x20, 0x07, 0xE0, 0x00, 0x00, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	.byte 0x38, 0x10, 0x00, 0x03, 0x00, 0x20, 0x01, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46
	.byte 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0x30, 0xB5, 0xC4, 0x68, 0xCA, 0x68, 0xA4, 0x1A
	.byte 0x03, 0x69, 0x0A, 0x69, 0x9B, 0x1A, 0x42, 0x69, 0x80, 0x69, 0x12, 0x18, 0x48, 0x69, 0x89, 0x69
	.byte 0x40, 0x18, 0x12, 0x1A, 0x07, 0x4D, 0x20, 0x1C, 0x60, 0x43, 0x19, 0x1C, 0x59, 0x43, 0x40, 0x18
	.byte 0x11, 0x1C, 0x51, 0x43, 0x40, 0x18, 0x29, 0x68, 0x9F, 0xF0, 0x80, 0xFC, 0x30, 0xBC, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03
	thumb_func_start sub_813B178
sub_813B178:
	push {r4, lr}
	ldr r3, [r0, #0x0C]
	ldr r2, [r1, #0x0C]
	subs r3, r3, r2
	ldr r2, [r0, #0x10]
	ldr r0, [r1, #0x10]
	subs r2, r2, r0
	ldr r4, _0813B1A0 @ =0x03001038
	adds r0, r3, #0x0
	muls r0, r3
	adds r1, r2, #0x0
	muls r1, r2
	adds r0, r0, r1
	ldr r1, [r4, #0x00]
	bl _call_via_r1
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813B1A0: .4byte 0x03001038
	thumb_func_start sub_813B1A4
sub_813B1A4:
	push {r4, lr}
	adds r4, r0, #0x0
	mov r12, r1
	movs r1, #0xE9
	lsls r1, r1, #0x01
	add r1, r12
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0813B1E2
	movs r3, #0xEB
	lsls r3, r3, #0x01
	add r3, r12
	ldrb r0, [r3, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0xD6
	lsls r0, r0, #0x01
	add r0, r12
	ldr r3, [r0, #0x00]
	str r3, [r2, #0x00]
	adds r0, r4, #0x0
	mov r1, r12
	bl _call_via_r3
_0813B1E2:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_813B1E8
sub_813B1E8:
	push {lr}
	adds r3, r1, #0x0
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r3, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0813B220
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r1, r1, r3
	mov r12, r1
	ldrb r0, [r1, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	mov r1, r12
	strb r0, [r1, #0x00]
	movs r1, #0xD6
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
_0813B220:
	pop {r0}
	bx r0
	thumb_func_start sub_813B224
sub_813B224:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r5, r1, #0x0
	mov r8, r2
	adds r7, r5, #0x0
	adds r7, #0x58
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r6, [r0, #0x00]
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813B260
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813B262
_0813B260:
	movs r0, #0xFF
_0813B262:
	movs r4, #0x00
	strb r0, [r5, #0x02]
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	ldr r3, _0813B2B8 @ =0x0000023E
	adds r0, r5, r3
	movs r6, #0x00
	ldsh r3, [r0, r6]
	mov r0, sp
	strb r4, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r3, #0xC4
	lsls r3, r3, #0x01
	adds r1, r7, r3
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	movs r6, #0x85
	lsls r6, r6, #0x02
	adds r2, r5, r6
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813B2BC @ =0x0813B9B5
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B2B8: .4byte 0x0000023E
_0813B2BC: .4byte sub_813B9B4
	thumb_func_start sub_813B2C0
sub_813B2C0:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r4, r2, #0x0
	ldr r1, _0813B2D8 @ =0x0813A5C9
	bl sub_813AF94
	ldr r0, _0813B2DC @ =0x0813BA0D
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B2D8: .4byte sub_813A5C8
_0813B2DC: .4byte sub_813BA0C
	.byte 0x10, 0xB5, 0x08, 0x1C, 0x14, 0x1C, 0x04, 0x49, 0xFF, 0xF7, 0x54, 0xFE, 0x03, 0x48, 0x20, 0x60
	.byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xC9, 0xA5, 0x13, 0x08, 0x81, 0xBA, 0x13, 0x08
	.byte 0x10, 0xB5, 0x08, 0x1C, 0x14, 0x1C, 0x04, 0x49, 0xFF, 0xF7, 0x44, 0xFE, 0x03, 0x48, 0x20, 0x60
	.byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x19, 0xA8, 0x13, 0x08, 0xF1, 0xBA, 0x13, 0x08
	.byte 0x10, 0xB5, 0x08, 0x1C, 0x14, 0x1C, 0x04, 0x49, 0xFF, 0xF7, 0x34, 0xFE, 0x03, 0x48, 0x20, 0x60
	.byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xC9, 0xA5, 0x13, 0x08, 0xF1, 0xBA, 0x13, 0x08
	.byte 0x10, 0xB5, 0x08, 0x1C, 0x14, 0x1C, 0x04, 0x49, 0xFF, 0xF7, 0x24, 0xFE, 0x03, 0x48, 0x20, 0x60
	.byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x19, 0xA8, 0x13, 0x08, 0x61, 0xBB, 0x13, 0x08
	thumb_func_start sub_813B360
sub_813B360:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r4, r2, #0x0
	ldr r1, _0813B378 @ =0x0813A5C9
	bl sub_813AF94
	ldr r0, _0813B37C @ =0x0813BB61
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B378: .4byte sub_813A5C8
_0813B37C: .4byte sub_813BB60
	thumb_func_start sub_813B380
sub_813B380:
	push {lr}
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r2, r1, r3
	ldr r3, [r2, #0x00]
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813B394
sub_813B394:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	lsls r2, r2, #0x10
	lsrs r7, r2, #0x10
	lsls r3, r3, #0x18
	cmp r3, #0x00
	beq _0813B3AC
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	adds r6, r6, r0
_0813B3AC:
	movs r0, #0xB5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	str r6, [r4, #0x00]
	movs r1, #0xB1
	lsls r1, r1, #0x02
	adds r3, r5, r1
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r2, #0xB2
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r0, [sp, #0x014]
	str r0, [r1, #0x00]
	movs r0, #0xE0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r0, [r4, #0x00]
	ldr r1, [r3, #0x00]
	subs r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r5, r1
	strh r7, [r0, #0x00]
	ldr r1, [r2, #0x00]
	lsls r1, r1, #0x01
	adds r1, r7, r1
	ldr r3, _0813B41C @ =0x03001038
	ldr r0, _0813B420 @ =0x0819832C
	ldr r2, _0813B424 @ =0x08198220
	subs r0, r0, r2
	ldr r3, [r3, #0x00]
	adds r3, r3, r0
	negs r0, r7
	muls r0, r7
	lsrs r2, r1, #0x1F
	adds r2, r1, r2
	asrs r2, r2, #0x01
	adds r0, r0, r2
	bl _call_via_r3
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r1, r5, r2
	negs r0, r0
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813B416
	movs r0, #0x01
	str r0, [r1, #0x00]
_0813B416:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813B41C: .4byte 0x03001038
_0813B420: .4byte 0x0819832C
_0813B424: .4byte 0x08198220
	.byte 0x00, 0xB5, 0x02, 0x1C, 0x96, 0x20, 0x80, 0x00, 0x13, 0x18, 0x90, 0x69, 0x19, 0x68, 0x40, 0x18
	.byte 0x90, 0x61, 0x00, 0x28, 0x08, 0xDD, 0x92, 0x21, 0x89, 0x00, 0x50, 0x18, 0x19, 0x68, 0x00, 0x68
	.byte 0x09, 0x1A, 0x19, 0x60, 0x01, 0x20, 0x00, 0xE0, 0x00, 0x20, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0x10, 0xB5, 0x03, 0x1C, 0x96, 0x24, 0xA4, 0x00, 0x18, 0x19, 0x01, 0x60, 0x92, 0x21, 0x89, 0x00
	.byte 0x58, 0x18, 0x02, 0x60, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x10, 0xB5, 0x02, 0x1C
	.byte 0x03, 0x48, 0x13, 0x18, 0x18, 0x88, 0x00, 0x28, 0x04, 0xD1, 0x00, 0x20, 0x18, 0xE0, 0x00, 0x00
	.byte 0xDE, 0x02, 0x00, 0x00, 0x0C, 0x49, 0x50, 0x18, 0x00, 0x24, 0x01, 0x5F, 0xD0, 0x68, 0x40, 0x18
	.byte 0xD0, 0x60, 0x91, 0x21, 0x89, 0x00, 0x50, 0x18, 0x00, 0x24, 0x01, 0x5F, 0x10, 0x69, 0x40, 0x18
	.byte 0x10, 0x61, 0x18, 0x88, 0x01, 0x38, 0x18, 0x80, 0x00, 0x04, 0x00, 0x0C, 0x40, 0x42, 0xC0, 0x0F
	.byte 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0x42, 0x02, 0x00, 0x00
	thumb_func_start sub_813B4C4
sub_813B4C4:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B4D8 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	bne _0813B4DC
	movs r0, #0x00
	b _0813B508
	.byte 0x00, 0x00
_0813B4D8: .4byte 0x000002DE
_0813B4DC:
	ldr r1, _0813B510 @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldrh r0, [r3, #0x00]
	subs r0, #0x01
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813B508:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813B510: .4byte 0x00000242
	thumb_func_start sub_813B514
sub_813B514:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B528 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	bne _0813B52C
	movs r0, #0x00
	b _0813B558
	.byte 0x00, 0x00
_0813B528: .4byte 0x000002DE
_0813B52C:
	ldr r1, _0813B560 @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldrh r0, [r3, #0x00]
	subs r0, #0x01
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813B558:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813B560: .4byte 0x00000242
	thumb_func_start sub_813B564
sub_813B564:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B578 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	bne _0813B57C
	movs r0, #0x00
	b _0813B5A8
	.byte 0x00, 0x00
_0813B578: .4byte 0x000002DE
_0813B57C:
	ldr r1, _0813B5B0 @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldrh r0, [r3, #0x00]
	subs r0, #0x01
	strh r0, [r3, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813B5A8:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813B5B0: .4byte 0x00000242
	thumb_func_start sub_813B5B4
sub_813B5B4:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B604 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _0813B60C
	ldr r1, _0813B608 @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x18]
	ldrh r1, [r3, #0x00]
	subs r1, #0x01
	strh r1, [r3, #0x00]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	negs r0, r1
	orrs r0, r1
	lsrs r0, r0, #0x1F
	b _0813B60E
	.byte 0x00, 0x00
_0813B604: .4byte 0x000002DE
_0813B608: .4byte 0x00000242
_0813B60C:
	movs r0, #0x00
_0813B60E:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x10, 0xB5, 0x02, 0x1C, 0x0A, 0x48, 0x13, 0x18, 0x18, 0x88, 0x00, 0x28, 0x12, 0xD0, 0xB7, 0x21
	.byte 0x89, 0x00, 0x50, 0x18, 0x00, 0x24, 0x01, 0x5F, 0x90, 0x69, 0x40, 0x18, 0x90, 0x61, 0x19, 0x88
	.byte 0x01, 0x39, 0x19, 0x80, 0x09, 0x04, 0x09, 0x0C, 0x48, 0x42, 0x08, 0x43, 0xC0, 0x0F, 0x02, 0xE0
	.byte 0xDE, 0x02, 0x00, 0x00, 0x00, 0x20, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47
	thumb_func_start sub_813B650
sub_813B650:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B690 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _0813B698
	ldr r1, _0813B694 @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldrh r1, [r3, #0x00]
	subs r1, #0x01
	strh r1, [r3, #0x00]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	negs r0, r1
	orrs r0, r1
	lsrs r0, r0, #0x1F
	b _0813B69A
	.byte 0x00, 0x00
_0813B690: .4byte 0x000002DE
_0813B694: .4byte 0x00000242
_0813B698:
	movs r0, #0x00
_0813B69A:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_813B6A0
sub_813B6A0:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B6D0 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _0813B6D4
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x18]
	ldrh r1, [r3, #0x00]
	subs r1, #0x01
	strh r1, [r3, #0x00]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	negs r0, r1
	orrs r0, r1
	lsrs r0, r0, #0x1F
	b _0813B6D6
_0813B6D0: .4byte 0x000002DE
_0813B6D4:
	movs r0, #0x00
_0813B6D6:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_813B6DC
sub_813B6DC:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	lsls r2, r2, #0x10
	lsrs r6, r2, #0x10
	lsls r3, r3, #0x18
	cmp r3, #0x00
	beq _0813B6F4
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	adds r5, r5, r0
_0813B6F4:
	ldr r1, _0813B738 @ =0x000002DE
	adds r0, r4, r1
	strh r6, [r0, #0x00]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r5, [r0, #0x00]
	ldr r0, [r2, #0x00]
	subs r5, r5, r0
	ldr r2, _0813B73C @ =0x03001038
	ldr r0, _0813B740 @ =0x0819832C
	ldr r1, _0813B744 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl _call_via_r2
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B738: .4byte 0x000002DE
_0813B73C: .4byte 0x03001038
_0813B740: .4byte 0x0819832C
_0813B744: .4byte 0x08198220
	thumb_func_start sub_813B748
sub_813B748:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r0, _0813B788 @ =0x000002DE
	adds r3, r2, r0
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _0813B790
	ldr r1, _0813B78C @ =0x00000242
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r2, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r2, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x10]
	adds r0, r0, r1
	str r0, [r2, #0x10]
	ldrh r1, [r3, #0x00]
	subs r1, #0x01
	strh r1, [r3, #0x00]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	negs r0, r1
	orrs r0, r1
	lsrs r0, r0, #0x1F
	b _0813B792
	.byte 0x00, 0x00
_0813B788: .4byte 0x000002DE
_0813B78C: .4byte 0x00000242
_0813B790:
	movs r0, #0x00
_0813B792:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_813B798
sub_813B798:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	adds r5, r2, #0x0
	add r0, sp, #0x01C
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	mov r8, r3
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813B7BC
	ldr r0, [r6, #0x0C]
	adds r7, r7, r0
	ldr r0, [r6, #0x10]
	adds r5, r5, r0
_0813B7BC:
	ldr r1, _0813B830 @ =0x000002DE
	adds r0, r6, r1
	mov r2, r8
	strh r2, [r0, #0x00]
	movs r0, #0xAF
	lsls r0, r0, #0x02
	adds r1, r6, r0
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x00]
	movs r2, #0xB0
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r6, r1
	str r7, [r0, #0x00]
	adds r2, #0x10
	adds r0, r6, r2
	str r5, [r0, #0x00]
	ldr r0, [r6, #0x0C]
	subs r7, r7, r0
	ldr r0, [r6, #0x10]
	subs r5, r5, r0
	ldr r0, _0813B834 @ =0x03001038
	mov r9, r0
	ldr r4, _0813B838 @ =0x0819832C
	ldr r0, _0813B83C @ =0x08198220
	subs r4, r4, r0
	mov r1, r9
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	adds r0, r7, #0x0
	mov r1, r8
	bl _call_via_r2
	ldr r2, _0813B840 @ =0x00000242
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	mov r0, r9
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	adds r0, r5, #0x0
	mov r1, r8
	bl _call_via_r2
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813B830: .4byte 0x000002DE
_0813B834: .4byte 0x03001038
_0813B838: .4byte 0x0819832C
_0813B83C: .4byte 0x08198220
_0813B840: .4byte 0x00000242
	.byte 0x30, 0xB5, 0x43, 0x69, 0x82, 0x69, 0x9D, 0x18, 0x4B, 0x69, 0x8A, 0x69, 0x9C, 0x18, 0x9D, 0x22
	.byte 0x92, 0x00, 0x80, 0x18, 0x00, 0x88, 0x89, 0x18, 0x0B, 0x88, 0x00, 0x21, 0x28, 0x18, 0xA0, 0x42
	.byte 0x03, 0xDB, 0xE0, 0x18, 0x85, 0x42, 0x00, 0xDC, 0x01, 0x21, 0x08, 0x1C, 0x30, 0xBC, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00
	thumb_func_start sub_813B878
sub_813B878:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	movs r4, #0x00
	ldr r2, _0813B8A4 @ =0x00000276
	adds r0, r1, r2
	ldrh r0, [r0, #0x00]
	ldr r2, [r1, #0x10]
	subs r0, r2, r0
	ldr r1, [r3, #0x10]
	cmp r1, r0
	blt _0813B89C
	ldr r5, _0813B8A4 @ =0x00000276
	adds r0, r3, r5
	ldrh r0, [r0, #0x00]
	subs r0, r1, r0
	cmp r0, r2
	bgt _0813B89C
	movs r4, #0x01
_0813B89C:
	adds r0, r4, #0x0
	pop {r4, r5}
	pop {r1}
	bx r1
_0813B8A4: .4byte 0x00000276
	thumb_func_start sub_813B8A8
sub_813B8A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r8, r0
	mov r9, r1
	ldr r6, _0813B910 @ =0x03001038
	ldr r5, _0813B914 @ =0x0819832C
	ldr r0, _0813B918 @ =0x08198220
	subs r5, r5, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	ldr r4, _0813B91C @ =0x00000272
	mov r1, r8
	adds r0, r1, r4
	ldrh r0, [r0, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r7, r0, #0x10
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	add r4, r9
	ldrh r0, [r4, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r4, r0, #0x10
	movs r5, #0x00
	mov r0, r8
	ldr r3, [r0, #0x0C]
	adds r1, r3, r7
	mov r0, r9
	ldr r2, [r0, #0x0C]
	subs r0, r2, r4
	cmp r1, r0
	blt _0813B900
	subs r1, r3, r7
	adds r0, r2, r4
	cmp r1, r0
	bgt _0813B900
	movs r5, #0x01
_0813B900:
	adds r0, r5, #0x0
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813B910: .4byte 0x03001038
_0813B914: .4byte 0x0819832C
_0813B918: .4byte 0x08198220
_0813B91C: .4byte 0x00000272
	thumb_func_start sub_813B920
sub_813B920:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x01C
	adds r6, r3, #0x0
	ldr r4, [sp, #0x034]
	ldr r7, [sp, #0x038]
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	movs r3, #0xC1
	lsls r3, r3, #0x02
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	add r3, sp, #0x014
	str r3, [sp, #0x000]
	add r3, sp, #0x018
	str r3, [sp, #0x004]
	add r5, sp, #0x008
	movs r3, #0x01
	strb r3, [r5, #0x00]
	negs r4, r4
	lsrs r4, r4, #0x1F
	add r3, sp, #0x00C
	strb r4, [r3, #0x00]
	add r3, sp, #0x010
	bl sub_803FBA4
	adds r2, r0, #0x0
	cmp r7, #0x00
	beq _0813B96E
	ldrb r0, [r2, #0x00]
	movs r1, #0x78
	ands r1, r0
	cmp r1, #0x08
	beq _0813B966
	cmp r1, #0x30
	bne _0813B96E
_0813B966:
	ldrh r0, [r7, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strh r0, [r7, #0x00]
_0813B96E:
	ldrb r1, [r2, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _0813B9A8
	ldr r1, [sp, #0x014]
	cmp r6, r1
	bgt _0813B990
	ldr r0, [sp, #0x010]
	cmp r6, r0
	blt _0813B9A8
	ldr r0, [sp, #0x030]
	adds r0, r6, r0
	cmp r0, r1
	bge _0813B9A8
_0813B98C:
	movs r0, #0x00
	b _0813B9AA
_0813B990:
	ldr r0, [sp, #0x018]
	cmp r6, r0
	blt _0813B99A
	cmp r1, #0x00
	bge _0813B98C
_0813B99A:
	ldr r0, [sp, #0x010]
	cmp r6, r0
	blt _0813B9A8
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	beq _0813B98C
_0813B9A8:
	movs r0, #0x01
_0813B9AA:
	add sp, #0x01C
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_813B9B4
sub_813B9B4:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	ldr r0, _0813B9C8 @ =0x000002DE
	adds r2, r3, r0
	ldrh r0, [r2, #0x00]
	cmp r0, #0x00
	bne _0813B9CC
	movs r0, #0x00
	b _0813B9F8
_0813B9C8: .4byte 0x000002DE
_0813B9CC:
	ldr r1, _0813BA08 @ =0x00000242
	adds r0, r3, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r3, #0x0C]
	adds r0, r0, r1
	str r0, [r3, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r3, #0x10]
	adds r0, r0, r1
	str r0, [r3, #0x10]
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813B9F8:
	cmp r0, #0x00
	bne _0813BA00
	ldr r0, [r4, #0x08]
	str r0, [r4, #0x00]
_0813BA00:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813BA08: .4byte 0x00000242
	thumb_func_start sub_813BA0C
sub_813BA0C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x00
	bl sub_8139F08
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _0813BA2C
	ldr r0, _0813BA28 @ =0x0813B225
	b _0813BA72
_0813BA28: .4byte sub_813B224
_0813BA2C:
	ldr r0, _0813BA3C @ =0x000002DE
	adds r2, r4, r0
	ldrh r0, [r2, #0x00]
	cmp r0, #0x00
	bne _0813BA40
	movs r0, #0x00
	b _0813BA6C
	.byte 0x00, 0x00
_0813BA3C: .4byte 0x000002DE
_0813BA40:
	ldr r1, _0813BA7C @ =0x00000242
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813BA6C:
	cmp r0, #0x00
	bne _0813BA74
	ldr r0, [r5, #0x04]
_0813BA72:
	str r0, [r5, #0x00]
_0813BA74:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813BA7C: .4byte 0x00000242
	thumb_func_start sub_813BA80
sub_813BA80:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x00
	bl sub_8139F08
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _0813BA9C
	ldr r0, [r5, #0x08]
	b _0813BAE2
_0813BA9C:
	ldr r0, _0813BAAC @ =0x000002DE
	adds r2, r4, r0
	ldrh r0, [r2, #0x00]
	cmp r0, #0x00
	bne _0813BAB0
	movs r0, #0x00
	b _0813BADC
	.byte 0x00, 0x00
_0813BAAC: .4byte 0x000002DE
_0813BAB0:
	ldr r1, _0813BAEC @ =0x00000242
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813BADC:
	cmp r0, #0x00
	bne _0813BAE4
	ldr r0, [r5, #0x04]
_0813BAE2:
	str r0, [r5, #0x00]
_0813BAE4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813BAEC: .4byte 0x00000242
	thumb_func_start sub_813BAF0
sub_813BAF0:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _0813BB0C
	ldr r0, [r5, #0x08]
	b _0813BB52
_0813BB0C:
	ldr r0, _0813BB1C @ =0x000002DE
	adds r2, r4, r0
	ldrh r0, [r2, #0x00]
	cmp r0, #0x00
	bne _0813BB20
	movs r0, #0x00
	b _0813BB4C
	.byte 0x00, 0x00
_0813BB1C: .4byte 0x000002DE
_0813BB20:
	ldr r1, _0813BB5C @ =0x00000242
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813BB4C:
	cmp r0, #0x00
	bne _0813BB54
	ldr r0, [r5, #0x04]
_0813BB52:
	str r0, [r5, #0x00]
_0813BB54:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813BB5C: .4byte 0x00000242
	thumb_func_start sub_813BB60
sub_813BB60:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	ldr r0, _0813BB74 @ =0x000002DE
	adds r2, r3, r0
	ldrh r0, [r2, #0x00]
	cmp r0, #0x00
	bne _0813BB78
	movs r0, #0x00
	b _0813BBA4
_0813BB74: .4byte 0x000002DE
_0813BB78:
	ldr r1, _0813BBB4 @ =0x00000242
	adds r0, r3, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r3, #0x0C]
	adds r0, r0, r1
	str r0, [r3, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r3, #0x10]
	adds r0, r0, r1
	str r0, [r3, #0x10]
	ldrh r0, [r2, #0x00]
	subs r0, #0x01
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	negs r0, r0
	lsrs r0, r0, #0x1F
_0813BBA4:
	cmp r0, #0x00
	bne _0813BBAC
	ldr r0, [r4, #0x04]
	str r0, [r4, #0x00]
_0813BBAC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813BBB4: .4byte 0x00000242
	.byte 0x70, 0xB5, 0x04, 0x1C, 0x0E, 0x1C, 0x14, 0x4A, 0x20, 0x68, 0x01, 0x1C, 0x41, 0x43, 0x08, 0x1C
	.byte 0x61, 0x68, 0x0B, 0x1C, 0x4B, 0x43, 0x19, 0x1C, 0x40, 0x18, 0xA1, 0x68, 0x0B, 0x1C, 0x4B, 0x43
	.byte 0x19, 0x1C, 0x40, 0x18, 0x11, 0x68, 0x9E, 0xF0, 0x45, 0xFF, 0x05, 0x1C, 0x20, 0x68, 0x00, 0x02
	.byte 0x29, 0x1C, 0x9E, 0xF0, 0x5B, 0xFF, 0x30, 0x60, 0x60, 0x68, 0x00, 0x02, 0x29, 0x1C, 0x9E, 0xF0
	.byte 0x55, 0xFF, 0x70, 0x60, 0xA0, 0x68, 0x00, 0x02, 0x29, 0x1C, 0x9E, 0xF0, 0x4F, 0xFF, 0xB0, 0x60
	.byte 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x70, 0xB5, 0x04, 0x1C
	.byte 0x0E, 0x1C, 0x0E, 0x4A, 0x20, 0x68, 0x01, 0x1C, 0x41, 0x43, 0x08, 0x1C, 0x61, 0x68, 0x0B, 0x1C
	.byte 0x4B, 0x43, 0x19, 0x1C, 0x40, 0x18, 0x11, 0x68, 0x9E, 0xF0, 0x1C, 0xFF, 0x05, 0x1C, 0x20, 0x68
	.byte 0x00, 0x02, 0x29, 0x1C, 0x9E, 0xF0, 0x32, 0xFF, 0x30, 0x60, 0x60, 0x68, 0x00, 0x02, 0x29, 0x1C
	.byte 0x9E, 0xF0, 0x2C, 0xFF, 0x70, 0x60, 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x38, 0x10, 0x00, 0x03
	.byte 0x02, 0x68, 0x12, 0x02, 0x0A, 0x60, 0x42, 0x68, 0x12, 0x02, 0x4A, 0x60, 0x80, 0x68, 0x00, 0x02
	.byte 0x88, 0x60, 0x70, 0x47
	thumb_func_start sub_813BC6C
sub_813BC6C:
	ldr r2, [r0, #0x00]
	lsls r2, r2, #0x08
	str r2, [r1, #0x00]
	ldr r0, [r0, #0x04]
	lsls r0, r0, #0x08
	str r0, [r1, #0x04]
	bx lr
	.byte 0x00, 0x00, 0x70, 0xB5, 0x4E, 0x46, 0x45, 0x46, 0x60, 0xB4, 0x80, 0x46, 0x89, 0x46, 0x13, 0x4E
	.byte 0x14, 0x4C, 0x14, 0x48, 0x24, 0x1A, 0x32, 0x68, 0x12, 0x19, 0x41, 0x46, 0x08, 0x68, 0x80, 0x25
	.byte 0x6D, 0x00, 0x29, 0x1C, 0x9E, 0xF0, 0xE7, 0xFE, 0x49, 0x46, 0x08, 0x60, 0x32, 0x68, 0x12, 0x19
	.byte 0x41, 0x46, 0x48, 0x68, 0x29, 0x1C, 0x9E, 0xF0, 0xDE, 0xFE, 0x49, 0x46, 0x48, 0x60, 0x32, 0x68
	.byte 0x12, 0x19, 0x41, 0x46, 0x88, 0x68, 0x29, 0x1C, 0x9E, 0xF0, 0xD5, 0xFE, 0x49, 0x46, 0x88, 0x60
	.byte 0x18, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x38, 0x10
	.byte 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08
	thumb_func_start sub_813BCE4
sub_813BCE4:
	push {r4, r5, r6, lr}
	mov r6, r9
	mov r5, r8
	push {r5, r6}
	mov r8, r0
	mov r9, r1
	ldr r6, _0813BD2C @ =0x03001038
	ldr r4, _0813BD30 @ =0x0819832C
	ldr r0, _0813BD34 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	mov r1, r8
	ldr r0, [r1, #0x00]
	movs r5, #0x80
	lsls r5, r5, #0x01
	adds r1, r5, #0x0
	bl _call_via_r2
	mov r1, r9
	str r0, [r1, #0x00]
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	mov r1, r8
	ldr r0, [r1, #0x04]
	adds r1, r5, #0x0
	bl _call_via_r2
	mov r1, r9
	str r0, [r1, #0x04]
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0813BD2C: .4byte 0x03001038
_0813BD30: .4byte 0x0819832C
_0813BD34: .4byte 0x08198220
	.byte 0x70, 0xB5, 0x4E, 0x46, 0x45, 0x46, 0x60, 0xB4, 0x05, 0x1C, 0x89, 0x46, 0x1C, 0x48, 0x80, 0x46
	.byte 0x28, 0x68, 0x01, 0x1C, 0x41, 0x43, 0x08, 0x1C, 0x69, 0x68, 0x0A, 0x1C, 0x4A, 0x43, 0x11, 0x1C
	.byte 0x40, 0x18, 0xA9, 0x68, 0x0A, 0x1C, 0x4A, 0x43, 0x11, 0x1C, 0x40, 0x18, 0x42, 0x46, 0x11, 0x68
	.byte 0x9E, 0xF0, 0x80, 0xFE, 0x06, 0x1C, 0x13, 0x4C, 0x13, 0x48, 0x24, 0x1A, 0x40, 0x46, 0x02, 0x68
	.byte 0x12, 0x19, 0x28, 0x68, 0x31, 0x1C, 0x9E, 0xF0, 0x77, 0xFE, 0x49, 0x46, 0x08, 0x60, 0x40, 0x46
	.byte 0x02, 0x68, 0x12, 0x19, 0x68, 0x68, 0x31, 0x1C, 0x9E, 0xF0, 0x6E, 0xFE, 0x49, 0x46, 0x48, 0x60
	.byte 0x40, 0x46, 0x02, 0x68, 0x12, 0x19, 0xA8, 0x68, 0x31, 0x1C, 0x9E, 0xF0, 0x65, 0xFE, 0x49, 0x46
	.byte 0x88, 0x60, 0x18, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	.byte 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x70, 0xB5, 0x4E, 0x46
	.byte 0x45, 0x46, 0x60, 0xB4, 0x05, 0x1C, 0x89, 0x46, 0x13, 0x4E, 0x28, 0x68, 0x01, 0x1C, 0x41, 0x43
	.byte 0x08, 0x1C, 0x69, 0x68, 0x0A, 0x1C, 0x4A, 0x43, 0x11, 0x1C, 0x40, 0x18, 0x31, 0x68, 0x9E, 0xF0
	.byte 0x41, 0xFE, 0x80, 0x46, 0x0D, 0x4C, 0x0E, 0x48, 0x24, 0x1A, 0x32, 0x68, 0x12, 0x19, 0x28, 0x68
	.byte 0x41, 0x46, 0x9E, 0xF0, 0x39, 0xFE, 0x49, 0x46, 0x08, 0x60, 0x32, 0x68, 0x12, 0x19, 0x68, 0x68
	.byte 0x41, 0x46, 0x9E, 0xF0, 0x31, 0xFE, 0x4A, 0x46, 0x50, 0x60, 0x18, 0xBC, 0x98, 0x46, 0xA1, 0x46
	.byte 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0x10, 0xB5, 0x02, 0x1C, 0x0A, 0x4B, 0x10, 0x68, 0x01, 0x1C, 0x41, 0x43
	.byte 0x08, 0x1C, 0x51, 0x68, 0x0C, 0x1C, 0x4C, 0x43, 0x21, 0x1C, 0x40, 0x18, 0x91, 0x68, 0x0A, 0x1C
	.byte 0x4A, 0x43, 0x11, 0x1C, 0x40, 0x18, 0x19, 0x68, 0x9E, 0xF0, 0x0C, 0xFE, 0x10, 0xBC, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x00, 0xB5, 0x01, 0x1C, 0x07, 0x4A, 0x08, 0x68
	.byte 0x03, 0x1C, 0x43, 0x43, 0x18, 0x1C, 0x49, 0x68, 0x0B, 0x1C, 0x4B, 0x43, 0x19, 0x1C, 0x40, 0x18
	.byte 0x11, 0x68, 0x9E, 0xF0, 0xF7, 0xFD, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03
	.byte 0x70, 0xB5, 0x46, 0x68, 0x8B, 0x68, 0x34, 0x1C, 0x5C, 0x43, 0x85, 0x68, 0x4B, 0x68, 0x6B, 0x43
	.byte 0xE4, 0x1A, 0x14, 0x60, 0x0B, 0x68, 0x6B, 0x43, 0x04, 0x68, 0x88, 0x68, 0x60, 0x43, 0x1B, 0x1A
	.byte 0x53, 0x60, 0x48, 0x68, 0x60, 0x43, 0x09, 0x68, 0x71, 0x43, 0x40, 0x1A, 0x90, 0x60, 0x70, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x10, 0xB5, 0x04, 0x1C, 0x22, 0x68, 0x08, 0x68, 0x50, 0x43, 0x63, 0x68
	.byte 0x4A, 0x68, 0x5A, 0x43, 0x80, 0x18, 0xA2, 0x68, 0x89, 0x68, 0x51, 0x43, 0x40, 0x18, 0x10, 0xBC
	.byte 0x02, 0xBC, 0x08, 0x47, 0x03, 0x1C, 0x1A, 0x68, 0x08, 0x68, 0x50, 0x43, 0x5A, 0x68, 0x49, 0x68
	.byte 0x51, 0x43, 0x40, 0x18, 0x70, 0x47, 0x00, 0x00, 0x03, 0x68, 0x4B, 0x43, 0x13, 0x60, 0x43, 0x68
	.byte 0x4B, 0x43, 0x53, 0x60, 0x80, 0x68, 0x48, 0x43, 0x90, 0x60, 0x70, 0x47, 0x03, 0x68, 0x4B, 0x43
	.byte 0x13, 0x60, 0x40, 0x68, 0x48, 0x43, 0x50, 0x60, 0x70, 0x47, 0x00, 0x00, 0x10, 0xB5, 0x03, 0x68
	.byte 0x0C, 0x68, 0x1B, 0x1B, 0x13, 0x60, 0x43, 0x68, 0x4C, 0x68, 0x1B, 0x1B, 0x53, 0x60, 0x80, 0x68
	.byte 0x89, 0x68, 0x40, 0x1A, 0x90, 0x60, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x10, 0xB5, 0x03, 0x68
	.byte 0x0C, 0x68, 0x1B, 0x1B, 0x13, 0x60, 0x40, 0x68, 0x49, 0x68, 0x40, 0x1A, 0x50, 0x60, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x10, 0xB5, 0x03, 0x68, 0x0C, 0x68, 0x1B, 0x19, 0x13, 0x60, 0x43, 0x68
	.byte 0x4C, 0x68, 0x1B, 0x19, 0x53, 0x60, 0x80, 0x68, 0x89, 0x68, 0x40, 0x18, 0x90, 0x60, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x10, 0xB5, 0x03, 0x68, 0x0C, 0x68, 0x1B, 0x19, 0x13, 0x60, 0x40, 0x68
	.byte 0x49, 0x68, 0x40, 0x18, 0x50, 0x60, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x18, 0x60, 0x59, 0x60
	.byte 0x9A, 0x60, 0x70, 0x47, 0x10, 0x60, 0x51, 0x60, 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_813BF94
sub_813BF94:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C004
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r3, [r0, #0x00]
	add r0, sp, #0x008
	movs r1, #0x1A
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	movs r1, #0x1B
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	movs r1, #0x1C
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	movs r1, #0x1D
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	movs r1, #0x1E
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	movs r1, #0x1F
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r4, #0x08
	ldsh r3, [r0, r4]
	movs r4, #0x0A
	ldsh r1, [r0, r4]
	str r1, [sp, #0x000]
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813C010
_0813C004:
	ldr r0, _0813C00C @ =0x08139421
	str r0, [r6, #0x00]
	b _0813C028
	.byte 0x00, 0x00
_0813C00C: .4byte sub_8139420
_0813C010:
	ldr r0, _0813C030 @ =0x0813C035
	str r0, [r6, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
_0813C028:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0813C030: .4byte sub_813C034
	thumb_func_start sub_813C034
sub_813C034:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x024
	adds r4, r0, #0x0
	mov r9, r1
	str r2, [sp, #0x01C]
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813C05C
	ldr r0, _0813C058 @ =0x08139421
	ldr r1, [sp, #0x01C]
	b _0813C1A6
_0813C058: .4byte sub_8139420
_0813C05C:
	mov r2, r9
	adds r2, #0x58
	str r2, [sp, #0x020]
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	mov r10, r0
	add r5, sp, #0x014
	mov r0, r9
	mov r1, r10
	movs r2, #0x00
	adds r3, r5, #0x0
	bl sub_813C1C0
	adds r0, r5, #0x0
	adds r1, r5, #0x0
	bl sub_813BCE4
	ldr r0, _0813C128 @ =0x03001038
	mov r8, r0
	ldr r4, _0813C12C @ =0x0819832C
	ldr r0, _0813C130 @ =0x08198220
	subs r4, r4, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	mov r1, r9
	ldr r0, [r1, #0x0C]
	movs r6, #0x80
	lsls r6, r6, #0x01
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r7, r0, #0x0
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	mov r1, r9
	ldr r0, [r1, #0x10]
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	add r1, sp, #0x004
	ldr r0, [sp, #0x014]
	cmp r0, #0x00
	ble _0813C0C0
	movs r0, #0x00
_0813C0C0:
	adds r0, r0, r7
	subs r0, #0x10
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x04]
	cmp r0, #0x00
	ble _0813C0CE
	movs r0, #0x00
_0813C0CE:
	adds r0, r0, r2
	subs r0, #0x10
	strh r0, [r1, #0x06]
	ldr r0, [sp, #0x014]
	cmp r0, #0x00
	bge _0813C0DC
	movs r0, #0x00
_0813C0DC:
	adds r0, r0, r7
	adds r0, #0x10
	strh r0, [r1, #0x02]
	ldr r0, [r5, #0x04]
	cmp r0, #0x00
	bge _0813C0EA
	movs r0, #0x00
_0813C0EA:
	adds r0, r0, r2
	adds r0, #0x10
	strh r0, [r1, #0x04]
	ldr r2, _0813C134 @ =0x00007FFF
	adds r0, r1, #0x0
	mov r1, r10
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C182
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r1, r0, #0x18
	cmp r1, #0x5A
	bls _0813C138
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813C138
	adds r0, r5, #0x0
	adds r1, r5, #0x0
	bl sub_813BC6C
	b _0813C18A
_0813C128: .4byte 0x03001038
_0813C12C: .4byte 0x0819832C
_0813C130: .4byte 0x08198220
_0813C134: .4byte 0x00007FFF
_0813C138:
	ldr r6, [sp, #0x014]
	cmp r6, #0x00
	beq _0813C160
	lsls r4, r6, #0x08
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _0813C158
	negs r4, r4
_0813C158:
	str r4, [r5, #0x04]
	movs r0, #0x00
	str r0, [sp, #0x014]
	b _0813C18A
_0813C160:
	ldr r4, [r5, #0x04]
	lsls r4, r4, #0x08
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _0813C17C
	negs r4, r4
_0813C17C:
	str r4, [sp, #0x014]
	str r6, [r5, #0x04]
	b _0813C18A
_0813C182:
	adds r0, r5, #0x0
	adds r1, r5, #0x0
	bl sub_813BC6C
_0813C18A:
	ldr r2, [sp, #0x014]
	ldr r3, [r5, #0x04]
	mov r0, r9
	movs r1, #0x01
	bl sub_81378CC
	ldr r0, _0813C1B8 @ =0x0813980D
	ldr r2, [sp, #0x01C]
	str r0, [r2, #0x00]
	ldr r0, [sp, #0x020]
	movs r2, #0xA6
	lsls r2, r2, #0x01
	adds r1, r0, r2
	ldr r0, _0813C1BC @ =0x0813BF95
_0813C1A6:
	str r0, [r1, #0x00]
	add sp, #0x024
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813C1B8: .4byte sub_813980C
_0813C1BC: .4byte sub_813BF94
	thumb_func_start sub_813C1C0
sub_813C1C0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r7, r0, #0x0
	mov r8, r1
	adds r6, r3, #0x0
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	mov r9, r2
	ldr r1, [r1, #0x0C]
	ldr r0, [r7, #0x0C]
	subs r4, r1, r0
	mov r0, r8
	ldr r1, [r0, #0x10]
	ldr r0, [r7, #0x10]
	subs r5, r1, r0
	cmp r4, #0x00
	bne _0813C1E8
	b _0813C312
_0813C1E8:
	cmp r5, #0x00
	beq _0813C2E2
	adds r1, r4, #0x0
	cmp r4, #0x00
	bge _0813C1F4
	negs r1, r4
_0813C1F4:
	adds r0, r5, #0x0
	cmp r5, #0x00
	bge _0813C1FC
	negs r0, r5
_0813C1FC:
	cmp r1, r0
	ble _0813C230
	movs r0, #0x01
	negs r0, r0
	cmp r4, #0x00
	ble _0813C20A
	movs r0, #0x01
_0813C20A:
	adds r4, r0, #0x0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r2, r4, #0x08
	lsls r0, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r1, r7, r3
	adds r1, r1, r0
	movs r3, #0x00
	ldsh r0, [r1, r3]
	muls r0, r2
	str r0, [r6, #0x00]
	movs r0, #0x00
	b _0813C2BA
_0813C230:
	cmp r1, r0
	bge _0813C262
	movs r0, #0x01
	negs r0, r0
	cmp r5, #0x00
	ble _0813C23E
	movs r0, #0x01
_0813C23E:
	adds r5, r0, #0x0
	movs r0, #0x00
	str r0, [r6, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r2, r5, #0x08
	lsls r0, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r1, r7, r3
	adds r1, r1, r0
	movs r3, #0x00
	ldsh r0, [r1, r3]
	b _0813C2B8
_0813C262:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	movs r3, #0x01
	ands r3, r0
	cmp r3, #0x00
	beq _0813C29C
	movs r2, #0x01
	negs r2, r2
	cmp r4, #0x00
	ble _0813C284
	movs r2, #0x01
_0813C284:
	lsls r2, r2, #0x08
	lsls r1, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r0, r7, r3
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	muls r0, r2
	str r0, [r6, #0x00]
	movs r0, #0x00
	b _0813C2BA
_0813C29C:
	movs r2, #0x01
	negs r2, r2
	cmp r5, #0x00
	ble _0813C2A6
	movs r2, #0x01
_0813C2A6:
	str r3, [r6, #0x00]
	lsls r2, r2, #0x08
	lsls r1, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r0, r7, r3
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
_0813C2B8:
	muls r0, r2
_0813C2BA:
	str r0, [r6, #0x04]
	mov r2, r9
	cmp r2, #0x00
	beq _0813C35C
	ldr r0, [r6, #0x00]
	cmp r0, #0x00
	bne _0813C2CC
	ldr r0, [r7, #0x0C]
	b _0813C2D0
_0813C2CC:
	mov r3, r8
	ldr r0, [r3, #0x0C]
_0813C2D0:
	str r0, [r6, #0x00]
	ldr r0, [r6, #0x04]
	cmp r0, #0x00
	bne _0813C2DC
	ldr r0, [r7, #0x10]
	b _0813C35A
_0813C2DC:
	mov r1, r8
	ldr r0, [r1, #0x10]
	b _0813C35A
_0813C2E2:
	movs r0, #0x01
	negs r0, r0
	cmp r4, #0x00
	ble _0813C2EC
	movs r0, #0x01
_0813C2EC:
	adds r4, r0, #0x0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r2, r4, #0x08
	lsls r0, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r1, r7, r3
	adds r1, r1, r0
	movs r3, #0x00
	ldsh r0, [r1, r3]
	muls r0, r2
	str r0, [r6, #0x00]
	str r5, [r6, #0x04]
	b _0813C344
_0813C312:
	cmp r5, #0x00
	beq _0813C344
	movs r0, #0x01
	negs r0, r0
	cmp r5, #0x00
	ble _0813C320
	movs r0, #0x01
_0813C320:
	adds r5, r0, #0x0
	str r4, [r6, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r2, r5, #0x08
	lsls r0, r0, #0x01
	movs r3, #0x98
	lsls r3, r3, #0x01
	adds r1, r7, r3
	adds r1, r1, r0
	movs r3, #0x00
	ldsh r0, [r1, r3]
	muls r0, r2
	str r0, [r6, #0x04]
_0813C344:
	mov r0, r9
	cmp r0, #0x00
	beq _0813C35C
	ldr r0, [r6, #0x00]
	mov r2, r8
	ldr r1, [r2, #0x0C]
	adds r0, r0, r1
	str r0, [r6, #0x00]
	ldr r0, [r6, #0x04]
	ldr r1, [r2, #0x10]
	adds r0, r0, r1
_0813C35A:
	str r0, [r6, #0x04]
_0813C35C:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_813C368
sub_813C368:
	adds r3, r1, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r2, [r0, #0x00]
	ldrb r0, [r2, #0x11]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x11]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	bx lr
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_813C394
sub_813C394:
	.byte 0x0A, 0x48, 0x0B, 0x18, 0x18, 0x78, 0x10, 0x22, 0x10, 0x43, 0x18, 0x70
	.byte 0xCC, 0x20, 0x40, 0x00, 0x0A, 0x18, 0x07, 0x48, 0x10, 0x60, 0x85, 0x20, 0x80, 0x00, 0x09, 0x18
	.byte 0x0A, 0x78, 0x08, 0x20, 0x40, 0x42, 0x10, 0x40, 0x04, 0x22, 0x10, 0x43, 0x08, 0x70, 0x70, 0x47
	.byte 0x3E, 0x03, 0x00, 0x00, 0x81, 0xC4, 0x13, 0x08
	thumb_func_start sub_813C3C8
sub_813C3C8:
	push {r4, lr}
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813C414 @ =0x0813C485
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813C418 @ =0x08139421
	str r0, [r1, #0x00]
	movs r0, #0xD2
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813C41C @ =0x0813BF95
	str r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_0813C414: .4byte sub_813C484
_0813C418: .4byte sub_8139420
_0813C41C: .4byte sub_813BF94
	thumb_func_start sub_813C420
sub_813C420:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _0813C474 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, _0813C478 @ =0x0813C499
	str r0, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, _0813C47C @ =0x08139421
	str r1, [r0, #0x00]
	adds r2, #0x0C
	adds r0, r4, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r4, r4, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_0813C474: .4byte 0x0000033E
_0813C478: .4byte sub_813C498
_0813C47C: .4byte sub_8139420
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_813C484
sub_813C484:
	push {lr}
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r2, r1, r3
	ldr r3, [r2, #0x00]
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813C498
sub_813C498:
	push {lr}
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r2, r1, r3
	ldr r3, [r2, #0x00]
	bl _call_via_r3
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813C4AC
sub_813C4AC:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r5, #0x00
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0813C4C8
	adds r0, r4, #0x0
	bl sub_81381D4
	b _0813C4DC
_0813C4C8:
	movs r1, #0x00
	movs r2, #0x97
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x01
	cmp r0, #0x00
	bne _0813C4DA
	movs r1, #0x01
_0813C4DA:
	adds r5, r1, #0x0
_0813C4DC:
	ldr r1, _0813C4F4 @ =0x000002B5
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0813C4F8
	adds r0, r4, #0x0
	bl sub_8139200
	b _0813C50C
	.byte 0x00, 0x00
_0813C4F4: .4byte 0x000002B5
_0813C4F8:
	movs r1, #0x00
	movs r2, #0x97
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x01
	cmp r0, #0x00
	bne _0813C50A
	movs r1, #0x01
_0813C50A:
	adds r5, r1, #0x0
_0813C50C:
	cmp r5, #0x00
	beq _0813C574
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x94
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r3, r4, r1
	strh r0, [r3, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldrh r0, [r3, #0x00]
	cmp r0, #0x00
	beq _0813C570
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813C56C @ =0x0813B1E9
	str r0, [r6, #0x00]
	movs r2, #0xD6
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, [r6, #0x04]
	str r0, [r1, #0x00]
	b _0813C574
	.byte 0x00, 0x00
_0813C56C: .4byte sub_813B1E8
_0813C570:
	ldr r0, [r6, #0x04]
	str r0, [r6, #0x00]
_0813C574:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813C57C
sub_813C57C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldr r3, [r2, #0x00]
	adds r0, r6, #0x0
	bl _call_via_r3
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813C5EC
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r7, r0
	add r5, sp, #0x010
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C5EC
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r1, [r0, #0x28]
	mov r2, sp
	ldrh r0, [r4, #0x3C]
	strh r0, [r2, #0x00]
	ldrh r0, [r4, #0x3E]
	strh r0, [r2, #0x02]
	ldrh r0, [r4, #0x3A]
	strh r0, [r2, #0x04]
	ldrh r0, [r4, #0x38]
	strh r0, [r2, #0x06]
	ldr r2, _0813C5F4 @ =0x00007FFF
	mov r0, sp
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C5EC
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0813C5F8 @ =0x0813C69D
	str r0, [r1, #0x00]
_0813C5EC:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813C5F4: .4byte 0x00007FFF
_0813C5F8: .4byte sub_813C69C
	thumb_func_start sub_813C5FC
sub_813C5FC:
	push {r4, r5, r6, lr}
	add sp, #-0x014
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r3
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813C68A
	add r5, sp, #0x010
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C68A
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r2, [r0, #0x00]
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r1, [r0, #0x28]
	mov r3, sp
	movs r4, #0x00
	ldsh r0, [r2, r4]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x00]
	adds r2, #0x02
	movs r4, #0x00
	ldsh r0, [r2, r4]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x06]
	adds r2, #0x02
	movs r4, #0x00
	ldsh r0, [r2, r4]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x02]
	movs r4, #0x02
	ldsh r0, [r2, r4]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r3, #0x04]
	ldr r2, _0813C694 @ =0x00007FFF
	mov r0, sp
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813C68A
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _0813C698 @ =0x0813C6E5
	str r0, [r1, #0x00]
_0813C68A:
	add sp, #0x014
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813C694: .4byte 0x00007FFF
_0813C698: .4byte sub_813C6E4
	thumb_func_start sub_813C69C
sub_813C69C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x15
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x28
	bl sub_8138FF0
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813C6DC @ =0x0813C5FD
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813C6E0 @ =0x0813C811
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813C6DC: .4byte sub_813C5FC
_0813C6E0: .4byte sub_813C810
	thumb_func_start sub_813C6E4
sub_813C6E4:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813C724 @ =0x0813C57D
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813C728 @ =0x0813C759
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813C724: .4byte sub_813C57C
_0813C728: .4byte sub_813C758
	thumb_func_start sub_813C72C
sub_813C72C:
	push {r4, lr}
	ldr r2, _0813C750 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	ldr r2, _0813C754 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813C6E4
	pop {r4}
	pop {r0}
	bx r0
_0813C750: .4byte 0x0000033E
_0813C754: .4byte 0x000002B6
	thumb_func_start sub_813C758
sub_813C758:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r3, r4, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	movs r2, #0x04
	orrs r1, r2
	strb r1, [r3, #0x00]
	adds r1, r4, #0x0
	bl sub_81386C0
	adds r1, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	adds r0, r4, #0x0
	bl sub_81370C4
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_813805C
	adds r0, r4, #0x0
	bl sub_81381D4
	adds r0, r4, #0x0
	bl sub_8139200
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813C7D4 @ =0x0813C4AD
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_0813C7D4: .4byte sub_813C4AC
	thumb_func_start sub_813C7D8
sub_813C7D8:
	push {r4, lr}
	ldr r2, _0813C808 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	movs r2, #0x9B
	lsls r2, r2, #0x01
	adds r3, r1, r2
	movs r2, #0x01
	strb r2, [r3, #0x00]
	ldr r2, _0813C80C @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813C88C
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813C808: .4byte 0x0000033E
_0813C80C: .4byte 0x000002B6
	thumb_func_start sub_813C810
sub_813C810:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r3, r4, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	movs r2, #0x04
	orrs r1, r2
	strb r1, [r3, #0x00]
	movs r1, #0xFF
	bl sub_8138F64
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	bl sub_8137550
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r2, [r0, r1]
	lsls r2, r2, #0x08
	movs r1, #0xDD
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r1, #0x00
	ldsh r3, [r0, r1]
	lsls r3, r3, #0x08
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_81378CC
	adds r0, r4, #0x0
	bl sub_813805C
	adds r0, r4, #0x0
	bl sub_81381D4
	adds r0, r4, #0x0
	bl sub_8139200
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813C888 @ =0x0813C4AD
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_0813C888: .4byte sub_813C4AC
	thumb_func_start sub_813C88C
sub_813C88C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813C8CC @ =0x0813B381
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813C8D0 @ =0x0813C759
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813C8CC: .4byte sub_813B380
_0813C8D0: .4byte sub_813C758
	thumb_func_start sub_813C8D4
sub_813C8D4:
	push {r4, r5, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldr r3, [r2, #0x00]
	adds r0, r5, #0x0
	bl _call_via_r3
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813C97C
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C980
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r3, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	add r0, sp, #0x008
	movs r1, #0x18
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	movs r1, #0x19
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	movs r1, #0x1A
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	movs r1, #0x1B
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	movs r1, #0x1C
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	movs r1, #0x1D
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r5, #0x08
	ldsh r3, [r0, r5]
	movs r5, #0x0A
	ldsh r1, [r0, r5]
	str r1, [sp, #0x000]
	adds r1, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813C980
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813C974 @ =0x0813D7F9
	str r0, [r1, #0x00]
	movs r5, #0xCE
	lsls r5, r5, #0x01
	adds r1, r4, r5
	ldr r0, _0813C978 @ =0x0813C989
	str r0, [r1, #0x00]
	b _0813C980
_0813C974: .4byte sub_813D7F8
_0813C978: .4byte sub_813C988
_0813C97C:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0813C980:
	add sp, #0x018
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_813C988
sub_813C988:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813C9B4
	add r1, sp, #0x004
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_0813C9B4:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x28]
	mov r8, r0
	ldr r1, [r0, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	mov r0, r8
	ldr r1, [r0, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813C9EE
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0813C9F0
_0813C9EE:
	ldr r1, _0813CAC0 @ =0x0000FFFF
_0813C9F0:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r1, r0
	beq _0813CA08
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r4, #0x0
	bl sub_80478AC__11FieldObjectUc
_0813CA08:
	movs r2, #0xA4
	lsls r2, r2, #0x01
	adds r7, r5, r2
	ldr r3, [r7, #0x00]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	adds r2, r7, #0x0
	bl _call_via_r3
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813CADA
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	mov r12, r0
	mov r3, r12
	adds r3, #0x30
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	add r0, sp, #0x008
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r3, #0x01
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	adds r3, #0x01
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	adds r3, #0x01
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	adds r3, #0x01
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	adds r3, #0x01
	movs r1, #0x00
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r2, #0x0A
	ldsh r1, [r0, r2]
	str r1, [sp, #0x000]
	adds r1, r4, #0x0
	mov r2, r8
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CAD0
	movs r0, #0xA0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0813CAC4 @ =0x0813D779
	str r0, [r1, #0x00]
	movs r2, #0xA2
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, _0813CAC8 @ =0x0813D851
	str r0, [r1, #0x00]
	ldr r1, _0813CACC @ =0x081392F5
	str r1, [r7, #0x00]
	adds r2, #0x08
	adds r0, r5, r2
	str r1, [r0, #0x00]
	b _0813CADA
_0813CAC0: .4byte 0x0000FFFF
_0813CAC4: .4byte sub_813D778
_0813CAC8: .4byte sub_813D850
_0813CACC: .4byte sub_81392F4
_0813CAD0:
	movs r0, #0xA0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0813CAE8 @ =0x0813D851
	str r0, [r1, #0x00]
_0813CADA:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813CAE8: .4byte sub_813D850
	thumb_func_start sub_813CAEC
sub_813CAEC:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r3
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813CBE0
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CBE4
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	add r4, sp, #0x008
	movs r2, #0x08
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x0A
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x0C
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x0E
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	ldr r2, _0813CBD4 @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CBE4
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x18
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	movs r0, #0x19
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r0, #0x1A
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	movs r0, #0x1B
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x1C
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	movs r0, #0x1D
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r2, #0x08
	ldsh r3, [r4, r2]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CBE4
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, _0813CBD8 @ =0x0813D7F9
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0813CBDC @ =0x0813CBED
	str r0, [r1, #0x00]
	b _0813CBE4
	.byte 0x00, 0x00
_0813CBD4: .4byte 0x00007FFF
_0813CBD8: .4byte sub_813D7F8
_0813CBDC: .4byte sub_813CBEC
_0813CBE0:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0813CBE4:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_813CBEC
sub_813CBEC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r5, #0x0
	adds r7, #0x58
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813CC18
	add r1, sp, #0x004
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_0813CC18:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813CC4E
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0813CC50
_0813CC4E:
	ldr r1, _0813CD88 @ =0x0000FFFF
_0813CC50:
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r1, r0
	beq _0813CC68
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r5, #0x0
	bl sub_80478AC__11FieldObjectUc
_0813CC68:
	movs r2, #0xA4
	lsls r2, r2, #0x01
	adds r2, r2, r7
	mov r8, r2
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _0813CC8C
	b _0813CDA6
_0813CC8C:
	movs r2, #0xAE
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r1, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	add r4, sp, #0x008
	movs r2, #0x08
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x0A
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x0C
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x0E
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0813CD8C @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CD9C
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x30
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x31
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	adds r0, r1, #0x0
	adds r0, #0x32
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	adds r0, r1, #0x0
	adds r0, #0x33
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r0, r1, #0x0
	adds r0, #0x34
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r0, r1, #0x0
	adds r0, #0x35
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r2, #0x08
	ldsh r3, [r4, r2]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CD9C
	movs r2, #0xA0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _0813CD90 @ =0x0813D779
	str r0, [r1, #0x00]
	movs r0, #0xA2
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0813CD94 @ =0x0813D6FD
	str r0, [r1, #0x00]
	ldr r1, _0813CD98 @ =0x081392F5
	mov r2, r8
	str r1, [r2, #0x00]
	movs r2, #0xA6
	lsls r2, r2, #0x01
	adds r0, r7, r2
	str r1, [r0, #0x00]
	b _0813CDA6
_0813CD88: .4byte 0x0000FFFF
_0813CD8C: .4byte 0x00007FFF
_0813CD90: .4byte sub_813D778
_0813CD94: .4byte sub_813D6FC
_0813CD98: .4byte sub_81392F4
_0813CD9C:
	movs r0, #0xA0
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0813CDB4 @ =0x0813D6FD
	str r0, [r1, #0x00]
_0813CDA6:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813CDB4: .4byte sub_813D6FC
	thumb_func_start sub_813CDB8
sub_813CDB8:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r6, r4, r0
	ldr r3, [r6, #0x00]
	adds r0, r5, #0x0
	adds r2, r6, #0x0
	bl _call_via_r3
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813CE80
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CE84
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r3, [r0, #0x00]
	add r0, sp, #0x008
	movs r1, #0x18
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	movs r1, #0x19
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	movs r1, #0x1A
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	movs r1, #0x1B
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	movs r1, #0x1C
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	movs r1, #0x1D
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r5, #0x08
	ldsh r3, [r0, r5]
	movs r5, #0x0A
	ldsh r1, [r0, r5]
	str r1, [sp, #0x000]
	adds r1, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813CE84
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r5, #0xCC
	lsls r5, r5, #0x01
	adds r1, r4, r5
	ldr r0, _0813CE74 @ =0x0813939D
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813CE78 @ =0x0813D049
	str r0, [r1, #0x00]
	ldr r0, _0813CE7C @ =0x0813CE8D
	str r0, [r6, #0x00]
	b _0813CE84
	.byte 0x00, 0x00
_0813CE74: .4byte sub_813939C
_0813CE78: .4byte sub_813D048
_0813CE7C: .4byte sub_813CE8C
_0813CE80:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0813CE84:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_813CE8C
sub_813CE8C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	str r0, [sp, #0x008]
	mov r8, r1
	str r2, [sp, #0x00C]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	add r0, r8
	ldr r7, [r0, #0x00]
	movs r0, #0x58
	adds r0, r0, r7
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r7, r1
	str r1, [sp, #0x010]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	mov r10, r0
	ldr r5, _0813CF7C @ =0x0000020D
	mov r3, r8
	adds r2, r3, r5
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	mov r6, r8
	adds r6, #0x24
	ldrb r2, [r6, #0x00]
	lsls r2, r2, #0x1D
	lsrs r2, r2, #0x1E
	adds r0, r7, #0x0
	movs r1, #0x08
	bl sub_8047154__11FieldObjectii
	mov r0, r10
	lsls r4, r0, #0x01
	movs r1, #0x84
	lsls r1, r1, #0x01
	adds r0, r7, r1
	adds r0, r0, r4
	movs r1, #0x00
	ldsb r1, [r0, r1]
	adds r0, r7, #0x0
	bl sub_804790C__11FieldObjectSc
	ldr r3, [sp, #0x010]
	adds r4, r3, r4
	movs r0, #0x00
	ldsh r1, [r4, r0]
	adds r0, r7, #0x0
	bl sub_804794C__11FieldObjects
	adds r0, r7, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r7, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x84
	lsls r0, r0, #0x02
	adds r3, r7, r0
	ldrb r2, [r3, #0x00]
	movs r1, #0x09
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	strb r0, [r3, #0x00]
	adds r5, r7, r5
	ldrb r0, [r5, #0x00]
	ands r1, r0
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	subs r0, #0x20
	ands r1, r0
	strb r1, [r5, #0x00]
	mov r1, r8
	ldr r4, [r1, #0x0C]
	ldr r2, [r1, #0x10]
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	movs r1, #0xC0
	lsls r1, r1, #0x03
	adds r3, r0, r1
	ldrb r0, [r6, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, #0x02
	beq _0813CF90
	cmp r0, #0x02
	bhi _0813CF80
	cmp r0, #0x00
	beq _0813CF86
	b _0813CF9E
	.byte 0x00, 0x00
_0813CF7C: .4byte 0x0000020D
_0813CF80:
	cmp r0, #0x04
	beq _0813CFA2
	b _0813CF9E
_0813CF86:
	ldr r0, _0813CF8C @ =0xFFFFFF00
	adds r2, r2, r0
	b _0813CFA8
_0813CF8C: .4byte 0xFFFFFF00
_0813CF90:
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r4, r4, r1
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r2, r2, r0
	b _0813CFA8
_0813CF9E:
	ldr r0, _0813D014 @ =0xFFFFF800
	adds r4, r4, r0
_0813CFA2:
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r2, r2, r1
_0813CFA8:
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	mov r0, r8
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r1, #0x04
	mov r0, r8
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r3, r10
	lsls r1, r3, #0x01
	ldr r0, [sp, #0x010]
	adds r0, #0x28
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	add r2, r9
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _0813D020
	ldr r0, _0813D018 @ =0x0813915D
	ldr r1, [sp, #0x00C]
	str r0, [r1, #0x00]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	add r0, r8
	ldr r0, [r0, #0x00]
	movs r3, #0xD6
	lsls r3, r3, #0x01
	adds r0, r0, r3
	ldr r1, _0813D01C @ =0x0813D0F1
	str r1, [r0, #0x00]
	b _0813D038
_0813D014: .4byte 0xFFFFF800
_0813D018: .4byte sub_813915C
_0813D01C: .4byte sub_813D0F0
_0813D020:
	movs r0, #0xA0
	lsls r0, r0, #0x01
	add r0, r9
	movs r1, #0xA2
	lsls r1, r1, #0x01
	add r1, r9
	ldr r2, [r1, #0x00]
	str r2, [r0, #0x00]
	ldr r0, [sp, #0x008]
	mov r1, r8
	bl _call_via_r2
_0813D038:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_813D048
sub_813D048:
	push {r4, r5, r6, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	adds r0, r6, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D0BE
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xCC
	lsls r0, r0, #0x01
	b _0813D0DA
_0813D0BE:
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r5, r1
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_813D0F0
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0813D0E8 @ =0x0813939D
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
_0813D0DA:
	adds r1, r5, r0
	ldr r0, _0813D0EC @ =0x0813D64D
	str r0, [r1, #0x00]
	add sp, #0x00C
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0813D0E8: .4byte sub_813939C
_0813D0EC: .4byte sub_813D64C
	thumb_func_start sub_813D0F0
sub_813D0F0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r10, r1
	str r2, [sp, #0x000]
	movs r1, #0xD1
	lsls r1, r1, #0x02
	add r1, r10
	ldr r6, [r1, #0x00]
	movs r1, #0xFF
	bl sub_8138F64
	mov r8, r0
	ldr r3, _0813D1F4 @ =0x03001038
	ldr r1, [r0, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r1, r1, r0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _0813D120
	adds r0, r1, #0x3
_0813D120:
	asrs r0, r0, #0x02
	muls r0, r1
	cmp r0, #0x00
	bge _0813D12A
	adds r0, #0x03
_0813D12A:
	asrs r2, r0, #0x02
	mov r0, r8
	ldr r1, [r0, #0x10]
	ldr r0, [r6, #0x10]
	subs r1, r1, r0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _0813D13C
	adds r0, r1, #0x3
_0813D13C:
	asrs r0, r0, #0x02
	muls r0, r1
	cmp r0, #0x00
	bge _0813D146
	adds r0, #0x03
_0813D146:
	asrs r0, r0, #0x02
	adds r0, r2, r0
	ldr r1, [r3, #0x00]
	bl _call_via_r1
	mov r9, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x98
	lsls r2, r2, #0x01
	adds r1, r6, r2
	adds r1, r1, r0
	movs r0, #0x00
	ldsh r7, [r1, r0]
	mov r1, r8
	ldr r0, [r1, #0x0C]
	ldr r5, [r6, #0x0C]
	subs r0, r0, r5
	lsls r0, r0, #0x06
	mov r1, r9
	bl __divsi3
	adds r4, r0, #0x0
	muls r4, r7
	adds r4, r4, r5
	mov r2, r8
	ldr r0, [r2, #0x10]
	ldr r5, [r6, #0x10]
	subs r0, r0, r5
	lsls r0, r0, #0x06
	mov r1, r9
	bl __divsi3
	muls r0, r7
	adds r7, r0, r5
	adds r0, r6, #0x0
	movs r1, #0x00
	adds r2, r4, #0x0
	adds r3, r7, #0x0
	bl sub_8137BB0
	adds r0, r6, #0x0
	bl sub_8138364
	ldr r0, _0813D1F8 @ =0x0000020D
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldr r0, [r2, #0x00]
	ldr r1, _0813D1FC @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	movs r2, #0xEB
	lsls r2, r2, #0x01
	add r2, r10
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813D200 @ =0x0813D205
	ldr r2, [sp, #0x000]
	str r0, [r2, #0x00]
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D1F4: .4byte 0x03001038
_0813D1F8: .4byte 0x0000020D
_0813D1FC: .4byte 0xFFFC7FFF
_0813D200: .4byte sub_813D204
	thumb_func_start sub_813D204
sub_813D204:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	adds r5, r2, #0x0
	movs r0, #0xD1
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r4, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x25
	ldrb r1, [r0, #0x00]
	movs r0, #0x78
	ands r0, r1
	cmp r0, #0x00
	beq _0813D248
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r4, r2
	subs r2, #0x90
	adds r0, r4, r2
	ldr r2, [r0, #0x00]
	ldrh r0, [r1, #0x00]
	adds r0, r0, r2
	strh r0, [r1, #0x00]
	movs r2, #0x00
	ldsh r0, [r1, r2]
	negs r0, r0
	strh r0, [r1, #0x00]
	ldr r0, _0813D260 @ =0x0000020D
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0813D248:
	adds r0, r3, #0x0
	adds r1, r4, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0813D264
	adds r0, r4, #0x0
	bl sub_8138364
	b _0813D276
_0813D260: .4byte 0x0000020D
_0813D264:
	ldr r0, _0813D27C @ =0x0813D5B9
	str r0, [r5, #0x00]
	ldr r0, _0813D280 @ =0x0000020E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0813D276:
	pop {r4, r5}
	pop {r0}
	bx r0
_0813D27C: .4byte sub_813D5B8
_0813D280: .4byte 0x0000020E
	thumb_func_start sub_813D284
sub_813D284:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldr r3, [r6, #0x00]
	adds r0, r4, #0x0
	adds r2, r6, #0x0
	bl _call_via_r3
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813D394
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D398
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r7, [r0, #0x28]
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	add r4, sp, #0x008
	movs r2, #0x08
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x0A
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x0C
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x0E
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	ldr r2, _0813D384 @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r7, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D398
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x18
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	movs r0, #0x19
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r0, #0x1A
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	movs r0, #0x1B
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x1C
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	movs r0, #0x1D
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r2, #0x08
	ldsh r3, [r4, r2]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	adds r2, r7, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D398
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, _0813D388 @ =0x0813939D
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0813D38C @ =0x0813D3A1
	str r0, [r1, #0x00]
	ldr r0, _0813D390 @ =0x0813CE8D
	str r0, [r6, #0x00]
	b _0813D398
_0813D384: .4byte 0x00007FFF
_0813D388: .4byte sub_813939C
_0813D38C: .4byte sub_813D3A0
_0813D390: .4byte sub_813CE8C
_0813D394:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0813D398:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_813D3A0
sub_813D3A0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x020
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r9, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	adds r0, r7, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	ldr r2, [r6, #0x0C]
	ldr r3, [r6, #0x10]
	ldr r0, [r6, #0x14]
	ldr r1, [r6, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813D4C0
	adds r0, r7, #0x0
	add r1, sp, #0x00C
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D4C0
	add r0, sp, #0x00C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r0, [r0, #0x28]
	mov r8, r0
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	add r4, sp, #0x010
	movs r2, #0x08
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x0A
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x0C
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x0E
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	ldr r2, _0813D4B8 @ =0x00007FFF
	adds r0, r4, #0x0
	mov r1, r8
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D4C0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x18
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	movs r0, #0x19
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r0, #0x1A
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	movs r0, #0x1B
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x1C
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	movs r0, #0x1D
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r2, #0x08
	ldsh r3, [r4, r2]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	mov r2, r8
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813D4C0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	bl sub_813D0F0
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, _0813D4BC @ =0x0813939D
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	b _0813D4FC
	.byte 0x00, 0x00
_0813D4B8: .4byte 0x00007FFF
_0813D4BC: .4byte sub_813939C
_0813D4C0:
	adds r0, r6, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r6, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r9
_0813D4FC:
	ldr r0, _0813D510 @ =0x0813D515
	str r0, [r1, #0x00]
	add sp, #0x020
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D510: .4byte sub_813D514
	thumb_func_start sub_813D514
sub_813D514:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x0F
	bl sub_8138944
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r2, _0813D568 @ =0x0813D285
	str r2, [r0, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, _0813D56C @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x0C
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
_0813D568: .4byte sub_813D284
_0813D56C: .4byte sub_8139420
	thumb_func_start sub_813D570
sub_813D570:
	push {r4, lr}
	ldr r2, _0813D5AC @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r2, r1, r3
	ldr r3, [r2, #0x00]
	ldr r2, _0813D5B0 @ =0x0000020D
	adds r3, r3, r2
	ldrb r4, [r3, #0x00]
	movs r2, #0x05
	negs r2, r2
	ands r2, r4
	strb r2, [r3, #0x00]
	ldr r3, _0813D5B4 @ =0x000002B6
	adds r4, r1, r3
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813D514
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D5AC: .4byte 0x0000033E
_0813D5B0: .4byte 0x0000020D
_0813D5B4: .4byte 0x000002B6
	thumb_func_start sub_813D5B8
sub_813D5B8:
	push {r4, r5, r6, lr}
	adds r5, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	subs r1, #0xB0
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r1, [r0, #0x00]
	adds r6, r5, #0x0
	adds r6, #0x24
	ldrb r0, [r6, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1E
	cmp r1, r0
	bne _0813D63C
	ldr r0, _0813D644 @ =0x0000020D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldr r0, [r2, #0x00]
	ldr r1, _0813D648 @ =0xFFFC7FFF
	ands r0, r1
	str r0, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r6, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
_0813D63C:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D644: .4byte 0x0000020D
_0813D648: .4byte 0xFFFC7FFF
	thumb_func_start sub_813D64C
sub_813D64C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x0F
	bl sub_8138944
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r2, _0813D6A0 @ =0x0813CDB9
	str r2, [r0, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, _0813D6A4 @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x0C
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
_0813D6A0: .4byte sub_813CDB8
_0813D6A4: .4byte sub_8139420
	thumb_func_start sub_813D6A8
sub_813D6A8:
	push {r4, r5, r6, lr}
	ldr r2, _0813D6F0 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r6, r1, r2
	ldr r3, [r6, #0x00]
	ldr r5, _0813D6F4 @ =0x0000020D
	adds r3, r3, r5
	ldrb r4, [r3, #0x00]
	movs r2, #0x05
	negs r2, r2
	ands r2, r4
	strb r2, [r3, #0x00]
	ldr r3, [r6, #0x00]
	adds r3, r3, r5
	ldrb r2, [r3, #0x00]
	movs r4, #0x08
	orrs r2, r4
	strb r2, [r3, #0x00]
	ldr r2, _0813D6F8 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813D64C
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D6F0: .4byte 0x0000033E
_0813D6F4: .4byte 0x0000020D
_0813D6F8: .4byte 0x000002B6
	thumb_func_start sub_813D6FC
sub_813D6FC:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813D744 @ =0x0813CAED
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813D748 @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D744: .4byte sub_813CAEC
_0813D748: .4byte sub_8139420
	thumb_func_start sub_813D74C
sub_813D74C:
	push {r4, lr}
	ldr r2, _0813D770 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	ldr r2, _0813D774 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813D6FC
	pop {r4}
	pop {r0}
	bx r0
_0813D770: .4byte 0x0000033E
_0813D774: .4byte 0x000002B6
	thumb_func_start sub_813D778
sub_813D778:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r5, r4, r1
	ldr r3, [r5, #0x00]
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	bl _call_via_r3
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813D7F0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	movs r2, #0x36
	ldsh r1, [r1, r2]
	cmp r0, r1
	bcs _0813D7E0
	adds r0, r4, #0x0
	movs r1, #0x1C
	bl sub_8139070
	ldr r1, _0813D7D8 @ =0x08136C3D
	str r1, [r5, #0x00]
	movs r2, #0xD2
	lsls r2, r2, #0x01
	adds r0, r4, r2
	str r1, [r0, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813D7DC @ =0x0813D8CD
	str r0, [r1, #0x00]
	b _0813D7F0
_0813D7D8: .4byte sub_8136C3C
_0813D7DC: .4byte sub_813D8CC
_0813D7E0:
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r2, #0xCE
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	str r1, [r0, #0x00]
_0813D7F0:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813D7F8
sub_813D7F8:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r0, r5, #0x0
	movs r1, #0x0F
	bl sub_8138944
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r3, r5, r0
	movs r1, #0xCE
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, _0813D84C @ =0x08136D01
	str r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r3, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D84C: .4byte sub_8136D00
	thumb_func_start sub_813D850
sub_813D850:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813D898 @ =0x0813C8D5
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813D89C @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813D898: .4byte sub_813C8D4
_0813D89C: .4byte sub_8139420
	thumb_func_start sub_813D8A0
sub_813D8A0:
	push {r4, lr}
	ldr r2, _0813D8C4 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	ldr r2, _0813D8C8 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_813D850
	pop {r4}
	pop {r0}
	bx r0
_0813D8C4: .4byte 0x0000033E
_0813D8C8: .4byte 0x000002B6
	thumb_func_start sub_813D8CC
sub_813D8CC:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r5, r4, r1
	ldr r3, [r5, #0x00]
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	bl _call_via_r3
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0813D90E
	adds r0, r4, #0x0
	movs r1, #0x20
	bl sub_8138944
	ldr r1, _0813D914 @ =0x08136EFD
	str r1, [r5, #0x00]
	movs r2, #0xD2
	lsls r2, r2, #0x01
	adds r0, r4, r2
	str r1, [r0, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813D918 @ =0x0813939D
	str r0, [r1, #0x00]
_0813D90E:
	pop {r4, r5}
	pop {r0}
	bx r0
_0813D914: .4byte sub_8136EFC
_0813D918: .4byte sub_813939C
	.byte 0xF0, 0xB5, 0x85, 0xB0, 0x05, 0x1C, 0x0E, 0x1C, 0x17, 0x1C, 0x04, 0xAC, 0x21, 0x1C, 0xBE, 0xF7
	.byte 0x0B, 0xFA, 0x00, 0x06, 0x00, 0x28, 0x25, 0xD0, 0x20, 0x78, 0x80, 0x00, 0x40, 0x19, 0x84, 0x6A
	.byte 0x68, 0x46, 0x12, 0x30, 0x00, 0x21, 0x01, 0x80, 0x10, 0x4A, 0x69, 0x46, 0x9C, 0xF0, 0xA8, 0xFE
	.byte 0x6B, 0x46, 0xF2, 0x68, 0x0E, 0x48, 0x01, 0x1C, 0x50, 0x18, 0x18, 0x80, 0x30, 0x69, 0x41, 0x18
	.byte 0xD9, 0x80, 0x69, 0x46, 0x80, 0x25, 0xAD, 0x01, 0x2B, 0x1C, 0xD2, 0x18, 0x4A, 0x80, 0xC0, 0x18
	.byte 0x88, 0x80, 0x08, 0x4A, 0x68, 0x46, 0x21, 0x1C, 0x00, 0x23, 0xBE, 0xF7, 0x33, 0xFA, 0x00, 0x06
	.byte 0x00, 0x28, 0x0B, 0xD1, 0x04, 0x48, 0x38, 0x60, 0x1D, 0xE0, 0x00, 0x00, 0x08, 0x00, 0x00, 0x01
	.byte 0x00, 0xE0, 0xFF, 0xFF, 0xFF, 0x7F, 0x00, 0x00, 0x21, 0x94, 0x13, 0x08, 0x0C, 0x48, 0x38, 0x60
	.byte 0x0C, 0x48, 0x31, 0x18, 0x7F, 0x20, 0x08, 0x70, 0xEA, 0x25, 0x6D, 0x00, 0x71, 0x19, 0x78, 0x20
	.byte 0x08, 0x80, 0xEB, 0x20, 0x40, 0x00, 0x32, 0x18, 0x11, 0x78, 0x02, 0x20, 0x40, 0x42, 0x08, 0x40
	.byte 0x02, 0x21, 0x08, 0x43, 0x10, 0x70, 0x05, 0xB0, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	.byte 0x59, 0xDF, 0x13, 0x08, 0x39, 0x02, 0x00, 0x00
	thumb_func_start sub_813D9D4
sub_813D9D4:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813DA52
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x28]
	add r0, sp, #0x004
	movs r3, #0x00
	ldsh r2, [r4, r3]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x00]
	adds r4, #0x02
	movs r3, #0x00
	ldsh r2, [r4, r3]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x06]
	adds r4, #0x02
	movs r3, #0x00
	ldsh r2, [r4, r3]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x02]
	movs r3, #0x02
	ldsh r2, [r4, r3]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x04]
	ldr r2, _0813DA5C @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813DA52
	ldr r0, _0813DA60 @ =0x0813DA65
	str r0, [r7, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
_0813DA52:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813DA5C: .4byte 0x00007FFF
_0813DA60: .4byte sub_813DA64
	thumb_func_start sub_813DA64
sub_813DA64:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	mov r8, r2
	movs r0, #0x58
	adds r0, r0, r6
	mov r10, r0
	adds r0, r7, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	bl sub_813774C
	movs r1, #0x00
	mov r9, r1
	add r0, sp, #0x010
	mov r2, r9
	strh r2, [r0, #0x00]
	movs r3, #0xDC
	lsls r3, r3, #0x01
	adds r5, r6, r3
	movs r1, #0x00
	ldsh r0, [r5, r1]
	lsls r0, r0, #0x08
	ldr r1, [r6, #0x0C]
	subs r0, r0, r1
	cmp r0, #0x00
	bge _0813DAAC
	adds r0, #0x03
_0813DAAC:
	asrs r3, r0, #0x02
	movs r2, #0xDD
	lsls r2, r2, #0x01
	adds r4, r6, r2
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	ldr r1, [r6, #0x10]
	subs r0, r0, r1
	cmp r0, #0x00
	bge _0813DAC4
	adds r0, #0x03
_0813DAC4:
	asrs r1, r0, #0x02
	ldr r2, _0813DC00 @ =0x03001038
	adds r0, r3, #0x0
	muls r0, r3
	adds r3, r1, #0x0
	muls r3, r1
	adds r1, r3, #0x0
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	movs r2, #0xE6
	lsls r2, r2, #0x01
	adds r1, r6, r2
	lsls r0, r0, #0x02
	str r0, [r1, #0x00]
	movs r3, #0xE8
	lsls r3, r3, #0x01
	adds r0, r6, r3
	ldrh r1, [r0, #0x00]
	lsls r1, r1, #0x01
	subs r2, #0xA4
	adds r0, r6, r2
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	adds r3, #0x02
	adds r1, r6, r3
	strh r0, [r1, #0x00]
	movs r0, #0x00
	ldsh r1, [r5, r0]
	lsls r1, r1, #0x08
	str r1, [r6, #0x0C]
	movs r3, #0x00
	ldsh r2, [r4, r3]
	lsls r2, r2, #0x08
	str r2, [r6, #0x10]
	movs r0, #0x01
	negs r0, r0
	str r0, [r6, #0x14]
	mov r0, r9
	str r0, [r6, #0x18]
	movs r3, #0xC1
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	add r3, sp, #0x014
	add r4, sp, #0x018
	str r4, [sp, #0x000]
	add r4, sp, #0x01C
	str r4, [sp, #0x004]
	add r5, sp, #0x008
	movs r4, #0x00
	strb r4, [r5, #0x00]
	add r4, sp, #0x00C
	movs r5, #0x01
	strb r5, [r4, #0x00]
	bl sub_803FBA4
	ldr r1, [sp, #0x014]
	str r1, [r6, #0x14]
	ldr r2, [r6, #0x0C]
	ldr r3, [r6, #0x10]
	ldr r0, [r6, #0x18]
	adds r1, r1, r0
	str r1, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	add r0, sp, #0x010
	str r0, [sp, #0x008]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813DC10
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r6, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813DC10
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
	eors r0, r5
	ands r0, r5
	cmp r0, #0x00
	beq _0813DC10
	ldr r2, [r6, #0x0C]
	ldr r3, [r6, #0x10]
	ldr r0, [r6, #0x14]
	ldr r1, [r6, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl sub_8138E28
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813DC10
	adds r0, r6, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r5
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	adds r0, r6, #0x0
	movs r1, #0x01
	bl method15__11FieldObjectUc
	ldr r2, _0813DC04 @ =0x00000217
	adds r1, r6, r2
	ldrb r0, [r1, #0x00]
	orrs r0, r5
	strb r0, [r1, #0x00]
	ldr r3, _0813DC08 @ =0x0000020E
	adds r2, r6, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813DC0C @ =0x0813DC55
	mov r1, r8
	str r0, [r1, #0x00]
	b _0813DC42
	.byte 0x00, 0x00
_0813DC00: .4byte 0x03001038
_0813DC04: .4byte 0x00000217
_0813DC08: .4byte 0x0000020E
_0813DC0C: .4byte sub_813DC54
_0813DC10:
	movs r0, #0xBD
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813DC28
	ldr r0, _0813DC24 @ =0x0813B1E9
	mov r2, r8
	str r0, [r2, #0x00]
	b _0813DC42
_0813DC24: .4byte sub_813B1E8
_0813DC28:
	mov r3, r8
	ldr r0, [r3, #0x04]
	str r0, [r3, #0x00]
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r10
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
_0813DC42:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813DC54
sub_813DC54:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	ldrb r1, [r5, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0813DD20
	movs r0, #0x58
	adds r0, r0, r4
	mov r8, r0
	adds r0, r6, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	ldr r2, [r0, #0x0C]
	ldr r1, [r4, #0x0C]
	subs r2, r2, r1
	ldr r1, [r0, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813DCAC
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0813DCB0
_0813DCAC:
	movs r3, #0x01
	negs r3, r3
_0813DCB0:
	adds r2, r4, #0x0
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r0
	orrs r1, r3
	strb r1, [r2, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x09
	negs r1, r1
	ands r0, r1
	strb r0, [r5, #0x12]
	movs r1, #0xBE
	lsls r1, r1, #0x01
	add r1, r8
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r3, _0813DD2C @ =0x0813DD31
	str r3, [r7, #0x00]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	adds r2, r7, #0x0
	bl _call_via_r3
_0813DD20:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813DD2C: .4byte sub_813DD30
	thumb_func_start sub_813DD30
sub_813DD30:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r6, r4, r2
	ldrh r0, [r6, #0x00]
	cmp r0, #0x00
	bne _0813DDC6
	ldrb r1, [r5, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0813DDA2
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	movs r2, #0x9B
	lsls r2, r2, #0x01
	adds r1, r4, r2
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	strh r0, [r6, #0x00]
	ldrb r0, [r5, #0x12]
	movs r1, #0x09
	negs r1, r1
	ands r1, r0
	strb r1, [r5, #0x12]
	ldrh r0, [r6, #0x00]
	cmp r0, #0x00
	beq _0813DDD0
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r5, #0x12]
	b _0813DE06
_0813DDA2:
	movs r1, #0x2C
	ldsh r0, [r5, r1]
	cmp r0, #0x7F
	ble _0813DDB6
	movs r2, #0x9D
	lsls r2, r2, #0x02
	adds r1, r4, r2
	movs r0, #0x14
	strh r0, [r1, #0x00]
	b _0813DE06
_0813DDB6:
	cmp r0, #0x3F
	ble _0813DE06
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x0C
	strh r0, [r1, #0x00]
	b _0813DE06
_0813DDC6:
	subs r0, #0x01
	strh r0, [r6, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0813DE06
_0813DDD0:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r1, #0x08
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldrb r1, [r5, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x09
	negs r1, r1
	ands r0, r1
	strb r0, [r5, #0x12]
	ldr r3, _0813DE10 @ =0x0813DE15
	str r3, [r7, #0x00]
	mov r0, r8
	adds r1, r4, #0x0
	adds r2, r7, #0x0
	bl _call_via_r3
_0813DE06:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813DE10: .4byte sub_813DE14
	thumb_func_start sub_813DE14
sub_813DE14:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0813DE94
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0813DE60 @ =0x0000020E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813DE68
	ldr r0, _0813DE64 @ =0x0813B1E9
	str r0, [r5, #0x00]
	b _0813DEDE
_0813DE60: .4byte 0x0000020E
_0813DE64: .4byte sub_813B1E8
_0813DE68:
	ldr r0, [r5, #0x04]
	str r0, [r5, #0x00]
	adds r2, r4, #0x0
	adds r2, #0xF8
	ldrh r1, [r2, #0x00]
	ldr r0, _0813DE90 @ =0x0000FBFF
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	b _0813DEDE
	.byte 0x00, 0x00
_0813DE90: .4byte 0x0000FBFF
_0813DE94:
	movs r1, #0x2C
	ldsh r0, [r2, r1]
	cmp r0, #0x7F
	ble _0813DED0
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x04
	b _0813DEDC
_0813DED0:
	cmp r0, #0x3F
	ble _0813DEDE
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x0C
_0813DEDC:
	strh r0, [r1, #0x00]
_0813DEDE:
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_813DEE4
sub_813DEE4:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	ldr r0, _0813DF50 @ =0x0000033E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813DF54 @ =0x0000020D
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x84
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x04
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_813DFA4
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813DF50: .4byte 0x0000033E
_0813DF54: .4byte 0x0000020D
	thumb_func_start sub_813DF58
sub_813DF58:
	push {lr}
	adds r3, r1, #0x0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r3, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0813DF7A
	ldr r1, _0813DF80 @ =0x00000239
	adds r0, r3, r1
	movs r1, #0x7F
	strb r1, [r0, #0x00]
	ldr r0, _0813DF84 @ =0x0813DFF1
	str r0, [r2, #0x00]
_0813DF7A:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813DF80: .4byte 0x00000239
_0813DF84: .4byte 0x0813DFF1
	.byte 0x10, 0xB5, 0x05, 0x4A, 0x8C, 0x18, 0x22, 0x78, 0x40, 0x23, 0x1A, 0x43, 0x22, 0x70, 0x00, 0xF0
	.byte 0x2F, 0xF8, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0xB6, 0x02, 0x00, 0x00
	thumb_func_start sub_813DFA4
sub_813DFA4:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x09
	bl sub_8138C20
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _0813DFE8 @ =0x0813B381
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _0813DFEC @ =0x0813D9D5
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r3, #0x08
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
_0813DFE8: .4byte sub_813B380
_0813DFEC: .4byte sub_813D9D4
	.byte 0x08, 0x69, 0x40, 0x38, 0x08, 0x61, 0x70, 0x47
	thumb_func_start sub_813DFF8
sub_813DFF8:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FA4
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r3, _0813E054 @ =0x081398C5
	str r3, [r0, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r1, _0813E058 @ =0x08139421
	str r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r4, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r3
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E054: .4byte sub_81398C4
_0813E058: .4byte sub_8139420
	thumb_func_start sub_813E05C
sub_813E05C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r3, r6, r1
	ldr r1, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r7, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x30]
	mov r8, r0
	adds r0, r5, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E0EA
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _0813E0F6
_0813E0EA:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813E0F6:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	str r7, [sp, #0x000]
	adds r0, r4, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r4, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	mov r3, r8
	bl sub_813AA5C
	ldr r0, _0813E13C @ =0x0813E141
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813E13C: .4byte sub_813E140
	thumb_func_start sub_813E140
sub_813E140:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x014
	adds r3, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r7, r4, #0x0
	adds r7, #0x58
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0813E1C4
	add r2, sp, #0x010
	adds r0, r3, #0x0
	adds r1, r4, #0x0
	bl sub_8142D10
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E1B8
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrh r0, [r0, #0x08]
	cmp r0, #0x00
	beq _0813E1AA
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x12
	movs r3, #0x0A
	bl sub_8139BB0
	ldr r1, [sp, #0x010]
	ldr r2, _0813E1B0 @ =0x00007FFF
	mov r0, sp
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E1B8
_0813E1AA:
	ldr r0, _0813E1B4 @ =0x0813E20D
	str r0, [r5, #0x00]
	b _0813E1F6
_0813E1B0: .4byte 0x00007FFF
_0813E1B4: .4byte sub_813E20C
_0813E1B8:
	ldrh r1, [r6, #0x1A]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r7, r2
	strh r1, [r0, #0x00]
	b _0813E1C8
_0813E1C4:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0813E1C8:
	adds r0, r4, #0x0
	bl sub_813B4C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813E1F6
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x28]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, _0813E204 @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _0813E208 @ =0x0813E05D
	str r0, [r5, #0x0C]
_0813E1F6:
	add sp, #0x014
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E204: .4byte sub_813B1E8
_0813E208: .4byte sub_813E05C
	thumb_func_start sub_813E20C
sub_813E20C:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x004
	adds r6, r1, #0x0
	mov r8, r2
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r2, r6, r1
	movs r3, #0x00
	strh r0, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r5, r6, r0
	ldr r1, [r5, #0x00]
	ldrh r0, [r2, #0x00]
	adds r0, r0, r4
	adds r0, #0x22
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x12]
	movs r4, #0x07
	negs r4, r4
	adds r0, r4, #0x0
	ands r0, r1
	movs r6, #0x02
	orrs r0, r6
	strb r0, [r2, #0x12]
	ldr r0, [r5, #0x00]
	str r3, [sp, #0x000]
	movs r1, #0x03
	movs r2, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r5, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r5, #0x00]
	ldrb r0, [r1, #0x12]
	ands r4, r0
	orrs r4, r6
	strb r4, [r1, #0x12]
	ldr r0, _0813E2A0 @ =0x08142E29
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E2A0: .4byte sub_8142E28
	thumb_func_start sub_813E2A4
sub_813E2A4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r7, r1, #0x0
	mov r8, r2
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r6, [r0, #0x00]
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r4, r7, r2
	ldr r1, [r4, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	adds r5, r7, r0
	ldrh r0, [r5, #0x00]
	adds r0, r0, r6
	adds r0, #0x22
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	movs r3, #0x00
	strb r0, [r1, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r4, #0x00]
	str r3, [sp, #0x000]
	movs r1, #0x04
	movs r2, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldrh r0, [r5, #0x00]
	adds r0, r0, r6
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, _0813E330 @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _0813E334 @ =0x08142DB1
	str r0, [r1, #0x0C]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813E330: .4byte sub_813B1E8
_0813E334: .4byte sub_8142DB0
	thumb_func_start sub_813E338
sub_813E338:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r1, #0x0
	mov r8, r2
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813E380
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813E382
_0813E380:
	movs r0, #0xFF
_0813E382:
	strb r0, [r4, #0x02]
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r3, r4, r2
	ldr r1, [r3, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x36
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, _0813E404 @ =0x03001038
	ldr r0, _0813E408 @ =0x0819832C
	ldr r1, _0813E40C @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r6, r1, r0
	movs r1, #0xC2
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xC4
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813E410
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0813E414
	.byte 0x00, 0x00
_0813E404: .4byte 0x03001038
_0813E408: .4byte 0x0819832C
_0813E40C: .4byte 0x08198220
_0813E410:
	movs r1, #0x01
	negs r1, r1
_0813E414:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r6
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x3A]
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	ldr r0, _0813E464 @ =0x08142D6D
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E464: .4byte sub_8142D6C
	thumb_func_start sub_813E468
sub_813E468:
	push {r4, r5, r6, lr}
	adds r6, r1, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	movs r3, #0xDA
	lsls r3, r3, #0x01
	adds r0, r6, r3
	ldr r5, [r0, #0x00]
	ldr r0, _0813E4D4 @ =0x0000033E
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	bl sub_8139AA0
	movs r1, #0xBB
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldr r0, [r6, #0x14]
	ldr r1, [r6, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r3, #0xBD
	lsls r3, r3, #0x02
	adds r0, r6, r3
	movs r2, #0x00
	str r2, [r0, #0x00]
	adds r4, #0x23
	ldrb r1, [r4, #0x00]
	adds r3, #0x04
	adds r0, r6, r3
	strh r1, [r0, #0x00]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	strh r2, [r0, #0x00]
	ldrh r0, [r5, #0x0A]
	cmp r0, #0x01
	bne _0813E4E0
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r1, r6, r3
	ldr r0, _0813E4D8 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _0813E4DC @ =0x08142B89
	b _0813E4F2
	.byte 0x00, 0x00
_0813E4D4: .4byte 0x0000033E
_0813E4D8: .4byte sub_813B380
_0813E4DC: .4byte sub_8142B88
_0813E4E0:
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r1, r6, r3
	ldr r0, _0813E4FC @ =0x0813E505
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _0813E500 @ =0x0813E619
_0813E4F2:
	str r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E4FC: .4byte sub_813E504
_0813E500: .4byte sub_813E618
	thumb_func_start sub_813E504
sub_813E504:
	push {r4, r5, r6, r7, lr}
	adds r5, r1, #0x0
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r7, [r1, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r4, r5, r3
	ldr r3, [r4, #0x00]
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl _call_via_r3
	ldr r4, [r4, #0x00]
	ldr r0, _0813E5D8 @ =0x0813F6CD
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5DC @ =0x08142C89
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5E0 @ =0x0813E7CD
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5E4 @ =0x08142CF1
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5E8 @ =0x0813E975
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5EC @ =0x0813EBA9
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5F0 @ =0x0813F791
	cmp r4, r0
	beq _0813E610
	ldr r0, _0813E5F4 @ =0x08142C19
	cmp r4, r0
	beq _0813E610
	adds r0, r7, #0x0
	adds r0, #0x22
	ldrb r4, [r0, #0x00]
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r6, r5, r0
	ldr r1, [r6, #0x00]
	ldr r0, [r5, #0x14]
	subs r3, r1, r0
	ldr r1, _0813E5F8 @ =0x08198504
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r2, r5, r0
	movs r0, #0xFF
	mov r12, r0
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0813E580
	adds r0, #0x3F
_0813E580:
	asrs r0, r0, #0x06
	muls r0, r4
	adds r0, r3, r0
	str r0, [r5, #0x18]
	movs r3, #0xBE
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	bge _0813E5AE
	adds r0, #0x0F
_0813E5AE:
	asrs r0, r0, #0x04
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	mov r1, r12
	ands r0, r1
	str r0, [r2, #0x00]
	ldrh r0, [r7, #0x24]
	ldrh r3, [r7, #0x26]
	lsls r1, r0, #0x0C
	ldr r2, [r6, #0x00]
	ldr r0, [r5, #0x14]
	subs r0, r2, r0
	cmp r0, r1
	ble _0813E5FC
	subs r0, r2, r3
	str r0, [r6, #0x00]
	ldr r4, [r5, #0x14]
	subs r0, r0, r4
	cmp r0, r1
	bgt _0813E610
	b _0813E60C
_0813E5D8: .4byte sub_813F6CC
_0813E5DC: .4byte sub_8142C88
_0813E5E0: .4byte sub_813E7CC
_0813E5E4: .4byte sub_8142CF0
_0813E5E8: .4byte sub_813E974
_0813E5EC: .4byte sub_813EBA8
_0813E5F0: .4byte sub_813F790
_0813E5F4: .4byte sub_8142C18
_0813E5F8: .4byte 0x08198504
_0813E5FC:
	cmp r0, r1
	bge _0813E610
	adds r0, r2, r3
	str r0, [r6, #0x00]
	ldr r4, [r5, #0x14]
	subs r0, r0, r4
	cmp r0, r1
	blt _0813E610
_0813E60C:
	adds r0, r4, r1
	str r0, [r6, #0x00]
_0813E610:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_813E618
sub_813E618:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	mov r8, r0
	adds r6, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r3, r6, r1
	ldr r1, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r4, r6, r0
	ldrb r2, [r4, #0x00]
	movs r1, #0x08
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	movs r5, #0x04
	orrs r0, r5
	strb r0, [r4, #0x00]
	ldr r3, [r3, #0x00]
	ldrb r2, [r3, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r2
	strb r0, [r3, #0x12]
	ldrb r0, [r4, #0x00]
	ands r1, r0
	orrs r1, r5
	strb r1, [r4, #0x00]
	ldr r2, _0813E6B4 @ =0x083A05EC
	ldr r1, _0813E6B8 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	mov r0, r8
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E6BC
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _0813E6C8
	.byte 0x00, 0x00
_0813E6B4: .4byte 0x083A05EC
_0813E6B8: .4byte 0x00000216
_0813E6BC:
	movs r0, #0x82
	lsls r0, r0, #0x02
	add r0, r8
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813E6C8:
	lsls r0, r0, #0x02
	add r0, r8
	ldr r5, [r0, #0x28]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x30]
	str r4, [sp, #0x000]
	adds r0, r7, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	mov r0, r8
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_813AA5C
	ldr r0, _0813E734 @ =0x0813E739
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E734: .4byte sub_813E738
	thumb_func_start sub_813E738
sub_813E738:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r3, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r4
	mov r8, r1
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	bne _0813E784
	adds r0, r3, #0x0
	adds r1, r4, #0x0
	bl sub_813F954
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E780
	ldr r0, _0813E77C @ =0x0813E7CD
	str r0, [r6, #0x00]
	b _0813E7B6
_0813E77C: .4byte sub_813E7CC
_0813E780:
	ldrh r0, [r7, #0x1A]
	b _0813E786
_0813E784:
	subs r0, #0x01
_0813E786:
	strh r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813E7B6
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x28]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r0, _0813E7C4 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _0813E7C8 @ =0x0813E619
	str r0, [r6, #0x0C]
_0813E7B6:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E7C4: .4byte sub_813B1E8
_0813E7C8: .4byte sub_813E618
	thumb_func_start sub_813E7CC
sub_813E7CC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	mov r8, r2
	adds r6, r4, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	adds r0, r5, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E7FA
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	b _0813E806
_0813E7FA:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813E806:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r5, [r0, #0x28]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	subs r2, #0x20
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x34
	ldrb r3, [r0, #0x00]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r2, r1, r0
	ldr r1, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r1, r1, r0
	cmp r1, r2
	ble _0813E842
	lsls r3, r3, #0x0C
	b _0813E848
_0813E842:
	lsls r0, r3, #0x0C
	adds r0, r2, r0
	subs r3, r0, r1
_0813E848:
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x2C]
	str r0, [sp, #0x000]
	add r1, sp, #0x004
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	bl sub_813A44C
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	adds r3, r2, #0x0
	cmp r2, #0x00
	bge _0813E87E
	negs r3, r2
_0813E87E:
	ldr r1, [r5, #0x10]
	ldr r0, [r4, #0x10]
	subs r0, r1, r0
	adds r1, r0, #0x0
	cmp r0, #0x00
	bge _0813E88C
	negs r1, r0
_0813E88C:
	cmp r3, r1
	ble _0813E8B4
	cmp r2, #0x00
	blt _0813E8A4
	adds r2, r4, #0x0
	adds r2, #0x24
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	b _0813E8C6
_0813E8A4:
	adds r2, r4, #0x0
	adds r2, #0x24
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x06
	b _0813E8C6
_0813E8B4:
	cmp r0, #0x00
	blt _0813E8CE
	adds r2, r4, #0x0
	adds r2, #0x24
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
_0813E8C6:
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r3, r2, #0x0
	b _0813E8DE
_0813E8CE:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r2, [r0, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	strb r1, [r0, #0x00]
	adds r3, r0, #0x0
_0813E8DE:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0813E968 @ =0x083A05EC
	ldr r1, _0813E96C @ =0x00000216
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	lsls r0, r0, #0x04
	ldrb r1, [r3, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1D
	adds r0, r0, r1
	adds r0, #0x08
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x28
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	adds r2, #0x10
	adds r1, r6, r2
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	movs r0, #0xC6
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	adds r2, #0x08
	adds r1, r6, r2
	ldr r0, [r4, #0x18]
	str r0, [r1, #0x00]
	ldr r0, _0813E970 @ =0x08142CF1
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813E968: .4byte 0x083A05EC
_0813E96C: .4byte 0x00000216
_0813E970: .4byte sub_8142CF0
	thumb_func_start sub_813E974
sub_813E974:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	str r2, [sp, #0x008]
	movs r0, #0x58
	adds r0, r0, r7
	mov r10, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x00C]
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813E9AA
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _0813E9B6
_0813E9AA:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813E9B6:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r5, [r0, #0x28]
	movs r1, #0xC6
	lsls r1, r1, #0x01
	add r1, r10
	ldr r0, [r7, #0x14]
	str r0, [r1, #0x00]
	movs r1, #0xC8
	lsls r1, r1, #0x01
	add r1, r10
	ldr r0, [r7, #0x18]
	str r0, [r1, #0x00]
	ldr r2, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r2, r2, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	cmp r2, r0
	bgt _0813E9E8
	ldr r0, _0813E9E4 @ =0x0813F791
	b _0813EB90
_0813E9E4: .4byte sub_813F790
_0813E9E8:
	ldr r2, _0813EA14 @ =0x03001038
	ldr r0, _0813EA18 @ =0x0819832C
	ldr r1, _0813EA1C @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r4, r7, #0x0
	adds r4, #0x24
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	mov r9, r4
	cmp r0, #0x01
	beq _0813EA30
	cmp r0, #0x01
	bgt _0813EA20
	cmp r0, #0x00
	beq _0813EA2A
	b _0813EA68
_0813EA14: .4byte 0x03001038
_0813EA18: .4byte 0x0819832C
_0813EA1C: .4byte 0x08198220
_0813EA20:
	cmp r0, #0x02
	beq _0813EA44
	cmp r0, #0x03
	beq _0813EA54
	b _0813EA68
_0813EA2A:
	ldr r1, [r7, #0x10]
	ldr r0, [r5, #0x10]
	b _0813EA58
_0813EA30:
	ldr r1, [r7, #0x0C]
	ldr r0, [r5, #0x0C]
	cmp r1, r0
	blt _0813EA68
	ldr r0, _0813EA40 @ =0x0813F791
	ldr r2, [sp, #0x008]
	str r0, [r2, #0x00]
	b _0813EB94
_0813EA40: .4byte sub_813F790
_0813EA44:
	ldr r1, [r7, #0x10]
	ldr r0, [r5, #0x10]
	cmp r1, r0
	blt _0813EA68
	ldr r0, _0813EA50 @ =0x0813F791
	b _0813EB90
_0813EA50: .4byte sub_813F790
_0813EA54:
	ldr r1, [r7, #0x0C]
	ldr r0, [r5, #0x0C]
_0813EA58:
	cmp r1, r0
	bgt _0813EA68
	ldr r0, _0813EA64 @ =0x0813F791
	ldr r1, [sp, #0x008]
	str r0, [r1, #0x00]
	b _0813EB94
_0813EA64: .4byte sub_813F790
_0813EA68:
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	add r1, r10
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x3C]
	str r0, [sp, #0x010]
	ldr r4, _0813EB28 @ =0x00000242
	adds r0, r5, r4
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x04
	ldr r6, [r5, #0x0C]
	adds r6, r6, r0
	movs r3, #0x91
	lsls r3, r3, #0x02
	mov r8, r3
	adds r0, r5, r3
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x04
	ldr r1, [r5, #0x10]
	adds r1, r1, r0
	str r1, [sp, #0x014]
	mov r1, sp
	movs r0, #0x00
	strb r0, [r1, #0x00]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	ldr r2, [sp, #0x014]
	ldr r3, [sp, #0x010]
	bl sub_813A284
	adds r4, r7, r4
	movs r2, #0x00
	ldsh r0, [r4, r2]
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	strh r0, [r4, #0x00]
	mov r3, r8
	adds r3, r7, r3
	movs r1, #0x00
	ldsh r0, [r3, r1]
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	strh r0, [r3, #0x00]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	movs r0, #0xC6
	lsls r0, r0, #0x01
	add r0, r10
	movs r2, #0xC8
	lsls r2, r2, #0x01
	add r2, r10
	ldr r0, [r0, #0x00]
	ldr r2, [r2, #0x00]
	adds r0, r0, r2
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	ldr r2, [sp, #0x010]
	movs r3, #0x00
	bl sub_813B394
	ldr r0, [r7, #0x0C]
	subs r6, r6, r0
	adds r2, r6, #0x0
	cmp r6, #0x00
	bge _0813EB02
	negs r2, r6
_0813EB02:
	ldr r0, [r7, #0x10]
	ldr r3, [sp, #0x014]
	subs r1, r3, r0
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _0813EB10
	negs r0, r1
_0813EB10:
	cmp r2, r0
	ble _0813EB3E
	cmp r6, #0x00
	blt _0813EB2C
	mov r1, r9
	ldrb r0, [r1, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r0
	movs r0, #0x02
	b _0813EB4E
	.byte 0x00, 0x00
_0813EB28: .4byte 0x00000242
_0813EB2C:
	mov r3, r9
	ldrb r0, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r0
	movs r0, #0x06
	orrs r1, r0
	strb r1, [r3, #0x00]
	b _0813EB62
_0813EB3E:
	cmp r1, #0x00
	blt _0813EB56
	mov r1, r9
	ldrb r0, [r1, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r0
	movs r0, #0x04
_0813EB4E:
	orrs r1, r0
	mov r2, r9
	strb r1, [r2, #0x00]
	b _0813EB62
_0813EB56:
	mov r3, r9
	ldrb r1, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
_0813EB62:
	mov r0, r9
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	ldr r2, [sp, #0x00C]
	adds r0, r0, r2
	adds r0, #0x38
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _0813EBA4 @ =0x0813EBA9
_0813EB90:
	ldr r3, [sp, #0x008]
	str r0, [r3, #0x00]
_0813EB94:
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813EBA4: .4byte sub_813EBA8
	thumb_func_start sub_813EBA8
sub_813EBA8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	mov r9, r0
	adds r7, r1, #0x0
	mov r10, r2
	adds r0, r7, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	lsrs r1, r0, #0x18
	cmp r1, #0x00
	bne _0813EBEC
	movs r2, #0xBD
	lsls r2, r2, #0x02
	adds r0, r7, r2
	str r1, [r0, #0x00]
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, _0813EBE8 @ =0x0813F791
	mov r1, r10
	str r0, [r1, #0x00]
	bl _0813F6AA
_0813EBE8: .4byte sub_813F790
_0813EBEC:
	ldr r2, _0813EC28 @ =0x00000242
	adds r0, r7, r2
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r7, #0x0C]
	adds r0, r0, r1
	str r0, [r7, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r7, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r7, #0x10]
	adds r0, r0, r1
	str r0, [r7, #0x10]
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r4, r0, #0x1D
	cmp r4, #0x02
	bne _0813EC1A
	b _0813EEE8
_0813EC1A:
	cmp r4, #0x02
	bhi _0813EC2C
	cmp r4, #0x00
	beq _0813EC3E
	bl _0813F6AA
	lsls r0, r0, #0x00
_0813EC28:
	lsls r2, r0, #0x09
	lsls r0, r0, #0x00
_0813EC2C:
	cmp r4, #0x04
	bne _0813EC32
	b _0813F120
_0813EC32:
	cmp r4, #0x06
	bne _0813EC3A
	bl _0813F430
_0813EC3A:
	bl _0813F6AA
_0813EC3E:
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r7, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	movs r1, #0x01
	ands r1, r0
	cmp r1, #0x00
	bne _0813EC60
	bl _0813F6AA
_0813EC60:
	ldr r6, _0813ED94 @ =0x03001038
	ldr r4, _0813ED98 @ =0x0819832C
	ldr r0, _0813ED9C @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x0C]
	movs r5, #0x80
	lsls r5, r5, #0x05
	adds r1, r5, #0x0
	bl _call_via_r2
	mov r8, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x10]
	adds r1, r5, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	subs r2, #0x01
	add r0, sp, #0x00C
	str r0, [sp, #0x000]
	add r0, sp, #0x010
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	mov r1, r8
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	adds r6, r0, #0x0
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	cmp r0, #0x81
	bne _0813ECEA
	ldr r0, _0813EDA0 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	cmp r4, r0
	bne _0813ECDC
	movs r0, #0x01
	negs r0, r0
	ldr r3, [sp, #0x00C]
	cmp r3, r0
	bne _0813ECDC
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813ECDC
	ldr r1, [r7, #0x10]
	ldr r0, _0813EDA4 @ =0x000274FF
	cmp r1, r0
	ble _0813ECCE
	bl _0813F6AA
_0813ECCE:
	ldr r1, [r7, #0x0C]
	movs r0, #0xA0
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813ECDC
	bl _0813F6AA
_0813ECDC:
	ldrb r1, [r6, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0813ECEA
	bl _0813F6A0
_0813ECEA:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	cmp r1, #0x83
	bne _0813EDB0
	ldr r2, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	ldr r0, [sp, #0x010]
	str r0, [sp, #0x000]
	mov r0, r9
	adds r1, r7, #0x0
	bl sub_813F9DC
	lsls r0, r0, #0x18
	ldr r3, [sp, #0x00C]
	cmp r0, #0x00
	bne _0813ED12
	bl _0813F6AA
_0813ED12:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	ldr r4, [sp, #0x008]
	cmp r4, r0
	bne _0813ED5C
	cmp r3, r4
	bne _0813ED36
	ldr r1, [sp, #0x010]
	ldr r0, _0813EDA0 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813ED36
	ldr r1, [r7, #0x0C]
	movs r0, #0x80
	lsls r0, r0, #0x08
	cmp r1, r0
	bgt _0813ED36
	bl _0813F6A0
_0813ED36:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813ED5C
	cmp r3, r4
	bne _0813ED5C
	ldr r1, [sp, #0x010]
	ldr r0, _0813EDA0 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813ED5C
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813ED5C
	bl _0813F6A0
_0813ED5C:
	ldr r1, [r7, #0x10]
	ldr r0, _0813EDA8 @ =0x00026BFF
	cmp r1, r0
	ble _0813ED76
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813ED76
	bl _0813F6A0
_0813ED76:
	ldr r1, [r7, #0x0C]
	ldr r0, _0813EDAC @ =0x00019BFF
	cmp r1, r0
	bgt _0813ED80
	b _0813F0F6
_0813ED80:
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0xC0
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813ED92
	bl _0813F6A0
_0813ED92:
	b _0813F0F6
_0813ED94: .4byte 0x03001038
_0813ED98: .4byte 0x0819832C
_0813ED9C: .4byte 0x08198220
_0813EDA0: .4byte 0x7FFFFFFF
_0813EDA4: .4byte 0x000274FF
_0813EDA8: .4byte 0x00026BFF
_0813EDAC: .4byte 0x00019BFF
_0813EDB0:
	ldr r0, _0813EE24 @ =0x00000157
	cmp r1, r0
	beq _0813EDBC
	adds r0, #0x16
	cmp r1, r0
	bne _0813EE30
_0813EDBC:
	ldr r0, _0813EE28 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813EDD8
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813EDD8
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813EDD8
	bl _0813F6AA
_0813EDD8:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813EDFA
	cmp r3, r4
	bne _0813EDFA
	ldr r1, [sp, #0x010]
	ldr r0, _0813EE28 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813EDFA
	ldr r1, [r7, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813EDFA
	bl _0813F6A0
_0813EDFA:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	ldr r0, _0813EE2C @ =0x0000016D
	cmp r1, r0
	beq _0813EE0A
	b _0813F0F6
_0813EE0A:
	cmp r4, #0x00
	bge _0813EE10
	b _0813F0FC
_0813EE10:
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	beq _0813EE1A
	b _0813F0F6
_0813EE1A:
	ldr r0, [sp, #0x010]
	cmp r0, r3
	beq _0813EE22
	b _0813F0F6
_0813EE22:
	b _0813F5DC
_0813EE24: .4byte 0x00000157
_0813EE28: .4byte 0x7FFFFFFF
_0813EE2C: .4byte 0x0000016D
_0813EE30:
	ldr r0, _0813EE90 @ =0x00000165
	cmp r1, r0
	beq _0813EE42
	adds r0, #0x0B
	cmp r1, r0
	beq _0813EE42
	adds r0, #0x01
	cmp r1, r0
	bne _0813EE9E
_0813EE42:
	ldr r0, _0813EE94 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813EE5E
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813EE5E
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813EE5E
	bl _0813F6AA
_0813EE5E:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813EE98
	cmp r3, r4
	bne _0813EE98
	ldr r1, [sp, #0x010]
	ldr r0, _0813EE94 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813EE76
	bl _0813F6A0
_0813EE76:
	cmp r3, r4
	bne _0813EE98
	cmp r1, r0
	bne _0813EE98
	ldr r1, [r7, #0x18]
	movs r0, #0xC0
	lsls r0, r0, #0x06
	cmp r1, r0
	bgt _0813EE8C
	bl _0813F6A0
_0813EE8C:
	b _0813F0F6
	.byte 0x00, 0x00
_0813EE90: .4byte 0x00000165
_0813EE94: .4byte 0x7FFFFFFF
_0813EE98:
	movs r0, #0x80
	lsls r0, r0, #0x07
	b _0813EEC6
_0813EE9E:
	ldr r0, _0813EEE0 @ =0x0000016B
	ldr r4, [sp, #0x008]
	cmp r1, r0
	beq _0813EEA8
	b _0813F0F6
_0813EEA8:
	ldr r0, _0813EEE4 @ =0x7FFFFFFF
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813EEC2
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813EEC2
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813EEC2
	bl _0813F6AA
_0813EEC2:
	movs r0, #0xE0
	lsls r0, r0, #0x08
_0813EEC6:
	cmp r4, r0
	beq _0813EECC
	b _0813F0F6
_0813EECC:
	cmp r3, r4
	beq _0813EED2
	b _0813F0F6
_0813EED2:
	ldr r1, [sp, #0x010]
	ldr r0, _0813EEE4 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813EEDC
	b _0813F6A0
_0813EEDC:
	b _0813F0F6
	.byte 0x00, 0x00
_0813EEE0: .4byte 0x0000016B
_0813EEE4: .4byte 0x7FFFFFFF
_0813EEE8:
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r7, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	ands r4, r0
	cmp r4, #0x00
	bne _0813EF06
	b _0813F6AA
_0813EF06:
	ldr r0, _0813EFC8 @ =0x03001038
	mov r8, r0
	ldr r4, _0813EFCC @ =0x0819832C
	ldr r0, _0813EFD0 @ =0x08198220
	subs r4, r4, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x0C]
	movs r6, #0x80
	lsls r6, r6, #0x05
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r5, r0, #0x0
	adds r5, #0x01
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x10]
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	add r0, sp, #0x00C
	str r0, [sp, #0x000]
	add r0, sp, #0x010
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	adds r6, r0, #0x0
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r2, [r0, #0x00]
	cmp r2, #0x7A
	bne _0813EF60
	ldr r1, [r7, #0x0C]
	ldr r0, _0813EFD4 @ =0x0002C3FF
	cmp r1, r0
	ble _0813EF60
	b _0813F6AA
_0813EF60:
	cmp r2, #0x81
	bne _0813EF9E
	ldr r1, [sp, #0x008]
	ldr r0, _0813EFD8 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813EF92
	movs r0, #0x01
	negs r0, r0
	ldr r3, [sp, #0x00C]
	cmp r3, r0
	bne _0813EF92
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813EF92
	ldr r1, [r7, #0x10]
	ldr r0, _0813EFDC @ =0x000274FF
	cmp r1, r0
	ble _0813EF86
	b _0813F6AA
_0813EF86:
	ldr r1, [r7, #0x0C]
	movs r0, #0xA0
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813EF92
	b _0813F6AA
_0813EF92:
	ldrb r1, [r6, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0813EF9E
	b _0813F6A0
_0813EF9E:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	cmp r1, #0x83
	bne _0813EFE4
	ldr r1, [r7, #0x0C]
	ldr r0, _0813EFE0 @ =0x00019BFF
	cmp r1, r0
	bgt _0813EFB4
	b _0813F0F4
_0813EFB4:
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0xC0
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813EFC4
	b _0813F6A0
_0813EFC4:
	b _0813F0F4
	.byte 0x00, 0x00
_0813EFC8: .4byte 0x03001038
_0813EFCC: .4byte 0x0819832C
_0813EFD0: .4byte 0x08198220
_0813EFD4: .4byte 0x0002C3FF
_0813EFD8: .4byte 0x7FFFFFFF
_0813EFDC: .4byte 0x000274FF
_0813EFE0: .4byte 0x00019BFF
_0813EFE4:
	ldr r0, _0813F04C @ =0x00000157
	cmp r1, r0
	beq _0813EFF0
	adds r0, #0x16
	cmp r1, r0
	bne _0813F058
_0813EFF0:
	ldr r0, _0813F050 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F00A
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F00A
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F00A
	b _0813F6AA
_0813F00A:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813F02A
	cmp r3, r4
	bne _0813F02A
	ldr r1, [sp, #0x010]
	ldr r0, _0813F050 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F02A
	ldr r1, [r7, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813F02A
	b _0813F6A0
_0813F02A:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	ldr r0, _0813F054 @ =0x0000016D
	cmp r1, r0
	bne _0813F0F4
	cmp r4, #0x00
	blt _0813F0FC
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F0F4
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F0F4
	b _0813F5DC
_0813F04C: .4byte 0x00000157
_0813F050: .4byte 0x7FFFFFFF
_0813F054: .4byte 0x0000016D
_0813F058:
	ldr r0, _0813F0B0 @ =0x00000165
	cmp r1, r0
	beq _0813F06A
	adds r0, #0x0B
	cmp r1, r0
	beq _0813F06A
	adds r0, #0x01
	cmp r1, r0
	bne _0813F0BE
_0813F06A:
	ldr r0, _0813F0B4 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F084
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F084
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F084
	b _0813F6AA
_0813F084:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813F0B8
	cmp r3, r4
	bne _0813F0B8
	ldr r1, [sp, #0x010]
	ldr r0, _0813F0B4 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F09A
	b _0813F6A0
_0813F09A:
	cmp r3, r4
	bne _0813F0B8
	cmp r1, r0
	bne _0813F0B8
	ldr r1, [r7, #0x18]
	movs r0, #0xC0
	lsls r0, r0, #0x06
	cmp r1, r0
	bgt _0813F0AE
	b _0813F6A0
_0813F0AE:
	b _0813F0F4
_0813F0B0: .4byte 0x00000165
_0813F0B4: .4byte 0x7FFFFFFF
_0813F0B8:
	movs r0, #0x80
	lsls r0, r0, #0x07
	b _0813F0E2
_0813F0BE:
	ldr r0, _0813F118 @ =0x0000016B
	cmp r1, r0
	bne _0813F0F4
	ldr r0, _0813F11C @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F0DE
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F0DE
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F0DE
	b _0813F6AA
_0813F0DE:
	movs r0, #0xE0
	lsls r0, r0, #0x08
_0813F0E2:
	cmp r4, r0
	bne _0813F0F4
	cmp r3, r4
	bne _0813F0F4
	ldr r1, [sp, #0x010]
	ldr r0, _0813F11C @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F0F4
	b _0813F6A0
_0813F0F4:
	ldr r4, [sp, #0x008]
_0813F0F6:
	ldr r3, [sp, #0x00C]
	cmp r4, #0x00
	beq _0813F106
_0813F0FC:
	cmp r3, #0x00
	bne _0813F10C
	cmp r4, #0x00
	beq _0813F106
	b _0813F6A0
_0813F106:
	cmp r3, #0x00
	beq _0813F10C
	b _0813F6A0
_0813F10C:
	ldr r1, [sp, #0x010]
	ldr r0, _0813F11C @ =0x7FFFFFFF
	cmp r1, r0
	beq _0813F116
	b _0813F6A0
_0813F116:
	b _0813F6AA
_0813F118: .4byte 0x0000016B
_0813F11C: .4byte 0x7FFFFFFF
_0813F120:
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r7, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	ands r4, r0
	cmp r4, #0x00
	bne _0813F13E
	b _0813F6AA
_0813F13E:
	ldr r6, _0813F21C @ =0x03001038
	ldr r4, _0813F220 @ =0x0819832C
	ldr r0, _0813F224 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x0C]
	movs r5, #0x80
	lsls r5, r5, #0x05
	adds r1, r5, #0x0
	bl _call_via_r2
	mov r8, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x10]
	adds r1, r5, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	adds r2, #0x01
	add r5, sp, #0x00C
	str r5, [sp, #0x000]
	add r4, sp, #0x010
	str r4, [sp, #0x004]
	adds r0, r7, #0x0
	mov r1, r8
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	adds r6, r0, #0x0
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	cmp r0, #0x81
	bne _0813F1C2
	ldr r1, [sp, #0x008]
	ldr r0, _0813F228 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F1B6
	movs r0, #0x01
	negs r0, r0
	ldr r3, [sp, #0x00C]
	cmp r3, r0
	bne _0813F1B6
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F1B6
	ldr r1, [r7, #0x10]
	ldr r0, _0813F22C @ =0x000274FF
	cmp r1, r0
	ble _0813F1AA
	b _0813F6AA
_0813F1AA:
	ldr r1, [r7, #0x0C]
	movs r0, #0xA0
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813F1B6
	b _0813F6AA
_0813F1B6:
	ldrb r1, [r6, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0813F1C2
	b _0813F6A0
_0813F1C2:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	cmp r1, #0x83
	bne _0813F238
	ldr r2, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	ldr r0, [sp, #0x010]
	str r0, [sp, #0x000]
	mov r0, r9
	adds r1, r7, #0x0
	bl sub_813F9DC
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813F1E6
	b _0813F6AA
_0813F1E6:
	ldr r1, [r7, #0x10]
	ldr r0, _0813F230 @ =0x00026BFF
	cmp r1, r0
	ble _0813F1FE
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813F1FE
	b _0813F6A0
_0813F1FE:
	ldr r1, [r7, #0x0C]
	ldr r0, _0813F234 @ =0x00019BFF
	cmp r1, r0
	bgt _0813F208
	b _0813F348
_0813F208:
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0xC0
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0813F218
	b _0813F6A0
_0813F218:
	b _0813F348
	.byte 0x00, 0x00
_0813F21C: .4byte 0x03001038
_0813F220: .4byte 0x0819832C
_0813F224: .4byte 0x08198220
_0813F228: .4byte 0x7FFFFFFF
_0813F22C: .4byte 0x000274FF
_0813F230: .4byte 0x00026BFF
_0813F234: .4byte 0x00019BFF
_0813F238:
	ldr r0, _0813F2A0 @ =0x00000157
	cmp r1, r0
	beq _0813F244
	adds r0, #0x16
	cmp r1, r0
	bne _0813F2AC
_0813F244:
	ldr r0, _0813F2A4 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F25E
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F25E
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F25E
	b _0813F6AA
_0813F25E:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813F27E
	cmp r3, r4
	bne _0813F27E
	ldr r1, [sp, #0x010]
	ldr r0, _0813F2A4 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F27E
	ldr r1, [r7, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x04
	cmp r1, r0
	bgt _0813F27E
	b _0813F6A0
_0813F27E:
	movs r0, #0x92
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x00]
	ldr r0, _0813F2A8 @ =0x0000016D
	cmp r1, r0
	bne _0813F348
	cmp r4, #0x00
	blt _0813F350
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F348
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F348
	b _0813F5DC
_0813F2A0: .4byte 0x00000157
_0813F2A4: .4byte 0x7FFFFFFF
_0813F2A8: .4byte 0x0000016D
_0813F2AC:
	ldr r0, _0813F304 @ =0x00000165
	cmp r1, r0
	beq _0813F2BE
	adds r0, #0x0B
	cmp r1, r0
	beq _0813F2BE
	adds r0, #0x01
	cmp r1, r0
	bne _0813F312
_0813F2BE:
	ldr r0, _0813F308 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F2D8
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F2D8
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F2D8
	b _0813F6AA
_0813F2D8:
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r4, r0
	bne _0813F30C
	cmp r3, r4
	bne _0813F30C
	ldr r1, [sp, #0x010]
	ldr r0, _0813F308 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F2EE
	b _0813F6A0
_0813F2EE:
	cmp r3, r4
	bne _0813F30C
	cmp r1, r0
	bne _0813F30C
	ldr r1, [r7, #0x18]
	movs r0, #0xC0
	lsls r0, r0, #0x06
	cmp r1, r0
	bgt _0813F302
	b _0813F6A0
_0813F302:
	b _0813F348
_0813F304: .4byte 0x00000165
_0813F308: .4byte 0x7FFFFFFF
_0813F30C:
	movs r0, #0x80
	lsls r0, r0, #0x07
	b _0813F336
_0813F312:
	ldr r0, _0813F41C @ =0x0000016B
	cmp r1, r0
	bne _0813F348
	ldr r0, _0813F420 @ =0x7FFFFFFF
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, r0
	bne _0813F332
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813F332
	ldr r0, [sp, #0x010]
	cmp r0, r3
	bne _0813F332
	b _0813F6AA
_0813F332:
	movs r0, #0xE0
	lsls r0, r0, #0x08
_0813F336:
	cmp r4, r0
	bne _0813F348
	cmp r3, r4
	bne _0813F348
	ldr r1, [sp, #0x010]
	ldr r0, _0813F420 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F348
	b _0813F6A0
_0813F348:
	ldr r4, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r4, #0x00
	beq _0813F358
_0813F350:
	cmp r3, #0x00
	bne _0813F35C
	cmp r4, #0x00
	bne _0813F366
_0813F358:
	cmp r3, #0x00
	bne _0813F366
_0813F35C:
	ldr r1, [sp, #0x010]
	ldr r0, _0813F420 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F366
	b _0813F6AA
_0813F366:
	ldr r0, _0813F424 @ =0x03001038
	mov r8, r0
	ldr r4, _0813F428 @ =0x0819832C
	ldr r0, _0813F42C @ =0x08198220
	subs r4, r4, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x0C]
	movs r6, #0x80
	lsls r6, r6, #0x05
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r5, r0, #0x0
	subs r5, #0x01
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x10]
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	adds r2, #0x01
	add r1, sp, #0x00C
	str r1, [sp, #0x000]
	add r0, sp, #0x010
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	ldr r1, [sp, #0x008]
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r1, r0
	bne _0813F3C4
	ldr r0, [sp, #0x00C]
	cmp r0, r1
	bne _0813F3C4
	ldr r1, [sp, #0x010]
	ldr r0, _0813F420 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813F3C4
	b _0813F6AA
_0813F3C4:
	ldr r1, _0813F424 @ =0x03001038
	mov r8, r1
	ldr r4, _0813F428 @ =0x0819832C
	ldr r0, _0813F42C @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x0C]
	movs r6, #0x80
	lsls r6, r6, #0x05
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r5, r0, #0x0
	adds r5, #0x01
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x10]
	adds r1, r6, #0x0
	bl _call_via_r2
	adds r2, r0, #0x0
	adds r2, #0x01
	add r1, sp, #0x00C
	str r1, [sp, #0x000]
	add r0, sp, #0x010
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	ldr r1, [sp, #0x008]
	movs r0, #0xE0
	lsls r0, r0, #0x08
	cmp r1, r0
	beq _0813F412
	b _0813F6A0
_0813F412:
	ldr r0, [sp, #0x00C]
	cmp r0, r1
	beq _0813F41A
	b _0813F6A0
_0813F41A:
	b _0813F698
_0813F41C: .4byte 0x0000016B
_0813F420: .4byte 0x7FFFFFFF
_0813F424: .4byte 0x03001038
_0813F428: .4byte 0x0819832C
_0813F42C: .4byte 0x08198220
_0813F430:
	.byte 0xCE, 0x21, 0x89, 0x00, 0x78, 0x18, 0x01, 0x68, 0x68, 0x31, 0x00, 0x22, 0x88, 0x5E, 0x38, 0x18
	.byte 0x49, 0x68, 0x9B, 0xF0, 0x13, 0xFB, 0x08, 0x21, 0x01, 0x40, 0x00, 0x29, 0x00, 0xD1, 0x2C, 0xE1
	.byte 0x42, 0x48, 0x80, 0x46, 0x42, 0x4C, 0x43, 0x48, 0x24, 0x1A, 0x41, 0x46, 0x0A, 0x68, 0x12, 0x19
	.byte 0xF8, 0x68, 0x80, 0x26, 0x76, 0x01, 0x31, 0x1C, 0x9B, 0xF0, 0x02, 0xFB, 0x05, 0x1C, 0x01, 0x3D
	.byte 0x40, 0x46, 0x02, 0x68, 0x12, 0x19, 0x38, 0x69, 0x31, 0x1C, 0x9B, 0xF0, 0xF9, 0xFA, 0x02, 0x1C
	.byte 0x03, 0xA8, 0x00, 0x90, 0x04, 0xA8, 0x01, 0x90, 0x38, 0x1C, 0x29, 0x1C, 0x02, 0xAB, 0x06, 0xF7
	.byte 0xAB, 0xF9, 0x06, 0x1C, 0x92, 0x20, 0x40, 0x00, 0x48, 0x44, 0x00, 0x88, 0x81, 0x28, 0x1C, 0xD1
	.byte 0x31, 0x48, 0x02, 0x9C, 0x84, 0x42, 0x12, 0xD1, 0x01, 0x20, 0x40, 0x42, 0x03, 0x9B, 0x83, 0x42
	.byte 0x0D, 0xD1, 0x04, 0x98, 0x98, 0x42, 0x0A, 0xD1, 0x39, 0x69, 0x2C, 0x48, 0x81, 0x42, 0x00, 0xDD
	.byte 0xF3, 0xE0, 0xF9, 0x68, 0xA0, 0x20, 0x00, 0x01, 0x81, 0x42, 0x00, 0xDC, 0xED, 0xE0, 0x31, 0x78
	.byte 0x80, 0x20, 0x08, 0x40, 0x00, 0x28, 0x00, 0xD0, 0xE2, 0xE0, 0x92, 0x20, 0x40, 0x00, 0x48, 0x44
	.byte 0x01, 0x88, 0x83, 0x29, 0x48, 0xD1, 0x02, 0x9A, 0x03, 0x9B, 0x04, 0x98, 0x00, 0x90, 0x48, 0x46
	.byte 0x39, 0x1C, 0x00, 0xF0, 0x73, 0xFA, 0x00, 0x06, 0x03, 0x9B, 0x00, 0x28, 0x00, 0xD1, 0xD4, 0xE0
	.byte 0xE0, 0x20, 0x00, 0x02, 0x02, 0x9C, 0x84, 0x42, 0x00, 0xD0, 0xBD, 0xE0, 0xA3, 0x42, 0x00, 0xD0
	.byte 0xBA, 0xE0, 0x04, 0x99, 0x14, 0x48, 0x81, 0x42, 0x00, 0xD0, 0xB5, 0xE0, 0xFA, 0x68, 0xA0, 0x20
	.byte 0xC0, 0x01, 0x82, 0x42, 0x00, 0xDC, 0xBB, 0xE0, 0x39, 0x69, 0x11, 0x48, 0x81, 0x42, 0x07, 0xDD
	.byte 0x78, 0x69, 0xB9, 0x69, 0x40, 0x18, 0x80, 0x21, 0x89, 0x01, 0x88, 0x42, 0x00, 0xDC, 0xAF, 0xE0
	.byte 0x0C, 0x48, 0x82, 0x42, 0x00, 0xDC, 0x9F, 0xE0, 0x78, 0x69, 0xB9, 0x69, 0x40, 0x18, 0xC0, 0x21
	.byte 0x89, 0x01, 0x88, 0x42, 0x00, 0xDC, 0xA3, 0xE0, 0x96, 0xE0, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03
	.byte 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0xFF, 0xFF, 0xFF, 0x7F, 0xFF, 0x74, 0x02, 0x00
	.byte 0xFF, 0x6B, 0x02, 0x00, 0xFF, 0x9B, 0x01, 0x00, 0x1B, 0x48, 0x81, 0x42, 0x02, 0xD0, 0x16, 0x30
	.byte 0x81, 0x42, 0x37, 0xD1, 0x19, 0x48, 0x02, 0x9C, 0x03, 0x9B, 0x84, 0x42, 0x07, 0xD1, 0x01, 0x20
	.byte 0x40, 0x42, 0x83, 0x42, 0x03, 0xD1, 0x04, 0x98, 0x98, 0x42, 0x00, 0xD1, 0x85, 0xE0, 0xE0, 0x20
	.byte 0x00, 0x02, 0x84, 0x42, 0x0A, 0xD1, 0xA3, 0x42, 0x08, 0xD1, 0x04, 0x99, 0x0F, 0x48, 0x81, 0x42
	.byte 0x04, 0xD1, 0xB9, 0x69, 0x80, 0x20, 0x00, 0x01, 0x81, 0x42, 0x71, 0xDD, 0x92, 0x20, 0x40, 0x00
	.byte 0x48, 0x44, 0x01, 0x88, 0x0A, 0x48, 0x81, 0x42, 0x5E, 0xD1, 0x00, 0x2C, 0x5E, 0xDB, 0x01, 0x20
	.byte 0x40, 0x42, 0x83, 0x42, 0x58, 0xD1, 0x04, 0x98, 0x98, 0x42, 0x55, 0xD1
_0813F5DC:
	ldr r1, [r7, #0x18]
	movs r0, #0xC0
	lsls r0, r0, #0x04
	cmp r1, r0
	ble _0813F6A0
	b _0813F6AA
	.byte 0x57, 0x01, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0x7F, 0x6D, 0x01, 0x00, 0x00, 0x14, 0x48, 0x81, 0x42
	.byte 0x05, 0xD0, 0x0B, 0x30, 0x81, 0x42, 0x02, 0xD0, 0x01, 0x30, 0x81, 0x42, 0x27, 0xD1, 0x11, 0x48
	.byte 0x02, 0x9C, 0x03, 0x9B, 0x84, 0x42, 0x06, 0xD1, 0x01, 0x20, 0x40, 0x42, 0x83, 0x42, 0x02, 0xD1
	.byte 0x04, 0x98, 0x98, 0x42, 0x45, 0xD0, 0xE0, 0x20, 0x00, 0x02, 0x84, 0x42, 0x14, 0xD1, 0xA3, 0x42
	.byte 0x12, 0xD1, 0x04, 0x99, 0x07, 0x48, 0x81, 0x42, 0x36, 0xD0, 0xA3, 0x42, 0x0C, 0xD1, 0x81, 0x42
	.byte 0x0A, 0xD1, 0xB9, 0x69, 0xC0, 0x20, 0x80, 0x01, 0x81, 0x42, 0x2D, 0xDD, 0x20, 0xE0, 0x00, 0x00
	.byte 0x65, 0x01, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0x7F, 0x80, 0x20, 0xC0, 0x01, 0x10, 0xE0, 0x19, 0x48
	.byte 0x02, 0x9C, 0x03, 0x9B, 0x81, 0x42, 0x13, 0xD1, 0x17, 0x48, 0x84, 0x42, 0x06, 0xD1, 0x01, 0x20
	.byte 0x40, 0x42, 0x83, 0x42, 0x02, 0xD1, 0x04, 0x98, 0x98, 0x42, 0x1A, 0xD0, 0xE0, 0x20, 0x00, 0x02
	.byte 0x84, 0x42, 0x05, 0xD1, 0xA3, 0x42, 0x03, 0xD1, 0x04, 0x99, 0x0F, 0x48, 0x81, 0x42, 0x0B, 0xD0
	.byte 0x00, 0x2C, 0x03, 0xD0, 0x00, 0x2B, 0x03, 0xD1, 0x00, 0x2C, 0x05, 0xD1, 0x00, 0x2B, 0x03, 0xD1
_0813F698:
	ldr r1, [sp, #0x010]
	ldr r0, _0813F6C0 @ =0x7FFFFFFF
	cmp r1, r0
	beq _0813F6AA
_0813F6A0:
	ldr r0, _0813F6C4 @ =0x0813F6CD
	mov r1, r10
	str r0, [r1, #0x00]
	ldr r0, _0813F6C8 @ =0x0813F791
	str r0, [r1, #0x04]
_0813F6AA:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00, 0x6B, 0x01, 0x00, 0x00
_0813F6C0: .4byte 0x7FFFFFFF
_0813F6C4: .4byte sub_813F6CC
_0813F6C8: .4byte sub_813F790
	thumb_func_start sub_813F6CC
sub_813F6CC:
	push {r4, r5, r6, r7, lr}
	adds r7, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0xD8
	lsls r0, r0, #0x01
	adds r4, r7, r0
	ldr r5, [r4, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0813F780 @ =0x083A05EC
	ldr r1, _0813F784 @ =0x00000216
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x04
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r0, _0813F788 @ =0x0000033E
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r5
	adds r0, #0x44
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	adds r0, r0, r1
	adds r0, #0x48
	ldrb r0, [r0, #0x00]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	adds r0, #0x4C
	ldrh r1, [r0, #0x00]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r7, r2
	strh r1, [r0, #0x00]
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r1, r7, r0
	ldr r0, [r4, #0x00]
	adds r0, #0x54
	ldrb r0, [r0, #0x00]
	str r0, [r1, #0x00]
	ldr r0, _0813F78C @ =0x08142C89
	str r0, [r6, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813F780: .4byte 0x083A05EC
_0813F784: .4byte 0x00000216
_0813F788: .4byte 0x0000033E
_0813F78C: .4byte sub_8142C88
	thumb_func_start sub_813F790
sub_813F790:
	push {r4, r5, r6, lr}
	add sp, #-0x014
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	ldr r1, [r5, #0x0C]
	cmp r1, #0x00
	bge _0813F7A2
	ldr r0, _0813F84C @ =0x00000FFF
	adds r1, r1, r0
_0813F7A2:
	asrs r1, r1, #0x0C
	ldr r2, [r5, #0x10]
	cmp r2, #0x00
	bge _0813F7AE
	ldr r4, _0813F84C @ =0x00000FFF
	adds r2, r2, r4
_0813F7AE:
	asrs r2, r2, #0x0C
	add r0, sp, #0x00C
	str r0, [sp, #0x000]
	add r0, sp, #0x010
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	add r3, sp, #0x008
	bl sub_80457E8__11FieldObjectiiPiN23
	ldr r1, [sp, #0x010]
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	beq _0813F7CC
	str r1, [sp, #0x008]
_0813F7CC:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	adds r0, #0x58
	ldrh r0, [r0, #0x00]
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	ldr r3, [sp, #0x008]
	movs r4, #0xC0
	lsls r4, r4, #0x06
	adds r3, r3, r4
	str r0, [sp, #0x000]
	add r4, sp, #0x004
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A44C
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0813F850 @ =0x083A05EC
	ldr r1, _0813F854 @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r0, _0813F858 @ =0x08142C19
	str r0, [r6, #0x00]
	add sp, #0x014
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813F84C: .4byte 0x00000FFF
_0813F850: .4byte 0x083A05EC
_0813F854: .4byte 0x00000216
_0813F858: .4byte sub_8142C18
	thumb_func_start sub_813F85C
sub_813F85C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r5, r1, #0x0
	mov r8, r2
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r7, [r0, #0x00]
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813F8A4
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0813F8A6
_0813F8A4:
	movs r0, #0xFF
_0813F8A6:
	movs r4, #0x00
	strb r0, [r5, #0x02]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	adds r0, #0x64
	ldrh r3, [r0, #0x00]
	movs r1, #0xC2
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	adds r2, #0x30
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	mov r0, sp
	strb r4, [r0, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0813F948 @ =0x083A05EC
	ldr r1, _0813F94C @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x60
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _0813F950 @ =0x08142BCD
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813F948: .4byte 0x083A05EC
_0813F94C: .4byte 0x00000216
_0813F950: .4byte sub_8142BCC
	thumb_func_start sub_813F954
sub_813F954:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813F9C6
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrh r0, [r0, #0x08]
	cmp r0, #0x00
	beq _0813F99E
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x12
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0813F9CC @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813F9C6
_0813F99E:
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813F9D0
_0813F9C6:
	movs r0, #0x00
	b _0813F9D2
	.byte 0x00, 0x00
_0813F9CC: .4byte 0x00007FFF
_0813F9D0:
	movs r0, #0x01
_0813F9D2:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_813F9DC
sub_813F9DC:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r1, [sp, #0x008]
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, #0x02
	beq _0813FA04
	cmp r0, #0x02
	bhi _0813F9FA
	cmp r0, #0x00
	beq _0813FA2E
	b _0813FA5A
_0813F9FA:
	cmp r0, #0x04
	beq _0813FA2E
	cmp r0, #0x06
	beq _0813FA1C
	b _0813FA5A
_0813FA04:
	cmp r2, #0x00
	bne _0813FA5A
	cmp r3, #0x00
	bne _0813FA5A
	ldr r0, _0813FA18 @ =0x7FFFFFFF
	cmp r1, r0
	bne _0813FA5A
_0813FA12:
	movs r0, #0x00
	b _0813FA5C
	.byte 0x00, 0x00
_0813FA18: .4byte 0x7FFFFFFF
_0813FA1C:
	ldr r0, _0813FA64 @ =0x7FFFFFFF
	cmp r2, r0
	bne _0813FA2E
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813FA2E
	cmp r1, r3
	beq _0813FA12
_0813FA2E:
	cmp r2, #0x00
	bne _0813FA3C
	cmp r3, #0x00
	bne _0813FA3C
	ldr r0, _0813FA64 @ =0x7FFFFFFF
	cmp r1, r0
	beq _0813FA12
_0813FA3C:
	movs r0, #0x80
	lsls r0, r0, #0x06
	cmp r2, r0
	bne _0813FA5A
	movs r0, #0x01
	negs r0, r0
	cmp r3, r0
	bne _0813FA5A
	cmp r1, r3
	bne _0813FA5A
	ldr r1, [r4, #0x0C]
	movs r0, #0xA0
	lsls r0, r0, #0x07
	cmp r1, r0
	ble _0813FA12
_0813FA5A:
	movs r0, #0x01
_0813FA5C:
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0813FA64: .4byte 0x7FFFFFFF
	thumb_func_start sub_813FA68
sub_813FA68:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813FA8E
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _0813FA9A
_0813FA8E:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813FA9A:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	ldr r2, _0813FAD8 @ =0x03001038
	ldr r0, _0813FADC @ =0x0819832C
	ldr r1, _0813FAE0 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0813FAE4
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0813FAE8
_0813FAD8: .4byte 0x03001038
_0813FADC: .4byte 0x0819832C
_0813FAE0: .4byte 0x08198220
_0813FAE4:
	movs r1, #0x01
	negs r1, r1
_0813FAE8:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	adds r1, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xB5
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	ldrh r0, [r6, #0x24]
	lsls r0, r0, #0x0C
	adds r1, r1, r0
	str r1, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0813FB40 @ =0x08142B4D
	str r0, [r7, #0x00]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813FB40: .4byte sub_8142B4C
	thumb_func_start sub_813FB44
sub_813FB44:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r1, _0813FB98 @ =0x0000033E
	adds r3, r4, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x11
	negs r1, r1
	ands r1, r2
	strb r1, [r3, #0x00]
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r2, [r1, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x54
	ldrb r1, [r1, #0x00]
	ldrb r2, [r2, #0x0A]
	lsls r2, r2, #0x18
	asrs r2, r2, #0x18
	lsls r2, r2, #0x02
	lsls r1, r1, #0x02
	adds r1, r1, r0
	adds r2, r2, r1
	ldr r0, [r2, #0x28]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _0813FB9C
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	b _0813FBD2
	.byte 0x00, 0x00
_0813FB98: .4byte 0x0000033E
_0813FB9C:
	ldr r0, _0813FBD8 @ =0x0000020F
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r1, _0813FBDC @ =0x0000020D
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, _0813FBE0 @ =0x08142A6D
	str r0, [r1, #0x00]
	movs r0, #0xD2
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0813FBE4 @ =0x0813FBE9
	str r0, [r1, #0x00]
_0813FBD2:
	pop {r4}
	pop {r0}
	bx r0
_0813FBD8: .4byte 0x0000020F
_0813FBDC: .4byte 0x0000020D
_0813FBE0: .4byte nullsub_8
_0813FBE4: .4byte sub_813FBE8
	thumb_func_start sub_813FBE8
sub_813FBE8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x030
	mov r10, r0
	adds r5, r1, #0x0
	str r2, [sp, #0x02C]
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r9, r0
	ldr r2, _0813FD04 @ =0x00000242
	adds r0, r5, r2
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x0C]
	adds r0, r0, r1
	mov r8, r0
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x10]
	adds r7, r0, r1
	ldr r1, _0813FD08 @ =0x000002DE
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0813FCD2
	movs r6, #0x00
	mov r2, r9
	ldrb r2, [r2, #0x0B]
	cmp r6, r2
	bcs _0813FCD2
	add r4, sp, #0x010
_0813FC36:
	lsls r3, r6, #0x13
	movs r0, #0xC0
	lsls r0, r0, #0x0C
	adds r3, r3, r0
	lsrs r3, r3, #0x10
	add r0, sp, #0x010
	adds r1, r5, #0x0
	movs r2, #0x22
	bl sub_8139BB0
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	ldr r1, [r5, #0x0C]
	cmp r1, r0
	blt _0813FC76
	movs r2, #0x02
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r1, r0
	bgt _0813FC76
	movs r1, #0x06
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	ldr r1, [r5, #0x10]
	cmp r1, r0
	blt _0813FC76
	movs r2, #0x04
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r1, r0
	ble _0813FCC4
_0813FC76:
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r8, r0
	blt _0813FCC4
	movs r2, #0x02
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r8, r0
	bgt _0813FCC4
	movs r1, #0x06
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r7, r0
	blt _0813FCC4
	movs r2, #0x04
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r7, r0
	bgt _0813FCC4
	ldr r1, _0813FD04 @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x0C]
	subs r0, r0, r1
	str r0, [r5, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x10]
	subs r0, r0, r1
	str r0, [r5, #0x10]
	ldr r0, _0813FD08 @ =0x000002DE
	adds r1, r5, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
_0813FCC4:
	adds r0, r6, #0x1
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	mov r1, r9
	ldrb r1, [r1, #0x0B]
	cmp r6, r1
	bcc _0813FC36
_0813FCD2:
	ldr r2, _0813FD0C @ =0x03001038
	ldr r0, _0813FD10 @ =0x0819832C
	ldr r1, _0813FD14 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r1, _0813FD18 @ =0x00000272
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	ldr r2, _0813FD04 @ =0x00000242
	adds r0, r5, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bgt _0813FD1C
	movs r3, #0x00
	cmp r0, #0x00
	bge _0813FD1E
	negs r3, r1
	b _0813FD1E
	.byte 0x00, 0x00
_0813FD04: .4byte 0x00000242
_0813FD08: .4byte 0x000002DE
_0813FD0C: .4byte 0x03001038
_0813FD10: .4byte 0x0819832C
_0813FD14: .4byte 0x08198220
_0813FD18: .4byte 0x00000272
_0813FD1C:
	adds r3, r1, #0x0
_0813FD1E:
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bgt _0813FD36
	adds r1, #0x32
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	negs r2, r0
	b _0813FD38
_0813FD36:
	movs r2, #0x00
_0813FD38:
	ldr r0, _0813FDE8 @ =0x00000242
	adds r6, r5, r0
	movs r0, #0x00
	ldsh r1, [r6, r0]
	ldr r0, [r5, #0x0C]
	adds r0, r0, r1
	adds r0, r0, r3
	mov r8, r0
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r4, r5, r1
	movs r0, #0x00
	ldsh r1, [r4, r0]
	ldr r0, [r5, #0x10]
	adds r0, r0, r1
	adds r7, r0, r2
	ldrh r0, [r6, #0x00]
	ldrh r1, [r4, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0813FD98
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	add r3, sp, #0x020
	add r1, sp, #0x024
	str r1, [sp, #0x000]
	add r1, sp, #0x028
	str r1, [sp, #0x004]
	add r2, sp, #0x008
	movs r1, #0x00
	strb r1, [r2, #0x00]
	add r2, sp, #0x00C
	movs r1, #0x01
	strb r1, [r2, #0x00]
	mov r1, r8
	adds r2, r7, #0x0
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0813FD98
	movs r0, #0x00
	strh r0, [r6, #0x00]
	strh r0, [r4, #0x00]
_0813FD98:
	adds r0, r5, #0x0
	bl sub_813B650
	adds r0, r5, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813FDD8
	ldr r0, _0813FDEC @ =0x0000020D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0813FDF0 @ =0x0000020E
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x00
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	mov r0, r10
	adds r1, r5, #0x0
	ldr r2, [sp, #0x02C]
	bl sub_813FDF4
_0813FDD8:
	add sp, #0x030
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813FDE8: .4byte 0x00000242
_0813FDEC: .4byte 0x0000020D
_0813FDF0: .4byte 0x0000020E
	thumb_func_start sub_813FDF4
sub_813FDF4:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x024
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	ldr r1, [r5, #0x0C]
	cmp r1, #0x00
	bge _0813FE14
	ldr r0, _0813FE4C @ =0x00000FFF
	adds r1, r1, r0
_0813FE14:
	asrs r1, r1, #0x0C
	ldr r2, [r5, #0x10]
	cmp r2, #0x00
	bge _0813FE20
	ldr r0, _0813FE4C @ =0x00000FFF
	adds r2, r2, r0
_0813FE20:
	asrs r2, r2, #0x0C
	add r3, sp, #0x018
	add r0, sp, #0x01C
	str r0, [sp, #0x000]
	add r0, sp, #0x020
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_80457E8__11FieldObjectiiPiN23
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0813FE50
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _0813FEE2
_0813FE4C: .4byte 0x00000FFF
_0813FE50:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813FE78
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _0813FE84
_0813FE78:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813FE84:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x28]
	mov r8, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x30]
	str r4, [sp, #0x000]
	adds r0, r7, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	mov r2, r8
	bl sub_813AA5C
	ldr r0, _0813FEF0 @ =0x0813FEF5
	mov r1, r9
	str r0, [r1, #0x00]
_0813FEE2:
	add sp, #0x024
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813FEF0: .4byte sub_813FEF4
	thumb_func_start sub_813FEF4
sub_813FEF4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	mov r9, r0
	adds r5, r1, #0x0
	str r2, [sp, #0x018]
	adds r0, r5, #0x0
	adds r0, #0x58
	str r0, [sp, #0x01C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r5, r1
	str r1, [sp, #0x020]
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x024]
	movs r3, #0xDA
	lsls r3, r3, #0x01
	adds r0, r5, r3
	ldr r0, [r0, #0x00]
	mov r10, r0
	ldrh r0, [r0, #0x08]
	cmp r0, #0x00
	beq _0813FFB6
	ldr r1, _0813FFCC @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x0C]
	adds r0, r0, r1
	mov r8, r0
	adds r3, #0x90
	adds r0, r5, r3
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x10]
	adds r7, r0, r1
	ldr r2, _0813FFD0 @ =0x03001038
	ldr r0, _0813FFD4 @ =0x0819832C
	ldr r1, _0813FFD8 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r3, #0x2E
	adds r0, r5, r3
	ldrh r0, [r0, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	movs r6, #0x00
	mov r0, r10
	ldrb r0, [r0, #0x0B]
	cmp r6, r0
	bcs _0813FFB6
	add r4, sp, #0x004
_0813FF6C:
	lsls r3, r6, #0x13
	movs r1, #0xC0
	lsls r1, r1, #0x0C
	adds r3, r3, r1
	lsrs r3, r3, #0x10
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x22
	bl sub_8139BB0
	movs r2, #0x00
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r8, r0
	blt _0813FFA8
	movs r3, #0x02
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x08
	cmp r8, r0
	bgt _0813FFA8
	movs r1, #0x06
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r7, r0
	blt _0813FFA8
	movs r2, #0x04
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r7, r0
	ble _0814007E
_0813FFA8:
	adds r0, r6, #0x1
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	mov r3, r10
	ldrb r3, [r3, #0x0B]
	cmp r6, r3
	bcc _0813FF6C
_0813FFB6:
	mov r0, r9
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0813FFDC
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _0813FFE8
	.byte 0x00, 0x00
_0813FFCC: .4byte 0x00000242
_0813FFD0: .4byte 0x03001038
_0813FFD4: .4byte 0x0819832C
_0813FFD8: .4byte 0x08198220
_0813FFDC:
	movs r0, #0x82
	lsls r0, r0, #0x02
	add r0, r9
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0813FFE8:
	lsls r0, r0, #0x02
	add r0, r9
	ldr r6, [r0, #0x28]
	ldr r0, [sp, #0x01C]
	movs r1, #0xBE
	lsls r1, r1, #0x01
	adds r4, r0, r1
	ldrh r0, [r4, #0x00]
	cmp r0, #0x00
	bne _081400B8
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r2, #0x08
	ldsh r3, [r0, r2]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140078
	mov r2, r10
	ldrh r0, [r2, #0x08]
	cmp r0, #0x00
	beq _0814006C
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl sub_8142A10
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814006C
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r3, [sp, #0x020]
	adds r0, r0, r3
	ldrh r0, [r0, #0x28]
	ldr r2, [sp, #0x01C]
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r1, r2, r3
	strh r0, [r1, #0x00]
	ldr r0, _08140064 @ =0x0813B1E9
	ldr r1, [sp, #0x018]
	str r0, [r1, #0x00]
	ldr r0, _08140068 @ =0x0813FDF5
	str r0, [r1, #0x0C]
	b _081400F0
_08140064: .4byte sub_813B1E8
_08140068: .4byte sub_813FDF4
_0814006C:
	ldr r0, _08140074 @ =0x08140109
	ldr r2, [sp, #0x018]
	str r0, [r2, #0x00]
	b _081400F0
_08140074: .4byte sub_8140108
_08140078:
	ldr r3, [sp, #0x024]
	ldrh r0, [r3, #0x1A]
	b _081400BA
_0814007E:
	ldr r0, _081400B0 @ =0x00000242
	adds r3, r5, r0
	movs r2, #0x00
	ldsh r1, [r3, r2]
	ldr r0, [r5, #0x0C]
	subs r0, r0, r1
	str r0, [r5, #0x0C]
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r2, r5, r0
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r5, #0x10]
	subs r0, r0, r1
	str r0, [r5, #0x10]
	ldrh r0, [r3, #0x00]
	negs r0, r0
	strh r0, [r3, #0x00]
	ldrh r0, [r2, #0x00]
	negs r0, r0
	strh r0, [r2, #0x00]
	ldr r0, _081400B4 @ =0x0813FDF5
	ldr r1, [sp, #0x018]
	str r0, [r1, #0x00]
	b _081400F0
_081400B0: .4byte 0x00000242
_081400B4: .4byte sub_813FDF4
_081400B8:
	subs r0, #0x01
_081400BA:
	strh r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813B4C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081400F0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x020]
	adds r0, r0, r2
	ldrh r0, [r0, #0x28]
	ldr r3, [sp, #0x01C]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r3, r2
	strh r0, [r1, #0x00]
	ldr r0, _08140100 @ =0x0813B1E9
	ldr r3, [sp, #0x018]
	str r0, [r3, #0x00]
	ldr r0, _08140104 @ =0x0813FDF5
	str r0, [r3, #0x0C]
_081400F0:
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08140100: .4byte sub_813B1E8
_08140104: .4byte sub_813FDF4
	thumb_func_start sub_8140108
sub_8140108:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0814018C @ =0x0000020D
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08140190 @ =0x0000020F
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r4, #0x00
	strh r0, [r1, #0x00]
	ldrh r3, [r1, #0x00]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	lsls r3, r3, #0x01
	adds r3, r3, r0
	ldrh r2, [r3, #0x2A]
	ldr r1, [r5, #0x14]
	ldr r0, [r5, #0x18]
	adds r1, r1, r0
	ldrh r3, [r3, #0x22]
	adds r1, r1, r3
	str r4, [sp, #0x000]
	adds r0, r5, #0x0
	movs r3, #0x00
	bl sub_813B394
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140194
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _081401A0
	.byte 0x00, 0x00
_0814018C: .4byte 0x0000020D
_08140190: .4byte 0x0000020F
_08140194:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081401A0:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r3, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r3, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081401D4
	adds r0, r3, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r0, r0, #0x0D
	movs r1, #0x07
	ands r0, r1
	asrs r1, r0, #0x01
	b _081401D6
_081401D4:
	movs r1, #0x00
_081401D6:
	adds r0, r5, #0x0
	movs r2, #0x07
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081401FC @ =0x08140201
	str r0, [r7, #0x00]
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081401FC: .4byte sub_8140200
	thumb_func_start sub_8140200
sub_8140200:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	mov r8, r2
	movs r0, #0x58
	adds r0, r0, r4
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r4
	mov r10, r1
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r7, [r0, #0x00]
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	adds r2, #0x26
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08140240
	b _08140376
_08140240:
	adds r0, r4, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814024E
	b _081403A2
_0814024E:
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140262
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _0814026E
_08140262:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814026E:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r5, [r0, #0x28]
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	ldr r1, [r5, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08140298
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814029A
_08140298:
	movs r0, #0xFF
_0814029A:
	strb r0, [r4, #0x02]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrh r6, [r6, #0x08]
	cmp r6, #0x00
	beq _08140336
	ldr r1, _081402F8 @ =0x0000020D
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl sub_8142A10
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	cmp r6, #0x00
	beq _08140304
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x28]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r0, _081402FC @ =0x0813B1E9
	mov r2, r8
	str r0, [r2, #0x00]
	ldr r0, _08140300 @ =0x0813FDF5
	str r0, [r2, #0x0C]
	b _081403A2
_081402F8: .4byte 0x0000020D
_081402FC: .4byte sub_813B1E8
_08140300: .4byte sub_813FDF4
_08140304:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	add r2, r9
	ldrh r0, [r2, #0x00]
	adds r0, r0, r7
	adds r0, #0x32
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x36]
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	mov r0, sp
	strb r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	b _08140366
_08140336:
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	add r2, r9
	ldrh r0, [r2, #0x00]
	adds r0, r0, r7
	adds r0, #0x32
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x36]
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	mov r0, sp
	strb r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
_08140366:
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r9
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _081403A2
_08140376:
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081403A2
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x3E
	ldrb r0, [r0, #0x00]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _081403B4 @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _081403B8 @ =0x0813FDF5
	str r0, [r1, #0x0C]
_081403A2:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081403B4: .4byte sub_813B1E8
_081403B8: .4byte sub_813FDF4
	thumb_func_start sub_81403BC
sub_81403BC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	mov r10, r0
	adds r5, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r9, r0
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r7, [r0, #0x00]
	ldr r4, _081403F4 @ =0x0000033E
	adds r2, r5, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r6, #0x01
	b _0814042C
	.byte 0x00, 0x00
_081403F4: .4byte 0x0000033E
_081403F8:
	adds r0, r5, #0x0
	adds r0, #0x54
	ldrb r0, [r0, #0x00]
	lsls r1, r6, #0x02
	lsls r0, r0, #0x02
	add r0, r10
	adds r1, r1, r0
	ldr r4, [r1, #0x28]
	ldr r0, _081404D4 @ =0x0000033E
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x11
	negs r2, r2
	ands r0, r2
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r6, #0x1
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
_0814042C:
	ldrb r0, [r7, #0x00]
	adds r0, #0x01
	cmp r6, r0
	blt _081403F8
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xBC
	lsls r1, r1, #0x01
	add r1, r8
	movs r3, #0x00
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	add r0, r9
	ldrb r0, [r0, #0x16]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	add r2, r8
	strh r0, [r2, #0x00]
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r2, [r0, #0x06]
	ldr r4, _081404D8 @ =0x0000023E
	adds r1, r5, r4
	strh r2, [r1, #0x00]
	ldrh r1, [r0, #0x06]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	adds r4, #0xAE
	adds r2, r5, r4
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r5, r1
	str r3, [r0, #0x00]
	mov r2, r9
	ldrb r1, [r2, #0x01]
	adds r4, #0x0C
	adds r0, r5, r4
	strh r1, [r0, #0x00]
	ldr r0, _081404DC @ =0x0000020E
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _081404E0 @ =0x0000020D
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081404E4 @ =0x081404F1
	str r0, [r1, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081404E8 @ =0x081407A1
	str r0, [r1, #0x00]
	movs r1, #0xA8
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081404EC @ =0x08140FAD
	str r0, [r1, #0x00]
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081404D4: .4byte 0x0000033E
_081404D8: .4byte 0x0000023E
_081404DC: .4byte 0x0000020E
_081404E0: .4byte 0x0000020D
_081404E4: .4byte sub_81404F0
_081404E8: .4byte sub_81407A0
_081404EC: .4byte sub_8140FAC
	thumb_func_start sub_81404F0
sub_81404F0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x024
	mov r9, r0
	adds r6, r1, #0x0
	adds r0, r6, #0x0
	adds r0, #0x58
	str r0, [sp, #0x020]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	mov r0, r9
	add r1, sp, #0x010
	bl sub_80FBD44
	movs r2, #0xD4
	lsls r2, r2, #0x01
	adds r0, r6, r2
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r2, r6, r3
	ldr r3, [r0, #0x00]
	mov r0, r9
	adds r1, r6, #0x0
	bl _call_via_r3
	mov r0, r8
	ldrb r4, [r0, #0x00]
	movs r1, #0xBB
	lsls r1, r1, #0x02
	adds r7, r6, r1
	ldr r1, [r7, #0x00]
	ldr r0, [r6, #0x14]
	subs r3, r1, r0
	ldr r1, _081405E0 @ =0x08198504
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r2, r6, r0
	movs r5, #0xFF
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08140558
	adds r0, #0x3F
_08140558:
	asrs r0, r0, #0x06
	muls r0, r4
	adds r0, r3, r0
	str r0, [r6, #0x18]
	movs r3, #0xBE
	lsls r3, r3, #0x02
	adds r0, r6, r3
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r6, r3
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	bge _08140586
	adds r0, #0x0F
_08140586:
	asrs r0, r0, #0x04
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	ands r0, r5
	str r0, [r2, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	add r3, sp, #0x014
	add r4, sp, #0x018
	str r4, [sp, #0x000]
	add r4, sp, #0x01C
	str r4, [sp, #0x004]
	add r5, sp, #0x008
	movs r4, #0x00
	strb r4, [r5, #0x00]
	add r5, sp, #0x00C
	movs r4, #0x01
	strb r4, [r5, #0x00]
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _081405F8
	mov r2, r8
	ldrh r0, [r2, #0x02]
	ldrh r3, [r2, #0x04]
	lsls r2, r0, #0x0C
	ldr r1, [r7, #0x00]
	ldr r0, [r6, #0x14]
	subs r0, r1, r0
	cmp r0, r2
	ble _081405E4
	subs r0, r1, r3
	str r0, [r7, #0x00]
	ldr r1, [r6, #0x14]
	subs r0, r0, r1
	cmp r0, r2
	bgt _081405F8
	b _081405F4
_081405E0: .4byte 0x08198504
_081405E4:
	cmp r0, r2
	bge _081405F8
	adds r0, r1, r3
	str r0, [r7, #0x00]
	ldr r1, [r6, #0x14]
	subs r0, r0, r1
	cmp r0, r2
	blt _081405F8
_081405F4:
	adds r0, r1, r2
	str r0, [r7, #0x00]
_081405F8:
	movs r3, #0x01
	mov r8, r3
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	cmp r8, r0
	blt _0814060E
	b _0814076A
_0814060E:
	movs r2, #0x21
	negs r2, r2
	mov r10, r2
_08140614:
	adds r0, r6, #0x0
	adds r0, #0x54
	ldrb r0, [r0, #0x00]
	mov r3, r8
	lsls r1, r3, #0x02
	lsls r0, r0, #0x02
	add r0, r9
	adds r1, r1, r0
	ldr r4, [r1, #0x28]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrb r1, [r5, #0x00]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r7, r0, #0x18
	cmp r7, #0x00
	beq _081406B4
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, _081406A8 @ =0x08142A6D
	str r0, [r1, #0x00]
	ldr r3, _081406AC @ =0x00000212
	adds r2, r4, r3
	ldrh r0, [r2, #0x00]
	ldr r3, _081406B0 @ =0xFFFFFE7F
	adds r1, r3, #0x0
	ands r0, r1
	strh r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	ldr r3, [r6, #0x14]
	ldr r0, [r6, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	mov r0, r10
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	movs r3, #0x41
	negs r3, r3
	adds r1, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCF
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	adds r3, #0x3F
	adds r1, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x00]
	mov r0, r10
	ands r0, r1
	strb r0, [r5, #0x00]
	b _0814074E
	.byte 0x00, 0x00
_081406A8: .4byte nullsub_8
_081406AC: .4byte 0x00000212
_081406B0: .4byte 0xFFFFFE7F
_081406B4:
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r5, r4, r0
	ldr r0, [r5, #0x00]
	ldr r1, _0814078C @ =0x02000001
	ands r0, r1
	cmp r0, r1
	bne _0814074E
	ldr r1, _08140790 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _081406E8
	ldr r2, _08140794 @ =0x00000212
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r0, r3, #0x0
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x01
	cmp r0, r1
	bne _0814074E
_081406E8:
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08140798 @ =0x08142A6D
	str r0, [r1, #0x00]
	ldr r1, _08140794 @ =0x00000212
	adds r2, r4, r1
	ldrh r0, [r2, #0x00]
	ldr r3, _0814079C @ =0xFFFFFE7F
	adds r1, r3, #0x0
	ands r0, r1
	strh r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	ldr r3, [r6, #0x14]
	ldr r0, [r6, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r7, [sp, #0x004]
	adds r0, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldrb r0, [r5, #0x00]
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	movs r2, #0x41
	negs r2, r2
	adds r1, r2, #0x0
	ands r0, r1
	strb r0, [r5, #0x00]
	movs r3, #0xCF
	lsls r3, r3, #0x02
	adds r2, r4, r3
	ldrb r0, [r2, #0x00]
	movs r3, #0x02
	negs r3, r3
	adds r1, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814074E:
	mov r0, r8
	adds r0, #0x01
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r8, r0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	cmp r8, r0
	bge _0814076A
	b _08140614
_0814076A:
	ldr r3, [sp, #0x020]
	movs r0, #0xA4
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldr r3, [r2, #0x00]
	mov r0, r9
	adds r1, r6, #0x0
	bl _call_via_r3
	add sp, #0x024
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814078C: .4byte 0x02000001
_08140790: .4byte 0x00000216
_08140794: .4byte 0x00000212
_08140798: .4byte nullsub_8
_0814079C: .4byte 0xFFFFFE7F
	thumb_func_start sub_81407A0
sub_81407A0:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08140828
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r3, r4, r1
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r3, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r5
	ldrb r0, [r0, #0x1E]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _08140830 @ =0x03001038
	ldr r0, _08140834 @ =0x0819832C
	ldr r1, _08140838 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r0, _0814083C @ =0x08140841
	str r0, [r6, #0x00]
_08140828:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08140830: .4byte 0x03001038
_08140834: .4byte 0x0819832C
_08140838: .4byte 0x08198220
_0814083C: .4byte sub_8140840
	thumb_func_start sub_8140840
sub_8140840:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x058
	str r0, [sp, #0x038]
	mov r10, r1
	str r2, [sp, #0x03C]
	mov r0, r10
	adds r0, #0x58
	str r0, [sp, #0x040]
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r10
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x044]
	movs r0, #0xDA
	lsls r0, r0, #0x01
	add r0, r10
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x048]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r10
	ldr r0, [r0, #0x00]
	movs r1, #0x2C
	ldsh r0, [r0, r1]
	cmp r0, #0x5F
	bgt _0814087E
	b _08140E38
_0814087E:
	ldr r0, [sp, #0x038]
	add r1, sp, #0x020
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140898
	add r0, sp, #0x020
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r2, [sp, #0x038]
	adds r0, r0, r2
	b _081408AA
_08140898:
	ldr r3, [sp, #0x038]
	movs r4, #0x82
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x02
	adds r0, r0, r3
_081408AA:
	ldr r0, [r0, #0x28]
	mov r9, r0
	ldr r1, [sp, #0x040]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r3, [r0, #0x00]
	adds r3, #0x22
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	add r0, sp, #0x010
	mov r1, r10
	movs r2, #0x11
	bl sub_8139BB0
	ldr r3, _081409C0 @ =0x00007FFF
	str r3, [sp, #0x000]
	add r0, sp, #0x010
	mov r1, r10
	mov r2, r9
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081408DE
	b _08140E38
_081408DE:
	movs r3, #0x00
	str r3, [sp, #0x04C]
	ldr r4, [sp, #0x048]
	ldrb r4, [r4, #0x01]
	cmp r3, r4
	bcs _08140934
_081408EA:
	ldr r0, [sp, #0x04C]
	lsls r3, r0, #0x03
	adds r3, #0x02
	add r0, sp, #0x010
	mov r1, r10
	movs r2, #0x22
	bl sub_8139BB0
	add r0, sp, #0x010
	mov r1, r9
	ldr r2, _081409C0 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814090E
	b _08140E38
_0814090E:
	add r0, sp, #0x010
	mov r1, r10
	ldr r2, _081409C0 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140922
	b _08140E38
_08140922:
	ldr r0, [sp, #0x04C]
	adds r0, #0x01
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x04C]
	ldr r1, [sp, #0x048]
	ldrb r1, [r1, #0x01]
	cmp r0, r1
	bcc _081408EA
_08140934:
	ldr r2, [sp, #0x040]
	movs r3, #0xBE
	lsls r3, r3, #0x01
	adds r1, r2, r3
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xDA
	lsls r0, r0, #0x01
	add r0, r10
	ldr r0, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	adds r0, #0x01
	lsls r0, r0, #0x18
	lsrs r2, r0, #0x18
	movs r4, #0x01
	str r4, [sp, #0x04C]
	cmp r4, r2
	bcc _0814095A
	b _08140DD4
_0814095A:
	mov r0, r10
	adds r0, #0x54
	ldrb r0, [r0, #0x00]
	ldr r3, [sp, #0x04C]
	lsls r1, r3, #0x02
	lsls r0, r0, #0x02
	ldr r4, [sp, #0x038]
	adds r0, r0, r4
	adds r1, r1, r0
	ldr r1, [r1, #0x28]
	mov r8, r1
	movs r0, #0x83
	lsls r0, r0, #0x02
	add r0, r8
	ldr r0, [r0, #0x00]
	ldr r1, _081409C4 @ =0x02000001
	ands r0, r1
	cmp r0, #0x00
	beq _08140982
	b _08140DC4
_08140982:
	ldr r0, _081409C8 @ =0x00000212
	add r0, r8
	ldrh r0, [r0, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x01
	ands r1, r0
	cmp r1, #0x80
	bne _08140994
	b _08140DC4
_08140994:
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	bne _0814099E
	b _08140DC4
_0814099E:
	add r2, sp, #0x024
	add r3, sp, #0x028
	movs r5, #0x80
	lsls r5, r5, #0x06
	adds r4, r5, #0x0
	mov r0, r9
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, #0x07
	bhi _08140A5C
	lsls r0, r0, #0x02
	ldr r1, _081409CC @ =0x081409D0
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_081409C0: .4byte 0x00007FFF
_081409C4: .4byte 0x02000001
_081409C8: .4byte 0x00000212
_081409CC: .4byte 0x081409D0
	.byte 0xF0, 0x09, 0x14, 0x08, 0x00, 0x0A, 0x14, 0x08, 0x10, 0x0A, 0x14, 0x08, 0x1A, 0x0A, 0x14, 0x08
	.byte 0x22, 0x0A, 0x14, 0x08, 0x2C, 0x0A, 0x14, 0x08, 0x3C, 0x0A, 0x14, 0x08, 0x4C, 0x0A, 0x14, 0x08
	.byte 0x00, 0x20, 0x10, 0x60, 0x01, 0x48, 0x18, 0x60, 0x00, 0x20, 0x30, 0xE0, 0x00, 0xE0, 0xFF, 0xFF
	.byte 0x14, 0x60, 0x02, 0x48, 0x18, 0x60, 0x01, 0x20, 0x29, 0xE0, 0x00, 0x00, 0x00, 0xE0, 0xFF, 0xFF
	.byte 0x14, 0x60, 0x00, 0x20, 0x18, 0x60, 0x02, 0x20, 0x21, 0xE0, 0x14, 0x60, 0x1D, 0x60, 0x03, 0x20
	.byte 0x1D, 0xE0, 0x00, 0x20, 0x10, 0x60, 0x1D, 0x60, 0x04, 0x20, 0x18, 0xE0, 0x02, 0x48, 0x10, 0x60
	.byte 0x1D, 0x60, 0x05, 0x20, 0x13, 0xE0, 0x00, 0x00, 0x00, 0xE0, 0xFF, 0xFF, 0x02, 0x48, 0x10, 0x60
	.byte 0x00, 0x20, 0x18, 0x60, 0x06, 0x20, 0x0A, 0xE0, 0x00, 0xE0, 0xFF, 0xFF, 0x02, 0x48, 0x10, 0x60
	.byte 0x18, 0x60, 0x07, 0x20, 0x03, 0xE0, 0x00, 0x00, 0x00, 0xE0, 0xFF, 0xFF
_08140A5C:
	movs r0, #0xFF
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x07
	bhi _08140AD2
	lsls r0, r0, #0x02
	ldr r1, _08140A70 @ =0x08140A74
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	mov pc, r0
_08140A70: .4byte 0x08140A74
	.byte 0x94, 0x0A, 0x14, 0x08, 0x9C, 0x0A, 0x14, 0x08, 0xA4, 0x0A, 0x14, 0x08, 0xAC, 0x0A, 0x14, 0x08
	.byte 0xB2, 0x0A, 0x14, 0x08, 0xBA, 0x0A, 0x14, 0x08, 0xC2, 0x0A, 0x14, 0x08, 0xCA, 0x0A, 0x14, 0x08
	.byte 0x00, 0x25, 0xFF, 0x20, 0x14, 0x90, 0x1D, 0xE0, 0x01, 0x25, 0xFF, 0x21, 0x14, 0x91, 0x19, 0xE0
	.byte 0x01, 0x25, 0x00, 0x22, 0x14, 0x92, 0x15, 0xE0, 0x01, 0x25, 0x01, 0x23, 0x11, 0xE0, 0x00, 0x25
	.byte 0x01, 0x24, 0x14, 0x94, 0x0E, 0xE0, 0xFF, 0x25, 0x01, 0x20, 0x14, 0x90, 0x0A, 0xE0, 0xFF, 0x25
	.byte 0x00, 0x21, 0x14, 0x91, 0x06, 0xE0, 0xFF, 0x25, 0xFF, 0x22, 0x14, 0x92, 0x02, 0xE0
_08140AD2:
	movs r5, #0x00
	movs r3, #0x00
	str r3, [sp, #0x050]
	ldr r0, _08140DA4 @ =0x00000242
	add r0, r9
	movs r4, #0x00
	ldsh r0, [r0, r4]
	cmp r0, #0x00
	beq _08140AEA
	ldr r0, [sp, #0x024]
	lsls r0, r0, #0x02
	str r0, [sp, #0x024]
_08140AEA:
	movs r0, #0x91
	lsls r0, r0, #0x02
	add r0, r9
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _08140AFE
	ldr r0, [sp, #0x028]
	lsls r0, r0, #0x02
	str r0, [sp, #0x028]
_08140AFE:
	movs r0, #0xA4
	lsls r0, r0, #0x02
	add r0, r10
	ldr r0, [r0, #0x00]
	mov r2, r9
	ldr r1, [r2, #0x0C]
	ldr r2, [sp, #0x024]
	adds r1, r1, r2
	mov r3, r9
	ldr r2, [r3, #0x10]
	ldr r3, [sp, #0x028]
	adds r2, r2, r3
	mov r4, sp
	adds r4, #0x2C
	str r4, [sp, #0x054]
	add r7, sp, #0x030
	str r7, [sp, #0x000]
	add r6, sp, #0x034
	str r6, [sp, #0x004]
	add r4, sp, #0x008
	movs r3, #0x00
	strb r3, [r4, #0x00]
	add r4, sp, #0x00C
	movs r3, #0x01
	strb r3, [r4, #0x00]
	ldr r3, [sp, #0x054]
	bl sub_803FBA4
	adds r4, r0, #0x0
	mov r0, r9
	ldr r2, [r0, #0x0C]
	ldr r0, [sp, #0x024]
	adds r2, r2, r0
	mov r1, r9
	ldr r3, [r1, #0x10]
	ldr r0, [sp, #0x028]
	adds r3, r3, r0
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	str r1, [sp, #0x008]
	ldr r0, [sp, #0x038]
	mov r1, r8
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140B62
	b _08140E38
_08140B62:
	ldrb r1, [r4, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08140B6E
	b _08140E38
_08140B6E:
	mov r2, r9
	ldr r1, [r2, #0x0C]
	cmp r1, #0x00
	bge _08140B7A
	ldr r3, _08140DA8 @ =0x00000FFF
	adds r1, r1, r3
_08140B7A:
	asrs r1, r1, #0x0C
	lsls r0, r5, #0x18
	asrs r0, r0, #0x18
	adds r1, r1, r0
	mov r4, r10
	ldr r2, [r4, #0x10]
	cmp r2, #0x00
	bge _08140B8E
	ldr r0, _08140DA8 @ =0x00000FFF
	adds r2, r2, r0
_08140B8E:
	asrs r2, r2, #0x0C
	ldr r3, [sp, #0x050]
	lsls r0, r3, #0x18
	asrs r0, r0, #0x18
	adds r2, r2, r0
	str r7, [sp, #0x000]
	str r6, [sp, #0x004]
	mov r0, r10
	ldr r3, [sp, #0x054]
	bl sub_80457E8__11FieldObjectiiPiN23
	adds r4, r0, #0x0
	ldrb r1, [r4, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _08140BB2
	b _08140E38
_08140BB2:
	mov r4, r9
	ldr r1, [r4, #0x0C]
	ldr r0, [sp, #0x024]
	adds r7, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [sp, #0x028]
	adds r6, r1, r0
	movs r5, #0x00
	ldr r0, [sp, #0x048]
	ldrb r0, [r0, #0x01]
	cmp r5, r0
	bcs _08140C12
	add r4, sp, #0x010
_08140BCC:
	lsls r3, r5, #0x03
	adds r3, #0x02
	add r0, sp, #0x010
	mov r1, r10
	movs r2, #0x22
	bl sub_8139BB0
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r7, r0
	blt _08140C04
	movs r2, #0x02
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r7, r0
	bgt _08140C04
	movs r3, #0x06
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x08
	cmp r6, r0
	blt _08140C04
	movs r1, #0x04
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r6, r0
	bgt _08140C04
	b _08140E38
_08140C04:
	adds r0, r5, #0x1
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	ldr r2, [sp, #0x048]
	ldrb r2, [r2, #0x01]
	cmp r5, r2
	bcc _08140BCC
_08140C12:
	ldr r5, _08140DAC @ =0x03001038
	ldr r4, _08140DB0 @ =0x0819832C
	ldr r0, _08140DB4 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	ldr r0, [sp, #0x024]
	movs r1, #0x02
	bl _call_via_r2
	mov r3, r9
	ldr r1, [r3, #0x0C]
	adds r7, r1, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	ldr r0, [sp, #0x028]
	movs r1, #0x02
	bl _call_via_r2
	mov r4, r9
	ldr r1, [r4, #0x10]
	adds r6, r1, r0
	movs r5, #0x00
	ldr r0, [sp, #0x048]
	ldrb r0, [r0, #0x01]
	cmp r5, r0
	bcs _08140C90
	add r4, sp, #0x010
_08140C4A:
	lsls r3, r5, #0x03
	adds r3, #0x02
	add r0, sp, #0x010
	mov r1, r10
	movs r2, #0x22
	bl sub_8139BB0
	movs r1, #0x00
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r7, r0
	blt _08140C82
	movs r2, #0x02
	ldsh r0, [r4, r2]
	lsls r0, r0, #0x08
	cmp r7, r0
	bgt _08140C82
	movs r3, #0x06
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x08
	cmp r6, r0
	blt _08140C82
	movs r1, #0x04
	ldsh r0, [r4, r1]
	lsls r0, r0, #0x08
	cmp r6, r0
	bgt _08140C82
	b _08140E38
_08140C82:
	adds r0, r5, #0x1
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	ldr r2, [sp, #0x048]
	ldrb r2, [r2, #0x01]
	cmp r5, r2
	bcc _08140C4A
_08140C90:
	movs r5, #0xCC
	lsls r5, r5, #0x01
	add r5, r8
	ldr r4, _08140DB8 @ =0x08142A71
	str r4, [r5, #0x00]
	mov r0, r8
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	mov r0, r8
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	str r4, [r5, #0x00]
	ldr r3, _08140DBC @ =0x0000020D
	add r3, r8
	ldrb r1, [r3, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	ldr r2, _08140DC0 @ =0x0000020E
	add r2, r8
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r3, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	mov r3, r10
	ldr r1, [r3, #0x0C]
	ldr r2, [r3, #0x10]
	movs r4, #0x80
	lsls r4, r4, #0x02
	adds r2, r2, r4
	ldr r3, [r3, #0x14]
	mov r4, r10
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x05
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r5, #0x00
	str r5, [sp, #0x004]
	mov r0, r8
	bl sub_8047F60__11FieldObjectiiiii
	mov r2, r8
	ldr r1, [r2, #0x14]
	ldr r0, [r2, #0x18]
	adds r1, r1, r0
	movs r3, #0xC0
	lsls r3, r3, #0x01
	adds r1, r1, r3
	str r5, [sp, #0x000]
	mov r0, r8
	movs r2, #0xA0
	movs r3, #0x00
	bl sub_813B394
	ldr r4, [sp, #0x040]
	movs r1, #0xBE
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r4, #0x00
	add r2, sp, #0x04C
	ldrh r2, [r2, #0x00]
	strh r2, [r0, #0x00]
	movs r3, #0xC0
	lsls r3, r3, #0x01
	mov r0, r9
	ldr r1, [r0, #0x0C]
	ldr r0, [sp, #0x024]
	adds r1, r1, r0
	mov r0, r9
	ldr r2, [r0, #0x10]
	ldr r0, [sp, #0x028]
	adds r2, r2, r0
	mov r0, sp
	strb r4, [r0, #0x00]
	mov r0, r8
	bl sub_813A284
	movs r2, #0x83
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0xCF
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x01
	orrs r1, r0
	movs r0, #0x07
	negs r0, r0
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	add r4, r8
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	subs r0, #0x0A
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	str r5, [sp, #0x000]
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	b _08140DD4
_08140DA4: .4byte 0x00000242
_08140DA8: .4byte 0x00000FFF
_08140DAC: .4byte 0x03001038
_08140DB0: .4byte 0x0819832C
_08140DB4: .4byte 0x08198220
_08140DB8: .4byte sub_8142A70
_08140DBC: .4byte 0x0000020D
_08140DC0: .4byte 0x0000020E
_08140DC4:
	ldr r0, [sp, #0x04C]
	adds r0, #0x01
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x04C]
	cmp r0, r2
	bcs _08140DD4
	b _0814095A
_08140DD4:
	ldr r1, [sp, #0x040]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _08140E38
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r10
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r2, _08140E48 @ =0x03001038
	ldr r0, _08140E4C @ =0x0819832C
	ldr r1, _08140E50 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	mov r0, r10
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r0, r10
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r3, [sp, #0x040]
	movs r4, #0xBC
	lsls r4, r4, #0x01
	adds r0, r3, r4
	ldrh r0, [r0, #0x00]
	ldr r1, [sp, #0x044]
	adds r0, r0, r1
	ldrb r0, [r0, #0x16]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r3, r2
	strh r0, [r1, #0x00]
	ldr r0, _08140E54 @ =0x081407A1
	ldr r3, [sp, #0x03C]
	str r0, [r3, #0x00]
_08140E38:
	add sp, #0x058
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08140E48: .4byte 0x03001038
_08140E4C: .4byte 0x0819832C
_08140E50: .4byte 0x08198220
_08140E54: .4byte sub_81407A0
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x84, 0xB0, 0x89, 0x46, 0x54, 0x31
	.byte 0x0A, 0x78, 0xEA, 0x21, 0x49, 0x00, 0x49, 0x44, 0x09, 0x88, 0x89, 0x00, 0x92, 0x00, 0x12, 0x18
	.byte 0x89, 0x18, 0x8D, 0x6A, 0xDA, 0x20, 0x40, 0x00, 0x48, 0x44, 0x00, 0x68, 0x82, 0x46, 0x45, 0x49
	.byte 0x68, 0x18, 0x00, 0x22, 0x81, 0x5E, 0xE8, 0x68, 0x40, 0x18, 0x80, 0x46, 0x91, 0x21, 0x89, 0x00
	.byte 0x68, 0x18, 0x00, 0x22, 0x81, 0x5E, 0x28, 0x69, 0x47, 0x18, 0x3F, 0x49, 0x68, 0x18, 0x00, 0x88
	.byte 0x00, 0x28, 0x50, 0xD0, 0x00, 0x26, 0x52, 0x46, 0x52, 0x78, 0x96, 0x42, 0x4B, 0xD2, 0x6C, 0x46
	.byte 0xF3, 0x00, 0x02, 0x33, 0x68, 0x46, 0x49, 0x46, 0x22, 0x22, 0xF8, 0xF7, 0x75, 0xFE, 0x00, 0x21
	.byte 0x60, 0x5E, 0x00, 0x02, 0xE9, 0x68, 0x81, 0x42, 0x0F, 0xDB, 0x02, 0x22, 0xA0, 0x5E, 0x00, 0x02
	.byte 0x81, 0x42, 0x0A, 0xDC, 0x06, 0x21, 0x60, 0x5E, 0x00, 0x02, 0x29, 0x69, 0x81, 0x42, 0x04, 0xDB
	.byte 0x04, 0x22, 0xA0, 0x5E, 0x00, 0x02, 0x81, 0x42, 0x26, 0xDD, 0x00, 0x21, 0x60, 0x5E, 0x00, 0x02
	.byte 0x80, 0x45, 0x21, 0xDB, 0x02, 0x22, 0xA0, 0x5E, 0x00, 0x02, 0x80, 0x45, 0x1C, 0xDC, 0x06, 0x21
	.byte 0x60, 0x5E, 0x00, 0x02, 0x87, 0x42, 0x17, 0xDB, 0x04, 0x22, 0xA0, 0x5E, 0x00, 0x02, 0x87, 0x42
	.byte 0x12, 0xDC, 0x20, 0x49, 0x68, 0x18, 0x00, 0x22, 0x81, 0x5E, 0xE8, 0x68, 0x40, 0x1A, 0xE8, 0x60
	.byte 0x91, 0x21, 0x89, 0x00, 0x68, 0x18, 0x00, 0x22, 0x81, 0x5E, 0x28, 0x69, 0x40, 0x1A, 0x28, 0x61
	.byte 0x19, 0x48, 0x29, 0x18, 0x00, 0x20, 0x08, 0x80, 0x70, 0x1C, 0x00, 0x06, 0x06, 0x0E, 0x51, 0x46
	.byte 0x49, 0x78, 0x8E, 0x42, 0xB4, 0xD3, 0x28, 0x1C, 0xFA, 0xF7, 0x7E, 0xFB, 0x28, 0x1C, 0xF9, 0xF7
	.byte 0x4B, 0xFF, 0x00, 0x06, 0x00, 0x28, 0x14, 0xD1, 0x10, 0x48, 0x2A, 0x18, 0x10, 0x78, 0x40, 0x21
	.byte 0x08, 0x43, 0x10, 0x70, 0x0E, 0x49, 0x6A, 0x18, 0x11, 0x78, 0x05, 0x20, 0x40, 0x42, 0x08, 0x40
	.byte 0x10, 0x70, 0x28, 0x1C, 0x00, 0x21, 0x00, 0x22, 0x06, 0xF7, 0xE8, 0xF8, 0x48, 0x46, 0x01, 0xF0
	.byte 0x19, 0xFD, 0x04, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC
	.byte 0x00, 0x47, 0x00, 0x00, 0x42, 0x02, 0x00, 0x00, 0xDE, 0x02, 0x00, 0x00, 0x0D, 0x02, 0x00, 0x00
	.byte 0x0E, 0x02, 0x00, 0x00
	thumb_func_start sub_8140FAC
sub_8140FAC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	mov r10, r2
	movs r0, #0x58
	adds r0, r0, r6
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r9, r0
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r7, [r0, #0x00]
	add r4, sp, #0x014
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08140FEA
	ldrb r0, [r4, #0x00]
	b _08140FF6
_08140FEA:
	movs r3, #0x82
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08140FF6:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r5, [r0, #0x28]
	movs r0, #0x00
	strb r0, [r4, #0x00]
	ldrb r0, [r7, #0x01]
	cmp r0, #0x00
	beq _08141038
_08141006:
	ldrb r3, [r4, #0x00]
	lsls r3, r3, #0x03
	adds r3, #0x02
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x22
	bl sub_8139BB0
	add r0, sp, #0x004
	adds r1, r5, #0x0
	ldr r2, _08141058 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081410BE
	ldrb r0, [r4, #0x00]
	adds r0, #0x01
	strb r0, [r4, #0x00]
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	ldrb r1, [r7, #0x01]
	cmp r0, r1
	bcc _08141006
_08141038:
	mov r2, r10
	ldr r1, [r2, #0x00]
	ldr r0, _0814105C @ =0x08140841
	cmp r1, r0
	bne _08141060
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x0E]
	movs r3, #0xB6
	lsls r3, r3, #0x02
	adds r0, r6, r3
	b _08141074
_08141058: .4byte 0x00007FFF
_0814105C: .4byte sub_8140840
_08141060:
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x06]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r0, r6, r2
_08141074:
	strh r1, [r0, #0x00]
	ldr r1, [r5, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r2, r1, r0
	ldr r1, [r5, #0x10]
	ldr r0, [r6, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814109A
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814109C
_0814109A:
	movs r0, #0xFF
_0814109C:
	movs r4, #0x00
	strb r0, [r6, #0x02]
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	movs r3, #0xB6
	lsls r3, r3, #0x02
	adds r0, r6, r3
	movs r5, #0x00
	ldsh r3, [r0, r5]
	mov r0, sp
	strb r4, [r0, #0x00]
	adds r0, r6, #0x0
	bl sub_813A284
	adds r0, r6, #0x0
	bl sub_813B650
_081410BE:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81410D0
sub_81410D0:
	push {r4, r5, r6, r7, lr}
	adds r5, r1, #0x0
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r7, [r1, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r4, r5, r3
	ldr r3, [r4, #0x00]
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl _call_via_r3
	ldr r4, [r4, #0x00]
	ldr r0, _0814118C @ =0x08141251
	cmp r4, r0
	beq _081411B4
	ldr r0, _08141190 @ =0x08141371
	cmp r4, r0
	beq _081411B4
	ldr r0, _08141194 @ =0x08142881
	cmp r4, r0
	beq _081411B4
	ldr r0, _08141198 @ =0x0814281D
	cmp r4, r0
	beq _081411B4
	adds r0, r7, #0x0
	adds r0, #0x22
	ldrb r4, [r0, #0x00]
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r6, r5, r0
	ldr r1, [r6, #0x00]
	ldr r0, [r5, #0x14]
	subs r3, r1, r0
	ldr r1, _0814119C @ =0x08198504
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r2, r5, r0
	movs r0, #0xFF
	mov r12, r0
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08141134
	adds r0, #0x3F
_08141134:
	asrs r0, r0, #0x06
	muls r0, r4
	adds r0, r3, r0
	str r0, [r5, #0x18]
	movs r3, #0xBE
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r3, #0x00
	ldsh r1, [r0, r3]
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	bge _08141162
	adds r0, #0x0F
_08141162:
	asrs r0, r0, #0x04
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	mov r1, r12
	ands r0, r1
	str r0, [r2, #0x00]
	ldrh r0, [r7, #0x24]
	ldrh r3, [r7, #0x26]
	lsls r1, r0, #0x0C
	ldr r2, [r6, #0x00]
	ldr r0, [r5, #0x14]
	subs r0, r2, r0
	cmp r0, r1
	ble _081411A0
	subs r0, r2, r3
	str r0, [r6, #0x00]
	ldr r4, [r5, #0x14]
	subs r0, r0, r4
	cmp r0, r1
	bgt _081411B4
	b _081411B0
_0814118C: .4byte sub_8141250
_08141190: .4byte sub_8141370
_08141194: .4byte sub_8142880
_08141198: .4byte sub_814281C
_0814119C: .4byte 0x08198504
_081411A0:
	cmp r0, r1
	bge _081411B4
	adds r0, r2, r3
	str r0, [r6, #0x00]
	ldr r4, [r5, #0x14]
	subs r0, r0, r4
	cmp r0, r1
	blt _081411B4
_081411B0:
	adds r0, r4, r1
	str r0, [r6, #0x00]
_081411B4:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81411BC
sub_81411BC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r3, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r4
	mov r8, r1
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08141208
	adds r0, r3, #0x0
	adds r1, r4, #0x0
	bl sub_813F954
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141204
	ldr r0, _08141200 @ =0x08141251
	str r0, [r6, #0x00]
	b _0814123A
_08141200: .4byte sub_8141250
_08141204:
	ldrh r0, [r7, #0x1A]
	b _0814120A
_08141208:
	subs r0, #0x01
_0814120A:
	strh r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814123A
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x28]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r0, _08141248 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _0814124C @ =0x081428FD
	str r0, [r6, #0x0C]
_0814123A:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08141248: .4byte sub_813B1E8
_0814124C: .4byte sub_81428FC
	thumb_func_start sub_8141250
sub_8141250:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141282
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _0814128E
_08141282:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814128E:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r3, r6, r1
	strh r0, [r3, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	add r0, r8
	adds r0, #0x28
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _08141308 @ =0x03001038
	ldr r0, _0814130C @ =0x0819832C
	ldr r1, _08141310 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r7, r1, r0
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141314
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08141318
_08141308: .4byte 0x03001038
_0814130C: .4byte 0x0819832C
_08141310: .4byte 0x08198220
_08141314:
	movs r1, #0x01
	negs r1, r1
_08141318:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r7
	adds r1, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r1, #0x04
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	add r0, r8
	adds r0, #0x2C
	ldrb r0, [r0, #0x00]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldr r0, _0814136C @ =0x08141371
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814136C: .4byte sub_8141370
	thumb_func_start sub_8141370
sub_8141370:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x00C
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0814139A
	b _081414D8
_0814139A:
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081413AE
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	b _081413BA
_081413AE:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081413BA:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	ldr r2, _081413F8 @ =0x03001038
	ldr r0, _081413FC @ =0x0819832C
	ldr r1, _08141400 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r7, r1, r0
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141404
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08141408
_081413F8: .4byte 0x03001038
_081413FC: .4byte 0x0819832C
_08141400: .4byte 0x08198220
_08141404:
	movs r1, #0x01
	negs r1, r1
_08141408:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r7
	lsls r0, r0, #0x18
	lsrs r7, r0, #0x18
	ldr r2, _081414C8 @ =0x03001038
	ldr r0, _081414CC @ =0x0819832C
	ldr r1, _081414D0 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, r7
	beq _0814143E
	adds r1, r7, #0x4
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
_0814143E:
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081414F8
	ldr r1, _081414D4 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x04
	ldr r1, [r4, #0x0C]
	adds r1, r1, r0
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r4, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x04
	ldr r2, [r4, #0x10]
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r4, #0xBC
	lsls r4, r4, #0x01
	adds r0, r6, r4
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x30]
	str r0, [sp, #0x000]
	add r4, sp, #0x004
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A44C
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	movs r4, #0xC6
	lsls r4, r4, #0x01
	adds r1, r6, r4
	ldr r0, [r5, #0x14]
	str r0, [r1, #0x00]
	movs r0, #0xC8
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, [r5, #0x18]
	str r0, [r1, #0x00]
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r6, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _081414F8
_081414C8: .4byte 0x03001038
_081414CC: .4byte 0x0819832C
_081414D0: .4byte 0x08198220
_081414D4: .4byte 0x00000242
_081414D8:
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _081414F8
	adds r0, r5, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081414F8
	ldr r0, _08141504 @ =0x08142881
	str r0, [r7, #0x00]
_081414F8:
	add sp, #0x00C
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08141504: .4byte sub_8142880
	thumb_func_start sub_8141508
sub_8141508:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r3, r6, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	movs r2, #0x04
	orrs r1, r2
	strb r1, [r3, #0x00]
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x17
	adds r0, r0, r5
	ldrh r2, [r0, #0x08]
	adds r1, #0x20
	strb r2, [r1, #0x00]
	ldrh r7, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r0, [r0, #0x30]
	mov r8, r0
	adds r0, r4, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814157C
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08141588
_0814157C:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08141588:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	str r7, [sp, #0x000]
	adds r0, r5, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	mov r3, r8
	bl sub_813AA5C
	ldr r0, _081415D0 @ =0x081415D5
	mov r2, r9
	str r0, [r2, #0x00]
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081415D0: .4byte sub_81415D4
	thumb_func_start sub_81415D4
sub_81415D4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r6, r4, #0x0
	adds r6, #0x58
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r4
	mov r8, r0
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08141668
	add r2, sp, #0x010
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_8142704
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141654
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814164C @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141654
	ldr r1, [sp, #0x010]
	ldr r0, [r1, #0x14]
	ldr r2, [r4, #0x14]
	cmp r0, r2
	beq _08141644
	movs r3, #0x81
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	cmp r1, r0
	beq _08141654
	ldr r0, [r0, #0x14]
	cmp r0, r2
	bne _08141654
_08141644:
	ldr r0, _08141650 @ =0x081416B1
	str r0, [r5, #0x00]
	b _0814169A
	.byte 0x00, 0x00
_0814164C: .4byte 0x00007FFF
_08141650: .4byte sub_81416B0
_08141654:
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrh r1, [r0, #0x1A]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	b _0814166C
_08141668:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0814166C:
	adds r0, r4, #0x0
	bl sub_813B4C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814169A
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x28]
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r1, r6, r3
	strh r0, [r1, #0x00]
	ldr r0, _081416A8 @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _081416AC @ =0x08141509
	str r0, [r5, #0x0C]
_0814169A:
	add sp, #0x014
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081416A8: .4byte sub_813B1E8
_081416AC: .4byte sub_8141508
	thumb_func_start sub_81416B0
sub_81416B0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r9, r2
	adds r7, r6, #0x0
	adds r7, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081416E2
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _081416EE
_081416E2:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081416EE:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	ldr r2, _0814172C @ =0x03001038
	ldr r0, _08141730 @ =0x0819832C
	ldr r1, _08141734 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r6, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141738
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0814173C
_0814172C: .4byte 0x03001038
_08141730: .4byte 0x0819832C
_08141734: .4byte 0x08198220
_08141738:
	movs r1, #0x01
	negs r1, r1
_0814173C:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldr r2, _081417E8 @ =0x03001038
	ldr r0, _081417EC @ =0x0819832C
	ldr r1, _081417F0 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, r4
	beq _08141772
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
_08141772:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r3, r7, r2
	movs r5, #0x00
	strh r0, [r3, #0x00]
	ldrh r0, [r3, #0x00]
	add r0, r8
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r6, r1
	ldr r1, [r4, #0x00]
	ldrh r0, [r3, #0x00]
	add r0, r8
	adds r0, #0x22
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r5, [sp, #0x000]
	movs r1, #0x03
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r0, _081417F4 @ =0x081427AD
	mov r2, r9
	str r0, [r2, #0x00]
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081417E8: .4byte 0x03001038
_081417EC: .4byte 0x0819832C
_081417F0: .4byte 0x08198220
_081417F4: .4byte sub_81427AC
	thumb_func_start sub_81417F8
sub_81417F8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	mov r10, r2
	movs r0, #0x58
	adds r0, r0, r6
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r9, r0
	movs r0, #0xE8
	lsls r0, r0, #0x01
	adds r5, r6, r0
	ldrh r0, [r5, #0x00]
	add r0, r9
	adds r0, #0x2E
	ldrb r0, [r0, #0x00]
	adds r1, #0x22
	adds r2, r6, r1
	movs r1, #0x00
	strh r0, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r6, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r1, [sp, #0x000]
	movs r1, #0x03
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r4, #0x00]
	ldrh r0, [r5, #0x00]
	add r0, r9
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r7, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814188E
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _0814189A
_0814188E:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814189A:
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r7, [r0, #0x28]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r6, r1
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r5, #0x00
	str r5, [sp, #0x000]
	movs r1, #0x03
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r3, [r0, #0x3A]
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	mov r0, sp
	strb r5, [r0, #0x00]
	adds r0, r6, #0x0
	bl sub_813A284
	movs r1, #0xC2
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xC6
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r6, #0x14]
	str r0, [r1, #0x00]
	movs r1, #0xC8
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r6, #0x18]
	str r0, [r1, #0x00]
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x11
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08141944 @ =0x08141949
	mov r1, r10
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08141944: .4byte sub_8141948
	thumb_func_start sub_8141948
sub_8141948:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08141A34
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _0814198E
	b _08141C1A
_0814198E:
	subs r2, #0x04
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _081419A0
	b _08141C1A
_081419A0:
	subs r2, #0x02
	adds r0, r5, r2
	ldrh r0, [r0, #0x00]
	add r0, r10
	adds r0, #0x2E
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08141A00 @ =0x03001038
	ldr r0, _08141A04 @ =0x0819832C
	ldr r1, _08141A08 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141A0C
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08141A10
	.byte 0x00, 0x00
_08141A00: .4byte 0x03001038
_08141A04: .4byte 0x0819832C
_08141A08: .4byte 0x08198220
_08141A0C:
	movs r1, #0x01
	negs r1, r1
_08141A10:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r9
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _08141C1A
_08141A34:
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _08141A48
	b _08141C14
_08141A48:
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _08141A80 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141AAA
	add r4, sp, #0x014
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08141A88
	ldr r0, _08141A84 @ =0x08141C31
	mov r2, r8
	str r0, [r2, #0x00]
	b _08141C1A
	.byte 0x00, 0x00
_08141A80: .4byte 0x00007FFF
_08141A84: .4byte sub_8141C30
_08141A88:
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r6, [r0, #0x28]
	ldr r0, [r6, #0x14]
	ldr r1, [r5, #0x14]
	cmp r0, r1
	beq _08141AC0
	movs r2, #0x81
	lsls r2, r2, #0x02
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	cmp r6, r0
	beq _08141AB8
	ldr r0, [r0, #0x14]
	cmp r0, r1
	beq _08141AB8
_08141AAA:
	ldr r0, _08141AB4 @ =0x08141C31
	mov r1, r8
	str r0, [r1, #0x00]
	b _08141C1A
	.byte 0x00, 0x00
_08141AB4: .4byte sub_8141C30
_08141AB8:
	movs r2, #0x81
	lsls r2, r2, #0x02
	adds r0, r7, r2
	ldr r6, [r0, #0x00]
_08141AC0:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	add r0, r9
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	beq _08141B52
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08141B20 @ =0x03001038
	ldr r0, _08141B24 @ =0x0819832C
	ldr r1, _08141B28 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141B2C
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08141B30
_08141B20: .4byte 0x03001038
_08141B24: .4byte 0x0819832C
_08141B28: .4byte 0x08198220
_08141B2C:
	movs r1, #0x01
	negs r1, r1
_08141B30:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r4, [r0, #0x32]
	b _08141B90
_08141B52:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r5, r1
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r3, [sp, #0x000]
	movs r1, #0x03
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r4, [r0, #0x3A]
_08141B90:
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141BB4
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08141BB6
_08141BB4:
	movs r0, #0xFF
_08141BB6:
	movs r3, #0x00
	strb r0, [r5, #0x02]
	ldr r2, _08141C2C @ =0x00000242
	adds r0, r6, r2
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x04
	ldr r1, [r6, #0x0C]
	adds r1, r1, r0
	adds r2, #0x02
	adds r0, r6, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r0, r0, #0x04
	ldr r2, [r6, #0x10]
	adds r2, r2, r0
	mov r0, sp
	strb r3, [r0, #0x00]
	adds r0, r5, #0x0
	adds r3, r4, #0x0
	bl sub_813A284
	movs r3, #0xBF
	lsls r3, r3, #0x01
	add r3, r9
	ldrb r2, [r3, #0x00]
	lsrs r1, r2, #0x04
	movs r0, #0x01
	eors r1, r0
	ands r1, r0
	lsls r1, r1, #0x04
	movs r0, #0x11
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	add r0, r10
	adds r0, #0x2E
	ldrb r0, [r0, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
_08141C14:
	adds r0, r5, #0x0
	bl sub_813B650
_08141C1A:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08141C2C: .4byte 0x00000242
	thumb_func_start sub_8141C30
sub_8141C30:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r1, #0x0
	mov r8, r2
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x42
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141CA6
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08141CA8
_08141CA6:
	movs r0, #0xFF
_08141CA8:
	strb r0, [r4, #0x02]
	ldr r2, _08141CF0 @ =0x03001038
	ldr r0, _08141CF4 @ =0x0819832C
	ldr r1, _08141CF8 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r6, r1, r0
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xC4
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08141CFC
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08141D00
	.byte 0x00, 0x00
_08141CF0: .4byte 0x03001038
_08141CF4: .4byte 0x0819832C
_08141CF8: .4byte 0x08198220
_08141CFC:
	movs r1, #0x01
	negs r1, r1
_08141D00:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r6
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	adds r0, #0x46
	ldrh r3, [r0, #0x00]
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	ldr r0, _08141D50 @ =0x08142761
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08141D50: .4byte sub_8142760
	thumb_func_start sub_8141D54
sub_8141D54:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	str r2, [sp, #0x018]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r4, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r3, r4, r2
	strh r0, [r3, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08141DEC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	adds r0, r0, r5
	adds r0, #0x28
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r0, [r0, #0x2C]
	mov r9, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	adds r0, r0, r5
	adds r0, #0x34
	ldrb r0, [r0, #0x00]
	mov r8, r0
	adds r0, r5, #0x0
	adds r0, #0x36
	ldrb r6, [r0, #0x00]
	adds r0, #0x01
	ldrb r5, [r0, #0x00]
	movs r2, #0x04
	b _08141E42
_08141DEC:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r3, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x00]
	mov r9, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x30]
	mov r8, r0
	movs r2, #0xA0
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r6, [r0, #0x00]
	ldr r1, _08141E58 @ =0x00000141
	adds r0, r4, r1
	ldrb r5, [r0, #0x00]
	movs r2, #0x00
_08141E42:
	mov r10, r2
	adds r0, r7, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141E5C
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08141E68
_08141E58: .4byte 0x00000141
_08141E5C:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08141E68:
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r2, [r0, #0x28]
	mov r0, r9
	str r0, [sp, #0x000]
	lsls r0, r6, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	lsls r0, r5, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	mov r3, r8
	bl sub_813AA5C
	ldr r2, _08141ED4 @ =0x03001038
	ldr r0, _08141ED8 @ =0x0819832C
	ldr r1, _08141EDC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	mov r2, r10
	lsls r0, r2, #0x18
	asrs r0, r0, #0x18
	adds r1, r1, r0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r0, _08141EE0 @ =0x08141EE5
	ldr r1, [sp, #0x018]
	str r0, [r1, #0x00]
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08141ED4: .4byte 0x03001038
_08141ED8: .4byte 0x0819832C
_08141EDC: .4byte 0x08198220
_08141EE0: .4byte sub_8141EE4
	thumb_func_start sub_8141EE4
sub_8141EE4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	mov r8, r2
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r4, r0
	str r0, [sp, #0x018]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08141FCE
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08141FBA
	adds r0, r7, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08141F68
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r6, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r2, #0x0A
	ldsh r0, [r0, r2]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r4, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08141F6C
_08141F68:
	movs r0, #0x00
	b _08141F70
_08141F6C:
	mov r9, r6
	movs r0, #0x01
_08141F70:
	cmp r0, #0x00
	beq _08141FA8
	mov r1, r9
	ldr r0, [r1, #0x14]
	ldr r1, [r4, #0x14]
	cmp r0, r1
	bne _08141F8C
	ldr r0, _08141F88 @ =0x08142151
	mov r2, r8
	str r0, [r2, #0x00]
	b _08142136
	.byte 0x00, 0x00
_08141F88: .4byte sub_8142150
_08141F8C:
	movs r2, #0x81
	lsls r2, r2, #0x02
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	cmp r9, r0
	beq _08141FA8
	ldr r0, [r0, #0x14]
	cmp r0, r1
	bne _08141FA8
	ldr r0, _08141FA4 @ =0x08142151
	b _08142106
	.byte 0x00, 0x00
_08141FA4: .4byte sub_8142150
_08141FA8:
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	ldrh r1, [r0, #0x1A]
	adds r2, #0x24
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	b _08141FBE
_08141FBA:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_08141FBE:
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _0814204C
_08141FCE:
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0814205C
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _0814203C @ =0x03001038
	ldr r0, _08142040 @ =0x0819832C
	ldr r1, _08142044 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xC8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	mov r2, r10
	ldrh r0, [r2, #0x3A]
	str r0, [r1, #0x00]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08142048 @ =0x08142659
	b _08142106
	.byte 0x00, 0x00
_0814203C: .4byte 0x03001038
_08142040: .4byte 0x0819832C
_08142044: .4byte 0x08198220
_08142048: .4byte sub_8142658
_0814204C:
	movs r2, #0xC8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, [r1, #0x00]
	cmp r0, #0x00
	beq _0814205C
	subs r0, #0x01
	str r0, [r1, #0x00]
_0814205C:
	adds r0, r4, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142136
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldrb r1, [r6, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08142104
	movs r1, #0xC8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _081420F4
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r2, r10
	ldrh r2, [r2, #0x22]
	cmp r0, r2
	bcs _081420F4
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _081420E4 @ =0x03001038
	ldr r0, _081420E8 @ =0x0819832C
	ldr r1, _081420EC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r1, #0x04
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldrb r0, [r6, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r6, #0x00]
	ldr r0, _081420F0 @ =0x08142659
	b _08142106
_081420E4: .4byte 0x03001038
_081420E8: .4byte 0x0819832C
_081420EC: .4byte 0x08198220
_081420F0: .4byte sub_8142658
_081420F4:
	movs r2, #0xBF
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08142110
_08142104:
	ldr r0, _0814210C @ =0x08141D55
_08142106:
	mov r1, r8
	str r0, [r1, #0x00]
	b _08142136
_0814210C: .4byte sub_8141D54
_08142110:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x018]
	adds r0, r0, r2
	ldrh r0, [r0, #0x28]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r5, r2
	strh r0, [r1, #0x00]
	ldr r0, _08142148 @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _0814214C @ =0x08141D55
	str r0, [r1, #0x0C]
_08142136:
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142148: .4byte sub_813B1E8
_0814214C: .4byte sub_8141D54
	thumb_func_start sub_8142150
sub_8142150:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r7, [r0, #0x00]
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814217E
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _0814218A
_0814217E:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814218A:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x40
	ldrb r1, [r0, #0x00]
	ldr r2, _081421E4 @ =0x00000239
	adds r0, r5, r2
	strb r1, [r0, #0x00]
	ldr r1, [r3, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081421E8
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _081421EC
_081421E4: .4byte 0x00000239
_081421E8:
	movs r3, #0x01
	negs r3, r3
_081421EC:
	adds r2, r5, #0x0
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r3, _08142258 @ =0x03001038
	ldr r1, _0814225C @ =0x0819832C
	ldr r2, _08142260 @ =0x08198220
	subs r1, r1, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r1
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x3C
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	adds r2, #0x0E
	adds r1, r6, r2
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	ldr r0, _08142264 @ =0x08142269
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08142258: .4byte 0x03001038
_0814225C: .4byte 0x0819832C
_08142260: .4byte 0x08198220
_08142264: .4byte sub_8142268
	thumb_func_start sub_8142268
sub_8142268:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r5, r4, r2
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08142296
	b _08142390
_08142296:
	subs r0, #0x01
	strh r0, [r5, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _081422A2
	b _081423EC
_081422A2:
	add r5, sp, #0x014
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081422BC
	ldr r0, _081422B8 @ =0x08142401
	b _081423EA
	.byte 0x00, 0x00
_081422B8: .4byte sub_8142400
_081422BC:
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x28]
	movs r6, #0x85
	lsls r6, r6, #0x02
	adds r2, r4, r6
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	ldr r1, [r5, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08142304
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _08142308
_08142304:
	movs r3, #0x01
	negs r3, r3
_08142308:
	adds r2, r4, #0x0
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r3, _08142380 @ =0x03001038
	ldr r1, _08142384 @ =0x0819832C
	ldr r2, _08142388 @ =0x08198220
	subs r1, r1, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r1
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	adds r0, #0x44
	ldrh r3, [r0, #0x00]
	ldr r2, _0814238C @ =0x00000242
	adds r0, r5, r2
	movs r6, #0x00
	ldsh r1, [r0, r6]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	ldr r1, [r5, #0x0C]
	adds r1, r1, r0
	adds r2, #0x02
	adds r0, r5, r2
	movs r6, #0x00
	ldsh r2, [r0, r6]
	lsls r0, r2, #0x02
	adds r0, r0, r2
	lsls r0, r0, #0x02
	ldr r2, [r5, #0x10]
	adds r2, r2, r0
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	b _081423EC
_08142380: .4byte 0x03001038
_08142384: .4byte 0x0819832C
_08142388: .4byte 0x08198220
_0814238C: .4byte 0x00000242
_08142390:
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081423EC
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r2, #0x12
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _081423D8 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081423E8
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	add r0, r8
	adds r0, #0x58
	ldrb r0, [r0, #0x00]
	strh r0, [r5, #0x00]
	ldr r0, _081423DC @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _081423E0 @ =0x0813B361
	str r0, [r6, #0x0C]
	ldr r0, _081423E4 @ =0x08141D55
	str r0, [r6, #0x04]
	b _081423EC
_081423D8: .4byte 0x00007FFF
_081423DC: .4byte sub_813B1E8
_081423E0: .4byte sub_813B360
_081423E4: .4byte sub_8141D54
_081423E8:
	ldr r0, _081423FC @ =0x081424E9
_081423EA:
	str r0, [r6, #0x00]
_081423EC:
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081423FC: .4byte sub_81424E8
	thumb_func_start sub_8142400
sub_8142400:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x010
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	ldr r0, _081424B4 @ =0x03001038
	mov r8, r0
	ldr r1, _081424B8 @ =0x0819832C
	ldr r0, _081424BC @ =0x08198220
	subs r7, r1, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r7
	ldr r0, _081424C0 @ =0x000002FA
	adds r4, r5, r0
	movs r1, #0x00
	ldsh r0, [r4, r1]
	movs r1, #0x80
	lsls r1, r1, #0x01
	bl _call_via_r2
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r1, _081424C4 @ =0x0000030A
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	ldrh r2, [r4, #0x00]
	adds r0, r0, r2
	strh r0, [r4, #0x00]
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081424D8
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r7
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	mov r0, sp
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _081424C8 @ =0x00007FFF
	mov r0, sp
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081424D4
	ldr r0, _081424CC @ =0x0813B361
	str r0, [r6, #0x00]
	ldr r0, _081424D0 @ =0x08141D55
	str r0, [r6, #0x04]
	b _081424D8
	.byte 0x00, 0x00
_081424B4: .4byte 0x03001038
_081424B8: .4byte 0x0819832C
_081424BC: .4byte 0x08198220
_081424C0: .4byte 0x000002FA
_081424C4: .4byte 0x0000030A
_081424C8: .4byte 0x00007FFF
_081424CC: .4byte sub_813B360
_081424D0: .4byte sub_8141D54
_081424D4:
	ldr r0, _081424E4 @ =0x081424E9
	str r0, [r6, #0x00]
_081424D8:
	add sp, #0x010
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081424E4: .4byte sub_81424E8
	thumb_func_start sub_81424E8
sub_81424E8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r1, #0x0
	mov r8, r2
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	adds r0, #0x4C
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814255E
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08142560
_0814255E:
	movs r0, #0xFF
_08142560:
	strb r0, [r4, #0x02]
	ldr r2, _081425A8 @ =0x03001038
	ldr r0, _081425AC @ =0x0819832C
	ldr r1, _081425B0 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r6, r1, r0
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	movs r1, #0xC4
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081425B4
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _081425B8
	.byte 0x00, 0x00
_081425A8: .4byte 0x03001038
_081425AC: .4byte 0x0819832C
_081425B0: .4byte 0x08198220
_081425B4:
	movs r1, #0x01
	negs r1, r1
_081425B8:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r6
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	adds r0, #0x50
	ldrh r3, [r0, #0x00]
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	ldr r0, _08142608 @ =0x0814260D
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08142608: .4byte sub_814260C
	thumb_func_start sub_814260C
sub_814260C:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142646
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r6
	adds r0, #0x58
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _0814264C @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _08142650 @ =0x0813B361
	str r0, [r5, #0x0C]
	ldr r0, _08142654 @ =0x08141D55
	str r0, [r5, #0x04]
_08142646:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0814264C: .4byte sub_813B1E8
_08142650: .4byte sub_813B360
_08142654: .4byte sub_8141D54
	thumb_func_start sub_8142658
sub_8142658:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x24
	ldsh r3, [r0, r1]
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	bl sub_8046A90__11FieldObjectiiUsUs
	adds r0, r4, #0x0
	bl sub_8046D18__11FieldObject
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081426A0 @ =0x08142EFD
	str r0, [r5, #0x00]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081426A0: .4byte sub_8142EFC
	thumb_func_start sub_81426A4
sub_81426A4:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _081426F8 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r2, #0x00
	strh r2, [r0, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r3, r4, r0
	ldrb r1, [r3, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r1, #0xF4
	lsls r1, r1, #0x01
	adds r0, r4, r1
	str r2, [r0, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _081426FC @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08142700 @ =0x08141D55
	str r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081426F8: .4byte 0x0000033E
_081426FC: .4byte sub_813B380
_08142700: .4byte sub_8141D54
	thumb_func_start sub_8142704
sub_8142704:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814274C
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142750
_0814274C:
	movs r0, #0x00
	b _08142758
_08142750:
	cmp r7, #0x00
	beq _08142756
	str r4, [r7, #0x00]
_08142756:
	movs r0, #0x01
_08142758:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8142760
sub_8142760:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814279A
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r6
	adds r0, #0x4E
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _081427A0 @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _081427A4 @ =0x0813B361
	str r0, [r5, #0x0C]
	ldr r0, _081427A8 @ =0x08141509
	str r0, [r5, #0x04]
_0814279A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081427A0: .4byte sub_813B1E8
_081427A4: .4byte sub_813B360
_081427A8: .4byte sub_8141508
	thumb_func_start sub_81427AC
sub_81427AC:
	push {lr}
	adds r3, r1, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081427D8
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r3, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081427D8
	ldr r0, _081427DC @ =0x081417F9
	str r0, [r2, #0x00]
_081427D8:
	pop {r0}
	bx r0
_081427DC: .4byte sub_81417F8
	thumb_func_start sub_81427E0
sub_81427E0:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _08142810 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08142814 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08142818 @ =0x08141509
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_08142810: .4byte 0x0000033E
_08142814: .4byte sub_813B380
_08142818: .4byte sub_8141508
	thumb_func_start sub_814281C
sub_814281C:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	bne _0814286E
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r6
	adds r0, #0x44
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08142874 @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _08142878 @ =0x0813B361
	str r0, [r5, #0x0C]
	ldr r0, _0814287C @ =0x081428FD
	str r0, [r5, #0x04]
_0814286E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08142874: .4byte sub_813B1E8
_08142878: .4byte sub_813B360
_0814287C: .4byte sub_81428FC
	thumb_func_start sub_8142880
sub_8142880:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x008
	mov r12, r1
	mov r8, r2
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	ldr r3, [r0, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r12
	ldr r1, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	add r2, r12
	ldrh r0, [r2, #0x00]
	adds r0, r0, r3
	adds r0, #0x38
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	movs r6, #0x00
	strb r0, [r1, #0x00]
	ldrh r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r3
	ldrh r5, [r0, #0x3C]
	movs r0, #0xEE
	lsls r0, r0, #0x01
	add r0, r12
	ldr r1, [r0, #0x00]
	movs r0, #0xF0
	lsls r0, r0, #0x01
	add r0, r12
	ldr r2, [r0, #0x00]
	movs r0, #0xF2
	lsls r0, r0, #0x01
	add r0, r12
	movs r4, #0xF4
	lsls r4, r4, #0x01
	add r4, r12
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r3, r3, r0
	str r5, [sp, #0x000]
	add r0, sp, #0x004
	strb r6, [r0, #0x00]
	mov r0, r12
	bl sub_813A44C
	ldr r0, _081428F8 @ =0x0814281D
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081428F8: .4byte sub_814281C
	thumb_func_start sub_81428FC
sub_81428FC:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	adds r6, r1, #0x0
	mov r8, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r5, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r1, [r0, #0x30]
	adds r0, r6, #0x0
	adds r2, r5, #0x0
	bl sub_813A5C8
	ldr r0, _08142948 @ =0x081411BD
	mov r1, r8
	str r0, [r1, #0x00]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08142948: .4byte sub_81411BC
	thumb_func_start sub_814294C
sub_814294C:
	push {r4, r5, lr}
	adds r5, r1, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	ldr r3, _081429B0 @ =0x0000033E
	adds r2, r5, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	bl sub_8139AA0
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r2, #0x00
	str r2, [r0, #0x00]
	adds r4, #0x23
	ldrb r1, [r4, #0x00]
	movs r3, #0xBE
	lsls r3, r3, #0x02
	adds r0, r5, r3
	strh r1, [r0, #0x00]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	strh r2, [r0, #0x00]
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldr r0, _081429B4 @ =0x081410D1
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _081429B8 @ =0x081428FD
	str r0, [r1, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_081429B0: .4byte 0x0000033E
_081429B4: .4byte sub_81410D0
_081429B8: .4byte sub_81428FC
	thumb_func_start sub_81429BC
sub_81429BC:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	movs r0, #0xD8
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldr r5, [r4, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r2, r6, r1
	strh r0, [r2, #0x00]
	adds r1, #0xC4
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	adds r0, r0, r5
	ldrb r0, [r0, #0x1A]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r2, #0x00]
	ldr r1, [r4, #0x00]
	adds r0, r0, r1
	ldrb r0, [r0, #0x16]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _08142A0C @ =0x081407A1
	str r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08142A0C: .4byte sub_81407A0
	thumb_func_start sub_8142A10
sub_8142A10:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x010
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrb r5, [r0, #0x0B]
	movs r4, #0x00
	cmp r4, r5
	bcs _08142A62
_08142A28:
	lsls r3, r4, #0x13
	movs r0, #0xC0
	lsls r0, r0, #0x0C
	adds r3, r3, r0
	lsrs r3, r3, #0x10
	mov r0, sp
	adds r1, r6, #0x0
	movs r2, #0x22
	bl sub_8139BB0
	mov r0, sp
	adds r1, r7, #0x0
	ldr r2, _08142A54 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08142A58
	movs r0, #0x01
	b _08142A64
	.byte 0x00, 0x00
_08142A54: .4byte 0x00007FFF
_08142A58:
	adds r0, r4, #0x1
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, r5
	bcc _08142A28
_08142A62:
	movs r0, #0x00
_08142A64:
	add sp, #0x010
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start nullsub_8
nullsub_8: @ 08142A6C
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_8142A70
sub_8142A70:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r1, #0x0
	adds r0, r6, #0x0
	bl sub_8139AA0
	ldr r0, _08142AF8 @ =0x0000020D
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	movs r5, #0x00
	strh r5, [r0, #0x00]
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r6, r1
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r5, [sp, #0x000]
	movs r1, #0x03
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _08142AFC @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r6, r0
	ldr r0, _08142B00 @ =0x0813FBE9
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142AF8: .4byte 0x0000020D
_08142AFC: .4byte sub_813B380
_08142B00: .4byte sub_813FBE8
	thumb_func_start sub_8142B04
sub_8142B04:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _08142B40 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08142B44 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08142B48 @ =0x0813FDF5
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142B40: .4byte 0x0000033E
_08142B44: .4byte sub_813B380
_08142B48: .4byte sub_813FDF4
	thumb_func_start sub_8142B4C
sub_8142B4C:
	push {r4, lr}
	adds r3, r1, #0x0
	ldr r0, [r3, #0x18]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r0, r0, r1
	str r0, [r3, #0x18]
	ldr r1, [r3, #0x14]
	adds r1, r1, r0
	movs r4, #0xB5
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldr r0, [r0, #0x00]
	cmp r1, r0
	blt _08142B78
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldr r1, _08142B80 @ =0x0813E505
	str r1, [r0, #0x00]
	ldr r0, _08142B84 @ =0x0813E619
	str r0, [r2, #0x00]
_08142B78:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142B80: .4byte sub_813E504
_08142B84: .4byte sub_813E618
	thumb_func_start sub_8142B88
sub_8142B88:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	add sp, #-0x004
	adds r6, r1, #0x0
	mov r8, r2
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r5, r6, r0
	ldr r0, [r5, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r4, #0x00
	str r4, [sp, #0x000]
	movs r2, #0x02
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r5, #0x00]
	bl sprite_update__FP6Sprite
	str r4, [r6, #0x18]
	ldr r0, _08142BC8 @ =0x08142F75
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08142BC8: .4byte sub_8142F74
	thumb_func_start sub_8142BCC
sub_8142BCC:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142C06
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r6
	adds r0, #0x6C
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08142C0C @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _08142C10 @ =0x0813B361
	str r0, [r5, #0x0C]
	ldr r0, _08142C14 @ =0x0813E619
	str r0, [r5, #0x04]
_08142C06:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08142C0C: .4byte sub_813B1E8
_08142C10: .4byte sub_813B360
_08142C14: .4byte sub_813E618
	thumb_func_start sub_8142C18
sub_8142C18:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	bne _08142C7C
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _08142C6C @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08142C78
	ldr r0, _08142C70 @ =0x0813B361
	str r0, [r5, #0x00]
	ldr r0, _08142C74 @ =0x0813E619
	str r0, [r5, #0x04]
	b _08142C7C
_08142C6C: .4byte 0x00007FFF
_08142C70: .4byte sub_813B360
_08142C74: .4byte sub_813E618
_08142C78:
	ldr r0, _08142C84 @ =0x0813F85D
	str r0, [r5, #0x00]
_08142C7C:
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_08142C84: .4byte sub_813F85C
	thumb_func_start sub_8142C88
sub_8142C88:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r3
	mov r12, r0
	ldr r1, [r3, #0x18]
	cmp r1, #0x00
	ble _08142CC0
	movs r5, #0xB7
	lsls r5, r5, #0x02
	adds r2, r3, r5
	movs r5, #0x00
	ldsh r0, [r2, r5]
	subs r0, r1, r0
	str r0, [r3, #0x18]
	cmp r0, #0x00
	bgt _08142CB2
	movs r0, #0x00
	str r0, [r3, #0x18]
	b _08142CC0
_08142CB2:
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
_08142CC0:
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r12
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08142CE4
	ldr r5, _08142CEC @ =0x0000033E
	adds r2, r3, r5
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x04]
	str r0, [r4, #0x00]
_08142CE4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142CEC: .4byte 0x0000033E
	thumb_func_start sub_8142CF0
sub_8142CF0:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r4, r2, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142D04
	ldr r0, _08142D0C @ =0x0813E975
	str r0, [r4, #0x00]
_08142D04:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142D0C: .4byte sub_813E974
	thumb_func_start sub_8142D10
sub_8142D10:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r7, r1, #0x0
	adds r6, r2, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08142D5E
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	cmp r6, #0x00
	beq _08142D36
	str r4, [r6, #0x00]
_08142D36:
	add r0, sp, #0x004
	adds r1, r7, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r7, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142D62
_08142D5E:
	movs r0, #0x00
	b _08142D64
_08142D62:
	movs r0, #0x01
_08142D64:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8142D6C
sub_8142D6C:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	mov r0, sp
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	mov r0, sp
	movs r1, #0x08
	ldsh r2, [r0, r1]
	movs r1, #0x0A
	ldsh r3, [r0, r1]
	adds r1, r4, #0x0
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142DA0
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142DA4
_08142DA0:
	ldr r0, _08142DAC @ =0x0813E05D
	str r0, [r5, #0x00]
_08142DA4:
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_08142DAC: .4byte sub_813E05C
	thumb_func_start sub_8142DB0
sub_8142DB0:
	push {r4, r5, lr}
	add sp, #-0x004
	mov r12, r1
	adds r4, r2, #0x0
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r2, [r0, #0x00]
	subs r1, #0x24
	add r1, r12
	mov r3, r12
	ldr r0, [r3, #0x0C]
	str r0, [r1, #0x00]
	movs r1, #0xF0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r0, [r3, #0x10]
	str r0, [r1, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r0, [r0, #0x00]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	add r1, r12
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r3, [r0, #0x2A]
	ldr r5, _08142E20 @ =0x00000242
	adds r0, r2, r5
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r0, r0, #0x04
	ldr r1, [r2, #0x0C]
	adds r1, r1, r0
	adds r5, #0x02
	adds r0, r2, r5
	movs r5, #0x00
	ldsh r0, [r0, r5]
	lsls r0, r0, #0x04
	ldr r2, [r2, #0x10]
	adds r2, r2, r0
	mov r5, sp
	movs r0, #0x00
	strb r0, [r5, #0x00]
	mov r0, r12
	bl sub_813A284
	ldr r0, _08142E24 @ =0x08142FC9
	str r0, [r4, #0x00]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142E20: .4byte 0x00000242
_08142E24: .4byte sub_8142FC8
	thumb_func_start sub_8142E28
sub_8142E28:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08142E60
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r3, r0
	movs r0, #0xC0
	lsls r0, r0, #0x03
	strh r0, [r1, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r3, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08142E68 @ =0x0813E2A5
	str r0, [r4, #0x00]
_08142E60:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142E68: .4byte sub_813E2A4
	thumb_func_start sub_8142E6C
sub_8142E6C:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _08142EA8 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08142EAC @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08142EB0 @ =0x0813E05D
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142EA8: .4byte 0x0000033E
_08142EAC: .4byte sub_813B380
_08142EB0: .4byte sub_813E05C
	thumb_func_start sub_8142EB4
sub_8142EB4:
	.byte 0x70, 0x47, 0x00, 0x00, 0x0A, 0x1C, 0xE9, 0x20, 0x40, 0x00, 0x11, 0x18, 0x1E, 0x20, 0x08, 0x80
	.byte 0xD0, 0x20, 0x40, 0x00, 0x11, 0x18, 0x08, 0x48, 0x08, 0x60, 0xD4, 0x20, 0x40, 0x00, 0x11, 0x18
	.byte 0x06, 0x48, 0x08, 0x60, 0x06, 0x48, 0x11, 0x18, 0x3E, 0x38, 0x08, 0x80, 0x54, 0x38, 0x11, 0x18
	.byte 0x04, 0x48, 0x08, 0x60, 0x70, 0x47, 0x00, 0x00, 0xE9, 0xB1, 0x13, 0x08, 0x61, 0xB3, 0x13, 0x08
	.byte 0x3E, 0x02, 0x00, 0x00, 0xC1, 0xB2, 0x13, 0x08
	thumb_func_start sub_8142EFC
sub_8142EFC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r5, r4, r2
	ldrb r1, [r5, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08142F4E
	adds r0, r4, #0x0
	bl sub_8047A3C__11FieldObject
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142F68
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r0, r6, #0x0
	adds r0, #0x27
	ldrb r0, [r0, #0x00]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	bl sub_8046A90__11FieldObjectiiUsUs
	adds r0, r4, #0x0
	bl sub_8046D18__11FieldObject
	ldrb r0, [r5, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r5, #0x00]
	b _08142F68
_08142F4E:
	adds r0, r4, #0x0
	bl sub_8047A3C__11FieldObject
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08142F68
	ldrh r0, [r6, #0x38]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08142F70 @ =0x08141D55
	str r0, [r7, #0x00]
_08142F68:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08142F70: .4byte sub_8141D54
	thumb_func_start sub_8142F74
sub_8142F74:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	add r4, sp, #0x010
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08142FB6
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	mov r0, sp
	adds r1, r6, #0x0
	movs r2, #0x22
	movs r3, #0x0C
	bl sub_8139BB0
	ldr r2, _08142FC0 @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08142FB6
	ldr r0, _08142FC4 @ =0x0813FA69
	str r0, [r7, #0x00]
_08142FB6:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08142FC0: .4byte 0x00007FFF
_08142FC4: .4byte sub_813FA68
	thumb_func_start sub_8142FC8
sub_8142FC8:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r5, r1, #0x0
	adds r4, r2, #0x0
	adds r0, r5, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08143044
	mov r0, sp
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x42
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r5, r2
	strh r0, [r1, #0x00]
	ldr r2, _08143024 @ =0x00007FFF
	mov r0, sp
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143038
	ldr r0, _08143028 @ =0x0813B1E9
	str r0, [r4, #0x00]
	ldr r0, _0814302C @ =0x08143059
	str r0, [r4, #0x0C]
	ldr r0, _08143030 @ =0x0813B361
	str r0, [r4, #0x08]
	ldr r0, _08143034 @ =0x0813E05D
	str r0, [r4, #0x04]
	b _08143044
_08143024: .4byte 0x00007FFF
_08143028: .4byte sub_813B1E8
_0814302C: .4byte sub_8143058
_08143030: .4byte sub_813B360
_08143034: .4byte sub_813E05C
_08143038:
	ldr r0, _0814304C @ =0x0813B1E9
	str r0, [r4, #0x00]
	ldr r0, _08143050 @ =0x08143059
	str r0, [r4, #0x0C]
	ldr r0, _08143054 @ =0x0813E339
	str r0, [r4, #0x08]
_08143044:
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_0814304C: .4byte sub_813B1E8
_08143050: .4byte sub_8143058
_08143054: .4byte sub_813E338
	thumb_func_start sub_8143058
sub_8143058:
	push {r4, r5, lr}
	add sp, #-0x004
	mov r12, r1
	adds r5, r2, #0x0
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	ldr r2, [r0, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	add r4, r12
	ldr r1, [r4, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r0, [r0, #0x00]
	adds r0, r0, r2
	adds r0, #0x32
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	movs r3, #0x00
	strb r0, [r1, #0x00]
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r12
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r4, #0x00]
	str r3, [sp, #0x000]
	movs r1, #0x05
	movs r2, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r0, _081430C8 @ =0x081430CD
	str r0, [r5, #0x00]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081430C8: .4byte sub_81430CC
	thumb_func_start sub_81430CC
sub_81430CC:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x2C
	ldsh r1, [r0, r2]
	ldr r0, _08143124 @ =0x0000018F
	cmp r1, r0
	ble _0814311A
	adds r0, #0xE5
	adds r1, r5, r0
	movs r2, #0x00
	movs r0, #0x90
	lsls r0, r0, #0x05
	strh r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	str r2, [sp, #0x000]
	movs r1, #0x05
	movs r2, #0x07
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r6, #0x08]
	str r0, [r6, #0x00]
_0814311A:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08143124: .4byte 0x0000018F
	thumb_func_start sub_8143128
sub_8143128:
	push {r4, r5, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r3
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081431BA
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r3, [r0, #0x00]
	add r0, sp, #0x008
	movs r1, #0x1A
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	movs r1, #0x1B
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	movs r1, #0x1C
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	movs r1, #0x1D
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	movs r1, #0x1E
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	movs r1, #0x1F
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r4, #0x08
	ldsh r3, [r0, r4]
	movs r4, #0x0A
	ldsh r1, [r0, r4]
	str r1, [sp, #0x000]
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081431BA
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _081431C4 @ =0x08143315
	str r0, [r1, #0x00]
	movs r4, #0xCE
	lsls r4, r4, #0x01
	adds r1, r5, r4
	ldr r0, _081431C8 @ =0x081431CD
	str r0, [r1, #0x00]
_081431BA:
	add sp, #0x018
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081431C4: .4byte sub_8143314
_081431C8: .4byte sub_81431CC
	thumb_func_start sub_81431CC
sub_81431CC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r4, #0x0
	adds r7, #0x58
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r6, r4, r0
	ldr r3, [r6, #0x00]
	adds r0, r5, #0x0
	adds r2, r6, #0x0
	bl _call_via_r3
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _081432BE
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081432B4
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	movs r5, #0xD8
	lsls r5, r5, #0x01
	adds r0, r4, r5
	ldr r3, [r0, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x36
	add r0, sp, #0x008
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x37
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	adds r1, r3, #0x0
	adds r1, #0x38
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	adds r1, r3, #0x0
	adds r1, #0x39
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	adds r1, r3, #0x0
	adds r1, #0x3A
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	adds r1, r3, #0x0
	adds r1, #0x3B
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r5, #0x0A
	ldsh r1, [r0, r5]
	str r1, [sp, #0x000]
	adds r1, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081432B4
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _081432A8 @ =0x081432CD
	str r0, [r1, #0x00]
	movs r2, #0xCE
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, _081432AC @ =0x08143375
	str r0, [r1, #0x00]
	ldr r1, _081432B0 @ =0x081392F5
	str r1, [r6, #0x00]
	movs r5, #0xD2
	lsls r5, r5, #0x01
	adds r0, r4, r5
	str r1, [r0, #0x00]
	b _081432BE
	.byte 0x00, 0x00
_081432A8: .4byte sub_81432CC
_081432AC: .4byte sub_8143374
_081432B0: .4byte sub_81392F4
_081432B4:
	movs r0, #0xA0
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _081432C8 @ =0x08143375
	str r0, [r1, #0x00]
_081432BE:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081432C8: .4byte sub_8143374
	thumb_func_start sub_81432CC
sub_81432CC:
	push {r4, lr}
	adds r4, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldr r3, [r2, #0x00]
	adds r1, r4, #0x0
	bl _call_via_r3
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r2, [r0, #0x00]
	movs r0, #0x01
	ands r0, r2
	cmp r0, #0x00
	bne _081432FC
	lsls r1, r2, #0x1D
	lsrs r1, r1, #0x1F
	lsls r0, r2, #0x1C
	lsrs r0, r0, #0x1F
	ands r0, r1
	cmp r0, #0x00
	beq _0814330C
_081432FC:
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r2, #0xCE
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	str r1, [r0, #0x00]
_0814330C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8143314
sub_8143314:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r0, r6, #0x0
	movs r1, #0x10
	bl sub_81387C8
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r4, r6, r0
	movs r1, #0xCE
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r1, _08143370 @ =0x08136D01
	str r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r6, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	movs r1, #0x04
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r2, [r4, #0x00]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	bl _call_via_r2
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08143370: .4byte sub_8136D00
	thumb_func_start sub_8143374
sub_8143374:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _081433C8 @ =0x08143129
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _081433CC @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081433C8: .4byte sub_8143128
_081433CC: .4byte sub_8139420
	thumb_func_start sub_81433D0
sub_81433D0:
	push {r4, lr}
	ldr r2, _081433F4 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	ldr r2, _081433F8 @ =0x000002B6
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_8143374
	pop {r4}
	pop {r0}
	bx r0
_081433F4: .4byte 0x0000033E
_081433F8: .4byte 0x000002B6
	thumb_func_start sub_81433FC
sub_81433FC:
	push {r4, r5, r6, lr}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081434D0
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x28]
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r3, [r0, #0x00]
	add r0, sp, #0x004
	movs r6, #0x08
	ldsh r2, [r3, r6]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x00]
	movs r6, #0x0A
	ldsh r2, [r3, r6]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x06]
	movs r6, #0x0C
	ldsh r2, [r3, r6]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x02]
	movs r6, #0x0E
	ldsh r2, [r3, r6]
	lsls r2, r2, #0x04
	adds r2, #0x08
	strh r2, [r0, #0x04]
	ldr r2, _081434D8 @ =0x00007FFF
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081434D0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r2, #0x00]
	ldr r1, _081434DC @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r1, _081434E0 @ =0x0000020D
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x18]
	adds r0, #0x01
	str r0, [r4, #0x18]
	ldr r3, _081434E4 @ =0x0000020E
	adds r2, r4, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r6, #0xEB
	lsls r6, r6, #0x01
	adds r2, r4, r6
	ldrb r0, [r2, #0x00]
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x02
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _081434E8 @ =0x0813939D
	str r2, [r0, #0x00]
	subs r3, #0x72
	adds r1, r4, r3
	ldr r0, _081434EC @ =0x0814432D
	str r0, [r1, #0x00]
	subs r6, #0x36
	adds r0, r4, r6
	ldr r1, _081434F0 @ =0x081443D1
	str r1, [r0, #0x00]
	adds r3, #0x08
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
_081434D0:
	add sp, #0x014
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081434D8: .4byte 0x00007FFF
_081434DC: .4byte 0xFFFC7FFF
_081434E0: .4byte 0x0000020D
_081434E4: .4byte 0x0000020E
_081434E8: .4byte sub_813939C
_081434EC: .4byte sub_814432C
_081434F0: .4byte sub_81443D0
	thumb_func_start sub_81434F4
sub_81434F4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r6, r1, #0x0
	mov r8, r2
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r7, r6, r0
	ldr r0, [r7, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081435CC
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r4, r6, r1
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r5, [r0, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r2, [r7, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x0F
	movs r7, #0x84
	lsls r7, r7, #0x01
	adds r1, r6, r7
	adds r1, r1, r0
	ldrh r3, [r1, #0x00]
	ldr r7, _081435D8 @ =0x00000239
	adds r1, r6, r7
	strb r3, [r1, #0x00]
	adds r2, #0x20
	strb r3, [r2, #0x00]
	adds r4, r4, r0
	ldrh r1, [r4, #0x00]
	ldr r2, _081435DC @ =0x0000023E
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	movs r3, #0x83
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r4, #0x84
	lsls r4, r4, #0x02
	adds r2, r6, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r7, #0x18
	ldsh r0, [r5, r7]
	lsls r0, r0, #0x04
	movs r1, #0xDC
	lsls r1, r1, #0x01
	adds r2, r6, r1
	strh r0, [r2, #0x00]
	movs r3, #0x1A
	ldsh r0, [r5, r3]
	lsls r0, r0, #0x04
	subs r4, #0x56
	adds r3, r6, r4
	strh r0, [r3, #0x00]
	movs r7, #0x1C
	ldsh r0, [r5, r7]
	lsls r0, r0, #0x04
	adds r4, #0x02
	adds r1, r6, r4
	strh r0, [r1, #0x00]
	movs r7, #0x00
	ldsh r2, [r2, r7]
	lsls r2, r2, #0x08
	movs r0, #0x00
	ldsh r3, [r3, r0]
	lsls r3, r3, #0x08
	adds r0, r6, #0x0
	movs r1, #0x01
	bl sub_8137A4C
	adds r0, r6, #0x0
	bl sub_81382A8
	ldr r0, _081435E0 @ =0x0814437D
	mov r1, r8
	str r0, [r1, #0x00]
_081435CC:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081435D8: .4byte 0x00000239
_081435DC: .4byte 0x0000023E
_081435E0: .4byte sub_814437C
	thumb_func_start sub_81435E4
sub_81435E4:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	bl _call_via_r3
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _081436D8
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081436DC
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	add r4, sp, #0x008
	movs r2, #0x10
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x12
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x14
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x16
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	ldr r2, _081436CC @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081436DC
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r0, #0x18
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	movs r0, #0x19
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	movs r0, #0x1A
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	movs r0, #0x1B
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	movs r0, #0x1C
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	movs r0, #0x1D
	ldsb r0, [r1, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r2, #0x08
	ldsh r3, [r4, r2]
	movs r1, #0x0A
	ldsh r0, [r4, r1]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081436DC
	movs r2, #0xCC
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r0, _081436D0 @ =0x081442D5
	str r0, [r1, #0x00]
	movs r0, #0xCE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _081436D4 @ =0x081436E5
	str r0, [r1, #0x00]
	b _081436DC
	.byte 0x00, 0x00
_081436CC: .4byte 0x00007FFF
_081436D0: .4byte sub_81442D4
_081436D4: .4byte sub_81436E4
_081436D8:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_081436DC:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_81436E4
sub_81436E4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r5, #0x0
	adds r7, #0x58
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08143710
	add r1, sp, #0x004
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_08143710:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08143746
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08143748
_08143746:
	ldr r1, _08143864 @ =0x0000FFFF
_08143748:
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r1, r0
	beq _08143760
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r5, #0x0
	bl sub_80478AC__11FieldObjectUc
_08143760:
	movs r2, #0xA4
	lsls r2, r2, #0x01
	adds r2, r2, r7
	mov r8, r2
	ldr r3, [r2, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08143784
	b _08143882
_08143784:
	movs r2, #0xAE
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r1, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	add r4, sp, #0x008
	movs r2, #0x10
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x00]
	movs r2, #0x12
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x06]
	movs r2, #0x14
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x02]
	movs r2, #0x16
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x04
	adds r0, #0x08
	strh r0, [r4, #0x04]
	ldr r2, _08143868 @ =0x00007FFF
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143878
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	mov r12, r0
	mov r3, r12
	adds r3, #0x34
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x00]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x04]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x08]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x02]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x06]
	adds r3, #0x01
	movs r0, #0x00
	ldsb r0, [r3, r0]
	lsls r0, r0, #0x04
	strh r0, [r4, #0x0A]
	movs r1, #0x08
	ldsh r3, [r4, r1]
	movs r2, #0x0A
	ldsh r0, [r4, r2]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143878
	movs r0, #0xA0
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0814386C @ =0x0813939D
	str r0, [r1, #0x00]
	movs r2, #0xA2
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _08143870 @ =0x0814432D
	str r0, [r1, #0x00]
	ldr r0, _08143874 @ =0x0814426D
	mov r1, r8
	b _08143880
	.byte 0x00, 0x00
_08143864: .4byte 0x0000FFFF
_08143868: .4byte 0x00007FFF
_0814386C: .4byte sub_813939C
_08143870: .4byte sub_814432C
_08143874: .4byte sub_814426C
_08143878:
	movs r2, #0xA0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _08143890 @ =0x0814432D
_08143880:
	str r0, [r1, #0x00]
_08143882:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08143890: .4byte sub_814432C
	thumb_func_start sub_8143894
sub_8143894:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	ldr r0, _08143950 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r0, _08143954 @ =0x0000033D
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	movs r6, #0x08
	orrs r0, r6
	strb r0, [r1, #0x00]
	ldr r1, _08143958 @ =0x0000020D
	adds r3, r5, r1
	ldrb r1, [r3, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldrb r0, [r3, #0x00]
	orrs r0, r6
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	subs r1, #0x20
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r0, [r2, #0x00]
	ldr r1, _0814395C @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r1, _08143960 @ =0x0000020F
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08143964 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r4, r4, r1
	ldr r0, _08143968 @ =0x0814396D
	str r0, [r4, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08143950: .4byte 0x0000033E
_08143954: .4byte 0x0000033D
_08143958: .4byte 0x0000020D
_0814395C: .4byte 0xFFFC7FFF
_08143960: .4byte 0x0000020F
_08143964: .4byte sub_813B380
_08143968: .4byte sub_814396C
	thumb_func_start sub_814396C
sub_814396C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	str r2, [sp, #0x018]
	movs r0, #0x58
	adds r0, r0, r5
	mov r10, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r7, r5, r1
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r9, r0
	adds r0, r6, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081439B0
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _081439BC
_081439B0:
	movs r3, #0x82
	lsls r3, r3, #0x02
	adds r0, r6, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081439BC:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x28]
	mov r8, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r3, [r0, #0x30]
	mov r0, r9
	lsls r4, r0, #0x01
	adds r0, r4, r7
	ldrh r0, [r0, #0x00]
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	mov r2, r8
	bl sub_813AA5C
	ldr r1, _08143A40 @ =0x00000242
	adds r3, r5, r1
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	adds r6, r4, #0x0
	cmp r0, #0x00
	beq _08143A44
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _08143A48
	.byte 0x00, 0x00
_08143A40: .4byte 0x00000242
_08143A44:
	movs r3, #0x01
	negs r3, r3
_08143A48:
	adds r4, r5, #0x0
	adds r4, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r2, [r4, #0x00]
	movs r1, #0x08
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	orrs r0, r3
	strb r0, [r4, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r5, r3
	ldrb r0, [r2, #0x00]
	ands r1, r0
	movs r0, #0x03
	orrs r1, r0
	strb r1, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r3, r5, r0
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r3, #0x00]
	adds r1, r6, r7
	ldrh r1, [r1, #0x08]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldr r2, _08143ACC @ =0x03001038
	ldr r0, _08143AD0 @ =0x0819832C
	ldr r1, _08143AD4 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r10
	mov r1, r9
	strh r1, [r0, #0x00]
	ldr r0, _08143AD8 @ =0x08143ADD
	ldr r3, [sp, #0x018]
	str r0, [r3, #0x00]
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08143ACC: .4byte 0x03001038
_08143AD0: .4byte 0x0819832C
_08143AD4: .4byte 0x08198220
_08143AD8: .4byte sub_8143ADC
	thumb_func_start sub_8143ADC
sub_8143ADC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	movs r3, #0xEA
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08143B98
	add r4, sp, #0x014
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143B8C
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143B8C
	movs r3, #0xE8
	lsls r3, r3, #0x01
	adds r2, r5, r3
	ldrh r0, [r2, #0x00]
	adds r0, r0, r6
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	adds r3, #0x02
	adds r1, r5, r3
	strh r0, [r1, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	adds r0, r0, r6
	adds r0, #0x22
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	adds r3, #0x42
	adds r2, r5, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08143B88 @ =0x08143BE9
	mov r1, r9
	str r0, [r1, #0x00]
	b _08143BD0
_08143B88: .4byte sub_8143BE8
_08143B8C:
	ldrh r1, [r6, #0x1A]
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r8
	strh r1, [r0, #0x00]
	b _08143B9C
_08143B98:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_08143B9C:
	adds r0, r5, #0x0
	bl sub_813B4C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08143BD0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	mov r1, r8
	adds r1, #0xD0
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r8
	strh r0, [r1, #0x00]
	ldr r0, _08143BE0 @ =0x0813B1E9
	mov r3, r9
	str r0, [r3, #0x00]
	ldr r0, _08143BE4 @ =0x0814396D
	str r0, [r3, #0x0C]
_08143BD0:
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08143BE0: .4byte sub_813B1E8
_08143BE4: .4byte sub_814396C
	thumb_func_start sub_8143BE8
sub_8143BE8:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r4, r0
	adds r0, r6, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08143C34
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x28]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08143C2C @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _08143C30 @ =0x0814396D
	str r0, [r5, #0x0C]
	b _08143CF8
	.byte 0x00, 0x00
_08143C2C: .4byte sub_813B1E8
_08143C30: .4byte sub_814396C
_08143C34:
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08143C64
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08143C60 @ =0x08143D0D
	str r0, [r5, #0x00]
	b _08143CF8
_08143C60: .4byte sub_8143D0C
_08143C64:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r3, [r0, #0x28]
	mov r6, sp
	ldr r2, _08143CA8 @ =0x03001038
	ldr r0, _08143CAC @ =0x0819832C
	ldr r1, _08143CB0 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r5, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08143CB4
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08143CB8
_08143CA8: .4byte 0x03001038
_08143CAC: .4byte 0x0819832C
_08143CB0: .4byte 0x08198220
_08143CB4:
	movs r1, #0x01
	negs r1, r1
_08143CB8:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r5
	strb r0, [r6, #0x00]
	ldr r2, _08143D00 @ =0x03001038
	ldr r0, _08143D04 @ =0x0819832C
	ldr r1, _08143D08 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	mov r1, sp
	ldrb r1, [r1, #0x00]
	cmp r0, r1
	beq _08143CF8
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r2, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8047154__11FieldObjectii
_08143CF8:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08143D00: .4byte 0x03001038
_08143D04: .4byte 0x0819832C
_08143D08: .4byte 0x08198220
	thumb_func_start sub_8143D0C
sub_8143D0C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	str r2, [sp, #0x010]
	movs r0, #0x58
	adds r0, r0, r7
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r4, [r0, #0x00]
	ldr r0, _08143D90 @ =0x0000020D
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0xC0
	lsls r0, r0, #0x05
	adds r3, r3, r0
	movs r0, #0x01
	mov r8, r0
	str r0, [sp, #0x000]
	movs r5, #0x00
	str r5, [sp, #0x004]
	adds r0, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	mov r1, r8
	str r1, [sp, #0x004]
	str r5, [sp, #0x008]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143D94
	adds r0, r6, #0x0
	adds r1, r7, #0x0
	ldr r2, [sp, #0x010]
	bl sub_814396C
	b _08143E7A
_08143D90: .4byte 0x0000020D
_08143D94:
	adds r0, r6, #0x0
	add r1, sp, #0x00C
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143DA8
	add r0, sp, #0x00C
	ldrb r0, [r0, #0x00]
	b _08143DB4
_08143DA8:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08143DB4:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r0, [r7, #0x0C]
	subs r4, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r7, #0x10]
	subs r3, r1, r0
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r1, r7, r0
	subs r0, #0xD0
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x36]
	str r0, [r1, #0x00]
	adds r1, r4, #0x0
	cmp r4, #0x00
	bge _08143DE2
	negs r1, r4
_08143DE2:
	adds r0, r3, #0x0
	cmp r3, #0x00
	bge _08143DEA
	negs r0, r3
_08143DEA:
	cmp r1, r0
	ble _08143E10
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x04
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r4, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	b _08143E30
_08143E10:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldr r0, [r2, #0x00]
	movs r1, #0x03
	cmp r3, #0x00
	blt _08143E20
	movs r1, #0x05
_08143E20:
	adds r0, #0x21
	strb r1, [r0, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
_08143E30:
	adds r0, r7, #0x0
	bl sub_8047928__11FieldObject
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r3, r7, r0
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r3, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	add r0, r10
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _08143E8C @ =0x08144239
	ldr r1, [sp, #0x010]
	str r0, [r1, #0x00]
_08143E7A:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08143E8C: .4byte sub_8144238
	thumb_func_start sub_8143E90
sub_8143E90:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	str r2, [sp, #0x00C]
	movs r0, #0x58
	adds r0, r0, r6
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r10, r0
	movs r5, #0xD1
	lsls r5, r5, #0x02
	adds r0, r6, r5
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08143ED0
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	b _08143EDC
_08143ED0:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08143EDC:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r3, [r6, #0x0C]
	subs r0, r1, r3
	adds r1, r1, r0
	mov r12, r1
	ldr r1, [r2, #0x10]
	ldr r2, [r6, #0x10]
	subs r0, r1, r2
	adds r7, r1, r0
	movs r5, #0x80
	lsls r5, r5, #0x02
	adds r0, r4, r5
	ldr r1, [r0, #0x00]
	movs r5, #0x04
	ldsh r0, [r1, r5]
	adds r5, r3, #0x0
	cmp r0, #0x55
	bne _08143F1A
	movs r1, #0x81
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	movs r1, #0xD8
	lsls r1, r1, #0x06
	b _08143F20
_08143F1A:
	ldr r0, [r1, #0x14]
	movs r1, #0xC0
	lsls r1, r1, #0x05
_08143F20:
	adds r3, r0, r1
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x2E]
	mov r1, r12
	subs r5, r1, r5
	subs r4, r7, r2
	str r0, [sp, #0x000]
	add r1, sp, #0x004
	movs r0, #0x00
	strb r0, [r1, #0x00]
	mov r0, r8
	mov r1, r12
	adds r2, r7, #0x0
	bl sub_813A44C
	adds r1, r5, #0x0
	cmp r5, #0x00
	bge _08143F50
	negs r1, r5
_08143F50:
	adds r0, r4, #0x0
	cmp r4, #0x00
	bge _08143F58
	negs r0, r4
_08143F58:
	cmp r1, r0
	ble _08143F7E
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x04
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r5, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	b _08143F9E
_08143F7E:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldr r0, [r2, #0x00]
	movs r1, #0x03
	cmp r4, #0x00
	blt _08143F8E
	movs r1, #0x05
_08143F8E:
	adds r0, #0x21
	strb r1, [r0, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
_08143F9E:
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r5, r6, r4
	ldr r0, [r5, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r2, #0x00
	str r2, [sp, #0x000]
	movs r2, #0x01
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	add r4, r8
	ldr r1, [r4, #0x00]
	ldr r0, [r5, #0x00]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	adds r0, #0x03
	adds r1, #0x21
	strb r0, [r1, #0x00]
	ldr r3, [r4, #0x00]
	ldr r0, [r5, #0x00]
	ldrb r0, [r0, #0x11]
	movs r1, #0x40
	ands r1, r0
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	mov r0, r8
	bl sub_8047928__11FieldObject
	mov r0, r8
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	mov r0, r8
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _0814401C @ =0x08144021
	ldr r1, [sp, #0x00C]
	str r0, [r1, #0x00]
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814401C: .4byte sub_8144020
	thumb_func_start sub_8144020
sub_8144020:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	mov r9, r0
	mov r8, r1
	str r2, [sp, #0x000]
	mov r0, r8
	adds r0, #0x58
	str r0, [sp, #0x004]
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r8
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x008]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	add r0, r8
	ldr r7, [r0, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r8
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814406C
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814406C:
	ldr r1, _08144154 @ =0x00000242
	adds r0, r7, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r7, #0x0C]
	adds r0, r0, r1
	str r0, [r7, #0x0C]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r7, r3
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r7, #0x10]
	adds r0, r0, r1
	str r0, [r7, #0x10]
	adds r3, #0x98
	adds r2, r7, r3
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r7, #0x18]
	adds r0, r0, r1
	str r0, [r7, #0x18]
	movs r0, #0x92
	lsls r0, r0, #0x02
	add r0, r8
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x00C]
	ldr r1, _08144158 @ =0x00000117
	add r1, r9
	ldrb r0, [r1, #0x00]
	cmp r0, #0x00
	beq _0814417C
	movs r0, #0x8B
	lsls r0, r0, #0x01
	add r0, r9
	ldrb r0, [r0, #0x00]
	mov r12, r0
	ldrb r0, [r1, #0x00]
	add r0, r12
	cmp r12, r0
	bge _0814417C
	ldr r2, _0814415C @ =0x00000272
	mov r10, r2
	subs r3, #0x68
	adds r3, r7, r3
	str r3, [sp, #0x014]
	mov r0, r12
	str r0, [sp, #0x010]
_081440D4:
	mov r1, r12
	lsls r0, r1, #0x02
	add r0, r9
	ldr r4, [r0, #0x28]
	movs r2, #0x83
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08144164
	mov r3, r10
	adds r0, r7, r3
	ldrh r0, [r0, #0x00]
	lsrs r6, r0, #0x01
	ldr r5, [r7, #0x0C]
	adds r1, r5, r6
	adds r0, r4, r3
	ldrh r0, [r0, #0x00]
	lsrs r3, r0, #0x01
	ldr r2, [r4, #0x0C]
	subs r0, r2, r3
	cmp r1, r0
	blt _08144164
	subs r1, r5, r6
	adds r0, r2, r3
	cmp r1, r0
	bgt _08144164
	ldr r1, _08144160 @ =0x00000276
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	ldr r2, [r4, #0x10]
	subs r0, r2, r0
	ldr r1, [r7, #0x10]
	cmp r1, r0
	blt _08144164
	ldr r3, _08144160 @ =0x00000276
	adds r0, r7, r3
	ldrh r0, [r0, #0x00]
	subs r0, r1, r0
	cmp r0, r2
	bgt _08144164
	ldr r1, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r1, r0
	ldr r0, [sp, #0x014]
	ldrh r1, [r0, #0x00]
	adds r1, r3, r1
	ldr r2, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r2, r2, r0
	cmp r1, r2
	blt _08144164
	movs r1, #0x9D
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	adds r0, r2, r0
	cmp r3, r0
	bgt _08144164
	movs r2, #0x01
	str r2, [sp, #0x00C]
	b _0814417C
_08144154: .4byte 0x00000242
_08144158: .4byte 0x00000117
_0814415C: .4byte 0x00000272
_08144160: .4byte 0x00000276
_08144164:
	mov r0, r12
	adds r0, #0x01
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r12, r0
	ldr r0, _0814421C @ =0x00000117
	add r0, r9
	ldrb r0, [r0, #0x00]
	ldr r3, [sp, #0x010]
	adds r0, r3, r0
	cmp r12, r0
	blt _081440D4
_0814417C:
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldr r1, _08144220 @ =0x02000001
	ands r0, r1
	cmp r0, #0x00
	beq _081441C8
	ldr r0, [r7, #0x24]
	movs r1, #0xFC
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	bne _081441C8
	ldr r2, _08144224 @ =0x00000216
	adds r0, r7, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _081441C8
	adds r0, r7, #0x0
	adds r0, #0x25
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _081441C8
	adds r0, r7, #0x0
	adds r0, #0x4C
	ldrb r1, [r0, #0x00]
	movs r0, #0x78
	ands r0, r1
	cmp r0, #0x00
	bne _081441C8
	ldr r3, [sp, #0x00C]
	cmp r3, #0x00
	beq _0814420A
_081441C8:
	ldr r2, _08144228 @ =0x0000020D
	add r2, r8
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r7, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r7, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	ldr r1, [sp, #0x004]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r0, [r0, #0x00]
	ldr r3, [sp, #0x008]
	adds r0, r0, r3
	adds r0, #0x3E
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r1, r2
	strh r0, [r1, #0x00]
	ldr r0, _0814422C @ =0x0813B1E9
	ldr r3, [sp, #0x000]
	str r0, [r3, #0x00]
	ldr r0, _08144230 @ =0x0813B361
	str r0, [r3, #0x0C]
	ldr r0, _08144234 @ =0x0814396D
	str r0, [r3, #0x04]
_0814420A:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814421C: .4byte 0x00000117
_08144220: .4byte 0x02000001
_08144224: .4byte 0x00000216
_08144228: .4byte 0x0000020D
_0814422C: .4byte sub_813B1E8
_08144230: .4byte sub_813B360
_08144234: .4byte sub_814396C
	thumb_func_start sub_8144238
sub_8144238:
	push {lr}
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r1, [r1, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08144262
	adds r0, r1, #0x0
	adds r0, #0x20
	movs r3, #0x2A
	ldsh r1, [r1, r3]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bgt _08144262
	ldr r0, _08144268 @ =0x08143E91
	str r0, [r2, #0x00]
_08144262:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144268: .4byte sub_8143E90
	thumb_func_start sub_814426C
sub_814426C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08144292
	mov r1, sp
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_08144292:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	ldr r2, [r0, #0x0C]
	ldr r3, [r0, #0x10]
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_8137A4C
	adds r0, r5, #0x0
	bl sub_81382A8
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x02
	orrs r0, r1
	movs r1, #0x02
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081442D0 @ =0x08139365
	str r0, [r6, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081442D0: .4byte sub_8139364
	thumb_func_start sub_81442D4
sub_81442D4:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r0, r5, #0x0
	movs r1, #0x0F
	bl sub_81387C8
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r3, r5, r0
	movs r1, #0xCE
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	str r0, [r3, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, _08144328 @ =0x08136D01
	str r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r3, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144328: .4byte sub_8136D00
	thumb_func_start sub_814432C
sub_814432C:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _08144374 @ =0x081435E5
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _08144378 @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144374: .4byte sub_81435E4
_08144378: .4byte sub_8139420
	thumb_func_start sub_814437C
sub_814437C:
	push {r4, lr}
	adds r4, r1, #0x0
	bl sub_8138C8C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08144394
	adds r0, r4, #0x0
	bl sub_81382A8
	b _081443C4
_08144394:
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081443CC @ =0x0000020D
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x08
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x84
	lsls r0, r0, #0x02
	adds r3, r4, r0
	ldrb r0, [r3, #0x00]
	orrs r0, r2
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r3, #0x00]
_081443C4:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081443CC: .4byte 0x0000020D
	thumb_func_start sub_81443D0
sub_81443D0:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	ldr r0, [r4, #0x18]
	cmp r0, #0x00
	bgt _08144418
	movs r0, #0x00
	str r0, [r4, #0x18]
	ldr r0, _08144420 @ =0x0000020E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r4, #0x0
	movs r1, #0x10
	bl sub_804790C__11FieldObjectSc
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08144424 @ =0x081434F5
	str r0, [r5, #0x00]
_08144418:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144420: .4byte 0x0000020E
_08144424: .4byte sub_81434F4
	thumb_func_start sub_8144428
sub_8144428:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	ldr r0, _08144484 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x84
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08144488 @ =0x000002B6
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_81433FC
	pop {r4, r5}
	pop {r0}
	bx r0
_08144484: .4byte 0x0000033E
_08144488: .4byte 0x000002B6
	thumb_func_start sub_814448C
sub_814448C:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r3, [r2, #0x00]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldr r3, [r2, #0x00]
	cmp r3, #0x00
	beq _081444C0
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
_081444C0:
	movs r4, #0xEA
	lsls r4, r4, #0x01
	adds r1, r5, r4
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08144554
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144558
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r3, [r0, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	add r0, sp, #0x008
	movs r1, #0x18
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	movs r1, #0x19
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	movs r1, #0x1A
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	movs r1, #0x1B
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	movs r1, #0x1C
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	movs r1, #0x1D
	ldsb r1, [r3, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r4, #0x08
	ldsh r3, [r0, r4]
	movs r4, #0x0A
	ldsh r1, [r0, r4]
	str r1, [sp, #0x000]
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144558
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _0814454C @ =0x08145A59
	str r0, [r1, #0x00]
	movs r4, #0xCE
	lsls r4, r4, #0x01
	adds r1, r5, r4
	ldr r0, _08144550 @ =0x08144561
	str r0, [r1, #0x00]
	b _08144558
	.byte 0x00, 0x00
_0814454C: .4byte sub_8145A58
_08144550: .4byte sub_8144560
_08144554:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_08144558:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_8144560
sub_8144560:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x58
	mov r10, r0
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081445A0
	add r1, sp, #0x004
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r1, #0x00]
_081445A0:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x28]
	mov r9, r0
	ldr r1, [r0, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	mov r0, r9
	ldr r1, [r0, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081445DA
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _081445DC
_081445DA:
	ldr r1, _081446B8 @ =0x0000FFFF
_081445DC:
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r1, r0
	beq _081445F4
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	adds r0, r5, #0x0
	bl sub_80478AC__11FieldObjectUc
_081445F4:
	movs r4, #0xA4
	lsls r4, r4, #0x01
	mov r2, r8
	adds r7, r2, r4
	ldr r3, [r7, #0x00]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	adds r2, r7, #0x0
	bl _call_via_r3
	mov r0, r10
	adds r2, r0, r4
	ldr r3, [r2, #0x00]
	cmp r3, #0x00
	beq _0814461A
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
_0814461A:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _081446E2
	movs r0, #0xAC
	lsls r0, r0, #0x01
	add r0, r8
	ldr r2, [r0, #0x00]
	adds r1, r2, #0x0
	adds r1, #0x34
	add r0, sp, #0x008
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r1, r2, #0x0
	adds r1, #0x35
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	adds r1, r2, #0x0
	adds r1, #0x36
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	adds r1, r2, #0x0
	adds r1, #0x37
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	adds r1, r2, #0x0
	adds r1, #0x38
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	adds r1, r2, #0x0
	adds r1, #0x39
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r2, #0x0A
	ldsh r1, [r0, r2]
	str r1, [sp, #0x000]
	adds r1, r5, #0x0
	mov r2, r9
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081446C4
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081446BC @ =0x081446F9
	str r0, [r1, #0x00]
	ldr r1, _081446C0 @ =0x08136B31
	str r1, [r7, #0x00]
	movs r0, #0xA6
	lsls r0, r0, #0x01
	add r0, r8
	str r1, [r0, #0x00]
	b _081446E2
_081446B8: .4byte 0x0000FFFF
_081446BC: .4byte sub_81446F8
_081446C0: .4byte sub_8136B30
_081446C4:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081446F4 @ =0x08145AB1
	str r0, [r1, #0x00]
_081446E2:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081446F4: .4byte sub_8145AB0
	thumb_func_start sub_81446F8
sub_81446F8:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x028
	mov r9, r0
	adds r6, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r6
	mov r8, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	adds r4, r0, #0x0
	adds r4, #0x58
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _08144748 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814474C
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldr r3, [r2, #0x00]
	mov r0, r9
	adds r1, r6, #0x0
	bl _call_via_r3
	b _0814475A
_08144748: .4byte 0x00007FFF
_0814474C:
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r6, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814475A:
	movs r0, #0xA4
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldr r3, [r2, #0x00]
	cmp r3, #0x00
	beq _0814476E
	mov r0, r9
	adds r1, r6, #0x0
	bl _call_via_r3
_0814476E:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08144782
	b _081448A8
_08144782:
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r6, #0x0C]
	cmp r1, r0
	bne _0814480C
	movs r4, #0xB4
	lsls r4, r4, #0x02
	adds r0, r6, r4
	ldr r1, [r0, #0x00]
	ldr r0, [r6, #0x10]
	cmp r1, r0
	bne _0814480C
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	subs r4, #0xC4
	adds r0, r0, r4
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _0814480C
	ldr r2, _081447FC @ =0x083A05EC
	ldr r1, _08144800 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x04
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r6, #0x0
	movs r1, #0x10
	bl sub_804790C__11FieldObjectSc
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144804 @ =0x0814494D
	str r0, [r1, #0x00]
	movs r1, #0xA2
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144808 @ =0x081459FD
	b _08144890
	.byte 0x00, 0x00
_081447FC: .4byte 0x083A05EC
_08144800: .4byte 0x00000216
_08144804: .4byte sub_814494C
_08144808: .4byte sub_81459FC
_0814480C:
	ldr r4, _08144868 @ =0x00000213
	adds r0, r6, r4
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1B
	lsrs r0, r0, #0x1C
	movs r1, #0x03
	ands r0, r1
	cmp r0, #0x00
	bne _08144888
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x01
	add r0, r8
	ldr r1, [r0, #0x00]
	ldrh r0, [r1, #0x16]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	add r2, r8
	strh r0, [r2, #0x00]
	ldrh r0, [r1, #0x16]
	cmp r0, #0x00
	beq _08144878
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _0814486C @ =0x0813939D
	str r0, [r1, #0x00]
	movs r1, #0xA4
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144870 @ =0x0813B1E9
	str r0, [r1, #0x00]
	movs r1, #0xA2
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144874 @ =0x08145AB1
	b _08144890
_08144868: .4byte 0x00000213
_0814486C: .4byte sub_813939C
_08144870: .4byte sub_813B1E8
_08144874: .4byte sub_8145AB0
_08144878:
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144884 @ =0x08145AB1
	b _08144890
	.byte 0x00, 0x00
_08144884: .4byte sub_8145AB0
_08144888:
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _081448A4 @ =0x08145A59
_08144890:
	str r0, [r1, #0x00]
	movs r0, #0xA0
	lsls r0, r0, #0x01
	add r0, r8
	ldr r2, [r0, #0x00]
	mov r0, r9
	adds r1, r6, #0x0
	bl _call_via_r2
	b _08144938
_081448A4: .4byte sub_8145A58
_081448A8:
	movs r0, #0xAC
	lsls r0, r0, #0x01
	add r0, r8
	ldr r7, [r0, #0x00]
	adds r4, r7, #0x0
	adds r4, #0x34
	add r5, sp, #0x024
	mov r0, r9
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081448D2
	movs r0, #0x82
	lsls r0, r0, #0x02
	add r0, r9
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1F
	strb r0, [r5, #0x00]
_081448D2:
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	add r0, r9
	ldr r2, [r0, #0x28]
	add r0, sp, #0x014
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r4, r7, #0x0
	adds r4, #0x35
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x04]
	adds r4, #0x01
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x08]
	adds r4, #0x01
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x02]
	adds r4, #0x01
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x06]
	adds r4, #0x01
	movs r1, #0x00
	ldsb r1, [r4, r1]
	lsls r1, r1, #0x04
	strh r1, [r0, #0x0A]
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r4, #0x0A
	ldsh r1, [r0, r4]
	str r1, [sp, #0x000]
	adds r1, r6, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08144938
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, _08144948 @ =0x08145A59
	str r0, [r1, #0x00]
_08144938:
	add sp, #0x028
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144948: .4byte sub_8145A58
	thumb_func_start sub_814494C
sub_814494C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r7, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r6, [r0, #0x00]
	movs r2, #0x58
	adds r2, r2, r7
	mov r8, r2
	movs r3, #0xEA
	lsls r3, r3, #0x01
	adds r2, r7, r3
	ldrh r1, [r2, #0x00]
	cmp r1, #0x07
	bne _08144986
	adds r3, #0xC0
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	movs r3, #0x2C
	ldsh r0, [r0, r3]
	cmp r0, #0xE0
	ble _08144986
	adds r0, r1, #0x1
	strh r0, [r2, #0x00]
_08144986:
	movs r4, #0xBE
	lsls r4, r4, #0x01
	add r4, r8
	ldrh r2, [r4, #0x00]
	cmp r2, #0x05
	bhi _081449F0
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r5, r7, r0
	ldr r0, [r5, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081449F0
	adds r0, r2, #0x1
	strh r0, [r4, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x06
	bne _081449F0
	ldr r2, _08144B14 @ =0x083A05EC
	ldr r1, _08144B18 @ =0x00000216
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x08
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldrh r0, [r4, #0x00]
	adds r0, #0x01
	strh r0, [r4, #0x00]
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
_081449F0:
	movs r1, #0xBE
	lsls r1, r1, #0x01
	add r1, r8
	ldrh r0, [r1, #0x00]
	cmp r0, #0x07
	bhi _081449FE
	b _08144B7E
_081449FE:
	movs r0, #0x00
	strh r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0xAC
	lsls r1, r1, #0x01
	add r1, r8
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x3A
	movs r4, #0x00
	ldsb r4, [r0, r4]
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	ldr r2, _08144B1C @ =0x0000020D
	mov r10, r2
	adds r2, r7, r2
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08144B14 @ =0x083A05EC
	ldr r3, _08144B18 @ =0x00000216
	adds r0, r7, r3
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r5, [r1, #0x00]
	movs r0, #0x01
	mov r9, r0
	movs r1, #0x01
	ands r1, r5
	adds r1, #0x0C
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r6, #0x0
	movs r1, #0x0C
	bl sub_804790C__11FieldObjectSc
	lsls r4, r4, #0x10
	asrs r4, r4, #0x10
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_804794C__11FieldObjects
	adds r0, r6, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	mov r3, r9
	orrs r0, r3
	strb r0, [r2, #0x00]
	movs r0, #0x84
	lsls r0, r0, #0x02
	adds r3, r6, r0
	ldrb r2, [r3, #0x00]
	movs r1, #0x09
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	strb r0, [r3, #0x00]
	mov r2, r10
	adds r2, r6, r2
	ldrb r0, [r2, #0x00]
	ands r1, r0
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	subs r0, #0x20
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r3, #0x83
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldr r0, [r2, #0x00]
	ldr r1, _08144B20 @ =0xFFFC7FFF
	ands r0, r1
	str r0, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r3, r6, r0
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r3, #0x00]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r2, [r7, #0x0C]
	ldr r4, [r7, #0x10]
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x03
	adds r3, r0, r1
	cmp r5, #0x01
	beq _08144B34
	cmp r5, #0x01
	bgt _08144B24
	cmp r5, #0x00
	beq _08144B2A
	b _08144B48
	.byte 0x00, 0x00
_08144B14: .4byte 0x083A05EC
_08144B18: .4byte 0x00000216
_08144B1C: .4byte 0x0000020D
_08144B20: .4byte 0xFFFC7FFF
_08144B24:
	cmp r5, #0x02
	beq _08144B42
	b _08144B48
_08144B2A:
	ldr r0, _08144B30 @ =0xFFFFFF00
	adds r4, r4, r0
	b _08144B52
_08144B30: .4byte 0xFFFFFF00
_08144B34:
	movs r1, #0x80
	lsls r1, r1, #0x04
	adds r2, r2, r1
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r4, r0
	b _08144B52
_08144B42:
	movs r1, #0xC0
	lsls r1, r1, #0x02
	b _08144B50
_08144B48:
	ldr r0, _08144B90 @ =0xFFFFF800
	adds r2, r2, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
_08144B50:
	adds r4, r4, r1
_08144B52:
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	adds r1, r2, #0x0
	adds r2, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r1, #0xA0
	lsls r1, r1, #0x01
	add r1, r8
	movs r0, #0xA2
	lsls r0, r0, #0x01
	add r0, r8
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r0, _08144B94 @ =0x08144B99
	str r0, [r1, #0x00]
_08144B7E:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144B90: .4byte 0xFFFFF800
_08144B94: .4byte sub_8144B98
	thumb_func_start sub_8144B98
sub_8144B98:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	adds r0, r6, #0x0
	movs r1, #0xFF
	bl sub_8138F64
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	movs r7, #0x01
	adds r1, r7, #0x0
	ands r1, r0
	cmp r1, #0x00
	bne _08144BD2
	mov r0, r8
	str r1, [r0, #0x00]
	b _08144CBA
_08144BD2:
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	str r7, [sp, #0x004]
	movs r7, #0x00
	str r7, [sp, #0x008]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144C2C
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _08144C28 @ =0x08145AB1
	str r0, [r1, #0x00]
	mov r1, r8
	str r7, [r1, #0x00]
	b _08144CBA
	.byte 0x00, 0x00
_08144C28: .4byte sub_8145AB0
_08144C2C:
	ldr r2, _08144C5C @ =0x083A05EC
	ldr r1, _08144C60 @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _08144C78
	cmp r0, #0x01
	bgt _08144C64
	cmp r0, #0x00
	beq _08144C6E
	b _08144C96
	.byte 0x00, 0x00
_08144C5C: .4byte 0x083A05EC
_08144C60: .4byte 0x00000216
_08144C64:
	cmp r0, #0x02
	beq _08144C80
	cmp r0, #0x03
	beq _08144C8C
	b _08144C96
_08144C6E:
	movs r0, #0x00
	mov r10, r0
	movs r1, #0x80
	lsls r1, r1, #0x18
	b _08144C94
_08144C78:
	ldr r0, _08144C7C @ =0x03FFFFFF
	b _08144C90
_08144C7C: .4byte 0x03FFFFFF
_08144C80:
	movs r0, #0x00
	mov r10, r0
	ldr r1, _08144C88 @ =0x03FFFFFF
	b _08144C94
_08144C88: .4byte 0x03FFFFFF
_08144C8C:
	movs r0, #0x80
	lsls r0, r0, #0x18
_08144C90:
	mov r10, r0
	movs r1, #0x00
_08144C94:
	mov r9, r1
_08144C96:
	ldr r0, _08144CCC @ =0x0000020D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x01
	mov r2, r10
	mov r3, r9
	bl sub_8137CD8
	adds r0, r4, #0x0
	bl sub_8138494
	ldr r0, _08144CD0 @ =0x08145969
	mov r1, r8
	str r0, [r1, #0x00]
_08144CBA:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144CCC: .4byte 0x0000020D
_08144CD0: .4byte sub_8145968
	thumb_func_start sub_8144CD4
sub_8144CD4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x02C
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	str r2, [sp, #0x018]
	adds r0, r6, #0x0
	adds r0, #0x58
	str r0, [sp, #0x01C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r6
	mov r8, r1
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x30]
	mov r10, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	mov r9, r0
	adds r0, r5, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144D30
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08144D3C
_08144D30:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08144D3C:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r7, [r0, #0x28]
	ldr r3, [sp, #0x01C]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x1A
	ldsh r4, [r0, r2]
	cmp r4, #0x00
	beq _08144D86
	cmp r4, #0x01
	beq _08144DB6
	mov r3, r9
	str r3, [sp, #0x000]
	mov r0, r8
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	mov r0, r8
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	mov r3, r10
	b _08144ECA
_08144D86:
	mov r0, r9
	str r0, [sp, #0x000]
	mov r0, r8
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	mov r0, r8
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	str r4, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	mov r3, r10
	bl sub_813AA5C
	b _08144ECE
_08144DB6:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	ands r4, r0
	lsls r0, r4, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	beq _08144E54
	mov r1, r9
	str r1, [sp, #0x000]
	mov r2, r8
	adds r2, #0x40
	str r2, [sp, #0x020]
	movs r0, #0x00
	ldsb r0, [r2, r0]
	str r0, [sp, #0x004]
	mov r4, r8
	adds r4, #0x41
	movs r0, #0x00
	ldsb r0, [r4, r0]
	str r0, [sp, #0x008]
	movs r3, #0x22
	str r3, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	mov r3, r10
	bl sub_813AA5C
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	bne _08144ECE
	ldr r2, _08144E48 @ =0x03001038
	ldr r0, _08144E4C @ =0x0819832C
	ldr r1, _08144E50 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	mov r0, r10
	movs r1, #0x02
	bl _call_via_r2
	adds r3, r0, #0x0
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	mov r1, r9
	str r1, [sp, #0x000]
	ldr r2, [sp, #0x020]
	movs r0, #0x00
	ldsb r0, [r2, r0]
	str r0, [sp, #0x004]
	movs r0, #0x00
	ldsb r0, [r4, r0]
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r1, #0x00
	str r1, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	bl sub_813AA5C
	b _08144ECE
	.byte 0x00, 0x00
_08144E48: .4byte 0x03001038
_08144E4C: .4byte 0x0819832C
_08144E50: .4byte 0x08198220
_08144E54:
	mov r2, r9
	str r2, [sp, #0x000]
	mov r3, r8
	adds r3, #0x40
	str r3, [sp, #0x024]
	movs r0, #0x00
	ldsb r0, [r3, r0]
	str r0, [sp, #0x004]
	mov r0, r8
	adds r0, #0x41
	str r0, [sp, #0x028]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r1, #0x22
	str r1, [sp, #0x00C]
	str r4, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	mov r3, r10
	bl sub_813AC5C
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	bne _08144ECE
	ldr r2, _08144F3C @ =0x03001038
	ldr r0, _08144F40 @ =0x0819832C
	ldr r1, _08144F44 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	mov r0, r10
	movs r1, #0x02
	bl _call_via_r2
	adds r3, r0, #0x0
	lsls r3, r3, #0x10
	lsrs r3, r3, #0x10
	mov r2, r9
	str r2, [sp, #0x000]
	ldr r1, [sp, #0x024]
	movs r0, #0x00
	ldsb r0, [r1, r0]
	str r0, [sp, #0x004]
	ldr r2, [sp, #0x028]
	movs r0, #0x00
	ldsb r0, [r2, r0]
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	str r4, [sp, #0x010]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r7, #0x0
_08144ECA:
	bl sub_813AC5C
_08144ECE:
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08144F3C @ =0x03001038
	ldr r0, _08144F40 @ =0x0819832C
	ldr r1, _08144F44 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r1, [r0, #0x00]
	ldr r3, [sp, #0x01C]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r3, r2
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _08144F48 @ =0x08144F4D
	ldr r3, [sp, #0x018]
	str r0, [r3, #0x00]
	add sp, #0x02C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08144F3C: .4byte 0x03001038
_08144F40: .4byte 0x0819832C
_08144F44: .4byte 0x08198220
_08144F48: .4byte sub_8144F4C
	thumb_func_start sub_8144F4C
sub_8144F4C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	bl sub_813B514
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08144F98
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	adds r0, #0xD0
	ldrh r0, [r0, #0x00]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08144FD4 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _08144FD8 @ =0x08144CD5
	str r0, [r6, #0x0C]
_08144F98:
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08144FE0
	movs r0, #0x03
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	movs r2, #0x11
	movs r3, #0x1E
	bl sub_8139FB0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144FCC
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_81457C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08144FE4
	ldr r0, _08144FDC @ =0x08144FF1
	str r0, [r6, #0x00]
_08144FCC:
	mov r1, r8
	ldrh r0, [r1, #0x1C]
	b _08144FE2
	.byte 0x00, 0x00
_08144FD4: .4byte sub_813B1E8
_08144FD8: .4byte sub_8144CD4
_08144FDC: .4byte sub_8144FF0
_08144FE0:
	subs r0, #0x01
_08144FE2:
	strh r0, [r5, #0x00]
_08144FE4:
	add sp, #0x014
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8144FF0
sub_8144FF0:
	push {r4, r5, r6, lr}
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	adds r0, r0, r4
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r6, r1
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x04
	strb r1, [r0, #0x00]
	adds r0, r6, #0x0
	bl sub_8047928__11FieldObject
	ldr r0, [r4, #0x00]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, _0814505C @ =0x08145061
	str r0, [r5, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814505C: .4byte sub_8145060
	thumb_func_start sub_8145060
sub_8145060:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	mov r9, r1
	adds r5, r2, #0x0
	bl sub_81457C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08145084
	ldr r0, _08145080 @ =0x08144CD5
	b _08145278
_08145080: .4byte sub_8144CD4
_08145084:
	movs r1, #0xE9
	lsls r1, r1, #0x01
	add r1, r9
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _08145092
	b _08145276
_08145092:
	subs r0, #0x01
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081450AC
	ldr r0, _081450A8 @ =0x08144CD5
	b _08145278
_081450A8: .4byte sub_8144CD4
_081450AC:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	str r0, [sp, #0x004]
	ldr r1, [r0, #0x0C]
	mov r2, r9
	ldr r0, [r2, #0x0C]
	subs r7, r1, r0
	ldr r3, [sp, #0x004]
	ldr r1, [r3, #0x10]
	ldr r0, [r2, #0x10]
	subs r5, r1, r0
	ldr r4, _08145184 @ =0x03001038
	mov r10, r4
	ldr r4, _08145188 @ =0x0819832C
	ldr r0, _0814518C @ =0x08198220
	subs r4, r4, r0
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	adds r0, r7, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r7, r0, #0x0
	mov r1, r10
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	adds r0, r5, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r5, r0, #0x0
	mov r3, r10
	ldr r2, [r3, #0x00]
	adds r6, r2, r4
	adds r0, r7, #0x0
	muls r0, r7
	adds r1, r5, #0x0
	muls r1, r5
	adds r0, r0, r1
	bl _call_via_r2
	movs r1, #0x10
	bl _call_via_r6
	mov r8, r0
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	lsls r0, r7, #0x04
	mov r1, r8
	bl _call_via_r2
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	ldr r6, _08145190 @ =0x00000242
	add r6, r9
	strh r0, [r6, #0x00]
	mov r1, r10
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	lsls r0, r5, #0x04
	mov r1, r8
	bl _call_via_r2
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	movs r1, #0x91
	lsls r1, r1, #0x02
	add r1, r9
	strh r0, [r1, #0x00]
	movs r2, #0x00
	ldsh r0, [r6, r2]
	mov r3, r9
	ldr r2, [r3, #0x0C]
	adds r2, r2, r0
	str r2, [r3, #0x0C]
	movs r4, #0x00
	ldsh r0, [r1, r4]
	ldr r1, [r3, #0x10]
	adds r1, r1, r0
	str r1, [r3, #0x10]
	ldr r3, [sp, #0x004]
	ldr r0, [r3, #0x0C]
	subs r2, r0, r2
	ldr r0, [r3, #0x10]
	subs r1, r0, r1
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08145194
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r4, #0x80
	lsls r4, r4, #0x05
	adds r0, r0, r4
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _08145198
_08145184: .4byte 0x03001038
_08145188: .4byte 0x0819832C
_0814518C: .4byte 0x08198220
_08145190: .4byte 0x00000242
_08145194:
	movs r3, #0x01
	negs r3, r3
_08145198:
	mov r2, r9
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r0, [sp, #0x004]
	ldr r1, [r0, #0x0C]
	mov r3, r9
	ldr r0, [r3, #0x0C]
	subs r3, r1, r0
	ldr r4, [sp, #0x004]
	ldr r1, [r4, #0x10]
	mov r4, r9
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r3, #0x0
	orrs r0, r1
	adds r5, r2, #0x0
	cmp r0, #0x00
	beq _081451DA
	adds r0, r3, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _081451DC
_081451DA:
	movs r0, #0xFF
_081451DC:
	mov r1, r9
	strb r0, [r1, #0x02]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	add r4, r9
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x21
	ldrb r6, [r0, #0x00]
	ldrb r2, [r1, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x11]
	ldr r2, _08145220 @ =0x03001038
	ldr r0, _08145224 @ =0x0819832C
	ldr r1, _08145228 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, #0x01
	beq _08145248
	cmp r0, #0x01
	bgt _0814522C
	cmp r0, #0x00
	beq _08145236
	b _0814525E
	.byte 0x00, 0x00
_08145220: .4byte 0x03001038
_08145224: .4byte 0x0819832C
_08145228: .4byte 0x08198220
_0814522C:
	cmp r0, #0x02
	beq _08145256
	cmp r0, #0x03
	beq _0814523E
	b _0814525E
_08145236:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x04
	b _0814525C
_0814523E:
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_08145248:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r9
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x07
	b _0814525C
_08145256:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x0A
_0814525C:
	strb r1, [r0, #0x00]
_0814525E:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r9
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r6, r0
	beq _0814527A
	mov r0, r9
	bl sub_8047928__11FieldObject
	b _0814527A
_08145276:
	ldr r0, _0814528C @ =0x08145291
_08145278:
	str r0, [r5, #0x00]
_0814527A:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814528C: .4byte sub_8145290
	thumb_func_start sub_8145290
sub_8145290:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _081452D4 @ =0x03001038
	ldr r0, _081452D8 @ =0x0819832C
	ldr r1, _081452DC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, #0x01
	beq _08145308
	cmp r0, #0x01
	bgt _081452E0
	cmp r0, #0x00
	beq _081452EA
	b _08145324
_081452D4: .4byte 0x03001038
_081452D8: .4byte 0x0819832C
_081452DC: .4byte 0x08198220
_081452E0:
	cmp r0, #0x02
	beq _08145316
	cmp r0, #0x03
	beq _081452F8
	b _08145324
_081452EA:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x04
	b _08145322
_081452F8:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	ldrb r0, [r2, #0x11]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x11]
_08145308:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x07
	b _08145322
_08145316:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x0A
_08145322:
	strb r1, [r0, #0x00]
_08145324:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	adds r0, r4, #0x0
	bl sub_8047928__11FieldObject
	ldr r0, _0814534C @ =0x08145351
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814534C: .4byte sub_8145350
	thumb_func_start sub_8145350
sub_8145350:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	bl sub_81457C4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145372
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814537C
_08145372:
	ldr r0, _08145378 @ =0x08144CD5
	str r0, [r6, #0x00]
	b _0814549E
_08145378: .4byte sub_8144CD4
_0814537C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08145390
	b _0814549E
_08145390:
	adds r0, r2, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x05
	beq _081453A2
	cmp r0, #0x08
	beq _081453A2
	cmp r0, #0x0B
	bne _081453BC
_081453A2:
	ldr r0, _081453B8 @ =0x081454A9
	str r0, [r6, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _0814549E
_081453B8: .4byte sub_81454A8
_081453BC:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r3, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r3, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _081453F2
	adds r0, r3, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r2, r0, #0x0D
	movs r0, #0x07
	ands r2, r0
	b _081453F6
_081453F2:
	movs r2, #0x01
	negs r2, r2
_081453F6:
	adds r3, r5, #0x0
	adds r3, #0x24
	movs r0, #0x07
	ands r2, r0
	ldrb r1, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	ldr r2, _08145444 @ =0x03001038
	ldr r0, _08145448 @ =0x0819832C
	ldr r1, _0814544C @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, #0x01
	beq _0814546C
	cmp r0, #0x01
	bgt _08145450
	cmp r0, #0x00
	beq _0814545A
	b _08145482
	.byte 0x00, 0x00
_08145444: .4byte 0x03001038
_08145448: .4byte 0x0819832C
_0814544C: .4byte 0x08198220
_08145450:
	cmp r0, #0x02
	beq _0814547A
	cmp r0, #0x03
	beq _08145462
	b _08145482
_0814545A:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x05
	b _08145480
_08145462:
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_0814546C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x08
	b _08145480
_0814547A:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x0B
_08145480:
	strb r1, [r0, #0x00]
_08145482:
	adds r0, r5, #0x0
	bl sub_8047928__11FieldObject
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
_0814549E:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81454A8
sub_81454A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	str r2, [sp, #0x008]
	movs r0, #0x58
	adds r0, r0, r7
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x00C]
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081454DE
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _081454EA
_081454DE:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081454EA:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	movs r4, #0xBC
	lsls r4, r4, #0x01
	add r4, r9
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	ldr r6, [sp, #0x00C]
	adds r0, r0, r6
	ldrh r5, [r0, #0x2C]
	ldr r0, _08145594 @ =0x00000242
	mov r8, r0
	adds r0, r3, r0
	movs r2, #0x00
	ldsh r1, [r0, r2]
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x01
	ldr r1, [r3, #0x0C]
	adds r1, r1, r0
	movs r6, #0x91
	lsls r6, r6, #0x02
	mov r10, r6
	adds r0, r3, r6
	movs r6, #0x00
	ldsh r2, [r0, r6]
	lsls r0, r2, #0x01
	adds r0, r0, r2
	lsls r0, r0, #0x01
	ldr r2, [r3, #0x10]
	adds r2, r2, r0
	mov r3, sp
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r7, #0x0
	adds r3, r5, #0x0
	bl sub_813A284
	ldrh r0, [r4, #0x00]
	ldr r1, [sp, #0x00C]
	adds r0, r0, r1
	adds r0, #0x28
	ldrb r2, [r0, #0x00]
	ldr r1, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r1, r1, r0
	lsls r2, r2, #0x08
	adds r1, r1, r2
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r2, r5, #0x0
	movs r3, #0x00
	bl sub_813B394
	movs r6, #0x85
	lsls r6, r6, #0x02
	adds r2, r7, r6
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	mov r0, r8
	adds r2, r7, r0
	mov r1, r10
	adds r3, r7, r1
	ldrh r0, [r2, #0x00]
	ldrh r1, [r3, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _08145598
	movs r6, #0x00
	ldsh r0, [r2, r6]
	movs r2, #0x00
	ldsh r1, [r3, r2]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814559A
	.byte 0x00, 0x00
_08145594: .4byte 0x00000242
_08145598:
	movs r0, #0xFF
_0814559A:
	strb r0, [r7, #0x02]
	movs r1, #0xC2
	lsls r1, r1, #0x01
	add r1, r9
	ldr r0, [r7, #0x0C]
	str r0, [r1, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x01
	add r1, r9
	ldr r0, [r7, #0x10]
	str r0, [r1, #0x00]
	ldr r6, _081455D4 @ =0x0000020F
	adds r2, r7, r6
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081455D8 @ =0x081458C9
	ldr r1, [sp, #0x008]
	str r0, [r1, #0x00]
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081455D4: .4byte 0x0000020F
_081455D8: .4byte sub_81458C8
	thumb_func_start sub_81455DC
sub_81455DC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	ldr r2, _08145624 @ =0x03001038
	ldr r0, _08145628 @ =0x0819832C
	ldr r1, _0814562C @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, #0x01
	beq _0814564C
	cmp r0, #0x01
	bgt _08145630
	cmp r0, #0x00
	beq _0814563A
	b _08145662
_08145624: .4byte 0x03001038
_08145628: .4byte 0x0819832C
_0814562C: .4byte 0x08198220
_08145630:
	cmp r0, #0x02
	beq _0814565A
	cmp r0, #0x03
	beq _08145642
	b _08145662
_0814563A:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x03
	b _08145660
_08145642:
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_0814564C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	movs r1, #0x06
	b _08145660
_0814565A:
	ldr r0, [r4, #0x00]
	adds r0, #0x21
	movs r1, #0x09
_08145660:
	strb r1, [r0, #0x00]
_08145662:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	str r3, [sp, #0x000]
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r6, r0
	movs r0, #0x14
	strh r0, [r1, #0x00]
	ldr r0, _08145698 @ =0x0814569D
	str r0, [r7, #0x00]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08145698: .4byte sub_814569C
	thumb_func_start sub_814569C
sub_814569C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	adds r5, r1, #0x0
	mov r9, r2
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r4, r5, r2
	ldrh r0, [r4, #0x00]
	subs r0, #0x01
	strh r0, [r4, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _081457AA
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r7, r5, r0
	ldrb r1, [r7, #0x00]
	movs r2, #0x08
	negs r2, r2
	mov r10, r2
	mov r0, r10
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r7, #0x00]
	ldr r2, _08145740 @ =0x03001038
	ldr r0, _08145744 @ =0x0819832C
	ldr r1, _08145748 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	add r0, sp, #0x010
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	movs r0, #0xE8
	lsls r0, r0, #0x01
	adds r6, r5, r0
	ldrh r0, [r6, #0x00]
	add r0, r8
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	strh r0, [r4, #0x00]
	ldr r2, _0814574C @ =0x00007FFF
	add r0, sp, #0x010
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145758
	ldr r0, _08145750 @ =0x0813B1E9
	mov r1, r9
	str r0, [r1, #0x00]
	ldr r0, _08145754 @ =0x08144CD5
	b _081457A8
	.byte 0x00, 0x00
_08145740: .4byte 0x03001038
_08145744: .4byte 0x0819832C
_08145748: .4byte 0x08198220
_0814574C: .4byte 0x00007FFF
_08145750: .4byte sub_813B1E8
_08145754: .4byte sub_8144CD4
_08145758:
	ldrh r1, [r6, #0x00]
	lsls r0, r1, #0x01
	add r0, r8
	ldrh r4, [r0, #0x38]
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	add r1, r8
	adds r1, #0x34
	ldrb r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldrb r1, [r7, #0x00]
	mov r0, r10
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r7, #0x00]
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	subs r2, #0xB4
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	ldr r3, [r5, #0x14]
	str r4, [sp, #0x000]
	add r4, sp, #0x004
	movs r0, #0x00
	strb r0, [r4, #0x00]
	mov r0, r9
	str r0, [sp, #0x008]
	ldr r0, _081457BC @ =0x0813B1E9
	str r0, [sp, #0x00C]
	adds r0, r5, #0x0
	bl sub_814585C
	ldr r0, _081457C0 @ =0x08144CD5
	mov r1, r9
_081457A8:
	str r0, [r1, #0x0C]
_081457AA:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081457BC: .4byte sub_813B1E8
_081457C0: .4byte sub_8144CD4
	thumb_func_start sub_81457C4
sub_81457C4:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	ldrb r0, [r6, #0x08]
	cmp r0, #0x00
	beq _08145852
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081457EE
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _081457FA
_081457EE:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081457FA:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	ldrb r2, [r6, #0x09]
	movs r1, #0x01
	adds r0, r2, #0x0
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _08145818
	ldr r0, [r3, #0x10]
	ldr r1, [r5, #0x10]
	subs r0, r0, r1
	cmp r0, #0x00
	ble _0814584E
_08145818:
	movs r0, #0x02
	ands r0, r2
	cmp r0, #0x00
	bne _0814582A
	ldr r0, [r3, #0x0C]
	ldr r1, [r5, #0x0C]
	subs r0, r0, r1
	cmp r0, #0x00
	bge _0814584E
_0814582A:
	movs r0, #0x04
	ands r0, r2
	cmp r0, #0x00
	bne _0814583C
	ldr r0, [r3, #0x10]
	ldr r1, [r5, #0x10]
	subs r0, r0, r1
	cmp r0, #0x00
	bge _0814584E
_0814583C:
	movs r0, #0x08
	ands r2, r0
	cmp r2, #0x00
	bne _08145852
	ldr r0, [r3, #0x0C]
	ldr r1, [r5, #0x0C]
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _08145852
_0814584E:
	movs r0, #0x00
	b _08145854
_08145852:
	movs r0, #0x01
_08145854:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_814585C
sub_814585C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	ldr r4, [sp, #0x01C]
	add r0, sp, #0x020
	ldrb r5, [r0, #0x00]
	adds r7, r6, #0x0
	adds r7, #0x58
	str r4, [sp, #0x000]
	add r0, sp, #0x004
	strb r5, [r0, #0x00]
	adds r0, r6, #0x0
	bl sub_813A44C
	ldr r0, _081458A4 @ =0x00000242
	adds r3, r6, r0
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _081458A8
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _081458AA
	.byte 0x00, 0x00
_081458A4: .4byte 0x00000242
_081458A8:
	movs r0, #0xFF
_081458AA:
	strb r0, [r6, #0x02]
	ldr r1, _081458C4 @ =0x08145B65
	ldr r0, [sp, #0x024]
	str r1, [r0, #0x00]
	movs r0, #0xA6
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, [sp, #0x028]
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081458C4: .4byte sub_8145B64
	thumb_func_start sub_81458C8
sub_81458C8:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	ldr r1, _08145914 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814590C
	ldr r0, _08145918 @ =0x0000020F
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814591C @ =0x081455DD
	str r0, [r5, #0x00]
_0814590C:
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_08145914: .4byte 0x00000242
_08145918: .4byte 0x0000020F
_0814591C: .4byte sub_81455DC
	thumb_func_start sub_8145920
sub_8145920:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _0814595C @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08145960 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08145964 @ =0x08144CD5
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814595C: .4byte 0x0000033E
_08145960: .4byte sub_813B380
_08145964: .4byte sub_8144CD4
	thumb_func_start sub_8145968
sub_8145968:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r4, [r0, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x01
	ands r1, r0
	cmp r1, #0x00
	bne _0814598A
	str r1, [r5, #0x00]
	b _081459F6
_0814598A:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _081459AC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_081459AC:
	ldr r1, _081459E8 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1A
	lsrs r1, r1, #0x1F
	adds r0, r4, #0x0
	adds r0, #0x25
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1C
	orrs r1, r0
	cmp r1, #0x00
	beq _081459F0
	ldr r0, _081459EC @ =0x0000020D
	adds r2, r3, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r0, #0x00
	str r0, [r5, #0x00]
	b _081459F6
_081459E8: .4byte 0x00000216
_081459EC: .4byte 0x0000020D
_081459F0:
	adds r0, r4, #0x0
	bl sub_8138494
_081459F6:
	pop {r4, r5}
	pop {r0}
	bx r0
	thumb_func_start sub_81459FC
sub_81459FC:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r0, r1
	ldr r3, [r2, #0x00]
	cmp r3, #0x00
	beq _08145A1E
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r3
_08145A1E:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08145A4E
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08145A54 @ =0x08145AB1
	str r0, [r1, #0x00]
_08145A4E:
	pop {r4, r5}
	pop {r0}
	bx r0
_08145A54: .4byte sub_8145AB0
	thumb_func_start sub_8145A58
sub_8145A58:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r0, r5, #0x0
	movs r1, #0x0F
	bl sub_81387C8
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r3, r5, r0
	ldr r0, _08145AA8 @ =0x08144561
	str r0, [r3, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, _08145AAC @ =0x08136D01
	str r1, [r0, #0x00]
	movs r2, #0xD2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	str r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r3, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08145AA8: .4byte sub_8144560
_08145AAC: .4byte sub_8136D00
	thumb_func_start sub_8145AB0
sub_8145AB0:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8138944
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	adds r0, r4, #0x0
	movs r1, #0x0B
	bl sub_8138FD4
	movs r1, #0xCC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, _08145AF8 @ =0x0814448D
	str r2, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, _08145AFC @ =0x08139421
	str r1, [r0, #0x00]
	adds r3, #0x04
	adds r0, r4, r3
	str r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08145AF8: .4byte sub_814448C
_08145AFC: .4byte sub_8139420
	thumb_func_start sub_8145B00
sub_8145B00:
	push {r4, r5, lr}
	ldr r2, _08145B54 @ =0x0000033E
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x10
	orrs r2, r3
	strb r2, [r4, #0x00]
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r5, r1, r3
	ldr r3, [r5, #0x00]
	ldr r2, _08145B58 @ =0x0000020D
	adds r3, r3, r2
	ldrb r4, [r3, #0x00]
	movs r2, #0x05
	negs r2, r2
	ands r2, r4
	strb r2, [r3, #0x00]
	ldr r3, _08145B5C @ =0x000002B6
	adds r4, r1, r3
	ldrb r2, [r4, #0x00]
	movs r3, #0x40
	orrs r2, r3
	strb r2, [r4, #0x00]
	ldr r2, [r5, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r2, r2, r3
	movs r3, #0x00
	str r3, [r2, #0x00]
	ldr r2, _08145B60 @ =0x0000033D
	adds r4, r1, r2
	ldrb r2, [r4, #0x00]
	movs r3, #0x08
	orrs r2, r3
	strb r2, [r4, #0x00]
	bl sub_8145AB0
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08145B54: .4byte 0x0000033E
_08145B58: .4byte 0x0000020D
_08145B5C: .4byte 0x000002B6
_08145B60: .4byte 0x0000033D
	thumb_func_start sub_8145B64
sub_8145B64:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08145B80
	movs r1, #0xD2
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	str r0, [r5, #0x00]
_08145B80:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8145B88
sub_8145B88:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r7, r5, r1
	adds r1, #0xB4
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	ldrh r0, [r0, #0x08]
	cmp r0, #0x00
	beq _08145BF4
	adds r0, r4, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145BC2
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08145BCE
_08145BC2:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08145BCE:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x0A
	bl sub_8139BB0
	ldr r2, _08145BF0 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	b _08145C04
	.byte 0x00, 0x00
_08145BF0: .4byte 0x00007FFF
_08145BF4:
	movs r0, #0x03
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r2, #0x11
	movs r3, #0x18
	bl sub_8139FB0
_08145C04:
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145C14
	ldr r0, _08145C10 @ =0x08146F2D
	str r0, [r6, #0x00]
	b _08145C42
_08145C10: .4byte sub_8146F2C
_08145C14:
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08145C42
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x28]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r8
	strh r0, [r1, #0x00]
	ldr r0, _08145C50 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _08145C54 @ =0x08146FAD
	str r0, [r6, #0x0C]
_08145C42:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08145C50: .4byte sub_813B1E8
_08145C54: .4byte sub_8146FAC
	thumb_func_start sub_8145C58
sub_8145C58:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r3, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r7, [r0, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08145C86
	b _08145DB4
_08145C86:
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08145C94
	b _08145D98
_08145C94:
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145CA8
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _08145CB4
_08145CA8:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08145CB4:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r3, [r0, #0x28]
	add r6, sp, #0x004
	ldr r2, _08145CF4 @ =0x03001038
	ldr r0, _08145CF8 @ =0x0819832C
	ldr r1, _08145CFC @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08145D00
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08145D04
_08145CF4: .4byte 0x03001038
_08145CF8: .4byte 0x0819832C
_08145CFC: .4byte 0x08198220
_08145D00:
	movs r1, #0x01
	negs r1, r1
_08145D04:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	strb r0, [r6, #0x00]
	ldr r2, _08145D8C @ =0x03001038
	ldr r0, _08145D90 @ =0x0819832C
	ldr r1, _08145D94 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	add r1, sp, #0x004
	ldrb r1, [r1, #0x00]
	cmp r0, r1
	beq _08145D3A
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
_08145D3A:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	adds r0, r0, r7
	adds r0, #0x22
	ldrb r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r2, [r0, #0x26]
	lsls r4, r4, #0x08
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_813B394
	movs r1, #0xBE
	lsls r1, r1, #0x01
	add r1, r8
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _08145DC8
_08145D8C: .4byte 0x03001038
_08145D90: .4byte 0x0819832C
_08145D94: .4byte 0x08198220
_08145D98:
	ldr r0, _08145DAC @ =0x0000020F
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08145DB0 @ =0x08146E9D
	str r0, [r3, #0x00]
	b _08145DC8
_08145DAC: .4byte 0x0000020F
_08145DB0: .4byte sub_8146E9C
_08145DB4:
	adds r0, r5, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08145DC8
	ldrb r0, [r4, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r4, #0x00]
_08145DC8:
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8145DD4
sub_8145DD4:
	push {r4, r5, lr}
	adds r5, r1, #0x0
	ldr r0, _08145E7C @ =0x0000033E
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r3, #0xEE
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r0, #0xF0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	adds r3, #0x08
	adds r1, r5, r3
	ldr r0, [r5, #0x14]
	str r0, [r1, #0x00]
	movs r0, #0xF4
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, [r5, #0x18]
	str r0, [r1, #0x00]
	ldr r1, _08145E80 @ =0x0000033D
	adds r2, r5, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r3, r5, r1
	movs r4, #0x00
	strh r0, [r3, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r2, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	movs r3, #0xD8
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	ldrb r0, [r0, #0x06]
	adds r2, #0x20
	strb r0, [r2, #0x00]
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r0, r5, r1
	strh r4, [r0, #0x00]
	subs r3, #0x18
	adds r1, r5, r3
	ldr r0, _08145E84 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _08145E88 @ =0x08145E8D
	str r0, [r1, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08145E7C: .4byte 0x0000033E
_08145E80: .4byte 0x0000033D
_08145E84: .4byte sub_813B380
_08145E88: .4byte sub_8145E8C
	thumb_func_start sub_8145E8C
sub_8145E8C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r4, #0x0
	adds r7, #0x58
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r3, r4, r0
	ldrb r1, [r3, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08145EC4
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	ldr r0, _08145EBC @ =0x08146005
	str r0, [r2, #0x00]
	ldr r0, _08145EC0 @ =0x0814616D
	str r0, [r2, #0x08]
	b _08145FF0
	.byte 0x00, 0x00
_08145EBC: .4byte sub_8146004
_08145EC0: .4byte sub_814616C
_08145EC4:
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r5, r4, r1
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	beq _08145ED4
	subs r0, #0x01
	b _08145F18
_08145ED4:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x08
	bl sub_81DD77C
	adds r1, r0, #0x0
	adds r3, r4, #0x0
	adds r3, #0x24
	movs r0, #0x07
	ands r1, r0
	ldrb r2, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r3, _08145F44 @ =0x03001038
	ldr r1, _08145F48 @ =0x0819832C
	ldr r2, _08145F4C @ =0x08198220
	subs r1, r1, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r1
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x1E
_08145F18:
	strh r0, [r5, #0x00]
	movs r0, #0x03
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x11
	movs r3, #0x00
	bl sub_8139FB0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145FF0
	adds r0, r6, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08145F50
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _08145F5C
_08145F44: .4byte 0x03001038
_08145F48: .4byte 0x0819832C
_08145F4C: .4byte 0x08198220
_08145F50:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08145F5C:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r3, [r0, #0x28]
	ldr r2, _08145F9C @ =0x03001038
	ldr r0, _08145FA0 @ =0x0819832C
	ldr r1, _08145FA4 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r5, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08145FA8
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08145FAC
	.byte 0x00, 0x00
_08145F9C: .4byte 0x03001038
_08145FA0: .4byte 0x0819832C
_08145FA4: .4byte 0x08198220
_08145FA8:
	movs r1, #0x01
	negs r1, r1
_08145FAC:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r5
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	ldr r2, _08145FF8 @ =0x03001038
	ldr r0, _08145FFC @ =0x0819832C
	ldr r1, _08146000 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, r5
	beq _08145FE2
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
_08145FE2:
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
_08145FF0:
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08145FF8: .4byte 0x03001038
_08145FFC: .4byte 0x0819832C
_08146000: .4byte 0x08198220
	thumb_func_start sub_8146004
sub_8146004:
	push {r4, r5, r6, lr}
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r1, r6, r2
	movs r0, #0x80
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	adds r0, r0, r4
	ldrb r1, [r0, #0x0E]
	ldr r2, _08146080 @ =0x000002DE
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	subs r1, #0xC0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146084 @ =0x0000020D
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146088 @ =0x0814608D
	str r0, [r5, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146080: .4byte 0x000002DE
_08146084: .4byte 0x0000020D
_08146088: .4byte sub_814608C
	thumb_func_start sub_814608C
sub_814608C:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x01
	bls _08146146
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _081460E2
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	subs r2, #0x9A
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r2, #0x00
	ldsh r1, [r0, r2]
	b _081460FE
_081460E2:
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	negs r0, r0
	ldr r2, _08146128 @ =0x00000242
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
_081460FE:
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x01
	bls _0814613C
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _0814612C
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	b _08146130
_08146128: .4byte 0x00000242
_0814612C:
	movs r0, #0x04
	orrs r0, r1
_08146130:
	strb r0, [r2, #0x00]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r0, #0x00
	strh r0, [r1, #0x00]
_0814613C:
	movs r0, #0xBE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
_08146146:
	ldr r2, _08146168 @ =0x000002DE
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08146162
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, [r6, #0x08]
	str r0, [r6, #0x00]
_08146162:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08146168: .4byte 0x000002DE
	thumb_func_start sub_814616C
sub_814616C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x038
	mov r8, r0
	adds r6, r1, #0x0
	str r2, [sp, #0x020]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	ldr r3, _081461DC @ =0x0000020E
	adds r2, r6, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	adds r0, r0, r4
	ldrb r1, [r0, #0x0A]
	ldr r2, _081461E0 @ =0x000002DE
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r1, r6, r3
	movs r0, #0x80
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	mov r0, r8
	add r1, sp, #0x010
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081461F0
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
	b _081461FC
_081461DC: .4byte 0x0000020E
_081461E0: .4byte 0x000002DE
_081461E4:
	ldr r0, _081461EC @ =0x08146499
	ldr r4, [sp, #0x020]
	str r0, [r4, #0x00]
	b _08146480
_081461EC: .4byte sub_8146498
_081461F0:
	movs r0, #0x82
	lsls r0, r0, #0x02
	add r0, r8
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081461FC:
	lsls r0, r0, #0x02
	add r0, r8
	ldr r0, [r0, #0x28]
	mov r9, r0
	movs r0, #0x00
	mov r10, r0
	mov r1, sp
	adds r1, #0x14
	str r1, [sp, #0x024]
	mov r2, sp
	adds r2, #0x18
	str r2, [sp, #0x028]
	mov r3, sp
	adds r3, #0x1C
	str r3, [sp, #0x02C]
	mov r4, sp
	adds r4, #0x08
	str r4, [sp, #0x030]
	mov r0, sp
	adds r0, #0x0C
	str r0, [sp, #0x034]
	mov r5, r9
	movs r7, #0x00
_0814622A:
	ldr r2, _08146258 @ =0x03001038
	ldr r1, _0814625C @ =0x0819832C
	ldr r0, _08146260 @ =0x08198220
	subs r1, r1, r0
	ldr r2, [r2, #0x00]
	adds r2, r2, r1
	mov r0, r9
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r4, r0, #0x0
	cmp r4, #0x01
	beq _081462EC
	cmp r4, #0x01
	bgt _08146264
	cmp r4, #0x00
	beq _08146270
	b _08146408
	.byte 0x00, 0x00
_08146258: .4byte 0x03001038
_0814625C: .4byte 0x0819832C
_08146260: .4byte 0x08198220
_08146264:
	cmp r4, #0x02
	beq _0814634C
	cmp r4, #0x03
	bne _0814626E
	b _08146396
_0814626E:
	b _08146408
_08146270:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	adds r1, r0, #0x0
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x01
	beq _081462A8
	cmp r1, #0x01
	bcc _08146294
	cmp r1, #0x02
	beq _081462C4
	cmp r1, #0x03
	beq _081462D6
	b _08146408
_08146294:
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	ldr r3, _081462A4 @ =0xFFFFA000
	adds r2, r2, r3
	ldr r3, [r5, #0x14]
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	b _081463E8
_081462A4: .4byte 0xFFFFA000
_081462A8:
	ldr r1, [r5, #0x0C]
	movs r0, #0x80
	lsls r0, r0, #0x06
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	ldr r3, _081462C0 @ =0xFFFFE000
	adds r2, r2, r3
	ldr r3, [r5, #0x14]
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	b _081463E8
	.byte 0x00, 0x00
_081462C0: .4byte 0xFFFFE000
_081462C4:
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	movs r0, #0xC0
	lsls r0, r0, #0x06
	adds r2, r2, r0
	ldr r3, [r5, #0x14]
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	b _081463E8
_081462D6:
	ldr r1, [r5, #0x0C]
	ldr r0, _081462E8 @ =0xFFFFE000
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	adds r2, r2, r0
	ldr r3, [r5, #0x14]
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	b _081463E8
_081462E8: .4byte 0xFFFFE000
_081462EC:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	adds r1, r0, #0x0
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x01
	beq _08146324
	cmp r1, #0x01
	bcc _08146310
	cmp r1, #0x02
	beq _08146330
	cmp r1, #0x03
	beq _0814633E
	b _08146408
_08146310:
	ldr r1, [r5, #0x0C]
	movs r2, #0x80
	lsls r2, r2, #0x06
	adds r1, r1, r2
	ldr r2, [r5, #0x10]
	ldr r3, _08146320 @ =0xFFFFE000
	b _081463E0
	.byte 0x00, 0x00
_08146320: .4byte 0xFFFFE000
_08146324:
	ldr r1, [r5, #0x0C]
	movs r4, #0xC0
	lsls r4, r4, #0x07
	adds r1, r1, r4
	ldr r2, [r5, #0x10]
	b _081463E2
_08146330:
	ldr r1, [r5, #0x0C]
	movs r0, #0x80
	lsls r0, r0, #0x06
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	adds r2, r2, r0
	b _081463E2
_0814633E:
	ldr r1, [r5, #0x0C]
	ldr r0, _08146348 @ =0xFFFFD000
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	b _081463E2
_08146348: .4byte 0xFFFFD000
_0814634C:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	adds r1, r0, #0x0
	movs r0, #0x03
	ands r1, r0
	cmp r1, #0x01
	beq _0814637C
	cmp r1, #0x01
	bcc _08146370
	cmp r1, #0x02
	beq _0814638A
	cmp r1, #0x03
	beq _081463D4
	b _08146408
_08146370:
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	ldr r3, _08146378 @ =0xFFFFD000
	b _081463E0
_08146378: .4byte 0xFFFFD000
_0814637C:
	ldr r1, [r5, #0x0C]
	movs r0, #0x80
	lsls r0, r0, #0x06
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	adds r2, r2, r0
	b _081463E2
_0814638A:
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	movs r4, #0xC0
	lsls r4, r4, #0x07
	adds r2, r2, r4
	b _081463E2
_08146396:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	ands r0, r4
	cmp r0, #0x01
	beq _081463C8
	cmp r0, #0x01
	bcc _081463B6
	cmp r0, #0x02
	beq _081463D4
	cmp r0, #0x03
	beq _081463F4
	b _08146408
_081463B6:
	ldr r1, [r5, #0x0C]
	ldr r0, _081463C4 @ =0xFFFFE000
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	adds r2, r2, r0
	b _081463E2
	.byte 0x00, 0x00
_081463C4: .4byte 0xFFFFE000
_081463C8:
	ldr r1, [r5, #0x0C]
	movs r4, #0xC0
	lsls r4, r4, #0x06
	adds r1, r1, r4
	ldr r2, [r5, #0x10]
	b _081463E2
_081463D4:
	ldr r1, [r5, #0x0C]
	ldr r0, _081463F0 @ =0xFFFFE000
	adds r1, r1, r0
	ldr r2, [r5, #0x10]
	movs r3, #0x80
	lsls r3, r3, #0x06
_081463E0:
	adds r2, r2, r3
_081463E2:
	ldr r3, [r5, #0x14]
	str r7, [sp, #0x000]
	str r7, [sp, #0x004]
_081463E8:
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	b _08146408
_081463F0: .4byte 0xFFFFE000
_081463F4:
	ldr r1, [r5, #0x0C]
	ldr r4, _08146490 @ =0xFFFFA000
	adds r1, r1, r4
	ldr r2, [r5, #0x10]
	ldr r3, [r5, #0x14]
	str r7, [sp, #0x000]
	str r7, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
_08146408:
	movs r1, #0xA4
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	ldr r3, [sp, #0x028]
	str r3, [sp, #0x000]
	ldr r4, [sp, #0x02C]
	str r4, [sp, #0x004]
	ldr r3, [sp, #0x030]
	strb r7, [r3, #0x00]
	movs r3, #0x01
	ldr r4, [sp, #0x034]
	strb r3, [r4, #0x00]
	ldr r3, [sp, #0x024]
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	bne _0814645C
	ldr r2, [r6, #0x0C]
	ldr r3, [r6, #0x10]
	ldr r0, [r6, #0x14]
	ldr r1, [r6, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	str r4, [sp, #0x008]
	mov r0, r8
	adds r1, r6, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814645C
	b _081461E4
_0814645C:
	movs r0, #0x01
	add r10, r0
	mov r1, r10
	cmp r1, #0x03
	bgt _08146468
	b _0814622A
_08146468:
	ldr r1, [r6, #0x34]
	ldr r2, [r6, #0x38]
	ldr r3, [r6, #0x3C]
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r0, _08146494 @ =0x08146499
	ldr r2, [sp, #0x020]
	str r0, [r2, #0x00]
_08146480:
	add sp, #0x038
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08146490: .4byte 0xFFFFA000
_08146494: .4byte sub_8146498
	thumb_func_start sub_8146498
sub_8146498:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x01
	bls _08146552
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _081464EE
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrh r1, [r0, #0x00]
	subs r2, #0x9A
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r2, #0x00
	ldsh r1, [r0, r2]
	b _0814650A
_081464EE:
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	negs r0, r0
	ldr r2, _08146534 @ =0x00000242
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
_0814650A:
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x01
	bls _08146548
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08146538
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	b _0814653C
_08146534: .4byte 0x00000242
_08146538:
	movs r0, #0x04
	orrs r0, r1
_0814653C:
	strb r0, [r2, #0x00]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r0, #0x00
	strh r0, [r1, #0x00]
_08146548:
	movs r0, #0xBE
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
_08146552:
	ldr r2, _081465A4 @ =0x000002DE
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _0814659E
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081465A8 @ =0x0000020D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081465AC @ =0x081465B1
	str r0, [r6, #0x00]
_0814659E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081465A4: .4byte 0x000002DE
_081465A8: .4byte 0x0000020D
_081465AC: .4byte sub_81465B0
	thumb_func_start sub_81465B0
sub_81465B0:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r7, [r0, #0x00]
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081465DE
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _081465EA
_081465DE:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081465EA:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	ldrb r0, [r0, #0x12]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _08146654 @ =0x03001038
	ldr r0, _08146658 @ =0x0819832C
	ldr r1, _0814665C @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, [r3, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08146660
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08146664
_08146654: .4byte 0x03001038
_08146658: .4byte 0x0819832C
_0814665C: .4byte 0x08198220
_08146660:
	movs r1, #0x01
	negs r1, r1
_08146664:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	adds r1, r0, #0x0
	adds r1, #0x04
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r7
	ldrb r0, [r0, #0x16]
	adds r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldr r0, _081466A0 @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _081466A4 @ =0x081466A9
	str r0, [r1, #0x0C]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081466A0: .4byte sub_813B1E8
_081466A4: .4byte sub_81466A8
	thumb_func_start sub_81466A8
sub_81466A8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	mov r10, r2
	adds r0, r7, #0x0
	adds r0, #0x58
	str r0, [sp, #0x00C]
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r5, [r0, #0x00]
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081466E6
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	b _081466F2
_081466E6:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081466F2:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	ldr r2, _0814673C @ =0x03001038
	ldr r0, _08146740 @ =0x0819832C
	ldr r1, _08146744 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	lsls r0, r0, #0x18
	lsrs r6, r0, #0x18
	adds r0, r5, #0x0
	bl sub_8146DC8
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	cmp r6, #0x01
	beq _08146796
	cmp r6, #0x01
	bgt _08146748
	cmp r6, #0x00
	beq _08146752
	b _08146864
_0814673C: .4byte 0x03001038
_08146740: .4byte 0x0819832C
_08146744: .4byte 0x08198220
_08146748:
	cmp r6, #0x02
	beq _081467D4
	cmp r6, #0x03
	beq _0814681A
	b _08146864
_08146752:
	ldr r0, [r4, #0x10]
	ldr r2, [r7, #0x10]
	subs r0, r0, r2
	ldr r1, _08146778 @ =0xFFFFF000
	cmp r0, r1
	blt _08146780
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _0814677C @ =0x08146005
	mov r2, r10
	str r0, [r2, #0x00]
	b _08146AE2
	.byte 0x00, 0x00
_08146778: .4byte 0xFFFFF000
_0814677C: .4byte sub_8146004
_08146780:
	ldr r1, [r7, #0x0C]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0xA0
	lsls r0, r0, #0x05
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r6, [sp, #0x004]
	b _08146812
_08146796:
	ldr r0, [r4, #0x0C]
	ldr r2, [r7, #0x0C]
	subs r0, r0, r2
	movs r1, #0x80
	lsls r1, r1, #0x05
	cmp r0, r1
	bgt _081467BC
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _081467B8 @ =0x08146005
	b _08146ADE
_081467B8: .4byte sub_8146004
_081467BC:
	movs r0, #0xA0
	lsls r0, r0, #0x04
	adds r1, r2, r0
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0xA0
	lsls r0, r0, #0x05
	adds r3, r3, r0
	str r6, [sp, #0x000]
	b _0814680E
_081467D4:
	ldr r0, [r4, #0x10]
	ldr r2, [r7, #0x10]
	subs r0, r0, r2
	movs r1, #0x80
	lsls r1, r1, #0x05
	cmp r0, r1
	bgt _081467FC
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _081467F8 @ =0x08146005
	b _08146ADE
	.byte 0x00, 0x00
_081467F8: .4byte sub_8146004
_081467FC:
	ldr r1, [r7, #0x0C]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0xA0
	lsls r0, r0, #0x05
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
_0814680E:
	movs r0, #0x00
	str r0, [sp, #0x004]
_08146812:
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	b _08146864
_0814681A:
	ldr r0, [r4, #0x0C]
	ldr r2, [r7, #0x0C]
	subs r0, r0, r2
	ldr r1, _0814683C @ =0xFFFFF000
	cmp r0, r1
	blt _08146844
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _08146840 @ =0x08146005
	b _08146ADE
	.byte 0x00, 0x00
_0814683C: .4byte 0xFFFFF000
_08146840: .4byte sub_8146004
_08146844:
	ldr r0, _081468F8 @ =0xFFFFF600
	adds r1, r2, r0
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0xA0
	lsls r0, r0, #0x05
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
_08146864:
	adds r1, r6, #0x0
	adds r1, #0x08
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	mov r9, r1
	mov r1, r9
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [sp, #0x00C]
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r3, [r0, #0x1A]
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	mov r4, sp
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
	cmp r6, #0x00
	bne _08146938
	ldr r2, _081468FC @ =0x00000242
	adds r2, r2, r5
	mov r8, r2
	movs r0, #0x00
	ldsh r1, [r2, r0]
	cmp r1, #0x00
	bge _081468BC
	negs r1, r1
_081468BC:
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bge _081468CC
	negs r0, r0
_081468CC:
	cmp r1, r0
	blt _08146900
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r6, [sp, #0x000]
	movs r1, #0x0B
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r3, [r4, #0x00]
	mov r2, r8
	movs r0, #0x00
	ldsh r1, [r2, r0]
	lsrs r1, r1, #0x1F
	mov r2, r9
	ands r1, r2
	b _08146A52
	.byte 0x00, 0x00
_081468F8: .4byte 0xFFFFF600
_081468FC: .4byte 0x00000242
_08146900:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r6, [sp, #0x000]
	movs r1, #0x09
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r1, #0x10
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	ldr r1, _08146934 @ =0x0000027A
	adds r0, r5, r1
	movs r1, #0x06
	strh r1, [r0, #0x00]
	adds r2, #0x02
	b _08146A98
	.byte 0x00, 0x00
_08146934: .4byte 0x0000027A
_08146938:
	cmp r6, #0x01
	bne _08146988
	ldr r1, _08146984 @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	cmp r1, #0x00
	bge _0814694A
	negs r1, r1
_0814694A:
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r6, r5, r0
	movs r2, #0x00
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	bge _0814695A
	negs r0, r0
_0814695A:
	cmp r1, r0
	ble _08146960
	b _08146A68
_08146960:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0B
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r3, [r4, #0x00]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	mvns r1, r1
	b _08146A4C
	.byte 0x00, 0x00
_08146984: .4byte 0x00000242
_08146988:
	cmp r6, #0x02
	bne _08146A0C
	ldr r0, _081469D0 @ =0x00000242
	adds r6, r5, r0
	movs r2, #0x00
	ldsh r1, [r6, r2]
	cmp r1, #0x00
	bge _0814699A
	negs r1, r1
_0814699A:
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	bge _081469AA
	negs r0, r0
_081469AA:
	cmp r1, r0
	blt _081469D4
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0B
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r3, [r4, #0x00]
	movs r2, #0x00
	ldsh r1, [r6, r2]
	mvns r1, r1
	b _08146A4C
_081469D0: .4byte 0x00000242
_081469D4:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x09
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r1, #0x10
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	ldr r1, _08146A08 @ =0x0000027A
	adds r0, r5, r1
	movs r1, #0x06
	strh r1, [r0, #0x00]
	adds r2, #0x02
	b _08146A98
_08146A08: .4byte 0x0000027A
_08146A0C:
	ldr r1, _08146A64 @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	cmp r1, #0x00
	bge _08146A1A
	negs r1, r1
_08146A1A:
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r6, r5, r0
	movs r2, #0x00
	ldsh r0, [r6, r2]
	cmp r0, #0x00
	bge _08146A2A
	negs r0, r0
_08146A2A:
	cmp r1, r0
	bgt _08146A68
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0B
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r3, [r4, #0x00]
	movs r2, #0x00
	ldsh r1, [r6, r2]
_08146A4C:
	lsrs r1, r1, #0x1F
	mov r0, r9
	ands r1, r0
_08146A52:
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	b _08146AA8
	.byte 0x00, 0x00
_08146A64: .4byte 0x00000242
_08146A68:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0A
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r1, #0x06
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	adds r2, #0x08
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	subs r2, #0x06
_08146A98:
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	adds r2, #0x08
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r5, r2
	strh r1, [r0, #0x00]
_08146AA8:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	bl sprite_update__FP6Sprite
	ldr r2, [sp, #0x00C]
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r2, r0
	movs r0, #0x0F
	strh r0, [r1, #0x00]
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r2, r1
	ldrb r1, [r2, #0x00]
	subs r0, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146AF4 @ =0x0000020D
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146AF8 @ =0x08146AFD
_08146ADE:
	mov r1, r10
	str r0, [r1, #0x00]
_08146AE2:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146AF4: .4byte 0x0000020D
_08146AF8: .4byte sub_8146AFC
	thumb_func_start sub_8146AFC
sub_8146AFC:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	mov r9, r0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r6, r5, r2
	ldrb r1, [r6, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08146B68
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08146B68
	ldr r2, _08146C3C @ =0x03001038
	ldr r0, _08146C40 @ =0x0819832C
	ldr r1, _08146C44 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldrb r0, [r6, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r6, #0x00]
_08146B68:
	ldr r1, _08146C48 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldr r1, _08146C4C @ =0x0000020F
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	beq _08146BCE
	ldr r2, _08146C50 @ =0x00000216
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08146BCE
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08146BCE
	movs r2, #0xCE
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r4, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08146C68
_08146BCE:
	ldr r2, _08146C3C @ =0x03001038
	ldr r0, _08146C40 @ =0x0819832C
	ldr r1, _08146C44 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r8
	movs r0, #0x01
	strh r0, [r1, #0x00]
	ldr r0, _08146C54 @ =0x0000020D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146C58 @ =0x0813B1E9
	str r0, [r7, #0x00]
	ldr r0, _08146C5C @ =0x08146005
	str r0, [r7, #0x0C]
	mov r0, r9
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _08146C64
	ldr r0, _08146C60 @ =0x0814616D
	b _08146C66
_08146C3C: .4byte 0x03001038
_08146C40: .4byte 0x0819832C
_08146C44: .4byte 0x08198220
_08146C48: .4byte 0x00000242
_08146C4C: .4byte 0x0000020F
_08146C50: .4byte 0x00000216
_08146C54: .4byte 0x0000020D
_08146C58: .4byte sub_813B1E8
_08146C5C: .4byte sub_8146004
_08146C60: .4byte sub_814616C
_08146C64:
	ldr r0, _08146C74 @ =0x08146E41
_08146C66:
	str r0, [r7, #0x08]
_08146C68:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08146C74: .4byte sub_8146E40
	thumb_func_start sub_8146C78
sub_8146C78:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x01
	bls _08146D3A
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r3, #0xEB
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08146CD4
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r1, [r0, #0x00]
	ldr r2, _08146CD0 @ =0x00000242
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r3, #0x00
	ldsh r1, [r0, r3]
	b _08146CF0
	.byte 0x00, 0x00
_08146CD0: .4byte 0x00000242
_08146CD4:
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	negs r0, r0
	ldr r2, _08146D1C @ =0x00000242
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	movs r3, #0x00
	ldsh r1, [r1, r3]
_08146CF0:
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldrh r0, [r0, #0x00]
	cmp r0, #0x01
	bls _08146D30
	movs r3, #0xBF
	lsls r3, r3, #0x01
	adds r2, r5, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _08146D20
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	b _08146D24
	.byte 0x00, 0x00
_08146D1C: .4byte 0x00000242
_08146D20:
	movs r0, #0x04
	orrs r0, r1
_08146D24:
	strb r0, [r2, #0x00]
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
_08146D30:
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r1, r5, r2
	movs r0, #0x00
	strh r0, [r1, #0x00]
_08146D3A:
	ldr r3, _08146DBC @ =0x000002DE
	adds r1, r4, r3
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08146DB6
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r3, _08146DC0 @ =0x0000020D
	adds r2, r4, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	subs r3, #0x95
	adds r0, r5, r3
	ldrh r0, [r0, #0x00]
	subs r3, #0x20
	adds r1, r5, r3
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	ldrb r0, [r0, #0x06]
	adds r2, #0x20
	strb r0, [r2, #0x00]
	ldr r0, _08146DC4 @ =0x08145E8D
	str r0, [r6, #0x00]
_08146DB6:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08146DBC: .4byte 0x000002DE
_08146DC0: .4byte 0x0000020D
_08146DC4: .4byte sub_8145E8C
	thumb_func_start sub_8146DC8
sub_8146DC8:
	push {r4, r5, r6, lr}
	ldr r1, _08146E30 @ =0x0000020E
	adds r6, r0, r1
	ldrb r2, [r6, #0x00]
	movs r3, #0x05
	negs r3, r3
	adds r1, r3, #0x0
	ands r1, r2
	strb r1, [r6, #0x00]
	ldr r1, _08146E34 @ =0x0000020D
	adds r5, r0, r1
	ldrb r1, [r5, #0x00]
	movs r2, #0x08
	orrs r1, r2
	movs r2, #0x21
	negs r2, r2
	ands r1, r2
	subs r2, #0x20
	ands r1, r2
	strb r1, [r5, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r4, r0, r1
	ldr r1, [r4, #0x00]
	ldr r2, _08146E38 @ =0xFFFC7FFF
	ands r1, r2
	str r1, [r4, #0x00]
	ldr r1, _08146E3C @ =0x0000020F
	adds r0, r0, r1
	ldrb r2, [r0, #0x00]
	adds r1, r3, #0x0
	ands r1, r2
	strb r1, [r0, #0x00]
	ldrb r0, [r4, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldrb r1, [r6, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	strb r0, [r6, #0x00]
	ldrb r0, [r5, #0x00]
	ands r3, r0
	strb r3, [r5, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146E30: .4byte 0x0000020E
_08146E34: .4byte 0x0000020D
_08146E38: .4byte 0xFFFC7FFF
_08146E3C: .4byte 0x0000020F
	thumb_func_start sub_8146E40
sub_8146E40:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xF0
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	movs r3, #0xF2
	lsls r3, r3, #0x01
	adds r0, r6, r3
	adds r3, #0x04
	adds r4, r6, r3
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r3, r3, r0
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r1, r6, r0
	subs r0, #0xDC
	strh r0, [r1, #0x00]
	ldr r2, _08146E94 @ =0x000002DE
	adds r1, r6, r2
	movs r0, #0x3C
	strh r0, [r1, #0x00]
	ldr r0, _08146E98 @ =0x08146C79
	str r0, [r5, #0x00]
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146E94: .4byte 0x000002DE
_08146E98: .4byte sub_8146C78
	thumb_func_start sub_8146E9C
sub_8146E9C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	adds r7, r5, #0x0
	adds r7, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08146ECA
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _08146ED6
_08146ECA:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08146ED6:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r3, [r0, #0x2E]
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	mov r12, sp
	movs r0, #0x00
	mov r4, r12
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r4, #0xC4
	lsls r4, r4, #0x01
	adds r1, r7, r4
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	ldr r0, _08146F28 @ =0x0814704D
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146F28: .4byte sub_814704C
	thumb_func_start sub_8146F2C
sub_8146F2C:
	push {r4, r5, r6, lr}
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	adds r0, r0, r4
	ldrb r1, [r0, #0x1E]
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldr r0, [r2, #0x00]
	ldr r1, _08146FA0 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r0, _08146FA4 @ =0x0000020F
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08146FA8 @ =0x08145C59
	str r0, [r5, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08146FA0: .4byte 0xFFFC7FFF
_08146FA4: .4byte 0x0000020F
_08146FA8: .4byte sub_8145C58
	thumb_func_start sub_8146FAC
sub_8146FAC:
	push {r4, r5, r6, lr}
	mov r6, r8
	push {r6}
	adds r4, r1, #0x0
	mov r8, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r4, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r6, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r1, [r0, #0x30]
	adds r0, r4, #0x0
	adds r2, r6, #0x0
	bl sub_813A5C8
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r4, r4, r1
	ldrb r1, [r4, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldr r0, _0814700C @ =0x08145B89
	mov r1, r8
	str r0, [r1, #0x00]
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0814700C: .4byte sub_8145B88
	thumb_func_start sub_8147010
sub_8147010:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _08147040 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08147044 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08147048 @ =0x08146FAD
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_08147040: .4byte 0x0000033E
_08147044: .4byte sub_813B380
_08147048: .4byte sub_8146FAC
	thumb_func_start sub_814704C
sub_814704C:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r4, r2, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08147060
	ldr r0, _08147068 @ =0x0814706D
	str r0, [r4, #0x00]
_08147060:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147068: .4byte sub_814706C
	thumb_func_start sub_814706C
sub_814706C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r3, [r0, #0x36]
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	mov r4, sp
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r6, #0x0
	bl sub_813A284
	ldr r0, _081470B4 @ =0x081470B9
	str r0, [r5, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081470B4: .4byte sub_81470B8
	thumb_func_start sub_81470B8
sub_81470B8:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081470E8
	adds r0, r5, #0x0
	adds r0, #0x3E
	ldrb r0, [r0, #0x00]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _081470F0 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _081470F4 @ =0x08146FAD
	str r0, [r6, #0x0C]
_081470E8:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081470F0: .4byte sub_813B1E8
_081470F4: .4byte sub_8146FAC
	thumb_func_start sub_81470F8
sub_81470F8:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _0814718C @ =0x0000033E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	bl sub_8148C20
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	adds r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _08147190 @ =0x0000020F
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _08147194 @ =0x0000020E
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08147198 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r4, r4, r1
	ldr r0, _0814719C @ =0x08148D41
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814718C: .4byte 0x0000033E
_08147190: .4byte 0x0000020F
_08147194: .4byte 0x0000020E
_08147198: .4byte sub_813B380
_0814719C: .4byte sub_8148D40
	thumb_func_start sub_81471A0
sub_81471A0:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x02C
	adds r7, r0, #0x0
	mov r10, r1
	str r2, [sp, #0x020]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	add r0, r10
	ldr r0, [r0, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x58
	str r1, [sp, #0x024]
	str r0, [sp, #0x028]
	add r4, sp, #0x010
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081471E0
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r7, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _081471E4
_081471E0:
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
_081471E4:
	strb r0, [r4, #0x00]
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r6, [r0, #0x28]
	movs r3, #0x80
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	movs r4, #0x04
	ldsh r0, [r0, r4]
	cmp r0, #0x04
	bne _081472E2
	movs r1, #0x81
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x04
	ldsh r0, [r0, r2]
	cmp r0, #0x04
	bne _081472E2
	movs r0, #0xA4
	lsls r0, r0, #0x02
	add r0, r10
	ldr r0, [r0, #0x00]
	adds r3, #0x42
	adds r3, r3, r6
	mov r9, r3
	movs r4, #0x00
	ldsh r1, [r3, r4]
	lsls r2, r1, #0x03
	subs r2, r2, r1
	lsls r2, r2, #0x03
	adds r2, r2, r1
	ldr r1, [r6, #0x0C]
	adds r1, r1, r2
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r2, r2, r6
	mov r8, r2
	movs r3, #0x00
	ldsh r2, [r2, r3]
	lsls r3, r2, #0x03
	subs r3, r3, r2
	lsls r3, r3, #0x03
	adds r3, r3, r2
	ldr r2, [r6, #0x10]
	adds r2, r2, r3
	add r3, sp, #0x014
	add r4, sp, #0x018
	str r4, [sp, #0x000]
	add r4, sp, #0x01C
	str r4, [sp, #0x004]
	add r5, sp, #0x008
	movs r4, #0x00
	strb r4, [r5, #0x00]
	add r5, sp, #0x00C
	movs r4, #0x01
	strb r4, [r5, #0x00]
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	beq _08147270
	b _08147424
_08147270:
	mov r0, r9
	movs r2, #0x00
	ldsh r1, [r0, r2]
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r1
	ldr r2, [r6, #0x0C]
	adds r2, r2, r0
	mov r3, r8
	movs r0, #0x00
	ldsh r1, [r3, r0]
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r1
	ldr r3, [r6, #0x10]
	adds r3, r3, r0
	ldr r0, [sp, #0x014]
	str r0, [sp, #0x000]
	movs r5, #0x01
	str r5, [sp, #0x004]
	str r4, [sp, #0x008]
	adds r0, r7, #0x0
	mov r1, r10
	bl sub_813A068
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	beq _081472B0
	b _08147424
_081472B0:
	mov r2, r9
	movs r3, #0x00
	ldsh r1, [r2, r3]
	lsls r0, r1, #0x03
	subs r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r1
	ldr r1, [r6, #0x0C]
	adds r1, r1, r0
	mov r0, r8
	movs r3, #0x00
	ldsh r2, [r0, r3]
	lsls r0, r2, #0x03
	subs r0, r0, r2
	lsls r0, r0, #0x03
	adds r0, r0, r2
	ldr r2, [r6, #0x10]
	adds r2, r2, r0
	ldr r3, [sp, #0x014]
	str r5, [sp, #0x000]
	str r4, [sp, #0x004]
	ldr r0, [sp, #0x028]
	bl sub_8047F60__11FieldObjectiiiii
	b _0814738A
_081472E2:
	movs r0, #0xA4
	lsls r0, r0, #0x02
	add r0, r10
	ldr r0, [r0, #0x00]
	ldr r4, _08147434 @ =0x00000242
	adds r4, r4, r6
	mov r9, r4
	movs r1, #0x00
	ldsh r2, [r4, r1]
	lsls r2, r2, #0x05
	ldr r1, [r6, #0x0C]
	adds r1, r1, r2
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r2, r2, r6
	mov r8, r2
	movs r4, #0x00
	ldsh r3, [r2, r4]
	lsls r3, r3, #0x05
	ldr r2, [r6, #0x10]
	adds r2, r2, r3
	add r3, sp, #0x014
	add r4, sp, #0x018
	str r4, [sp, #0x000]
	add r4, sp, #0x01C
	str r4, [sp, #0x004]
	add r5, sp, #0x008
	movs r4, #0x00
	strb r4, [r5, #0x00]
	add r5, sp, #0x00C
	movs r4, #0x01
	strb r4, [r5, #0x00]
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r1, r0, #0x18
	cmp r1, #0x00
	bne _08147424
	mov r2, r9
	movs r3, #0x00
	ldsh r0, [r2, r3]
	lsls r0, r0, #0x05
	ldr r2, [r6, #0x0C]
	adds r2, r2, r0
	mov r4, r8
	movs r3, #0x00
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x05
	ldr r3, [r6, #0x10]
	adds r3, r3, r0
	ldr r0, [sp, #0x014]
	str r0, [sp, #0x000]
	movs r5, #0x01
	str r5, [sp, #0x004]
	str r1, [sp, #0x008]
	adds r0, r7, #0x0
	mov r1, r10
	bl sub_813A068
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	bne _08147424
	mov r1, r9
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r0, r0, #0x05
	ldr r1, [r6, #0x0C]
	adds r1, r1, r0
	mov r3, r8
	movs r2, #0x00
	ldsh r0, [r3, r2]
	lsls r0, r0, #0x05
	ldr r2, [r6, #0x10]
	adds r2, r2, r0
	ldr r3, [sp, #0x014]
	str r5, [sp, #0x000]
	str r4, [sp, #0x004]
	ldr r0, [sp, #0x028]
	bl sub_8047F60__11FieldObjectiiiii
_0814738A:
	movs r5, #0xA5
	lsls r5, r5, #0x02
	ldr r3, [sp, #0x028]
	adds r0, r3, r5
	ldr r2, [r0, #0x00]
	ldrb r0, [r2, #0x11]
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x11]
	ldr r4, [sp, #0x024]
	movs r0, #0xC4
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	movs r4, #0xD1
	lsls r4, r4, #0x02
	add r4, r10
	ldr r1, [r4, #0x00]
	ldr r2, _08147438 @ =0x0000020D
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	ldr r2, [r4, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r6, #0x00
	str r6, [sp, #0x000]
	movs r1, #0x01
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	adds r0, r0, r5
	ldr r0, [r0, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r4, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x52
	ldrh r0, [r0, #0x00]
	movs r4, #0xDD
	lsls r4, r4, #0x01
	adds r1, r1, r4
	strh r0, [r1, #0x00]
	ldr r1, [sp, #0x024]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r1, r2
	strh r6, [r0, #0x00]
	ldr r0, _0814743C @ =0x08148CF9
	ldr r3, [sp, #0x020]
	str r0, [r3, #0x00]
_08147424:
	add sp, #0x02C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08147434: .4byte 0x00000242
_08147438: .4byte 0x0000020D
_0814743C: .4byte sub_8148CF8
	thumb_func_start sub_8147440
sub_8147440:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	mov r8, r0
	adds r5, r1, #0x0
	mov r10, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r9, r0
	add r4, sp, #0x00C
	mov r0, r8
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08147476
	movs r0, #0x82
	lsls r0, r0, #0x02
	add r0, r8
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814747A
_08147476:
	add r0, sp, #0x00C
	ldrb r0, [r0, #0x00]
_0814747A:
	strb r0, [r4, #0x00]
	add r0, sp, #0x00C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	add r0, r8
	ldr r2, [r0, #0x28]
	movs r4, #0xD1
	lsls r4, r4, #0x02
	adds r1, r5, r4
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x0C]
	str r0, [r5, #0x0C]
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x10]
	str r0, [r5, #0x10]
	ldr r0, [r1, #0x00]
	ldr r0, [r0, #0x14]
	str r0, [r5, #0x14]
	ldr r0, [r1, #0x00]
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r2, #0x10]
	subs r1, r1, r0
	cmp r1, #0x00
	blt _081474BA
	movs r4, #0xA0
	lsls r4, r4, #0x08
	adds r1, r1, r4
	ldr r0, [r2, #0x18]
	b _081474C0
_081474BA:
	ldr r0, [r2, #0x18]
	movs r1, #0xA0
	lsls r1, r1, #0x08
_081474C0:
	adds r0, r0, r1
	str r0, [r5, #0x18]
	movs r0, #0xAC
	lsls r0, r0, #0x01
	add r0, r9
	ldr r6, [r0, #0x00]
	movs r0, #0xAE
	lsls r0, r0, #0x01
	add r0, r9
	ldr r7, [r0, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x30
	ldrh r1, [r0, #0x00]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r5, r2
	movs r4, #0x00
	mov r12, r4
	strh r1, [r0, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x2E
	ldrh r0, [r0, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	ldr r3, [r5, #0x14]
	ldr r4, _08147520 @ =0x0000027A
	adds r0, r5, r4
	ldrh r0, [r0, #0x00]
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	mov r0, r12
	str r0, [sp, #0x008]
	mov r0, r8
	bl sub_813B920
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147528
	ldr r0, _08147524 @ =0x08148C61
	mov r1, r10
	str r0, [r1, #0x00]
	b _08147572
	.byte 0x00, 0x00
_08147520: .4byte 0x0000027A
_08147524: .4byte 0x08148C61
_08147528:
	movs r4, #0x83
	lsls r4, r4, #0x02
	adds r2, r5, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _08147584 @ =0x0000020F
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x32
	ldrh r1, [r0, #0x00]
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r9
	strh r1, [r0, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x34
	ldrh r1, [r0, #0x00]
	ldr r2, _08147588 @ =0x0000023E
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	ldr r0, _0814758C @ =0x08148CA5
	mov r4, r10
	str r0, [r4, #0x00]
_08147572:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147584: .4byte 0x0000020F
_08147588: .4byte 0x0000023E
_0814758C: .4byte sub_8148CA4
	thumb_func_start sub_8147590
sub_8147590:
	push {r4, r5, r6, lr}
	adds r5, r1, #0x0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r4, r5, r1
	ldr r3, [r4, #0x00]
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl _call_via_r3
	ldr r4, [r4, #0x00]
	ldr r0, _08147630 @ =0x0814796D
	cmp r4, r0
	beq _08147656
	ldr r0, _08147634 @ =0x08148B61
	cmp r4, r0
	beq _08147656
	movs r2, #0xBB
	lsls r2, r2, #0x02
	adds r3, r5, r2
	ldr r1, [r3, #0x00]
	ldr r0, [r5, #0x14]
	subs r4, r1, r0
	ldr r1, _08147638 @ =0x08198504
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r2, r5, r0
	movs r6, #0xFF
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _081475D8
	adds r0, #0x3F
_081475D8:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x01
	adds r0, r4, r0
	str r0, [r5, #0x18]
	movs r4, #0xBE
	lsls r4, r4, #0x02
	adds r0, r5, r4
	movs r4, #0x00
	ldsh r1, [r0, r4]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r5, r4
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	muls r1, r0
	adds r0, r1, #0x0
	adds r0, #0x08
	cmp r0, #0x00
	bge _08147606
	adds r0, #0x0F
_08147606:
	asrs r0, r0, #0x04
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	ands r0, r6
	str r0, [r2, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x06
	ldr r1, [r3, #0x00]
	ldr r0, [r5, #0x14]
	subs r0, r1, r0
	cmp r0, r2
	ble _0814763C
	adds r0, r1, #0x0
	subs r0, #0x60
	str r0, [r3, #0x00]
	ldr r1, [r5, #0x14]
	subs r0, r0, r1
	cmp r0, r2
	bgt _08147656
	b _08147652
	.byte 0x00, 0x00
_08147630: .4byte sub_814796C
_08147634: .4byte sub_8148B60
_08147638: .4byte 0x08198504
_0814763C:
	cmp r0, r2
	bge _08147656
	adds r0, r1, #0x0
	adds r0, #0x60
	str r0, [r3, #0x00]
	ldr r1, [r5, #0x14]
	subs r0, r0, r1
	cmp r0, r2
	blt _08147656
	movs r2, #0x80
	lsls r2, r2, #0x06
_08147652:
	adds r0, r1, r2
	str r0, [r3, #0x00]
_08147656:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_814765C
sub_814765C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r7, r1, #0x0
	mov r9, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r7, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	adds r0, r6, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147696
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _081476A2
_08147696:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081476A2:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r0, [r0, #0x28]
	mov r8, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r3, [r0, #0x30]
	lsls r4, r4, #0x01
	adds r4, r4, r5
	ldrh r0, [r4, #0x00]
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r6, #0x0
	adds r1, r7, #0x0
	mov r2, r8
	bl sub_813AA5C
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldrh r1, [r4, #0x08]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldr r0, _08147724 @ =0x08147729
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08147724: .4byte sub_8147728
	thumb_func_start sub_8147728
sub_8147728:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r5
	mov r9, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r5
	mov r10, r0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	bne _081477C6
	add r4, sp, #0x014
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081477B8
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x14
	movs r3, #0x22
	bl sub_8139CAC
	ldr r3, _081477AC @ =0x000007FF
	ldr r0, _081477B0 @ =0x00007FFF
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081477B8
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_8148AB0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081477B8
	ldr r0, _081477B4 @ =0x08147811
	str r0, [r7, #0x00]
	b _081477F8
_081477AC: .4byte 0x000007FF
_081477B0: .4byte 0x00007FFF
_081477B4: .4byte sub_8147810
_081477B8:
	mov r0, r8
	ldrh r1, [r0, #0x1A]
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r9
	strh r1, [r0, #0x00]
	b _081477CA
_081477C6:
	subs r0, #0x01
	strh r0, [r1, #0x00]
_081477CA:
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081477F8
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x28]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r0, _08147808 @ =0x0813B1E9
	str r0, [r7, #0x00]
	ldr r0, _0814780C @ =0x0814765D
	str r0, [r7, #0x0C]
_081477F8:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08147808: .4byte sub_813B1E8
_0814780C: .4byte sub_814765C
	thumb_func_start sub_8147810
sub_8147810:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r6
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r5, [r0, #0x00]
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147842
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _0814784E
_08147842:
	movs r7, #0x82
	lsls r7, r7, #0x02
	adds r0, r4, r7
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814784E:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r7, [r0, #0x28]
	ldr r1, [r7, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r2, r1, r0
	ldr r1, [r7, #0x10]
	ldr r0, [r6, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08147878
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814787A
_08147878:
	movs r0, #0xFF
_0814787A:
	movs r1, #0x00
	mov r12, r1
	strb r0, [r6, #0x02]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	movs r4, #0xBC
	lsls r4, r4, #0x01
	add r4, r8
	ldrh r0, [r4, #0x00]
	adds r0, r0, r5
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r3, [r0, #0x2E]
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	mov r0, sp
	mov r7, r12
	strb r7, [r0, #0x00]
	adds r0, r6, #0x0
	bl sub_813A284
	ldrh r0, [r4, #0x00]
	adds r0, r0, r5
	adds r0, #0x36
	ldrb r0, [r0, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r8
	strh r0, [r1, #0x00]
	ldr r0, _081478D8 @ =0x081478DD
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081478D8: .4byte sub_81478DC
	thumb_func_start sub_81478DC
sub_81478DC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	adds r7, r5, #0x0
	adds r7, #0x58
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _081478FC
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08147908
_081478FC:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08147908:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x14
	movs r3, #0x26
	bl sub_8139CAC
	ldr r3, _08147934 @ =0x00007FFF
	str r3, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814793C
	ldr r0, _08147938 @ =0x0814796D
	b _0814795C
	.byte 0x00, 0x00
_08147934: .4byte 0x00007FFF
_08147938: .4byte sub_814796C
_0814793C:
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	beq _0814795A
	adds r0, r5, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814795E
_0814795A:
	ldr r0, _08147968 @ =0x08147811
_0814795C:
	str r0, [r6, #0x00]
_0814795E:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147968: .4byte sub_8147810
	thumb_func_start sub_814796C
sub_814796C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r9, r2
	adds r7, r6, #0x0
	adds r7, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	adds r0, r4, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814799E
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _081479AA
_0814799E:
	movs r3, #0x82
	lsls r3, r3, #0x02
	adds r0, r4, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_081479AA:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r2, [r0, #0x28]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	adds r4, r7, r0
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r5, [r0, #0x3E]
	ldr r1, [r2, #0x0C]
	ldr r2, [r2, #0x10]
	mov r3, sp
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r6, #0x0
	adds r3, r5, #0x0
	bl sub_813A284
	ldrh r0, [r4, #0x00]
	add r0, r8
	adds r0, #0x3A
	ldrb r4, [r0, #0x00]
	ldr r1, [r6, #0x14]
	ldr r0, [r6, #0x18]
	adds r1, r1, r0
	lsls r0, r4, #0x08
	adds r1, r1, r0
	movs r0, #0x00
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	adds r2, r5, #0x0
	movs r3, #0x00
	bl sub_813B394
	ldr r2, _08147A30 @ =0x03001038
	ldr r0, _08147A34 @ =0x0819832C
	ldr r1, _08147A38 @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r4, r1, r0
	ldr r1, _08147A3C @ =0x00000242
	adds r3, r6, r1
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _08147A40
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _08147A44
	.byte 0x00, 0x00
_08147A30: .4byte 0x03001038
_08147A34: .4byte 0x0819832C
_08147A38: .4byte 0x08198220
_08147A3C: .4byte 0x00000242
_08147A40:
	movs r1, #0x01
	negs r1, r1
_08147A44:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r4
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	ldr r2, _08147AC4 @ =0x03001038
	ldr r0, _08147AC8 @ =0x0819832C
	ldr r1, _08147ACC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	cmp r0, r4
	beq _08147A7A
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
_08147A7A:
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r6, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xC2
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x00]
	subs r3, #0x8C
	adds r1, r7, r3
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	movs r0, #0xC6
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, [r6, #0x14]
	str r0, [r1, #0x00]
	adds r3, #0x08
	adds r1, r7, r3
	ldr r0, [r6, #0x18]
	str r0, [r1, #0x00]
	ldr r0, _08147AD0 @ =0x08148B61
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147AC4: .4byte 0x03001038
_08147AC8: .4byte 0x0819832C
_08147ACC: .4byte 0x08198220
_08147AD0: .4byte sub_8148B60
	thumb_func_start sub_8147AD4
sub_8147AD4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r7, r1, #0x0
	mov r8, r2
	adds r4, r7, #0x0
	adds r4, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r6, [r0, #0x00]
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r7, #0x0C]
	subs r2, r1, r0
	movs r3, #0xF0
	lsls r3, r3, #0x01
	adds r0, r7, r3
	ldr r1, [r0, #0x00]
	ldr r0, [r7, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _08147B1C
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _08147B1E
_08147B1C:
	movs r0, #0xFF
_08147B1E:
	movs r1, #0x00
	mov r12, r1
	strb r0, [r7, #0x02]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	adds r0, #0x4A
	ldrh r5, [r0, #0x00]
	movs r3, #0xC2
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, [r0, #0x00]
	adds r2, #0x10
	adds r0, r4, r2
	ldr r2, [r0, #0x00]
	adds r3, #0x08
	adds r0, r4, r3
	adds r3, #0x04
	adds r4, r4, r3
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r3, r3, r0
	str r5, [sp, #0x000]
	add r0, sp, #0x004
	mov r4, r12
	strb r4, [r0, #0x00]
	adds r0, r7, #0x0
	bl sub_813A44C
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	adds r1, r6, #0x0
	adds r1, #0x46
	ldrb r1, [r1, #0x00]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldr r0, _08147B98 @ =0x08148B05
	mov r2, r8
	str r0, [r2, #0x00]
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147B98: .4byte sub_8148B04
	thumb_func_start sub_8147B9C
sub_8147B9C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	adds r0, r6, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147BD4
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08147BE0
_08147BD4:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08147BE0:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	lsls r4, r4, #0x01
	adds r4, r4, r7
	ldrh r3, [r4, #0x30]
	ldrh r0, [r4, #0x00]
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_813AA5C
	ldr r2, _08147C80 @ =0x083A05EC
	ldr r1, _08147C84 @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldr r0, [r2, #0x00]
	ldrh r1, [r4, #0x08]
	adds r0, #0x20
	strb r1, [r0, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08147C88 @ =0x08147C8D
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08147C80: .4byte 0x083A05EC
_08147C84: .4byte 0x00000216
_08147C88: .4byte sub_8147C8C
	thumb_func_start sub_8147C8C
sub_8147C8C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r3, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r7, [r0, #0x00]
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r2, r2, r5
	mov r9, r2
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r4, r5, r0
	ldrh r0, [r4, #0x00]
	cmp r0, #0x00
	bne _08147CD8
	adds r0, r3, #0x0
	adds r1, r5, #0x0
	bl sub_81489E0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147CD4
	ldr r0, _08147CD0 @ =0x08147DC5
	mov r1, r8
	str r0, [r1, #0x00]
	b _08147DAE
_08147CD0: .4byte sub_8147DC4
_08147CD4:
	ldrh r0, [r7, #0x1A]
	b _08147CDA
_08147CD8:
	subs r0, #0x01
_08147CDA:
	strh r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08147DAE
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r0, #0x3B
	bls _08147D74
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x4A
	ldrb r0, [r0, #0x00]
	adds r2, #0x22
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	ldr r2, _08147D6C @ =0x083A05EC
	ldr r1, _08147D70 @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x10
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	b _08147DA4
	.byte 0x00, 0x00
_08147D6C: .4byte 0x083A05EC
_08147D70: .4byte 0x00000216
_08147D74:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x28]
	movs r2, #0xBD
	lsls r2, r2, #0x01
	adds r1, r6, r2
	strh r0, [r1, #0x00]
	adds r0, r5, #0x0
	bl sub_8047928__11FieldObject
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_08147DA4:
	ldr r0, _08147DBC @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _08147DC0 @ =0x08147B9D
	str r0, [r1, #0x0C]
_08147DAE:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147DBC: .4byte sub_813B1E8
_08147DC0: .4byte sub_8147B9C
	thumb_func_start sub_8147DC4
sub_8147DC4:
	push {r4, r5, r6, r7, lr}
	adds r7, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r5, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r4, r7, r1
	strh r0, [r4, #0x00]
	ldr r2, _08147E70 @ =0x083A05EC
	adds r1, #0x46
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x04
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r3, r7, r1
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r3, #0x00]
	ldrh r0, [r4, #0x00]
	adds r0, r0, r5
	adds r0, #0x22
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _08147E74 @ =0x0000020D
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08147E78 @ =0x08147E7D
	str r0, [r6, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08147E70: .4byte 0x083A05EC
_08147E74: .4byte 0x0000020D
_08147E78: .4byte sub_8147E7C
	thumb_func_start sub_8147E7C
sub_8147E7C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	movs r3, #0xEB
	lsls r3, r3, #0x01
	adds r6, r4, r3
	ldrb r1, [r6, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08147F14
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r5, r4, r0
	ldr r0, [r5, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08147EB2
	b _08148024
_08147EB2:
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	adds r0, r0, r2
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r2, _08147F10 @ =0x083A05EC
	adds r3, #0x40
	adds r0, r4, r3
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x08
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldrb r1, [r6, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r6, #0x00]
	b _08148024
	.byte 0x00, 0x00
_08147F10: .4byte 0x083A05EC
_08147F14:
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08148024
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08147F3A
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _08147F46
_08147F3A:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08147F46:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r5, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r4, #0x10]
	subs r2, r1, r0
	adds r1, r5, #0x0
	cmp r5, #0x00
	bge _08147F60
	negs r1, r5
_08147F60:
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _08147F68
	negs r0, r2
_08147F68:
	cmp r1, r0
	ble _08147FA8
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r2, r4, r3
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x01
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r5, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	movs r3, #0x02
	cmp r5, #0x00
	bge _08147F94
	movs r3, #0x06
_08147F94:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r2, [r0, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	orrs r1, r3
	strb r1, [r0, #0x00]
	adds r1, r0, #0x0
	b _08147FD0
_08147FA8:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	mvns r2, r2
	asrs r2, r2, #0x1F
	movs r3, #0x02
	adds r0, r2, #0x0
	ands r0, r3
	adds r1, #0x21
	strb r0, [r1, #0x00]
	movs r0, #0x04
	adds r1, r4, #0x0
	adds r1, #0x24
	ands r2, r0
	ldrb r3, [r1, #0x00]
	subs r0, #0x0C
	ands r0, r3
	orrs r0, r2
	strb r0, [r1, #0x00]
_08147FD0:
	ldr r2, _0814802C @ =0x083A05EC
	ldr r3, _08148030 @ =0x00000216
	adds r0, r4, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	lsls r0, r0, #0x04
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1D
	adds r0, r0, r1
	adds r0, #0x08
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	adds r1, #0x0C
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08148034 @ =0x08148039
	str r0, [r7, #0x00]
_08148024:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814802C: .4byte 0x083A05EC
_08148030: .4byte 0x00000216
_08148034: .4byte sub_8148038
	thumb_func_start sub_8148038
sub_8148038:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r7, r1, #0x0
	str r2, [sp, #0x008]
	movs r0, #0x58
	adds r0, r0, r7
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x00C]
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r2, r2, r7
	mov r9, r2
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r6, [r0, #0x00]
	adds r1, #0xE4
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _0814807A
	b _0814823A
_0814807A:
	adds r0, r6, #0x0
	bl sub_81488F0
	ldr r2, _081480B0 @ =0x03001038
	ldr r0, _081480B4 @ =0x0819832C
	ldr r1, _081480B8 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r4, r7, #0x0
	adds r4, #0x24
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r5, r0, #0x0
	mov r10, r4
	cmp r5, #0x01
	beq _081480EC
	cmp r5, #0x01
	bgt _081480BC
	cmp r5, #0x00
	beq _081480C6
	b _08148148
	.byte 0x00, 0x00
_081480B0: .4byte 0x03001038
_081480B4: .4byte 0x0819832C
_081480B8: .4byte 0x08198220
_081480BC:
	cmp r5, #0x02
	beq _08148106
	cmp r5, #0x03
	beq _08148126
	b _08148148
_081480C6:
	ldr r1, [r7, #0x0C]
	ldr r2, _081480E8 @ =0x00000276
	adds r0, r7, r2
	ldrh r0, [r0, #0x00]
	ldr r2, [r7, #0x10]
	subs r2, r2, r0
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	b _0814811E
	.byte 0x00, 0x00
_081480E8: .4byte 0x00000276
_081480EC:
	ldr r1, [r7, #0x0C]
	movs r2, #0xA0
	lsls r2, r2, #0x04
	adds r1, r1, r2
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	adds r3, r3, r0
	str r5, [sp, #0x000]
	b _0814811A
_08148106:
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
_0814811A:
	movs r0, #0x00
	str r0, [sp, #0x004]
_0814811E:
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	b _08148148
_08148126:
	ldr r1, [r7, #0x0C]
	ldr r2, _0814824C @ =0xFFFFF600
	adds r1, r1, r2
	ldr r2, [r7, #0x10]
	ldr r3, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
_08148148:
	adds r0, r6, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r1, r6, r4
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	movs r2, #0x00
	strb r0, [r1, #0x00]
	movs r3, #0xB9
	lsls r3, r3, #0x02
	adds r1, r6, r3
	ldr r0, [r6, #0x0C]
	str r0, [r1, #0x00]
	movs r0, #0xBA
	lsls r0, r0, #0x02
	adds r1, r6, r0
	ldr r0, [r6, #0x10]
	str r0, [r1, #0x00]
	adds r3, #0x08
	adds r1, r6, r3
	ldr r0, [r6, #0x14]
	str r0, [r1, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r6, r1
	str r2, [r0, #0x00]
	adds r3, #0x04
	adds r0, r6, r3
	str r2, [r0, #0x00]
	ldr r0, _08148250 @ =0x0000030A
	adds r1, r6, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	adds r3, #0x1C
	adds r1, r6, r3
	adds r0, #0x80
	strh r0, [r1, #0x00]
	movs r1, #0xCB
	lsls r1, r1, #0x02
	adds r0, r6, r1
	str r2, [r0, #0x00]
	adds r3, #0x1C
	adds r0, r6, r3
	str r2, [r0, #0x00]
	ldr r0, _08148254 @ =0x0000030E
	adds r1, r6, r0
	movs r0, #0xC0
	strh r0, [r1, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r1, r6, r2
	adds r0, #0x80
	strh r0, [r1, #0x00]
	adds r0, #0x38
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	ldr r3, [sp, #0x00C]
	adds r0, r0, r3
	ldrh r0, [r0, #0x2A]
	movs r1, #0xBD
	lsls r1, r1, #0x01
	add r1, r8
	strh r0, [r1, #0x00]
	ldr r2, _08148258 @ =0x083A05EC
	ldr r1, _0814825C @ =0x00000216
	adds r0, r7, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	lsls r0, r0, #0x04
	mov r3, r10
	ldrb r1, [r3, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1D
	adds r0, r0, r1
	adds r0, #0x08
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	adds r1, #0x10
	adds r0, r7, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r4, r7, r4
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _08148260 @ =0x08148265
	ldr r1, [sp, #0x008]
	str r0, [r1, #0x00]
_0814823A:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814824C: .4byte 0xFFFFF600
_08148250: .4byte 0x0000030A
_08148254: .4byte 0x0000030E
_08148258: .4byte 0x083A05EC
_0814825C: .4byte 0x00000216
_08148260: .4byte sub_8148264
	thumb_func_start sub_8148264
sub_8148264:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x030
	adds r5, r0, #0x0
	str r1, [sp, #0x00C]
	str r2, [sp, #0x010]
	adds r0, r1, #0x0
	adds r0, #0x58
	str r0, [sp, #0x014]
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldr r6, [r0, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r4, r1, r3
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r7, [r0, #0x00]
	adds r0, r5, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081482CC
	ldr r3, [sp, #0x00C]
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x28]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r3, r2
	strh r0, [r1, #0x00]
	ldr r0, _081482C4 @ =0x0813B1E9
	ldr r3, [sp, #0x010]
	str r0, [r3, #0x00]
	ldr r0, _081482C8 @ =0x08147B9D
	str r0, [r3, #0x0C]
	b _081486B8
_081482C4: .4byte sub_813B1E8
_081482C8: .4byte sub_8147B9C
_081482CC:
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_813B8A8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814831C
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_813B878
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814831C
	movs r1, #0x04
	ldsh r0, [r4, r1]
	cmp r0, #0x05
	bne _0814831C
	ldr r2, _08148314 @ =0x0000030E
	adds r0, r7, r2
	movs r1, #0xA0
	lsls r1, r1, #0x03
	strh r1, [r0, #0x00]
	movs r3, #0xC4
	lsls r3, r3, #0x02
	adds r0, r7, r3
	strh r1, [r0, #0x00]
	ldr r0, _08148318 @ =0x0000020D
	adds r2, r7, r0
	b _081486A8
	.byte 0x00, 0x00
_08148314: .4byte 0x0000030E
_08148318: .4byte 0x0000020D
_0814831C:
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	movs r3, #0x04
	ldsh r0, [r1, r3]
	cmp r0, #0x04
	beq _08148358
	adds r2, #0x04
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	movs r3, #0x04
	ldsh r0, [r0, r3]
	cmp r0, #0x04
	beq _08148358
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	movs r1, #0xA4
	lsls r1, r1, #0x06
	adds r5, r0, r1
	ldr r2, [sp, #0x014]
	movs r3, #0xBC
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x3A]
	b _08148376
_08148358:
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x14]
	ldr r0, [r0, #0x18]
	adds r5, r1, r0
	ldr r2, [sp, #0x014]
	movs r3, #0xBC
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x32]
_08148376:
	str r0, [sp, #0x018]
	ldr r2, [sp, #0x018]
	ldr r0, _081483D0 @ =0x0000030A
	adds r1, r7, r0
	movs r3, #0x00
	ldsh r0, [r1, r3]
	cmp r0, #0x00
	bge _08148388
	negs r2, r2
_08148388:
	strh r2, [r1, #0x00]
	ldr r1, [sp, #0x018]
	adds r1, #0x80
	movs r0, #0xC3
	lsls r0, r0, #0x02
	adds r2, r7, r0
	movs r3, #0x00
	ldsh r0, [r2, r3]
	cmp r0, #0x00
	bge _0814839E
	negs r1, r1
_0814839E:
	strh r1, [r2, #0x00]
	ldr r1, [r4, #0x0C]
	ldr r0, [r7, #0x0C]
	subs r2, r1, r0
	cmp r2, #0x00
	bge _081483AC
	negs r2, r2
_081483AC:
	ldr r1, [r4, #0x10]
	ldr r0, [r7, #0x10]
	subs r1, r1, r0
	cmp r1, #0x00
	bge _081483B8
	negs r1, r1
_081483B8:
	cmp r2, r1
	blt _081483D8
	ldr r0, _081483D4 @ =0x0000030E
	adds r1, r7, r0
	movs r0, #0xA0
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r1, r7, r2
	movs r0, #0xC0
	b _081483EA
_081483D0: .4byte 0x0000030A
_081483D4: .4byte 0x0000030E
_081483D8:
	ldr r3, _081486C8 @ =0x0000030E
	adds r1, r7, r3
	movs r0, #0xC0
	strh r0, [r1, #0x00]
	movs r0, #0xC4
	lsls r0, r0, #0x02
	adds r1, r7, r0
	movs r0, #0xA0
	lsls r0, r0, #0x01
_081483EA:
	strh r0, [r1, #0x00]
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	ldr r3, [sp, #0x018]
	str r3, [sp, #0x000]
	add r3, sp, #0x004
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r7, #0x0
	adds r3, r5, #0x0
	bl sub_813A44C
	ldr r1, _081486CC @ =0x00000242
	adds r0, r7, r1
	ldrh r0, [r0, #0x00]
	movs r2, #0xB6
	lsls r2, r2, #0x02
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldrh r0, [r0, #0x00]
	adds r3, #0x96
	adds r2, r7, r3
	strh r0, [r2, #0x00]
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r0, r7, r0
	str r0, [sp, #0x01C]
	adds r3, #0x02
	adds r0, r7, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	lsls r0, r0, #0x01
	ldr r3, [sp, #0x01C]
	str r0, [r3, #0x00]
	movs r0, #0xB9
	lsls r0, r0, #0x02
	adds r0, r0, r7
	mov r10, r0
	movs r3, #0x00
	ldsh r1, [r1, r3]
	ldr r0, [r0, #0x00]
	adds r0, r0, r1
	mov r1, r10
	str r0, [r1, #0x00]
	movs r3, #0xBA
	lsls r3, r3, #0x02
	adds r3, r7, r3
	str r3, [sp, #0x020]
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r1, #0xBB
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldr r0, [r2, #0x00]
	ldr r3, [sp, #0x01C]
	ldr r1, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	ldr r1, _081486D0 @ =0x08198584
	movs r0, #0xCB
	lsls r0, r0, #0x02
	adds r0, r7, r0
	str r0, [sp, #0x028]
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0814847C
	adds r0, #0xFF
_0814847C:
	asrs r0, r0, #0x08
	movs r2, #0xFF
	ands r0, r2
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _08148490
	adds r0, #0x3F
_08148490:
	asrs r0, r0, #0x06
	str r0, [sp, #0x024]
	ldr r1, _081486D4 @ =0x08198504
	movs r0, #0xCA
	lsls r0, r0, #0x02
	adds r0, r7, r0
	str r0, [sp, #0x02C]
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _081484A6
	adds r0, #0xFF
_081484A6:
	asrs r0, r0, #0x08
	movs r2, #0xFF
	ands r0, r2
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _081484BA
	adds r0, #0x3F
_081484BA:
	asrs r0, r0, #0x06
	mov r8, r0
	ldr r6, _081486D8 @ =0x03001038
	ldr r4, _081486DC @ =0x0819832C
	ldr r0, _081486E0 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	movs r0, #0xBD
	lsls r0, r0, #0x02
	adds r0, r0, r7
	mov r9, r0
	ldr r0, [r0, #0x00]
	movs r5, #0x80
	lsls r5, r5, #0x01
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r2, [sp, #0x024]
	adds r1, r2, #0x0
	muls r1, r0
	mov r3, r10
	ldr r0, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r7, #0x0C]
	ldr r2, [r6, #0x00]
	adds r2, r2, r4
	movs r1, #0xBC
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	adds r1, r5, #0x0
	bl _call_via_r2
	mov r1, r8
	muls r1, r0
	ldr r2, [sp, #0x020]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r7, #0x10]
	ldr r0, [r7, #0x18]
	ldr r3, [sp, #0x01C]
	ldr r1, [r3, #0x00]
	adds r0, r0, r1
	str r0, [r7, #0x18]
	ldr r1, _081486C8 @ =0x0000030E
	adds r0, r7, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r3, [sp, #0x028]
	ldr r0, [r3, #0x00]
	adds r0, r0, r1
	cmp r0, #0x00
	bge _08148528
	adds r0, #0xFF
_08148528:
	asrs r0, r0, #0x08
	movs r1, #0xFF
	ands r0, r1
	lsls r0, r0, #0x08
	ldr r2, [sp, #0x028]
	str r0, [r2, #0x00]
	movs r3, #0xC4
	lsls r3, r3, #0x02
	adds r0, r7, r3
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r3, [sp, #0x02C]
	ldr r0, [r3, #0x00]
	adds r0, r0, r1
	cmp r0, #0x00
	bge _0814854A
	adds r0, #0xFF
_0814854A:
	asrs r0, r0, #0x08
	movs r1, #0xFF
	ands r0, r1
	lsls r0, r0, #0x08
	ldr r2, [sp, #0x02C]
	str r0, [r2, #0x00]
	ldr r3, _081486E4 @ =0x0000030A
	adds r0, r7, r3
	movs r2, #0x00
	ldsh r1, [r0, r2]
	mov r3, r9
	ldr r0, [r3, #0x00]
	adds r1, r0, r1
	str r1, [r3, #0x00]
	cmp r1, #0x00
	blt _08148574
	movs r0, #0x16
	ldr r2, [sp, #0x018]
	muls r0, r2
	cmp r1, r0
	ble _08148586
_08148574:
	ldr r3, _081486E8 @ =0x000002B5
	adds r2, r7, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
_08148586:
	movs r0, #0xBC
	lsls r0, r0, #0x02
	adds r2, r7, r0
	movs r1, #0xC3
	lsls r1, r1, #0x02
	adds r0, r7, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r2, #0x00]
	adds r1, r0, r1
	str r1, [r2, #0x00]
	cmp r1, #0x00
	blt _081485AA
	movs r0, #0x16
	ldr r2, [sp, #0x018]
	muls r0, r2
	cmp r1, r0
	ble _081485BA
_081485AA:
	ldr r3, _081486E8 @ =0x000002B5
	adds r2, r7, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x3F
	ands r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
_081485BA:
	ldr r0, _081486E8 @ =0x000002B5
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x30
	ands r0, r1
	cmp r0, #0x00
	beq _081485DC
	ldr r3, _081486E4 @ =0x0000030A
	adds r1, r7, r3
	ldrh r0, [r1, #0x00]
	negs r0, r0
	strh r0, [r1, #0x00]
	ldrb r1, [r2, #0x00]
	movs r0, #0x31
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_081485DC:
	ldrb r1, [r2, #0x00]
	movs r0, #0xC0
	ands r0, r1
	cmp r0, #0x00
	beq _081485FA
	movs r0, #0xC3
	lsls r0, r0, #0x02
	adds r1, r7, r0
	ldrh r0, [r1, #0x00]
	negs r0, r0
	strh r0, [r1, #0x00]
	ldrb r1, [r2, #0x00]
	movs r0, #0x3F
	ands r0, r1
	strb r0, [r2, #0x00]
_081485FA:
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	bne _08148626
	adds r0, r7, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r3, [sp, #0x00C]
	ldr r0, _081486EC @ =0x0000020D
	adds r2, r3, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081486F0 @ =0x08147B9D
	ldr r1, [sp, #0x010]
	str r0, [r1, #0x00]
_08148626:
	ldr r0, [r7, #0x0C]
	ldr r1, [r7, #0x34]
	subs r0, r0, r1
	ldr r2, _081486CC @ =0x00000242
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, [r7, #0x10]
	ldr r1, [r7, #0x38]
	subs r0, r0, r1
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	ldr r0, [sp, #0x014]
	subs r2, #0xC8
	adds r1, r0, r2
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r2, r0, #0x10
	cmp r2, #0x00
	bne _081486B8
	adds r3, #0xA0
	adds r1, r7, r3
	ldr r0, [r7, #0x0C]
	str r0, [r1, #0x00]
	movs r0, #0xBA
	lsls r0, r0, #0x02
	adds r1, r7, r0
	ldr r0, [r7, #0x10]
	str r0, [r1, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r7, r1
	str r2, [r0, #0x00]
	adds r3, #0x0C
	adds r0, r7, r3
	str r2, [r0, #0x00]
	adds r1, #0x16
	adds r0, r7, r1
	movs r1, #0x80
	lsls r1, r1, #0x01
	strh r1, [r0, #0x00]
	adds r3, #0x1C
	adds r0, r7, r3
	strh r1, [r0, #0x00]
	movs r1, #0xCB
	lsls r1, r1, #0x02
	adds r0, r7, r1
	str r2, [r0, #0x00]
	adds r3, #0x1C
	adds r0, r7, r3
	str r2, [r0, #0x00]
	subs r1, #0x1E
	adds r0, r7, r1
	movs r1, #0xA0
	lsls r1, r1, #0x03
	strh r1, [r0, #0x00]
	movs r2, #0xC4
	lsls r2, r2, #0x02
	adds r0, r7, r2
	strh r1, [r0, #0x00]
	ldr r3, _081486EC @ =0x0000020D
	adds r2, r7, r3
_081486A8:
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081486F4 @ =0x081486F9
	ldr r1, [sp, #0x010]
	str r0, [r1, #0x00]
_081486B8:
	add sp, #0x030
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081486C8: .4byte 0x0000030E
_081486CC: .4byte 0x00000242
_081486D0: .4byte 0x08198584
_081486D4: .4byte 0x08198504
_081486D8: .4byte 0x03001038
_081486DC: .4byte 0x0819832C
_081486E0: .4byte 0x08198220
_081486E4: .4byte 0x0000030A
_081486E8: .4byte 0x000002B5
_081486EC: .4byte 0x0000020D
_081486F0: .4byte sub_8147B9C
_081486F4: .4byte sub_81486F8
	thumb_func_start sub_81486F8
sub_81486F8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	str r1, [sp, #0x000]
	str r2, [sp, #0x004]
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r0, r1, r2
	ldr r7, [r0, #0x00]
	ldr r1, _081488C4 @ =0x08198584
	movs r3, #0xCB
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08148720
	adds r0, #0xFF
_08148720:
	asrs r0, r0, #0x08
	movs r2, #0xFF
	ands r0, r2
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r4, #0x00
	ldsh r0, [r0, r4]
	cmp r0, #0x00
	bge _08148734
	adds r0, #0x3F
_08148734:
	asrs r0, r0, #0x06
	mov r10, r0
	ldr r1, _081488C8 @ =0x08198504
	movs r3, #0xCA
	lsls r3, r3, #0x02
	adds r0, r7, r3
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08148748
	adds r0, #0xFF
_08148748:
	asrs r0, r0, #0x08
	ands r0, r2
	lsls r0, r0, #0x01
	adds r0, r0, r1
	movs r4, #0x00
	ldsh r0, [r0, r4]
	cmp r0, #0x00
	bge _0814875A
	adds r0, #0x3F
_0814875A:
	asrs r0, r0, #0x06
	mov r8, r0
	ldr r0, _081488CC @ =0x03001038
	mov r9, r0
	ldr r4, _081488D0 @ =0x0819832C
	ldr r0, _081488D4 @ =0x08198220
	subs r4, r4, r0
	mov r1, r9
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	movs r3, #0xBD
	lsls r3, r3, #0x02
	adds r6, r7, r3
	ldr r0, [r6, #0x00]
	movs r5, #0x80
	lsls r5, r5, #0x01
	adds r1, r5, #0x0
	bl _call_via_r2
	movs r2, #0xB9
	lsls r2, r2, #0x02
	adds r1, r7, r2
	mov r2, r10
	muls r2, r0
	ldr r0, [r1, #0x00]
	adds r0, r0, r2
	str r0, [r7, #0x0C]
	mov r3, r9
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	movs r4, #0xBC
	lsls r4, r4, #0x02
	adds r0, r7, r4
	ldr r0, [r0, #0x00]
	adds r1, r5, #0x0
	bl _call_via_r2
	movs r2, #0xBA
	lsls r2, r2, #0x02
	adds r1, r7, r2
	mov r2, r8
	muls r2, r0
	ldr r0, [r1, #0x00]
	adds r0, r0, r2
	str r0, [r7, #0x10]
	movs r3, #0xE8
	lsls r3, r3, #0x01
	adds r0, r7, r3
	ldrh r0, [r0, #0x00]
	movs r4, #0xD8
	lsls r4, r4, #0x01
	adds r1, r7, r4
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	adds r0, #0x42
	ldrh r3, [r0, #0x00]
	ldr r0, [r7, #0x18]
	adds r0, r0, r3
	str r0, [r7, #0x18]
	ldr r0, _081488D8 @ =0x0000030A
	adds r2, r7, r0
	strh r3, [r2, #0x00]
	adds r1, r3, #0x0
	adds r1, #0x80
	movs r4, #0xC3
	lsls r4, r4, #0x02
	adds r0, r7, r4
	strh r1, [r0, #0x00]
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r6, #0x00]
	adds r1, r0, r1
	str r1, [r6, #0x00]
	cmp r1, #0x00
	blt _081487FC
	movs r2, #0xC0
	lsls r2, r2, #0x04
	adds r0, r3, r2
	cmp r1, r0
	ble _08148804
_081487FC:
	movs r4, #0xC0
	lsls r4, r4, #0x04
	adds r0, r3, r4
	str r0, [r6, #0x00]
_08148804:
	movs r0, #0xBC
	lsls r0, r0, #0x02
	adds r2, r7, r0
	movs r1, #0xC3
	lsls r1, r1, #0x02
	adds r0, r7, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x00]
	adds r1, r0, r1
	str r1, [r2, #0x00]
	cmp r1, #0x00
	blt _08148828
	movs r4, #0xC0
	lsls r4, r4, #0x04
	adds r0, r3, r4
	cmp r1, r0
	ble _08148830
_08148828:
	movs r1, #0xC0
	lsls r1, r1, #0x04
	adds r0, r3, r1
	str r0, [r2, #0x00]
_08148830:
	movs r3, #0xCB
	lsls r3, r3, #0x02
	adds r2, r7, r3
	ldr r4, _081488DC @ =0x0000030E
	adds r0, r7, r4
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r3, #0xFF
	lsls r3, r3, #0x08
	cmp r0, r3
	ble _08148850
	movs r0, #0x00
	str r0, [r2, #0x00]
_08148850:
	movs r4, #0xCA
	lsls r4, r4, #0x02
	adds r2, r7, r4
	movs r1, #0xC4
	lsls r1, r1, #0x02
	adds r0, r7, r1
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	cmp r0, r3
	ble _0814886E
	movs r0, #0x00
	str r0, [r2, #0x00]
_0814886E:
	ldr r0, [r7, #0x0C]
	ldr r1, [r7, #0x34]
	subs r0, r0, r1
	ldr r2, _081488E0 @ =0x00000242
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, [r7, #0x10]
	ldr r1, [r7, #0x38]
	subs r0, r0, r1
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	ldr r1, [r7, #0x18]
	ldr r0, _081488E4 @ =0x00013FFF
	cmp r1, r0
	ble _081488B4
	adds r0, r7, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r7, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r4, [sp, #0x000]
	ldr r0, _081488E8 @ =0x0000020D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081488EC @ =0x08147B9D
	ldr r1, [sp, #0x004]
	str r0, [r1, #0x00]
_081488B4:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081488C4: .4byte 0x08198584
_081488C8: .4byte 0x08198504
_081488CC: .4byte 0x03001038
_081488D0: .4byte 0x0819832C
_081488D4: .4byte 0x08198220
_081488D8: .4byte 0x0000030A
_081488DC: .4byte 0x0000030E
_081488E0: .4byte 0x00000242
_081488E4: .4byte 0x00013FFF
_081488E8: .4byte 0x0000020D
_081488EC: .4byte sub_8147B9C
	thumb_func_start sub_81488F0
sub_81488F0:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r6, r0, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	ldr r2, _0814892C @ =0x083A05EC
	ldr r1, _08148930 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r5, [r1, #0x00]
	cmp r5, #0x01
	beq _08148964
	cmp r5, #0x01
	bgt _08148934
	cmp r5, #0x00
	beq _0814893E
	b _081489D2
_0814892C: .4byte 0x083A05EC
_08148930: .4byte 0x00000216
_08148934:
	cmp r5, #0x02
	beq _08148984
	cmp r5, #0x03
	beq _081489AA
	b _081489D2
_0814893E:
	ldr r1, [r4, #0x0C]
	ldr r2, _08148960 @ =0x00000276
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	ldr r2, [r4, #0x10]
	subs r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x90
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r5, [sp, #0x004]
	b _081489A2
	.byte 0x00, 0x00
_08148960: .4byte 0x00000276
_08148964:
	ldr r1, [r4, #0x0C]
	movs r2, #0xA0
	lsls r2, r2, #0x04
	adds r1, r1, r2
	ldr r2, [r4, #0x10]
	movs r0, #0xA0
	lsls r0, r0, #0x03
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0xF0
	lsls r0, r0, #0x04
	adds r3, r3, r0
	str r5, [sp, #0x000]
	b _0814899E
_08148984:
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	movs r0, #0xC0
	lsls r0, r0, #0x02
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x90
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
_0814899E:
	movs r0, #0x00
	str r0, [sp, #0x004]
_081489A2:
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	b _081489D2
_081489AA:
	ldr r1, [r4, #0x0C]
	ldr r2, _081489DC @ =0xFFFFF600
	adds r1, r1, r2
	ldr r2, [r4, #0x10]
	movs r0, #0xA0
	lsls r0, r0, #0x03
	adds r2, r2, r0
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0xF0
	lsls r0, r0, #0x04
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
_081489D2:
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081489DC: .4byte 0xFFFFF600
	thumb_func_start sub_81489E0
sub_81489E0:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081489FA
	movs r0, #0x00
	b _08148A30
_081489FA:
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	adds r1, r0, #0x0
	lsls r0, r1, #0x18
	cmp r0, #0x00
	beq _08148A2E
	movs r1, #0x01
_08148A2E:
	adds r0, r1, #0x0
_08148A30:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_8148A38
sub_8148A38:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	ldr r0, _08148A9C @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	adds r5, r4, r0
	ldr r1, [r5, #0x00]
	ldr r0, _08148AA0 @ =0x0000020D
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	ldr r0, [r5, #0x00]
	bl sub_8148DA4
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r0, _08148AA4 @ =0x0000033D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08148AA8 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _08148AAC @ =0x08147B9D
	str r0, [r4, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08148A9C: .4byte 0x0000033E
_08148AA0: .4byte 0x0000020D
_08148AA4: .4byte 0x0000033D
_08148AA8: .4byte sub_813B380
_08148AAC: .4byte sub_8147B9C
	thumb_func_start sub_8148AB0
sub_8148AB0:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08148AF6
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x11
	movs r3, #0x1C
	bl sub_8139D44
	add r0, sp, #0x004
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	adds r2, r4, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08148AFA
_08148AF6:
	movs r0, #0x00
	b _08148AFC
_08148AFA:
	movs r0, #0x01
_08148AFC:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	thumb_func_start sub_8148B04
sub_8148B04:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r5, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	bne _08148B52
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r5
	adds r0, #0x52
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _08148B58 @ =0x0813B1E9
	str r0, [r6, #0x00]
	ldr r0, _08148B5C @ =0x0814765D
	str r0, [r6, #0x0C]
_08148B52:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08148B58: .4byte sub_813B1E8
_08148B5C: .4byte sub_814765C
	thumb_func_start sub_8148B60
sub_8148B60:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	ldr r1, _08148BB4 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	adds r0, r4, #0x0
	bl sub_813ADF0
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	cmp r3, #0x00
	bne _08148BAC
	movs r0, #0xBB
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBD
	lsls r1, r1, #0x02
	adds r0, r4, r1
	str r3, [r0, #0x00]
	ldr r0, _08148BB8 @ =0x08147AD5
	str r0, [r5, #0x00]
_08148BAC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08148BB4: .4byte 0x00000242
_08148BB8: .4byte sub_8147AD4
	thumb_func_start sub_8148BBC
sub_8148BBC:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _08148C14 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r1, #0xBB
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r3, #0xBD
	lsls r3, r3, #0x02
	adds r0, r4, r3
	movs r2, #0x00
	str r2, [r0, #0x00]
	movs r1, #0x10
	adds r3, #0x04
	adds r0, r4, r3
	strh r1, [r0, #0x00]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	strh r2, [r0, #0x00]
	movs r3, #0xCC
	lsls r3, r3, #0x01
	adds r1, r4, r3
	ldr r0, _08148C18 @ =0x08147591
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08148C1C @ =0x0814765D
	str r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_08148C14: .4byte 0x0000033E
_08148C18: .4byte sub_8147590
_08148C1C: .4byte sub_814765C
	thumb_func_start sub_8148C20
sub_8148C20:
	ldr r1, _08148C58 @ =0x0000020D
	adds r3, r0, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x09
	negs r1, r1
	ands r1, r2
	strb r1, [r3, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r3, r0, r1
	ldrb r2, [r3, #0x00]
	movs r1, #0x41
	negs r1, r1
	ands r1, r2
	movs r2, #0x7F
	ands r1, r2
	subs r2, #0xA0
	ands r1, r2
	strb r1, [r3, #0x00]
	ldr r1, _08148C5C @ =0x0000020F
	adds r0, r0, r1
	ldrb r2, [r0, #0x00]
	movs r1, #0x05
	negs r1, r1
	ands r1, r2
	strb r1, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
_08148C58: .4byte 0x0000020D
_08148C5C: .4byte 0x0000020F
	.byte 0x8C, 0x46, 0x85, 0x23, 0x9B, 0x00, 0x63, 0x44, 0x19, 0x78, 0x08, 0x20, 0x40, 0x42, 0x08, 0x40
	.byte 0x04, 0x21, 0x08, 0x43, 0x18, 0x70, 0xA5, 0x20, 0x80, 0x00, 0x60, 0x44, 0x03, 0x68, 0x99, 0x7C
	.byte 0x07, 0x20, 0x40, 0x42, 0x08, 0x40, 0x98, 0x74, 0xD8, 0x20, 0x40, 0x00, 0x60, 0x44, 0x00, 0x68
	.byte 0xC1, 0x8E, 0xB7, 0x20, 0x80, 0x00, 0x60, 0x44, 0x01, 0x80, 0x01, 0x48, 0x10, 0x60, 0x70, 0x47
	.byte 0x2D, 0x8E, 0x14, 0x08
	thumb_func_start sub_8148CA4
sub_8148CA4:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r2, r3, r0
	movs r5, #0x00
	ldsh r1, [r2, r5]
	ldr r0, [r3, #0x18]
	subs r0, r0, r1
	str r0, [r3, #0x18]
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x52
	ldrh r0, [r0, #0x00]
	movs r5, #0xDD
	lsls r5, r5, #0x01
	adds r1, r1, r5
	strh r0, [r1, #0x00]
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrh r0, [r0, #0x00]
	ldrh r5, [r2, #0x00]
	adds r0, r0, r5
	strh r0, [r2, #0x00]
	ldr r0, [r3, #0x18]
	cmp r0, #0x00
	bgt _08148CEC
	movs r0, #0x00
	str r0, [r3, #0x18]
	ldr r0, _08148CF4 @ =0x08148C61
	str r0, [r4, #0x00]
_08148CEC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08148CF4: .4byte 0x08148C61
	thumb_func_start sub_8148CF8
sub_8148CF8:
	push {r4, r5, lr}
	adds r5, r2, #0x0
	movs r0, #0xD1
	lsls r0, r0, #0x02
	adds r4, r1, r0
	ldr r1, [r4, #0x00]
	ldr r0, _08148D38 @ =0x0000023B
	adds r2, r1, r0
	movs r0, #0xF0
	strb r0, [r2, #0x00]
	adds r0, #0xE4
	adds r1, r1, r0
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x3B
	bls _08148D32
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _08148D3C @ =0x08147441
	str r0, [r5, #0x00]
_08148D32:
	pop {r4, r5}
	pop {r0}
	bx r0
_08148D38: .4byte 0x0000023B
_08148D3C: .4byte sub_8147440
	thumb_func_start sub_8148D40
sub_8148D40:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _08148D98
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	adds r1, r0, r1
	adds r1, #0x2A
	ldrb r1, [r1, #0x00]
	movs r3, #0xE9
	lsls r3, r3, #0x01
	adds r2, r4, r3
	strh r1, [r2, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	adds r3, #0x42
	adds r2, r4, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08148DA0 @ =0x081471A1
	str r0, [r5, #0x00]
_08148D98:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08148DA0: .4byte sub_81471A0
	thumb_func_start sub_8148DA4
sub_8148DA4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _08148E1C @ =0x0000020D
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08148E20 @ =0x0000020E
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	movs r3, #0x04
	orrs r0, r3
	strb r0, [r1, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r2, #0x00]
	ldr r1, _08148E24 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r0, _08148E28 @ =0x0000020F
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	orrs r0, r3
	strb r0, [r1, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r4, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x0F
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08148E1C: .4byte 0x0000020D
_08148E20: .4byte 0x0000020E
_08148E24: .4byte 0xFFFC7FFF
_08148E28: .4byte 0x0000020F
	thumb_func_start sub_8148E2C
sub_8148E2C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	adds r0, #0x52
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r2, _08148E8C @ =0x00000283
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	cmn r1, r0
	bge _08148E86
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	adds r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r1, _08148E90 @ =0x0000020F
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08148E94 @ =0x08148D41
	str r0, [r5, #0x00]
_08148E86:
	pop {r4, r5}
	pop {r0}
	bx r0
_08148E8C: .4byte 0x00000283
_08148E90: .4byte 0x0000020F
_08148E94: .4byte sub_8148D40
	thumb_func_start sub_8148E98
sub_8148E98:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	str r2, [sp, #0x018]
	movs r0, #0x58
	adds r0, r0, r5
	mov r10, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r7, r5, r1
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x00]
	mov r8, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x30]
	mov r9, r0
	ldrh r4, [r4, #0x0A]
	adds r0, r6, #0x0
	add r1, sp, #0x014
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08148F06
	add r0, sp, #0x014
	ldrb r0, [r0, #0x00]
	b _08148F12
_08148F06:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08148F12:
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r2, [r0, #0x28]
	mov r0, r8
	str r0, [sp, #0x000]
	adds r0, r7, #0x0
	adds r0, #0x40
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x004]
	adds r0, r7, #0x0
	adds r0, #0x41
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	str r0, [sp, #0x008]
	movs r0, #0x22
	str r0, [sp, #0x00C]
	movs r0, #0x00
	str r0, [sp, #0x010]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	mov r3, r9
	bl sub_813AA5C
	lsls r0, r4, #0x08
	ldr r1, [r5, #0x14]
	adds r1, r1, r0
	ldr r2, _08148FC4 @ =0x000002DE
	adds r0, r5, r2
	ldrh r2, [r0, #0x00]
	adds r0, r5, #0x0
	movs r3, #0x00
	bl sub_813B6DC
	adds r0, r5, #0x0
	movs r1, #0x00
	movs r2, #0x02
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r3, r5, r0
	ldrb r1, [r3, #0x00]
	movs r2, #0x08
	negs r2, r2
	adds r0, r2, #0x0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r3, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x24
	ldrb r0, [r1, #0x00]
	ands r2, r0
	strb r2, [r1, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r10
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08148FC8 @ =0x08148FCD
	ldr r2, [sp, #0x018]
	str r0, [r2, #0x00]
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08148FC4: .4byte 0x000002DE
_08148FC8: .4byte sub_8148FCC
	thumb_func_start sub_8148FCC
sub_8148FCC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	movs r2, #0xEB
	lsls r2, r2, #0x01
	adds r5, r4, r2
	ldrb r1, [r5, #0x00]
	movs r0, #0x01
	mov r10, r0
	movs r2, #0x01
	mov r9, r2
	mov r0, r9
	ands r0, r1
	cmp r0, #0x00
	bne _08149078
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bls _08149022
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_08149022:
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081490D8
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldrh r0, [r6, #0x08]
	lsls r0, r0, #0x08
	str r0, [r1, #0x00]
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r1, [r0, #0x28]
	adds r2, #0x08
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r3, r4, r0
	ldrb r2, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	mov r2, r10
	orrs r0, r2
	strb r0, [r3, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x24
	ldrb r0, [r2, #0x00]
	ands r1, r0
	strb r1, [r2, #0x00]
	ldrb r0, [r5, #0x00]
	mov r1, r10
	orrs r0, r1
	strb r0, [r5, #0x00]
	b _081490D8
_08149078:
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814909A
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814909A:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x18]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r4, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _081490D8
	str r1, [r4, #0x18]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	mov r1, r9
	ands r0, r1
	cmp r0, #0x00
	beq _081490D4
	ldr r0, _081490D0 @ =0x08148E99
	b _081490D6
_081490D0: .4byte sub_8148E98
_081490D4:
	ldr r0, _081490E8 @ =0x081490ED
_081490D6:
	str r0, [r7, #0x00]
_081490D8:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081490E8: .4byte sub_81490EC
	thumb_func_start sub_81490EC
sub_81490EC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x028
	str r0, [sp, #0x00C]
	mov r8, r1
	str r2, [sp, #0x010]
	mov r0, r8
	adds r0, #0x58
	str r0, [sp, #0x014]
	movs r1, #0x80
	lsls r1, r1, #0x01
	add r1, r8
	str r1, [sp, #0x018]
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r8
	ldr r4, [r0, #0x00]
	movs r0, #0xDA
	lsls r0, r0, #0x01
	add r0, r8
	ldr r5, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	add r1, r8
	strh r0, [r1, #0x00]
	ldrh r1, [r1, #0x00]
	lsls r0, r1, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x26]
	str r0, [sp, #0x01C]
	adds r1, r1, r4
	adds r1, #0x2E
	ldrb r1, [r1, #0x00]
	str r1, [sp, #0x020]
	ldrh r5, [r5, #0x0A]
	str r5, [sp, #0x024]
	ldr r0, [sp, #0x00C]
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149160
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r2, [sp, #0x00C]
	adds r0, r0, r2
	b _08149172
_08149160:
	ldr r3, [sp, #0x00C]
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x02
	adds r0, r0, r3
_08149172:
	ldr r0, [r0, #0x28]
	mov r9, r0
	mov r2, r9
	ldr r1, [r2, #0x0C]
	mov r3, r8
	ldr r0, [r3, #0x0C]
	subs r6, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r3, #0x10]
	subs r7, r1, r0
	ldr r0, _08149294 @ =0x03001038
	mov r10, r0
	ldr r5, _08149298 @ =0x0819832C
	ldr r0, _0814929C @ =0x08198220
	subs r5, r5, r0
	mov r1, r10
	ldr r2, [r1, #0x00]
	adds r2, r2, r5
	adds r0, r6, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r6, r0, #0x0
	mov r3, r10
	ldr r2, [r3, #0x00]
	adds r2, r2, r5
	adds r0, r7, #0x0
	movs r1, #0x10
	bl _call_via_r2
	adds r7, r0, #0x0
	adds r0, r6, #0x0
	muls r0, r6
	adds r1, r7, #0x0
	muls r1, r7
	adds r0, r0, r1
	mov r2, r10
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	adds r4, r0, #0x0
	lsls r4, r4, #0x04
	mov r3, r10
	ldr r2, [r3, #0x00]
	adds r2, r2, r5
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	ldr r1, [sp, #0x020]
	adds r6, r0, #0x0
	muls r6, r1
	mov r3, r10
	ldr r2, [r3, #0x00]
	adds r2, r2, r5
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl _call_via_r2
	ldr r2, [sp, #0x020]
	adds r1, r0, #0x0
	muls r1, r2
	adds r7, r1, #0x0
	ldr r3, [sp, #0x024]
	lsls r0, r3, #0x08
	mov r1, r9
	ldr r2, [r1, #0x14]
	adds r2, r2, r0
	mov r3, r8
	ldr r0, [r3, #0x14]
	ldr r1, [r3, #0x18]
	adds r0, r0, r1
	subs r5, r2, r0
	ldr r0, [sp, #0x00C]
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	ldr r0, [sp, #0x01C]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	movs r4, #0x01
	strb r4, [r0, #0x00]
	mov r0, r8
	adds r1, r6, #0x0
	adds r2, r7, #0x0
	adds r3, r5, #0x0
	bl sub_813A44C
	mov r0, r8
	movs r1, #0x00
	movs r2, #0x02
	bl sub_8047154__11FieldObjectii
	movs r3, #0x85
	lsls r3, r3, #0x02
	add r3, r8
	ldrb r2, [r3, #0x00]
	movs r1, #0x08
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	orrs r0, r4
	strb r0, [r3, #0x00]
	mov r2, r8
	adds r2, #0x24
	ldrb r0, [r2, #0x00]
	ands r1, r0
	strb r1, [r2, #0x00]
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r8
	ldr r1, [r0, #0x00]
	ldr r2, [sp, #0x014]
	movs r3, #0xBC
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x018]
	adds r0, r0, r2
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r3, [sp, #0x014]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081492A0 @ =0x08148E99
	ldr r1, [sp, #0x010]
	str r0, [r1, #0x00]
	add sp, #0x028
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08149294: .4byte 0x03001038
_08149298: .4byte 0x0819832C
_0814929C: .4byte 0x08198220
_081492A0: .4byte sub_8148E98
	.byte 0xF0, 0xB5, 0x47, 0x46, 0x80, 0xB4, 0x0C, 0x1C, 0x13, 0x1C, 0xD8, 0x21, 0x49, 0x00, 0x60, 0x18
	.byte 0x07, 0x68, 0xDA, 0x22, 0x52, 0x00, 0xA0, 0x18, 0x06, 0x68, 0xEB, 0x20, 0x40, 0x00, 0x25, 0x18
	.byte 0x29, 0x78, 0x01, 0x22, 0x90, 0x46, 0x01, 0x20, 0x08, 0x40, 0x00, 0x28, 0x3A, 0xD1, 0xA5, 0x21
	.byte 0x89, 0x00, 0x60, 0x18, 0x00, 0x68, 0x23, 0x30, 0x00, 0x78, 0x01, 0x28, 0x07, 0xD9, 0x85, 0x20
	.byte 0x80, 0x00, 0x22, 0x18, 0x11, 0x78, 0x08, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70, 0x20, 0x1C
	.byte 0xF2, 0xF7, 0x5E, 0xF9, 0x00, 0x06, 0x00, 0x28, 0x46, 0xD1, 0xB5, 0x22, 0x92, 0x00, 0xA1, 0x18
	.byte 0x30, 0x89, 0x00, 0x02, 0x08, 0x60, 0xE8, 0x21, 0x49, 0x00, 0x60, 0x18, 0x00, 0x88, 0x40, 0x00
	.byte 0xC0, 0x19, 0x41, 0x8E, 0x08, 0x32, 0xA0, 0x18, 0x01, 0x80, 0x85, 0x20, 0x80, 0x00, 0x23, 0x18
	.byte 0x1A, 0x78, 0x08, 0x21, 0x49, 0x42, 0x08, 0x1C, 0x10, 0x40, 0x42, 0x46, 0x10, 0x43, 0x18, 0x70
	.byte 0x22, 0x1C, 0x24, 0x32, 0x10, 0x78, 0x01, 0x40, 0x11, 0x70, 0x28, 0x78, 0x41, 0x46, 0x08, 0x43
	.byte 0x28, 0x70, 0x21, 0xE0, 0xA5, 0x22, 0x92, 0x00, 0xA0, 0x18, 0x00, 0x68, 0x81, 0x7C, 0x08, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x07, 0xD0, 0x85, 0x20, 0x80, 0x00, 0x22, 0x18, 0x11, 0x78, 0x08, 0x20
	.byte 0x40, 0x42, 0x08, 0x40, 0x10, 0x70, 0xB7, 0x21, 0x89, 0x00, 0x60, 0x18, 0x00, 0x22, 0x81, 0x5E
	.byte 0xA0, 0x69, 0x40, 0x1A, 0xA0, 0x61, 0xB5, 0x22, 0x92, 0x00, 0xA1, 0x18, 0x09, 0x68, 0x88, 0x42
	.byte 0x02, 0xDC, 0xA1, 0x61, 0x03, 0x48, 0x18, 0x60, 0x08, 0xBC, 0x98, 0x46, 0xF0, 0xBC, 0x01, 0xBC
	.byte 0x00, 0x47, 0x00, 0x00, 0x99, 0x8E, 0x14, 0x08, 0xF0, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x0E, 0x1C
	.byte 0x37, 0x1C, 0x58, 0x37, 0xA5, 0x21, 0x89, 0x00, 0x70, 0x18, 0x02, 0x68, 0xEC, 0x20, 0x40, 0x00
	.byte 0x35, 0x18, 0x28, 0x78, 0x80, 0x07, 0x20, 0x21, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x21, 0x10, 0x1C
	.byte 0x20, 0x30, 0x01, 0x70, 0xD0, 0x21, 0x49, 0x00, 0x72, 0x18, 0x20, 0x1C, 0x31, 0x1C, 0x00, 0xF0
	.byte 0x41, 0xF8, 0x29, 0x78, 0x48, 0x07, 0x00, 0x28, 0x07, 0xDB, 0x88, 0x07, 0x00, 0x28, 0x04, 0xDB
	.byte 0xA0, 0x6A, 0x04, 0x21, 0x40, 0x5E, 0x04, 0x28, 0x04, 0xD0, 0xE0, 0x6A, 0x04, 0x21, 0x40, 0x5E
	.byte 0x04, 0x28, 0x0D, 0xD1, 0x20, 0x1C, 0x69, 0x46, 0xB2, 0xF7, 0xA2, 0xFC, 0x00, 0x06, 0x00, 0x28
	.byte 0x06, 0xD0, 0xC0, 0x21, 0x49, 0x00, 0x78, 0x18, 0x01, 0x78, 0x02, 0x22, 0x11, 0x43, 0x01, 0x70
	.byte 0x80, 0x21, 0x89, 0x00, 0x60, 0x18, 0x00, 0x68, 0x80, 0x69, 0x00, 0x28, 0x0D, 0xD1, 0x04, 0x31
	.byte 0x60, 0x18, 0x00, 0x68, 0x80, 0x69, 0x00, 0x28, 0x07, 0xD1, 0xC0, 0x20, 0x40, 0x00, 0x3A, 0x18
	.byte 0x11, 0x78, 0x03, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70, 0xA4, 0x21, 0x49, 0x00, 0x7A, 0x18
	.byte 0x13, 0x68, 0x20, 0x1C, 0x31, 0x1C, 0x91, 0xF0, 0x13, 0xFB, 0x01, 0xB0, 0xF0, 0xBC, 0x01, 0xBC
	.byte 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_8149458
sub_8149458:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	add r5, sp, #0x010
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08149480
	movs r3, #0xEC
	lsls r3, r3, #0x01
	adds r2, r6, r3
	b _081494CC
_08149480:
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r1, [r0, #0x28]
	mov r2, sp
	movs r3, #0x00
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x04
	subs r0, #0x20
	strh r0, [r2, #0x00]
	adds r4, #0x02
	movs r3, #0x00
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x04
	subs r0, #0x20
	strh r0, [r2, #0x06]
	adds r4, #0x02
	movs r3, #0x00
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x04
	adds r0, #0x20
	strh r0, [r2, #0x02]
	movs r3, #0x02
	ldsh r0, [r4, r3]
	lsls r0, r0, #0x04
	adds r0, #0x20
	strh r0, [r2, #0x04]
	ldr r2, _081494D8 @ =0x00007FFF
	mov r0, sp
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081494DC
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r2, r6, r0
_081494CC:
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _081494EA
_081494D8: .4byte 0x00007FFF
_081494DC:
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	orrs r1, r2
	strb r1, [r0, #0x00]
_081494EA:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_81494F4
sub_81494F4:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	mov r1, sp
	movs r0, #0x03
	strb r0, [r1, #0x00]
	mov r4, sp
	adds r4, #0x01
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	strb r0, [r4, #0x00]
	mov r0, sp
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bge _08149548
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	movs r0, #0xC0
	lsls r0, r0, #0x05
	str r0, [r1, #0x00]
	b _0814955A
_08149548:
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r5, #0x14]
	ldr r2, [r5, #0x18]
	adds r1, r1, r2
	ldr r2, _0814959C @ =0xFFFFDC00
	adds r1, r1, r2
	str r1, [r0, #0x00]
_0814955A:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r1, r5, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081495A0 @ =0x0814BB81
	str r0, [r7, #0x00]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814959C: .4byte 0xFFFFDC00
_081495A0: .4byte sub_814BB80
	thumb_func_start sub_81495A4
sub_81495A4:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x18]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	beq _081495F4
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _08149650
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	bge _08149650
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149650
	ldr r0, _081495F0 @ =0x08149661
	b _08149652
_081495F0: .4byte sub_8149660
_081495F4:
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08149614
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _08149654
_08149614:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x28]
	ldr r2, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r2, r2, r0
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	movs r1, #0xB4
	lsls r1, r1, #0x06
	adds r0, r0, r1
	cmp r2, r0
	bgt _08149654
	movs r2, #0xEC
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _08149650
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	bge _08149650
	ldr r0, _0814964C @ =0x08149661
	b _08149652
_0814964C: .4byte sub_8149660
_08149650:
	ldr r0, _0814965C @ =0x0814BC69
_08149652:
	str r0, [r6, #0x00]
_08149654:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0814965C: .4byte sub_814BC68
	thumb_func_start sub_8149660
sub_8149660:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081496C8
	adds r0, r5, #0x0
	movs r1, #0x40
	movs r2, #0x80
	lsls r2, r2, #0x02
	bl sub_813A5C8
	adds r0, r5, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x07
	movs r2, #0x00
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081496C4 @ =0x0814BC1D
	b _0814977E
	.byte 0x00, 0x00
_081496C4: .4byte sub_814BC1C
_081496C8:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	mov r8, r0
	ldr r1, [r0, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r7, r1, r0
	mov r0, r8
	ldr r1, [r0, #0x10]
	ldr r0, [r5, #0x10]
	subs r6, r1, r0
	ldr r2, _08149790 @ =0x03001038
	adds r0, r7, #0x0
	muls r0, r7
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r0, r1
	ldr r1, _08149794 @ =0x2D900000
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _081496FE
	adds r0, #0xFF
_081496FE:
	asrs r4, r0, #0x08
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl __divsi3
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r7, r1, #0x05
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl __divsi3
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r6, r1, #0x05
	mov r0, r8
	ldr r4, [r0, #0x14]
	ldr r0, [r0, #0x18]
	adds r4, r4, r0
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r4, r4, r1
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	movs r3, #0x28
	bl sub_813B798
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x28
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r3, #0x04
	orrs r0, r3
	strb r0, [r2, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldrb r0, [r1, #0x00]
	orrs r0, r3
	strb r0, [r1, #0x00]
	ldr r0, _08149798 @ =0x0814BB25
_0814977E:
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08149790: .4byte 0x03001038
_08149794: .4byte 0x2D900000
_08149798: .4byte sub_814BB24
	thumb_func_start sub_814979C
sub_814979C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r6
	mov r8, r0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	adds r5, r0, #0x0
	adds r5, #0x08
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r6, r3
	ldr r2, [r0, #0x00]
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r4, r6, r0
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x1E
	movs r1, #0x20
	cmp r0, #0x00
	bge _081497D4
	movs r1, #0x40
_081497D4:
	adds r0, r2, #0x0
	adds r0, #0x20
	strb r1, [r0, #0x00]
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r6, r1
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl sub_8149458
	ldrb r1, [r4, #0x00]
	lsls r0, r1, #0x1D
	cmp r0, #0x00
	blt _08149800
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	blt _08149800
	ldr r0, [r7, #0x28]
	movs r3, #0x04
	ldsh r0, [r0, r3]
	cmp r0, #0x04
	beq _0814980A
_08149800:
	ldr r0, [r7, #0x2C]
	movs r4, #0x04
	ldsh r0, [r0, r4]
	cmp r0, #0x04
	bne _08149890
_0814980A:
	add r4, sp, #0x010
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149890
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r0, [r0, #0x28]
	mov r12, r0
	ldr r0, [r6, #0x0C]
	cmp r0, #0x00
	bge _0814982C
	adds r0, #0xFF
_0814982C:
	lsls r0, r0, #0x08
	lsrs r1, r0, #0x10
	ldr r2, [r6, #0x10]
	cmp r2, #0x00
	bge _08149838
	adds r2, #0xFF
_08149838:
	lsls r2, r2, #0x08
	mov r3, sp
	movs r4, #0x00
	ldsh r0, [r5, r4]
	lsls r0, r0, #0x04
	lsls r1, r1, #0x10
	asrs r1, r1, #0x10
	subs r0, r1, r0
	strh r0, [r3, #0x00]
	adds r5, #0x02
	movs r4, #0x00
	ldsh r0, [r5, r4]
	lsls r0, r0, #0x04
	asrs r2, r2, #0x10
	subs r0, r2, r0
	strh r0, [r3, #0x06]
	adds r5, #0x02
	movs r4, #0x00
	ldsh r0, [r5, r4]
	lsls r0, r0, #0x04
	adds r1, r1, r0
	strh r1, [r3, #0x02]
	mov r1, sp
	movs r3, #0x02
	ldsh r0, [r5, r3]
	lsls r0, r0, #0x04
	adds r2, r2, r0
	strh r2, [r1, #0x04]
	ldr r2, _081498D8 @ =0x00007FFF
	mov r0, sp
	mov r1, r12
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149890
	movs r0, #0xC0
	lsls r0, r0, #0x01
	add r0, r8
	ldrb r1, [r0, #0x00]
	movs r2, #0x02
	orrs r1, r2
	strb r1, [r0, #0x00]
_08149890:
	movs r4, #0x80
	lsls r4, r4, #0x02
	adds r0, r7, r4
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x18]
	cmp r0, #0x00
	bne _081498BC
	movs r1, #0x81
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x18]
	cmp r0, #0x00
	bne _081498BC
	movs r2, #0xC0
	lsls r2, r2, #0x01
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x03
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_081498BC:
	movs r2, #0xA4
	lsls r2, r2, #0x01
	add r2, r8
	ldr r3, [r2, #0x00]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl _call_via_r3
	add sp, #0x014
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_081498D8: .4byte 0x00007FFF
	thumb_func_start sub_81498DC
sub_81498DC:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	adds r6, r5, #0x0
	adds r6, #0x58
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	mov r1, sp
	movs r0, #0x03
	strb r0, [r1, #0x00]
	mov r4, sp
	adds r4, #0x01
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	strb r0, [r4, #0x00]
	mov r0, sp
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bge _08149930
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	movs r0, #0xC0
	lsls r0, r0, #0x05
	str r0, [r1, #0x00]
	b _08149942
_08149930:
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r5, #0x14]
	ldr r2, [r5, #0x18]
	adds r1, r1, r2
	ldr r2, _08149984 @ =0xFFFFDC00
	adds r1, r1, r2
	str r1, [r0, #0x00]
_08149942:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r1, r5, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08149988 @ =0x0814B989
	str r0, [r7, #0x00]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08149984: .4byte 0xFFFFDC00
_08149988: .4byte sub_814B988
	thumb_func_start sub_814998C
sub_814998C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081499F4
	adds r0, r5, #0x0
	movs r1, #0x40
	movs r2, #0x80
	lsls r2, r2, #0x02
	bl sub_813A5C8
	adds r0, r5, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x07
	movs r2, #0x00
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081499F0 @ =0x0814BA11
	b _08149AAA
	.byte 0x00, 0x00
_081499F0: .4byte sub_814BA10
_081499F4:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	mov r8, r0
	ldr r1, [r0, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r7, r1, r0
	mov r0, r8
	ldr r1, [r0, #0x10]
	ldr r0, [r5, #0x10]
	subs r6, r1, r0
	ldr r2, _08149ABC @ =0x03001038
	adds r0, r7, #0x0
	muls r0, r7
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r0, r1
	ldr r1, _08149AC0 @ =0x2D900000
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _08149A2A
	adds r0, #0xFF
_08149A2A:
	asrs r4, r0, #0x08
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl __divsi3
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r7, r1, #0x05
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl __divsi3
	lsls r1, r0, #0x02
	adds r1, r1, r0
	lsls r6, r1, #0x05
	mov r0, r8
	ldr r4, [r0, #0x14]
	ldr r0, [r0, #0x18]
	adds r4, r4, r0
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r4, r4, r1
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	movs r3, #0x28
	bl sub_813B798
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x28
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r3, #0x04
	orrs r0, r3
	strb r0, [r2, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldrb r0, [r1, #0x00]
	orrs r0, r3
	strb r0, [r1, #0x00]
	ldr r0, _08149AC4 @ =0x0814B92D
_08149AAA:
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08149ABC: .4byte 0x03001038
_08149AC0: .4byte 0x2D900000
_08149AC4: .4byte sub_814B92C
	thumb_func_start sub_8149AC8
sub_8149AC8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x014
	mov r8, r0
	adds r4, r1, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	movs r3, #0xEC
	lsls r3, r3, #0x01
	adds r6, r4, r3
	ldrb r0, [r6, #0x00]
	lsls r0, r0, #0x1F
	cmp r0, #0x00
	beq _08149B02
	add r5, sp, #0x010
	mov r0, r8
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149B02
	ldrb r0, [r6, #0x00]
	lsls r0, r0, #0x1E
	cmp r0, #0x00
	blt _08149B06
_08149B02:
	movs r0, #0x00
	b _08149B70
_08149B06:
	ldrb r0, [r5, #0x00]
	lsls r0, r0, #0x02
	add r0, r8
	ldr r5, [r0, #0x28]
	ldr r0, [r4, #0x0C]
	cmp r0, #0x00
	bge _08149B16
	adds r0, #0xFF
_08149B16:
	lsls r0, r0, #0x08
	lsrs r1, r0, #0x10
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08149B22
	adds r0, #0xFF
_08149B22:
	lsls r2, r0, #0x08
	mov r3, sp
	movs r4, #0x10
	ldsh r0, [r7, r4]
	lsls r0, r0, #0x04
	lsls r1, r1, #0x10
	asrs r1, r1, #0x10
	subs r0, r1, r0
	strh r0, [r3, #0x00]
	movs r4, #0x12
	ldsh r0, [r7, r4]
	lsls r0, r0, #0x04
	asrs r2, r2, #0x10
	subs r0, r2, r0
	strh r0, [r3, #0x06]
	movs r4, #0x14
	ldsh r0, [r7, r4]
	lsls r0, r0, #0x04
	adds r1, r1, r0
	strh r1, [r3, #0x02]
	mov r1, sp
	movs r3, #0x16
	ldsh r0, [r7, r3]
	lsls r0, r0, #0x04
	adds r2, r2, r0
	strh r2, [r1, #0x04]
	ldr r2, _08149B7C @ =0x00007FFF
	mov r0, sp
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	movs r1, #0x00
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08149B6E
	movs r1, #0x01
_08149B6E:
	adds r0, r1, #0x0
_08149B70:
	add sp, #0x014
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08149B7C: .4byte 0x00007FFF
	thumb_func_start sub_8149B80
sub_8149B80:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r7, r1, #0x0
	mov r9, r2
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r5, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xE8
	lsls r1, r1, #0x01
	adds r6, r7, r1
	movs r1, #0x00
	mov r8, r1
	strh r0, [r6, #0x00]
	adds r0, r7, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r7, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	mov r1, r8
	str r1, [sp, #0x000]
	movs r1, #0x01
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r4, #0x00]
	ldrh r0, [r6, #0x00]
	adds r5, r5, r0
	ldrb r0, [r5, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	adds r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r2, r7, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08149C44 @ =0x08149C4D
	mov r1, r9
	str r0, [r1, #0x00]
	ldr r0, _08149C48 @ =0x0814B849
	str r0, [r1, #0x04]
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08149C44: .4byte sub_8149C4C
_08149C48: .4byte sub_814B848
	thumb_func_start sub_8149C4C
sub_8149C4C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r4, r0, #0x0
	adds r7, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r7, #0x0
	adds r0, #0x58
	str r0, [sp, #0x00C]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x010]
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x014]
	movs r3, #0xEB
	lsls r3, r3, #0x01
	adds r0, r7, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _08149C8A
	b _08149E00
_08149C8A:
	movs r5, #0xA5
	lsls r5, r5, #0x02
	adds r0, r7, r5
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08149C9E
	b _08149E34
_08149C9E:
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149CB2
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	b _08149CBE
_08149CB2:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08149CBE:
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r0, [r0, #0x28]
	mov r8, r0
	ldr r2, [sp, #0x00C]
	movs r3, #0xC2
	lsls r3, r3, #0x01
	adds r0, r2, r3
	ldr r1, [r0, #0x00]
	movs r4, #0xC4
	lsls r4, r4, #0x01
	adds r0, r2, r4
	ldr r2, [r0, #0x00]
	ldr r5, [sp, #0x00C]
	adds r3, #0x08
	adds r0, r5, r3
	adds r3, #0x04
	adds r4, r5, r3
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r3, r3, r0
	movs r4, #0x01
	str r4, [sp, #0x000]
	movs r5, #0x00
	str r5, [sp, #0x004]
	adds r0, r7, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	mov r0, r8
	ldr r1, [r0, #0x0C]
	ldr r0, [r7, #0x0C]
	subs r1, r1, r0
	mov r9, r1
	mov r2, r8
	ldr r1, [r2, #0x10]
	ldr r0, [r7, #0x10]
	subs r6, r1, r0
	ldr r5, _08149DF4 @ =0x0819832C
	ldr r0, _08149DF8 @ =0x08198220
	subs r5, r5, r0
	ldr r3, _08149DFC @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r4, r2, r5
	mov r1, r9
	mov r0, r9
	muls r0, r1
	adds r1, r6, #0x0
	muls r1, r6
	adds r0, r0, r1
	bl _call_via_r2
	movs r1, #0x80
	lsls r1, r1, #0x01
	bl _call_via_r4
	mov r10, r0
	ldr r2, [sp, #0x014]
	ldrh r0, [r2, #0x0A]
	lsls r0, r0, #0x08
	mov r3, r8
	ldr r4, [r3, #0x14]
	adds r4, r4, r0
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	subs r4, r4, r0
	movs r1, #0xBC
	lsls r1, r1, #0x01
	ldr r0, [sp, #0x00C]
	adds r1, r0, r1
	str r1, [sp, #0x018]
	ldrh r0, [r1, #0x00]
	ldr r2, [sp, #0x010]
	adds r0, r0, r2
	ldrb r0, [r0, #0x10]
	mov r8, r0
	ldr r3, _08149DFC @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r5
	mov r0, r9
	mov r1, r10
	bl _call_via_r2
	mov r1, r8
	muls r1, r0
	mov r9, r1
	ldr r3, _08149DFC @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r5
	adds r0, r6, #0x0
	mov r1, r10
	bl _call_via_r2
	mov r6, r8
	muls r6, r0
	ldr r5, [sp, #0x018]
	ldrh r0, [r5, #0x00]
	lsls r0, r0, #0x01
	ldr r1, [sp, #0x010]
	adds r0, r0, r1
	ldrh r0, [r0, #0x08]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	movs r2, #0x01
	strb r2, [r0, #0x00]
	adds r0, r7, #0x0
	mov r1, r9
	adds r2, r6, #0x0
	adds r3, r4, #0x0
	bl sub_813A44C
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r4, r7, r3
	ldr r0, [r4, #0x00]
	movs r5, #0x00
	str r5, [sp, #0x000]
	movs r1, #0x00
	movs r2, #0x02
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r4, #0x00]
	ldr r2, [sp, #0x018]
	ldrh r0, [r2, #0x00]
	ldr r3, [sp, #0x010]
	adds r0, r0, r3
	ldrb r0, [r0, #0x04]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r4, #0x83
	lsls r4, r4, #0x02
	adds r2, r7, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r5, [sp, #0x00C]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _08149E34
	.byte 0x00, 0x00
_08149DF4: .4byte 0x0819832C
_08149DF8: .4byte 0x08198220
_08149DFC: .4byte 0x03001038
_08149E00:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x2C
	ldsh r0, [r0, r2]
	cmp r0, #0xFF
	ble _08149E24
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r7, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_08149E24:
	adds r0, r7, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08149E34
	ldr r0, _08149E44 @ =0x08149E49
	str r0, [r5, #0x00]
_08149E34:
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08149E44: .4byte sub_8149E48
	thumb_func_start sub_8149E48
sub_8149E48:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	mov r9, r2
	adds r7, r4, #0x0
	adds r7, #0x58
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r6, [r0, #0x00]
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149E82
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _08149E8E
_08149E82:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_08149E8E:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r3, [r0, #0x28]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	ldrh r1, [r6, #0x08]
	movs r0, #0xB5
	lsls r0, r0, #0x02
	adds r2, r4, r0
	lsls r1, r1, #0x08
	ldr r0, [r3, #0x14]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xBC
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r1, [r0, #0x14]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08149EF0 @ =0x0814B7A5
	mov r1, r9
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08149EF0: .4byte sub_814B7A4
	thumb_func_start sub_8149EF4
sub_8149EF4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x040
	str r0, [sp, #0x020]
	adds r7, r1, #0x0
	str r2, [sp, #0x024]
	adds r0, r7, #0x0
	adds r0, #0x58
	str r0, [sp, #0x028]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x02C]
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r0, [r0, #0x00]
	mov r8, r0
	ldr r0, [sp, #0x020]
	add r1, sp, #0x010
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08149F3A
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	ldr r3, [sp, #0x020]
	adds r0, r0, r3
	b _08149F4C
_08149F3A:
	ldr r4, [sp, #0x020]
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x02
	adds r0, r0, r4
_08149F4C:
	ldr r5, [r0, #0x28]
	ldr r1, [r5, #0x0C]
	ldr r0, [r7, #0x0C]
	subs r1, r1, r0
	str r1, [sp, #0x030]
	ldr r1, [r5, #0x10]
	ldr r0, [r7, #0x10]
	subs r1, r1, r0
	mov r10, r1
	ldr r4, _0814A03C @ =0x0819832C
	ldr r0, _0814A040 @ =0x08198220
	subs r4, r4, r0
	ldr r3, _0814A044 @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r6, r2, r4
	ldr r1, [sp, #0x030]
	adds r0, r1, #0x0
	muls r0, r1
	mov r3, r10
	mov r1, r10
	muls r1, r3
	adds r0, r0, r1
	bl _call_via_r2
	movs r1, #0x80
	lsls r1, r1, #0x01
	bl _call_via_r6
	mov r9, r0
	mov r1, r8
	ldrh r0, [r1, #0x0A]
	lsls r0, r0, #0x08
	str r0, [sp, #0x038]
	ldr r2, [r5, #0x14]
	adds r2, r2, r0
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	subs r2, r2, r0
	str r2, [sp, #0x034]
	ldr r2, [sp, #0x028]
	movs r3, #0xBC
	lsls r3, r3, #0x01
	adds r2, r2, r3
	mov r8, r2
	ldrh r0, [r2, #0x00]
	ldr r1, [sp, #0x02C]
	adds r0, r0, r1
	adds r0, #0x28
	ldrb r6, [r0, #0x00]
	ldr r3, _0814A044 @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	ldr r0, [sp, #0x030]
	mov r1, r9
	bl _call_via_r2
	adds r1, r0, #0x0
	muls r1, r6
	str r1, [sp, #0x030]
	ldr r3, _0814A044 @ =0x03001038
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	mov r0, r10
	mov r1, r9
	bl _call_via_r2
	adds r4, r0, #0x0
	muls r4, r6
	mov r10, r4
	mov r1, r8
	ldrh r0, [r1, #0x00]
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x02C]
	adds r0, r0, r2
	ldrh r6, [r0, #0x20]
	ldr r3, [sp, #0x020]
	movs r4, #0xC1
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldr r0, [r0, #0x00]
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	mov r3, sp
	adds r3, #0x14
	str r3, [sp, #0x03C]
	add r4, sp, #0x018
	str r4, [sp, #0x000]
	add r4, sp, #0x01C
	str r4, [sp, #0x004]
	add r4, sp, #0x008
	movs r3, #0x00
	mov r9, r3
	strb r3, [r4, #0x00]
	add r4, sp, #0x00C
	movs r3, #0x01
	mov r8, r3
	strb r3, [r4, #0x00]
	ldr r3, [sp, #0x03C]
	bl sub_803FBA4
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	beq _0814A048
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	ldr r3, [r5, #0x14]
	ldr r4, [sp, #0x038]
	adds r3, r3, r4
	str r6, [sp, #0x000]
	add r0, sp, #0x004
	mov r4, r9
	strb r4, [r0, #0x00]
	adds r0, r7, #0x0
	bl sub_813A44C
	b _0814A05C
	.byte 0x00, 0x00
_0814A03C: .4byte 0x0819832C
_0814A040: .4byte 0x08198220
_0814A044: .4byte 0x03001038
_0814A048:
	str r6, [sp, #0x000]
	add r0, sp, #0x004
	mov r1, r8
	strb r1, [r0, #0x00]
	adds r0, r7, #0x0
	ldr r1, [sp, #0x030]
	mov r2, r10
	ldr r3, [sp, #0x034]
	bl sub_813A44C
_0814A05C:
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r7, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r7, r4
	ldr r1, [r0, #0x00]
	ldr r2, [sp, #0x028]
	subs r3, #0x9C
	adds r0, r2, r3
	ldrh r0, [r0, #0x00]
	ldr r4, [sp, #0x02C]
	adds r0, r0, r4
	ldrb r0, [r0, #0x1C]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _0814A0A0 @ =0x0814B805
	ldr r1, [sp, #0x024]
	str r0, [r1, #0x00]
	add sp, #0x040
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814A0A0: .4byte sub_814B804
	thumb_func_start sub_814A0A4
sub_814A0A4:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	mov r9, r0
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r7, [r0, #0x00]
	adds r0, r5, #0x0
	add r1, sp, #0x010
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A0E0
	add r0, sp, #0x010
	ldrb r0, [r0, #0x00]
	b _0814A0EC
_0814A0E0:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814A0EC:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r3, [r0, #0x28]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	ldrh r1, [r7, #0x08]
	movs r0, #0xB5
	lsls r0, r0, #0x02
	adds r2, r4, r0
	lsls r1, r1, #0x08
	ldr r0, [r3, #0x14]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r1, [r0, #0x2C]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814A160 @ =0x0814B7A5
	str r0, [r6, #0x00]
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x12
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814A164 @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A16C
	ldr r0, _0814A168 @ =0x08149EF5
	b _0814A16E
_0814A160: .4byte sub_814B7A4
_0814A164: .4byte 0x00007FFF
_0814A168: .4byte sub_8149EF4
_0814A16C:
	ldr r0, _0814A180 @ =0x0814A185
_0814A16E:
	str r0, [r6, #0x04]
	add sp, #0x014
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814A180: .4byte sub_814A184
	thumb_func_start sub_814A184
sub_814A184:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r7, r1, #0x0
	str r2, [sp, #0x008]
	adds r0, r7, #0x0
	adds r0, #0x58
	str r0, [sp, #0x00C]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	str r0, [sp, #0x010]
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r1, [r0, #0x00]
	ldr r0, [r7, #0x0C]
	subs r1, r1, r0
	mov r9, r1
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r7, #0x10]
	subs r5, r1, r0
	ldr r2, _0814A240 @ =0x03001038
	mov r10, r2
	ldr r4, _0814A244 @ =0x0819832C
	ldr r0, _0814A248 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r2, #0x00]
	adds r6, r2, r4
	mov r1, r9
	mov r0, r9
	muls r0, r1
	adds r1, r5, #0x0
	muls r1, r5
	adds r0, r0, r1
	bl _call_via_r2
	movs r1, #0x80
	lsls r1, r1, #0x01
	bl _call_via_r6
	mov r8, r0
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldrh r0, [r0, #0x00]
	ldr r1, [sp, #0x010]
	adds r0, r0, r1
	adds r0, #0x40
	ldrb r6, [r0, #0x00]
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	mov r0, r9
	mov r1, r8
	bl _call_via_r2
	adds r1, r0, #0x0
	muls r1, r6
	mov r9, r1
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	adds r0, r5, #0x0
	mov r1, r8
	bl _call_via_r2
	adds r5, r0, #0x0
	muls r5, r6
	ldr r1, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r3, r1, r0
	movs r1, #0xF2
	lsls r1, r1, #0x01
	adds r0, r7, r1
	movs r2, #0xF4
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r2, [r0, #0x00]
	ldr r0, [r1, #0x00]
	adds r2, r2, r0
	cmp r3, r2
	ble _0814A24C
	movs r3, #0x80
	lsls r3, r3, #0x06
	b _0814A252
	.byte 0x00, 0x00
_0814A240: .4byte 0x03001038
_0814A244: .4byte 0x0819832C
_0814A248: .4byte 0x08198220
_0814A24C:
	ldr r1, _0814A2BC @ =0xFFFFE000
	adds r0, r3, r1
	subs r3, r2, r0
_0814A252:
	ldr r2, [sp, #0x00C]
	movs r0, #0xBC
	lsls r0, r0, #0x01
	adds r4, r2, r0
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	ldr r1, [sp, #0x010]
	adds r0, r0, r1
	ldrh r0, [r0, #0x38]
	str r0, [sp, #0x000]
	add r1, sp, #0x004
	movs r0, #0x01
	strb r0, [r1, #0x00]
	adds r0, r7, #0x0
	mov r1, r9
	adds r2, r5, #0x0
	bl sub_813A44C
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r4, #0x00]
	ldr r2, [sp, #0x010]
	adds r0, r0, r2
	adds r0, #0x34
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r0, _0814A2C0 @ =0x0814A2C9
	ldr r1, [sp, #0x008]
	str r0, [r1, #0x00]
	ldr r0, _0814A2C4 @ =0x0814B731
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
_0814A2BC: .4byte 0xFFFFE000
_0814A2C0: .4byte sub_814A2C8
_0814A2C4: .4byte sub_814B730
	thumb_func_start sub_814A2C8
sub_814A2C8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0814A2E6
	adds r0, #0xFF
_0814A2E6:
	lsls r0, r0, #0x08
	lsrs r0, r0, #0x10
	str r0, [sp, #0x010]
	movs r2, #0xF0
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _0814A2FA
	adds r0, #0xFF
_0814A2FA:
	lsls r0, r0, #0x08
	lsrs r0, r0, #0x10
	mov r10, r0
	ldr r3, _0814A418 @ =0x03001038
	mov r8, r3
	ldr r1, _0814A41C @ =0x0819832C
	ldr r0, _0814A420 @ =0x08198220
	subs r6, r1, r0
	ldr r2, [r3, #0x00]
	adds r2, r2, r6
	ldr r0, [r4, #0x0C]
	movs r1, #0x80
	lsls r1, r1, #0x01
	mov r9, r1
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x018]
	mov r3, r8
	ldr r2, [r3, #0x00]
	adds r2, r2, r6
	ldr r0, [r4, #0x10]
	mov r1, r9
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	str r0, [sp, #0x01C]
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r6
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	subs r1, #0x78
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814A370
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r4, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814A370:
	adds r0, r4, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x014]
	mov r1, sp
	ldr r0, [sp, #0x010]
	lsls r2, r0, #0x10
	asrs r2, r2, #0x10
	adds r0, r2, #0x0
	subs r0, #0x19
	strh r0, [r1, #0x00]
	mov r3, sp
	mov r0, r10
	lsls r1, r0, #0x10
	asrs r1, r1, #0x10
	adds r0, r1, #0x0
	subs r0, #0x13
	strh r0, [r3, #0x06]
	mov r0, sp
	adds r2, #0x19
	strh r2, [r0, #0x02]
	adds r1, #0x13
	strh r1, [r0, #0x04]
	ldr r0, [r7, #0x04]
	ldr r1, _0814A424 @ =0x0814B6CD
	mov r10, r1
	cmp r0, r10
	beq _0814A3FE
	ldr r2, [sp, #0x018]
	lsls r0, r2, #0x10
	asrs r2, r0, #0x10
	adds r1, r2, r5
	mov r0, sp
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r1, r0
	blt _0814A3FE
	subs r0, r2, r5
	mov r1, sp
	movs r2, #0x02
	ldsh r1, [r1, r2]
	cmp r0, r1
	bgt _0814A3FE
	mov r0, sp
	ldr r3, [sp, #0x01C]
	lsls r1, r3, #0x10
	asrs r5, r1, #0x10
	movs r1, #0x06
	ldsh r0, [r0, r1]
	cmp r5, r0
	blt _0814A3FE
	mov r3, r8
	ldr r2, [r3, #0x00]
	adds r2, r2, r6
	movs r1, #0x9F
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	mov r1, r9
	bl _call_via_r2
	subs r0, r5, r0
	mov r1, sp
	movs r2, #0x04
	ldsh r1, [r1, r2]
	cmp r0, r1
	bgt _0814A3FE
	mov r3, r10
	str r3, [r7, #0x04]
_0814A3FE:
	ldr r0, [sp, #0x014]
	cmp r0, #0x00
	bne _0814A408
	ldr r0, [r7, #0x04]
	str r0, [r7, #0x00]
_0814A408:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814A418: .4byte 0x03001038
_0814A41C: .4byte 0x0819832C
_0814A420: .4byte 0x08198220
_0814A424: .4byte sub_814B6CC
	thumb_func_start sub_814A428
sub_814A428:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r8, r0
	movs r2, #0xEA
	lsls r2, r2, #0x01
	adds r7, r6, r2
	ldrh r0, [r7, #0x00]
	cmp r0, #0x00
	beq _0814A4DE
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r6, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r6, #0x18]
	subs r0, r0, r1
	str r0, [r6, #0x18]
	ldr r1, [r6, #0x14]
	adds r1, r1, r0
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bgt _0814A512
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r6, r1
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r5, #0x00
	str r5, [sp, #0x000]
	movs r1, #0x02
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	ldr r1, [r4, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	add r0, r8
	adds r0, #0x4C
	ldrb r0, [r0, #0x00]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	adds r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	strh r5, [r7, #0x00]
	b _0814A512
_0814A4DE:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x2C
	ldsh r1, [r0, r2]
	ldr r0, _0814A520 @ =0x0000084F
	cmp r1, r0
	ble _0814A512
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r3, _0814A524 @ =0x0814B67D
	str r3, [r4, #0x00]
	ldr r0, _0814A528 @ =0x0814B86D
	str r0, [r4, #0x04]
	adds r0, r5, #0x0
	adds r1, r6, #0x0
	adds r2, r4, #0x0
	bl _call_via_r3
_0814A512:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814A520: .4byte 0x0000084F
_0814A524: .4byte sub_814B67C
_0814A528: .4byte sub_814B86C
	.byte 0x70, 0xB5, 0x82, 0xB0, 0x04, 0x1C, 0x0D, 0x1C, 0x2E, 0x1C, 0x58, 0x36, 0x01, 0xA9, 0xB1, 0xF7
	.byte 0x03, 0xFC, 0x00, 0x06, 0x00, 0x28, 0x0A, 0xD0, 0x20, 0x1C, 0x29, 0x1C, 0x00, 0x22, 0xEF, 0xF7
	.byte 0x9D, 0xFC, 0x00, 0x06, 0x00, 0x16, 0x01, 0x21, 0x49, 0x42, 0x88, 0x42, 0x05, 0xD1, 0x20, 0x1C
	.byte 0x29, 0x1C, 0x00, 0x22, 0x00, 0xF0, 0xB2, 0xFF, 0x53, 0xE0, 0xDA, 0x21, 0x49, 0x00, 0x68, 0x18
	.byte 0x00, 0x68, 0x08, 0x22, 0x80, 0x5E, 0x00, 0x28, 0x1B, 0xD0, 0x20, 0x1C, 0x29, 0x1C, 0x00, 0xF0
	.byte 0xBB, 0xFF, 0x00, 0x06, 0x00, 0x28, 0x14, 0xD0, 0x80, 0x21, 0x89, 0x00, 0x60, 0x18, 0x00, 0x68
	.byte 0x04, 0x22, 0x80, 0x5E, 0x02, 0x28, 0x06, 0xD0, 0x04, 0x31, 0x60, 0x18, 0x00, 0x68, 0x04, 0x22
	.byte 0x80, 0x5E, 0x02, 0x28, 0x05, 0xD1, 0x20, 0x1C, 0x29, 0x1C, 0x02, 0x22, 0x00, 0xF0, 0x8E, 0xFF
	.byte 0x2F, 0xE0, 0x01, 0xA8, 0x00, 0x78, 0x80, 0x00, 0x00, 0x19, 0x84, 0x6A, 0xBC, 0x21, 0x49, 0x00
	.byte 0x70, 0x18, 0x00, 0x88, 0xAC, 0x22, 0x52, 0x00, 0xB1, 0x18, 0x09, 0x68, 0x40, 0x00, 0x40, 0x18
	.byte 0x06, 0x8D, 0xE1, 0x68, 0xE8, 0x68, 0x0A, 0x1A, 0x21, 0x69, 0x28, 0x69, 0x09, 0x1A, 0x10, 0x1C
	.byte 0x08, 0x43, 0x00, 0x28, 0x07, 0xD0, 0x10, 0x1C, 0x9E, 0xF7, 0xD6, 0xFF, 0x00, 0x04, 0x00, 0x0C
	.byte 0x10, 0x30, 0x01, 0x0A, 0x00, 0xE0, 0xFF, 0x21, 0x00, 0x20, 0xA9, 0x70, 0xE1, 0x68, 0x22, 0x69
	.byte 0x6B, 0x46, 0x18, 0x70, 0x28, 0x1C, 0x33, 0x1C, 0xEF, 0xF7, 0x3E, 0xFE, 0x28, 0x1C, 0xF1, 0xF7
	.byte 0x21, 0xF8, 0x02, 0xB0, 0x70, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_814A618
sub_814A618:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	mov r12, r1
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r12
	ldr r3, [r0, #0x00]
	movs r5, #0xEA
	lsls r5, r5, #0x01
	add r5, r12
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	beq _0814A694
	adds r4, r3, #0x0
	adds r4, #0x23
	ldrb r0, [r4, #0x00]
	cmp r0, #0x08
	bls _0814A654
	movs r2, #0x83
	lsls r2, r2, #0x02
	add r2, r12
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	subs r1, #0xC0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814A654:
	ldrb r0, [r4, #0x00]
	cmp r0, #0x0D
	bls _0814A6BC
	movs r1, #0x2A
	ldsh r0, [r3, r1]
	adds r1, r3, #0x0
	adds r1, #0x20
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _0814A6BC
	movs r2, #0x83
	lsls r2, r2, #0x02
	add r2, r12
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	mov r1, r12
	movs r2, #0x03
	bl sub_814B038
	movs r0, #0x00
	strh r0, [r5, #0x00]
	b _0814A6BC
_0814A694:
	adds r0, r3, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bls _0814A6BC
	movs r1, #0x2A
	ldsh r0, [r3, r1]
	adds r1, r3, #0x0
	adds r1, #0x20
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _0814A6BC
	adds r0, r6, #0x0
	mov r1, r12
	movs r2, #0x04
	bl sub_814B4C8
_0814A6BC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814A6C4
sub_814A6C4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	mov r8, r0
	adds r4, r1, #0x0
	ldr r6, _0814A7A0 @ =0x03001038
	ldr r1, _0814A7A4 @ =0x0819832C
	ldr r0, _0814A7A8 @ =0x08198220
	subs r7, r1, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r3, #0xB1
	lsls r3, r3, #0x02
	adds r1, r4, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	movs r1, #0x04
	bl _call_via_r2
	adds r5, r0, #0x0
	cmp r5, #0x00
	beq _0814A720
	adds r0, r5, #0x0
	muls r0, r5
	ldr r1, [r6, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r0, r4, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r5
	bl _call_via_r2
	ldr r1, [r4, #0x18]
	adds r1, r1, r0
	str r1, [r4, #0x18]
_0814A720:
	movs r5, #0xB7
	lsls r5, r5, #0x02
	adds r2, r4, r5
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bge _0814A7BC
	movs r3, #0xEB
	lsls r3, r3, #0x01
	adds r5, r4, r3
	ldrb r1, [r5, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _0814A75E
	mov r0, r8
	adds r1, r4, #0x0
	movs r2, #0x06
	bl sub_814B038
	ldrb r1, [r5, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r5, #0x00]
_0814A75E:
	ldr r1, [r4, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x03
	cmp r1, r0
	bgt _0814A7BC
	movs r0, #0x00
	str r0, [r4, #0x18]
	ldr r5, _0814A7AC @ =0x0000020F
	adds r2, r4, r5
	ldrb r1, [r2, #0x00]
	subs r0, #0x05
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	mov r0, r8
	adds r1, r4, #0x0
	bl sub_8138E28
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A7B0
	mov r0, r8
	adds r1, r4, #0x0
	movs r2, #0x0C
	bl sub_814B4C8
	b _0814A802
	.byte 0x00, 0x00
_0814A7A0: .4byte 0x03001038
_0814A7A4: .4byte 0x0819832C
_0814A7A8: .4byte 0x08198220
_0814A7AC: .4byte 0x0000020F
_0814A7B0:
	mov r0, r8
	adds r1, r4, #0x0
	movs r2, #0x07
	bl sub_814B4C8
	b _0814A802
_0814A7BC:
	ldr r0, _0814A810 @ =0x00000242
	adds r1, r4, r0
	movs r3, #0x00
	ldsh r2, [r1, r3]
	movs r1, #0x80
	lsls r1, r1, #0x02
	add r1, r8
	ldr r3, [r1, #0x00]
	adds r0, r3, r0
	movs r5, #0x00
	ldsh r1, [r0, r5]
	cmp r1, #0x00
	bge _0814A7D8
	adds r1, #0x03
_0814A7D8:
	asrs r1, r1, #0x02
	adds r1, r2, r1
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r5, #0x00
	ldsh r2, [r1, r5]
	adds r0, r3, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0814A7F8
	adds r0, #0x03
_0814A7F8:
	asrs r1, r0, #0x02
	adds r1, r2, r1
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
_0814A802:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814A810: .4byte 0x00000242
	thumb_func_start sub_814A814
sub_814A814:
	push {r4, r5, r6, lr}
	add sp, #-0x010
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r3, [r0, #0x00]
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r6, r4, r0
	ldrh r0, [r6, #0x00]
	cmp r0, #0x00
	beq _0814A880
	movs r1, #0x23
	adds r1, r1, r3
	mov r12, r1
	ldrb r0, [r1, #0x00]
	cmp r0, #0x02
	bls _0814A854
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	subs r1, #0xC0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814A854:
	mov r1, r12
	ldrb r0, [r1, #0x00]
	cmp r0, #0x03
	bls _0814A906
	movs r1, #0x2A
	ldsh r0, [r3, r1]
	adds r1, r3, #0x0
	adds r1, #0x20
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _0814A906
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x08
	bl sub_814B038
	movs r0, #0x00
	strh r0, [r6, #0x00]
	b _0814A906
_0814A880:
	movs r0, #0x23
	adds r0, r0, r3
	mov r12, r0
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0814A8A2
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814A8A2:
	mov r1, r12
	ldrb r0, [r1, #0x00]
	cmp r0, #0x02
	bls _0814A906
	movs r1, #0x2A
	ldsh r0, [r3, r1]
	adds r1, r3, #0x0
	adds r1, #0x20
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _0814A906
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814A8F8 @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A8FC
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_814B4C8
	b _0814A906
_0814A8F8: .4byte 0x00007FFF
_0814A8FC:
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x09
	bl sub_814B4C8
_0814A906:
	add sp, #0x010
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814A910
sub_814A910:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	movs r1, #0xE9
	lsls r1, r1, #0x01
	adds r4, r5, r1
	ldrh r0, [r4, #0x00]
	cmp r0, #0x00
	bne _0814A946
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_814B4F4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A942
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x01
	bl sub_814B4C8
	b _0814A984
_0814A942:
	movs r0, #0x28
	b _0814A948
_0814A946:
	subs r0, #0x01
_0814A948:
	strh r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814A984
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r4, [r0, #0x30]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	movs r1, #0x00
	ldsh r2, [r0, r1]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_813A5C8
_0814A984:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814A98C
sub_814A98C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r5, #0x0
	adds r7, #0x58
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814A9CC
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814A9C8 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814A9C6
	b _0814AABC
_0814A9C6:
	b _0814A9EA
_0814A9C8: .4byte 0x00007FFF
_0814A9CC:
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814A9F8 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814A9FC
_0814A9EA:
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x09
	bl sub_814B4C8
	b _0814AAD2
	.byte 0x00, 0x00
_0814A9F8: .4byte 0x00007FFF
_0814A9FC:
	ldr r1, _0814AA34 @ =0x00000246
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x1C
	ands r0, r1
	cmp r0, #0x0C
	beq _0814AA38
	movs r2, #0xDA
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	movs r1, #0x08
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _0814AA38
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_814B4F4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814AA38
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x02
	bl sub_814B4C8
	b _0814AAD2
_0814AA34: .4byte 0x00000246
_0814AA38:
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r4, [r0, #0x28]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldrh r0, [r0, #0x00]
	subs r2, #0x20
	adds r1, r7, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r7, [r0, #0x28]
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814AA78
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r1, r0, #0x08
	b _0814AA7A
_0814AA78:
	movs r1, #0xFF
_0814AA7A:
	movs r0, #0x00
	strb r1, [r5, #0x02]
	ldr r1, [r4, #0x0C]
	ldr r2, [r4, #0x10]
	mov r3, sp
	strb r0, [r3, #0x00]
	adds r0, r5, #0x0
	adds r3, r7, #0x0
	bl sub_813A284
	ldr r1, _0814AAC8 @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	ldr r2, [r5, #0x0C]
	adds r2, r2, r0
	adds r1, #0x02
	adds r0, r5, r1
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ldr r3, [r5, #0x10]
	adds r3, r3, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_8138E28
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814AACC
_0814AABC:
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_814B4C8
	b _0814AAD2
_0814AAC8: .4byte 0x00000242
_0814AACC:
	adds r0, r5, #0x0
	bl sub_813B650
_0814AAD2:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814AADC
sub_814AADC:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x58
	adds r0, r0, r4
	mov r12, r0
	ldr r2, _0814AB18 @ =0x000002DE
	adds r1, r4, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	cmp r0, #0x03
	bls _0814AB66
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	beq _0814AB1C
	ldr r0, [r4, #0x0C]
	movs r2, #0x80
	lsls r2, r2, #0x03
	adds r0, r0, r2
	b _0814AB22
	.byte 0x00, 0x00
_0814AB18: .4byte 0x000002DE
_0814AB1C:
	ldr r0, [r4, #0x0C]
	ldr r1, _0814ABA0 @ =0xFFFFFC00
	adds r0, r0, r1
_0814AB22:
	str r0, [r4, #0x0C]
	ldr r1, [r4, #0x0C]
	ldr r0, [r4, #0x34]
	subs r1, r1, r0
	ldr r2, _0814ABA4 @ =0x00000242
	adds r0, r4, r2
	movs r2, #0x00
	strh r1, [r0, #0x00]
	ldr r1, _0814ABA8 @ =0x000002DE
	adds r0, r4, r1
	strh r2, [r0, #0x00]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	add r2, r12
	ldrh r1, [r2, #0x00]
	ldr r0, _0814ABAC @ =0x0000FFFE
	cmp r1, r0
	bhi _0814AB4A
	adds r0, r1, #0x1
	strh r0, [r2, #0x00]
_0814AB4A:
	movs r3, #0xBF
	lsls r3, r3, #0x01
	add r3, r12
	ldrb r2, [r3, #0x00]
	lsrs r1, r2, #0x02
	movs r0, #0x01
	eors r1, r0
	ands r1, r0
	lsls r1, r1, #0x02
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
_0814AB66:
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r0, [r0, #0x00]
	cmp r0, #0x1D
	bls _0814AB96
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_8138E28
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814AB96
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x0D
	bl sub_814B4C8
_0814AB96:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814ABA0: .4byte 0xFFFFFC00
_0814ABA4: .4byte 0x00000242
_0814ABA8: .4byte 0x000002DE
_0814ABAC: .4byte 0x0000FFFE
	thumb_func_start sub_814ABB0
sub_814ABB0:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	mov r8, r0
	adds r4, r1, #0x0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r5, r4, r0
	ldrh r0, [r5, #0x00]
	cmp r0, #0x00
	bne _0814AC50
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r3, r4, r1
	ldr r0, [r4, #0x14]
	movs r2, #0xA0
	lsls r2, r2, #0x04
	adds r0, r0, r2
	str r0, [r3, #0x00]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r1, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r1, r1, r0
	str r1, [r2, #0x00]
	movs r0, #0xE0
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldr r0, [r3, #0x00]
	subs r0, r0, r1
	str r0, [r2, #0x00]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	subs r1, #0xDC
	strh r1, [r0, #0x00]
	ldr r3, _0814AC3C @ =0x0000023E
	adds r0, r4, r3
	strh r1, [r0, #0x00]
	ldr r1, [r2, #0x00]
	lsls r1, r1, #0x01
	movs r0, #0x80
	lsls r0, r0, #0x02
	adds r1, r1, r0
	ldr r3, _0814AC40 @ =0x03001038
	ldr r0, _0814AC44 @ =0x0819832C
	ldr r2, _0814AC48 @ =0x08198220
	subs r0, r0, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r0
	asrs r0, r1, #0x01
	ldr r3, _0814AC4C @ =0xFFFC0000
	adds r0, r0, r3
	bl _call_via_r2
	movs r2, #0x92
	lsls r2, r2, #0x02
	adds r1, r4, r2
	negs r0, r0
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0814AC34
	movs r0, #0x01
	str r0, [r1, #0x00]
_0814AC34:
	movs r0, #0x01
	strh r0, [r5, #0x00]
	b _0814AD16
	.byte 0x00, 0x00
_0814AC3C: .4byte 0x0000023E
_0814AC40: .4byte 0x03001038
_0814AC44: .4byte 0x0819832C
_0814AC48: .4byte 0x08198220
_0814AC4C: .4byte 0xFFFC0000
_0814AC50:
	cmp r0, #0x01
	bne _0814AD16
	ldr r6, _0814ACFC @ =0x03001038
	ldr r1, _0814AD00 @ =0x0819832C
	ldr r0, _0814AD04 @ =0x08198220
	subs r7, r1, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r3, #0xB5
	lsls r3, r3, #0x02
	adds r0, r4, r3
	subs r3, #0x10
	adds r1, r4, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	movs r1, #0x04
	bl _call_via_r2
	adds r5, r0, #0x0
	cmp r5, #0x00
	beq _0814ACA2
	adds r0, r5, #0x0
	muls r0, r5
	ldr r1, [r6, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r0, r4, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r5
	bl _call_via_r2
	ldr r1, [r4, #0x18]
	adds r1, r1, r0
	str r1, [r4, #0x18]
_0814ACA2:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r2, r4, r0
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bge _0814AD16
	ldr r1, [r4, #0x18]
	movs r0, #0x80
	lsls r0, r0, #0x03
	cmp r1, r0
	bgt _0814AD16
	movs r0, #0x00
	str r0, [r4, #0x18]
	ldr r3, _0814AD08 @ =0x0000020F
	adds r2, r4, r3
	ldrb r1, [r2, #0x00]
	subs r0, #0x05
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x0C]
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #0x14]
	ldr r1, [r4, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	mov r0, r8
	adds r1, r4, #0x0
	bl sub_8138E28
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814AD0C
	mov r0, r8
	adds r1, r4, #0x0
	movs r2, #0x0C
	bl sub_814B4C8
	b _0814AD16
_0814ACFC: .4byte 0x03001038
_0814AD00: .4byte 0x0819832C
_0814AD04: .4byte 0x08198220
_0814AD08: .4byte 0x0000020F
_0814AD0C:
	mov r0, r8
	adds r1, r4, #0x0
	movs r2, #0x07
	bl sub_814B4C8
_0814AD16:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814AD24
sub_814AD24:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r10, r0
	adds r7, r1, #0x0
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	adds r0, r2, #0x0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r4, r7, r1
	cmp r2, #0x00
	bne _0814AD98
	movs r3, #0x84
	lsls r3, r3, #0x02
	adds r2, r7, r3
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r6, #0xE9
	lsls r6, r6, #0x01
	adds r1, r7, r6
	movs r0, #0x50
	strh r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x00]
	mov r9, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r1, [r0, #0x30]
	adds r0, r7, #0x0
	mov r2, r9
	bl sub_813A5C8
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0814AD94 @ =0x0814A911
	b _0814B020
_0814AD94: .4byte sub_814A910
_0814AD98:
	cmp r2, #0x01
	bne _0814ADB8
	movs r1, #0x84
	lsls r1, r1, #0x02
	adds r2, r7, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _0814ADB4 @ =0x0814A98D
	b _0814B020
_0814ADB4: .4byte sub_814A98C
_0814ADB8:
	cmp r2, #0x02
	bne _0814ADCC
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r1, r7, r3
	ldr r0, _0814ADC8 @ =0x0814A619
	b _0814B020
	.byte 0x00, 0x00
_0814ADC8: .4byte sub_814A618
_0814ADCC:
	cmp r2, #0x04
	beq _0814ADD2
	b _0814AF2C
_0814ADD2:
	movs r4, #0xB0
	lsls r4, r4, #0x03
	mov r9, r4
	movs r4, #0x80
	lsls r4, r4, #0x02
	add r4, r10
	ldr r0, [r4, #0x00]
	ldr r1, [r0, #0x0C]
	ldr r2, [r0, #0x10]
	mov r3, sp
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r7, #0x0
	mov r3, r9
	bl sub_813A284
	ldr r1, [r4, #0x00]
	ldr r3, [r1, #0x0C]
	ldr r5, _0814AF00 @ =0x00000242
	adds r0, r1, r5
	movs r6, #0x00
	ldsh r2, [r0, r6]
	lsls r0, r2, #0x01
	adds r0, r0, r2
	lsls r0, r0, #0x01
	adds r3, r3, r0
	ldr r0, [r7, #0x0C]
	subs r3, r3, r0
	adds r5, r7, r5
	strh r3, [r5, #0x00]
	ldr r3, [r1, #0x10]
	movs r4, #0x91
	lsls r4, r4, #0x02
	adds r0, r1, r4
	movs r6, #0x00
	ldsh r2, [r0, r6]
	lsls r0, r2, #0x01
	adds r0, r0, r2
	lsls r0, r0, #0x01
	adds r3, r3, r0
	ldr r0, [r7, #0x10]
	subs r3, r3, r0
	adds r4, r7, r4
	strh r3, [r4, #0x00]
	adds r0, r7, #0x0
	bl sub_813B178
	ldr r0, _0814AF04 @ =0x03001038
	mov r8, r0
	ldr r6, _0814AF08 @ =0x0819832C
	ldr r0, _0814AF0C @ =0x08198220
	subs r6, r6, r0
	mov r1, r8
	ldr r2, [r1, #0x00]
	adds r2, r2, r6
	movs r3, #0x00
	ldsh r0, [r5, r3]
	movs r1, #0x20
	bl _call_via_r2
	strh r0, [r5, #0x00]
	mov r0, r8
	ldr r2, [r0, #0x00]
	adds r2, r2, r6
	movs r1, #0x00
	ldsh r0, [r4, r1]
	movs r1, #0x20
	bl _call_via_r2
	strh r0, [r4, #0x00]
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r3, r7, r2
	ldr r0, [r7, #0x14]
	ldr r1, [r7, #0x18]
	adds r0, r0, r1
	movs r4, #0xA0
	lsls r4, r4, #0x06
	adds r0, r0, r4
	str r0, [r3, #0x00]
	movs r0, #0xB1
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldr r1, [r7, #0x14]
	ldr r0, [r7, #0x18]
	adds r1, r1, r0
	str r1, [r2, #0x00]
	mov r4, r8
	ldr r2, [r4, #0x00]
	adds r2, r2, r6
	ldr r0, [r3, #0x00]
	subs r0, r0, r1
	movs r1, #0x01
	bl _call_via_r2
	movs r2, #0xE0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	str r0, [r1, #0x00]
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r0, r7, r3
	mov r4, r9
	strh r4, [r0, #0x00]
	adds r2, #0x7E
	adds r0, r7, r2
	strh r4, [r0, #0x00]
	ldr r1, [r1, #0x00]
	lsls r1, r1, #0x01
	add r1, r9
	mov r3, r8
	ldr r2, [r3, #0x00]
	adds r2, r2, r6
	asrs r0, r1, #0x01
	ldr r4, _0814AF10 @ =0xFFE1C000
	adds r0, r0, r4
	bl _call_via_r2
	movs r6, #0x92
	lsls r6, r6, #0x02
	adds r1, r7, r6
	negs r0, r0
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _0814AED0
	movs r0, #0x01
	str r0, [r1, #0x00]
_0814AED0:
	ldr r0, _0814AF14 @ =0x0000020F
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r0, r10
	adds r1, r7, #0x0
	movs r2, #0x04
	bl sub_814B038
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r0, #0x13
	bls _0814AF1C
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _0814AF18 @ =0x0814A6C5
	b _0814B020
_0814AF00: .4byte 0x00000242
_0814AF04: .4byte 0x03001038
_0814AF08: .4byte 0x0819832C
_0814AF0C: .4byte 0x08198220
_0814AF10: .4byte 0xFFE1C000
_0814AF14: .4byte 0x0000020F
_0814AF18: .4byte sub_814A6C4
_0814AF1C:
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r1, r7, r3
	ldr r0, _0814AF28 @ =0x0814B531
	b _0814B020
	.byte 0x00, 0x00
_0814AF28: .4byte sub_814B530
_0814AF2C:
	cmp r2, #0x07
	bne _0814AF4C
	movs r4, #0x84
	lsls r4, r4, #0x02
	adds r2, r7, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r6, #0xD0
	lsls r6, r6, #0x01
	adds r1, r7, r6
	ldr r0, _0814AF48 @ =0x0814A815
	b _0814B020
_0814AF48: .4byte sub_814A814
_0814AF4C:
	cmp r2, #0x09
	bne _0814AF90
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x00]
	mov r9, r0
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xF0
	lsls r2, r2, #0x01
	adds r0, r7, r2
	ldr r2, [r0, #0x00]
	mov r3, sp
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r7, #0x0
	mov r3, r9
	bl sub_813A284
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r1, r7, r3
	ldr r0, _0814AF8C @ =0x0814B5D1
	b _0814B020
_0814AF8C: .4byte sub_814B5D0
_0814AF90:
	cmp r2, #0x0A
	bne _0814AFCC
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x28]
	movs r4, #0xE9
	lsls r4, r4, #0x01
	adds r1, r7, r4
	strh r0, [r1, #0x00]
	movs r6, #0xD0
	lsls r6, r6, #0x01
	adds r1, r7, r6
	ldr r0, _0814AFC4 @ =0x0813B1E9
	str r0, [r1, #0x00]
	movs r0, #0xD6
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0814AFC8 @ =0x0814A911
	b _0814B020
	.byte 0x00, 0x00
_0814AFC4: .4byte sub_813B1E8
_0814AFC8: .4byte sub_814A910
_0814AFCC:
	cmp r2, #0x0B
	bne _0814AFE0
	movs r2, #0xD0
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r0, _0814AFDC @ =0x0814B531
	b _0814B020
	.byte 0x00, 0x00
_0814AFDC: .4byte sub_814B530
_0814AFE0:
	cmp r2, #0x0C
	bne _0814B004
	movs r3, #0x84
	lsls r3, r3, #0x02
	adds r2, r7, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r4, #0xD0
	lsls r4, r4, #0x01
	adds r1, r7, r4
	ldr r0, _0814B000 @ =0x0814AADD
	b _0814B020
	.byte 0x00, 0x00
_0814B000: .4byte sub_814AADC
_0814B004:
	cmp r0, #0x0D
	bne _0814B022
	movs r6, #0x84
	lsls r6, r6, #0x02
	adds r2, r7, r6
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r7, r0
	ldr r0, _0814B034 @ =0x0814ABB1
_0814B020:
	str r0, [r1, #0x00]
_0814B022:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814B034: .4byte sub_814ABB0
	thumb_func_start sub_814B038
sub_814B038:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r3, r0, #0x0
	adds r5, r1, #0x0
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	adds r4, r5, #0x0
	adds r4, #0x58
	cmp r2, #0x00
	bne _0814B092
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r5, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldr r1, [r2, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r5, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _0814B436
_0814B092:
	cmp r2, #0x01
	bne _0814B0F4
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldr r0, [r2, #0x00]
	adds r0, #0x20
	movs r1, #0x30
	strb r1, [r0, #0x00]
	ldr r2, [r2, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r2, [r0, #0x00]
	ldr r1, [r2, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r3, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r3, #0x0
	orrs r0, r1
	cmp r0, #0x00
	bne _0814B0E2
	b _0814B352
_0814B0E2:
	adds r0, r3, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r3, #0x80
	lsls r3, r3, #0x05
	adds r0, r0, r3
	b _0814B348
_0814B0F4:
	cmp r2, #0x02
	bne _0814B136
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	adds r0, #0x20
	movs r3, #0x00
	movs r1, #0x31
	strb r1, [r0, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	str r3, [sp, #0x000]
	movs r1, #0x03
	movs r2, #0x00
	b _0814B3D8
_0814B136:
	cmp r2, #0x03
	bne _0814B19C
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r3, r5, r0
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x0C]
	cmp r1, r0
	blt _0814B180
	ldr r2, [r3, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	b _0814B18A
_0814B180:
	ldr r0, [r3, #0x00]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_0814B18A:
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r4, r5, r3
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x04
	movs r2, #0x00
	b _0814B3D6
_0814B19C:
	cmp r2, #0x04
	bne _0814B20A
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r3, #0xB3
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x0C]
	cmp r1, r0
	blt _0814B1F2
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	b _0814B1FC
_0814B1F2:
	ldr r0, [r4, #0x00]
	ldrb r1, [r0, #0x11]
	movs r2, #0x40
	orrs r1, r2
	strb r1, [r0, #0x11]
_0814B1FC:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	bl sprite_update__FP6Sprite
	b _0814B436
_0814B20A:
	cmp r2, #0x05
	bne _0814B210
	b _0814B436
_0814B210:
	cmp r2, #0x06
	bne _0814B246
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r4, r5, r3
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x07
	movs r2, #0x00
	b _0814B3D6
_0814B246:
	cmp r2, #0x07
	bne _0814B280
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r5, r1
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r5, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x08
	movs r2, #0x00
	b _0814B3D6
_0814B280:
	cmp r2, #0x08
	bne _0814B2BA
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x09
	movs r2, #0x00
	b _0814B3D6
_0814B2BA:
	cmp r2, #0x09
	bne _0814B35E
	movs r3, #0xEE
	lsls r3, r3, #0x01
	adds r0, r5, r3
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814B2EE
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814B2F0
_0814B2EE:
	movs r0, #0xFF
_0814B2F0:
	strb r0, [r5, #0x02]
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r1, #0xC2
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	movs r3, #0xC4
	lsls r3, r3, #0x01
	adds r0, r4, r3
	ldr r1, [r0, #0x00]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814B352
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
_0814B348:
	asrs r0, r0, #0x0D
	movs r1, #0x07
	ands r0, r1
	asrs r1, r0, #0x01
	b _0814B354
_0814B352:
	movs r1, #0x00
_0814B354:
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	b _0814B436
_0814B35E:
	cmp r2, #0x0A
	bne _0814B3E4
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0814B3BC @ =0x00000242
	adds r3, r5, r1
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0814B3C0
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0814B3C4
	.byte 0x00, 0x00
_0814B3BC: .4byte 0x00000242
_0814B3C0:
	movs r3, #0x01
	negs r3, r3
_0814B3C4:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r0, [r4, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	adds r1, r3, #0x0
_0814B3D6:
	movs r3, #0x00
_0814B3D8:
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	b _0814B436
_0814B3E4:
	cmp r2, #0x0B
	beq _0814B436
	cmp r2, #0x0C
	beq _0814B436
	cmp r2, #0x0D
	bne _0814B436
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r5, r1
	ldr r0, [r4, #0x00]
	adds r0, #0x20
	movs r3, #0x00
	movs r1, #0x11
	strb r1, [r0, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	str r3, [sp, #0x000]
	movs r1, #0x05
	movs r2, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
_0814B436:
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814B440
sub_814B440:
	push {lr}
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	adds r0, r2, #0x0
	cmp r2, #0x00
	bne _0814B456
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x50
	b _0814B4C0
_0814B456:
	cmp r2, #0x01
	bne _0814B464
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x41
	b _0814B4C0
_0814B464:
	cmp r2, #0x02
	bne _0814B472
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x01
	b _0814B4C0
_0814B472:
	cmp r2, #0x03
	beq _0814B4C2
	cmp r2, #0x04
	bne _0814B48A
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r1, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	b _0814B4C2
_0814B48A:
	cmp r2, #0x05
	beq _0814B4C2
	cmp r2, #0x06
	beq _0814B4C2
	cmp r2, #0x07
	bne _0814B4A0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x01
	b _0814B4C0
_0814B4A0:
	cmp r0, #0x08
	beq _0814B4C2
	cmp r0, #0x09
	beq _0814B4C2
	cmp r0, #0x0A
	beq _0814B4C2
	cmp r0, #0x0B
	beq _0814B4C2
	cmp r0, #0x0C
	beq _0814B4C2
	cmp r0, #0x0D
	bne _0814B4C2
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r1, r0
	movs r0, #0x00
_0814B4C0:
	strh r0, [r1, #0x00]
_0814B4C2:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814B4C8
sub_814B4C8:
	push {r4, r5, r6, lr}
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	lsls r5, r2, #0x18
	lsrs r5, r5, #0x18
	adds r2, r5, #0x0
	bl sub_814B440
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_814AD24
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_814B038
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814B4F4
sub_814B4F4:
	push {r4, r5, lr}
	add sp, #-0x014
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	add r0, sp, #0x004
	movs r2, #0x24
	movs r3, #0x0A
	bl sub_8139CAC
	movs r0, #0x80
	lsls r0, r0, #0x02
	adds r4, r4, r0
	ldr r2, [r4, #0x00]
	movs r0, #0x30
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r3, #0x30
	bl sub_80FBB50
	adds r1, r0, #0x0
	lsls r0, r1, #0x18
	cmp r0, #0x00
	beq _0814B526
	movs r1, #0x01
_0814B526:
	adds r0, r1, #0x0
	add sp, #0x014
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start sub_814B530
sub_814B530:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	mov r8, r0
	adds r5, r1, #0x0
	ldr r6, _0814B5C4 @ =0x03001038
	ldr r1, _0814B5C8 @ =0x0819832C
	ldr r0, _0814B5CC @ =0x08198220
	subs r7, r1, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r1, #0xB5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r3, #0xB1
	lsls r3, r3, #0x02
	adds r1, r5, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	movs r1, #0x04
	bl _call_via_r2
	adds r4, r0, #0x0
	cmp r4, #0x00
	beq _0814B58A
	adds r0, r4, #0x0
	muls r0, r4
	ldr r1, [r6, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r7
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r3, #0x00
	ldsh r0, [r0, r3]
	muls r0, r4
	bl _call_via_r2
	ldr r1, [r5, #0x18]
	adds r1, r1, r0
	str r1, [r5, #0x18]
_0814B58A:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	adds r2, r5, r0
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bge _0814B5B8
	ldr r0, [r5, #0x18]
	cmp r0, #0x00
	bgt _0814B5B8
	movs r0, #0x00
	str r0, [r5, #0x18]
	mov r0, r8
	adds r1, r5, #0x0
	movs r2, #0x0C
	bl sub_814B4C8
_0814B5B8:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814B5C4: .4byte 0x03001038
_0814B5C8: .4byte 0x0819832C
_0814B5CC: .4byte 0x08198220
	thumb_func_start sub_814B5D0
sub_814B5D0:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814B5EC
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_814B4C8
_0814B5EC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814B5F4
sub_814B5F4:
	.byte 0x30, 0xB5, 0x04, 0x1C, 0x0D, 0x1C, 0x1D, 0x48, 0x2A, 0x18, 0x10, 0x78, 0x10, 0x21
	.byte 0x08, 0x43, 0x10, 0x70, 0x28, 0x1C, 0xEE, 0xF7, 0x4A, 0xFA, 0x19, 0x48, 0x2A, 0x18, 0x11, 0x78
	.byte 0x05, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70, 0xEE, 0x22, 0x52, 0x00, 0xA9, 0x18, 0xE8, 0x68
	.byte 0x08, 0x60, 0xF0, 0x20, 0x40, 0x00, 0x29, 0x18, 0x28, 0x69, 0x08, 0x60, 0x08, 0x32, 0xA9, 0x18
	.byte 0x68, 0x69, 0x08, 0x60, 0xF4, 0x20, 0x40, 0x00, 0x29, 0x18, 0xA8, 0x69, 0x08, 0x60, 0x20, 0x1C
	.byte 0x29, 0x1C, 0x00, 0x22, 0xFF, 0xF7, 0x3F, 0xFF, 0xCC, 0x22, 0x52, 0x00, 0xA9, 0x18, 0x09, 0x48
	.byte 0x08, 0x60, 0x4E, 0xF0, 0x6C, 0xFC, 0x01, 0x1C, 0x04, 0x20, 0x92, 0xF0, 0x8E, 0xF8, 0xE8, 0x22
	.byte 0x52, 0x00, 0xA9, 0x18, 0x08, 0x80, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x3E, 0x03
	.byte 0x00, 0x00, 0x0D, 0x02, 0x00, 0x00, 0x81, 0xB3, 0x13, 0x08
	thumb_func_start sub_814B67C
sub_814B67C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r0, r0, r1
	adds r0, #0x50
	ldrb r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, _0814B6C4 @ =0x0000020E
	adds r4, r4, r0
	ldrb r1, [r4, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r4, #0x00]
	ldr r0, _0814B6C8 @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, [r5, #0x04]
	str r0, [r5, #0x0C]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814B6C4: .4byte 0x0000020E
_0814B6C8: .4byte sub_813B1E8
	thumb_func_start sub_814B6CC
sub_814B6CC:
	push {r4, r5, lr}
	mov r12, r1
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	ldr r4, [r0, #0x00]
	movs r3, #0xB1
	lsls r3, r3, #0x02
	add r3, r12
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r3, #0xB5
	lsls r3, r3, #0x02
	add r3, r12
	movs r0, #0xF2
	lsls r0, r0, #0x01
	add r0, r12
	movs r1, #0xF4
	lsls r1, r1, #0x01
	add r1, r12
	ldr r0, [r0, #0x00]
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	adds r0, #0x44
	ldrh r1, [r0, #0x00]
	movs r0, #0xB7
	lsls r0, r0, #0x02
	add r0, r12
	strh r1, [r0, #0x00]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	add r1, r12
	movs r0, #0x01
	strh r0, [r1, #0x00]
	ldr r0, _0814B72C @ =0x0814A429
	str r0, [r2, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_0814B72C: .4byte sub_814A428
	thumb_func_start sub_814B730
sub_814B730:
	push {r4, r5, lr}
	mov r12, r1
	movs r0, #0xD8
	lsls r0, r0, #0x01
	add r0, r12
	ldr r4, [r0, #0x00]
	movs r3, #0xB1
	lsls r3, r3, #0x02
	add r3, r12
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r3, #0xB5
	lsls r3, r3, #0x02
	add r3, r12
	mov r1, r12
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	ldr r5, _0814B798 @ =0xFFFFD000
	adds r0, r0, r5
	str r0, [r3, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	add r0, r12
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	adds r0, #0x44
	ldrh r1, [r0, #0x00]
	movs r0, #0xB7
	lsls r0, r0, #0x02
	add r0, r12
	strh r1, [r0, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	add r3, r12
	ldrb r1, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r0, _0814B79C @ =0x0814B7A5
	str r0, [r2, #0x00]
	ldr r0, _0814B7A0 @ =0x0814A185
	str r0, [r2, #0x04]
	pop {r4, r5}
	pop {r0}
	bx r0
_0814B798: .4byte 0xFFFFD000
_0814B79C: .4byte sub_814B7A4
_0814B7A0: .4byte sub_814A184
	thumb_func_start sub_814B7A4
sub_814B7A4:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814B7CC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814B7CC:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x18]
	subs r2, r0, r1
	str r2, [r3, #0x18]
	ldr r0, [r3, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	bne _0814B7F8
	ldr r0, [r3, #0x14]
	adds r0, r0, r2
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _0814B7FC
_0814B7F8:
	ldr r0, [r4, #0x04]
	str r0, [r4, #0x00]
_0814B7FC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814B804
sub_814B804:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814B82E
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814B82E:
	adds r0, r3, #0x0
	bl sub_813B5B4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814B83E
	ldr r0, _0814B844 @ =0x0814A0A5
	str r0, [r4, #0x00]
_0814B83E:
	pop {r4}
	pop {r0}
	bx r0
_0814B844: .4byte sub_814A0A4
	thumb_func_start sub_814B848
sub_814B848:
	push {r4, r5, lr}
	ldr r3, _0814B864 @ =0x0000020E
	adds r5, r1, r3
	ldrb r3, [r5, #0x00]
	movs r4, #0x04
	orrs r3, r4
	strb r3, [r5, #0x00]
	ldr r3, _0814B868 @ =0x08149EF5
	str r3, [r2, #0x00]
	bl _call_via_r3
	pop {r4, r5}
	pop {r0}
	bx r0
_0814B864: .4byte 0x0000020E
_0814B868: .4byte sub_8149EF4
	thumb_func_start sub_814B86C
sub_814B86C:
	push {r4, r5, r6, lr}
	add sp, #-0x008
	adds r6, r1, #0x0
	adds r5, r2, #0x0
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xEE
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	movs r2, #0xF0
	lsls r2, r2, #0x01
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	movs r3, #0xF2
	lsls r3, r3, #0x01
	adds r0, r6, r3
	adds r3, #0x04
	adds r4, r6, r3
	ldr r3, [r0, #0x00]
	ldr r0, [r4, #0x00]
	adds r3, r3, r0
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r0, _0814B8C4 @ =0x0814BD09
	str r0, [r5, #0x00]
	add sp, #0x008
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0814B8C4: .4byte sub_814BD08
	thumb_func_start sub_814B8C8
sub_814B8C8:
	.byte 0x0B, 0x1C, 0x15, 0x48, 0x1A, 0x18, 0x11, 0x78, 0x11, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70
	.byte 0xEE, 0x20, 0x40, 0x00, 0x19, 0x18, 0xD8, 0x68, 0x08, 0x60, 0xF0, 0x20, 0x40, 0x00, 0x19, 0x18
	.byte 0x18, 0x69, 0x08, 0x60, 0xF2, 0x20, 0x40, 0x00, 0x19, 0x18, 0x58, 0x69, 0x08, 0x60, 0xF4, 0x20
	.byte 0x40, 0x00, 0x19, 0x18, 0x98, 0x69, 0x08, 0x60, 0xCC, 0x20, 0x40, 0x00, 0x19, 0x18, 0x07, 0x48
	.byte 0x08, 0x60, 0xD0, 0x20, 0x40, 0x00, 0x19, 0x18, 0x05, 0x48, 0x08, 0x60, 0xD2, 0x20, 0x40, 0x00
	.byte 0x19, 0x18, 0x00, 0x20, 0x08, 0x60, 0x70, 0x47, 0x3E, 0x03, 0x00, 0x00, 0x81, 0xB3, 0x13, 0x08
	.byte 0x6D, 0xB8, 0x14, 0x08
	thumb_func_start sub_814B92C
sub_814B92C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814B956
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814B956:
	adds r0, r4, #0x0
	bl sub_813B748
	adds r0, r4, #0x0
	bl sub_813B6A0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814B97C
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814B984 @ =0x0814BD91
	str r0, [r5, #0x00]
_0814B97C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814B984: .4byte sub_814BD90
	thumb_func_start sub_814B988
sub_814B988:
	push {r4, r5, lr}
	add sp, #-0x010
	adds r5, r0, #0x0
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814B9B4
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814B9B4:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x18]
	subs r2, r0, r1
	str r2, [r3, #0x18]
	ldr r0, [r3, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	beq _0814B9F0
	adds r0, r5, #0x0
	adds r1, r3, #0x0
	bl sub_8149AC8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814B9E8
	ldr r0, _0814B9E4 @ =0x0814998D
	b _0814BA02
	.byte 0x00, 0x00
_0814B9E4: .4byte sub_814998C
_0814B9E8:
	ldr r0, _0814B9EC @ =0x0814BA71
	b _0814BA02
_0814B9EC: .4byte sub_814BA70
_0814B9F0:
	ldr r0, [r3, #0x14]
	adds r0, r0, r2
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _0814BA04
	ldr r0, _0814BA0C @ =0x0814BDFD
_0814BA02:
	str r0, [r4, #0x00]
_0814BA04:
	add sp, #0x010
	pop {r4, r5}
	pop {r0}
	bx r0
_0814BA0C: .4byte 0x0814BDFD
	thumb_func_start sub_814BA10
sub_814BA10:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814BA4E
	adds r0, r1, #0x0
	adds r0, #0x20
	movs r2, #0x2A
	ldsh r1, [r1, r2]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bgt _0814BA4E
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814BA4E:
	adds r0, r4, #0x0
	bl sub_813B564
	adds r0, r4, #0x0
	bl sub_813B6A0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814BA64
	ldr r0, _0814BA6C @ =0x081498DD
	str r0, [r5, #0x00]
_0814BA64:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BA6C: .4byte sub_81498DC
	thumb_func_start sub_814BA70
sub_814BA70:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r0, r4, #0x0
	movs r1, #0x40
	bl sub_813A5C8
	movs r1, #0xD8
	lsls r1, r1, #0x07
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814BAC4 @ =0x0814BA11
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BAC4: .4byte sub_814BA10
	thumb_func_start sub_814BAC8
sub_814BAC8:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _0814BB18 @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_81387C8
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_8139030
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r2, #0x00]
	adds r0, #0x23
	movs r1, #0x00
	strb r1, [r0, #0x00]
	ldr r0, [r2, #0x00]
	adds r0, #0x20
	movs r1, #0x20
	strb r1, [r0, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0814BB1C @ =0x0814979D
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _0814BB20 @ =0x0814BA71
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_0814BB18: .4byte 0x0000033E
_0814BB1C: .4byte sub_814979C
_0814BB20: .4byte sub_814BA70
	thumb_func_start sub_814BB24
sub_814BB24:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814BB4E
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814BB4E:
	adds r0, r4, #0x0
	bl sub_813B748
	adds r0, r4, #0x0
	bl sub_813B6A0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814BB74
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814BB7C @ =0x0814BE1D
	str r0, [r5, #0x00]
_0814BB74:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BB7C: .4byte sub_814BE1C
	thumb_func_start sub_814BB80
sub_814BB80:
	push {r4, r5, lr}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814BBAC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814BBAC:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x18]
	subs r2, r0, r1
	str r2, [r3, #0x18]
	ldr r0, [r3, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	beq _0814BBFC
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _0814BBF4
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	bge _0814BBF4
	add r1, sp, #0x010
	adds r0, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814BBF4
	ldr r0, _0814BBF0 @ =0x08149661
	b _0814BC0E
	.byte 0x00, 0x00
_0814BBF0: .4byte sub_8149660
_0814BBF4:
	ldr r0, _0814BBF8 @ =0x0814BC69
	b _0814BC0E
_0814BBF8: .4byte sub_814BC68
_0814BBFC:
	ldr r0, [r3, #0x14]
	adds r0, r0, r2
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _0814BC10
	ldr r0, _0814BC18 @ =0x0814BE89
_0814BC0E:
	str r0, [r4, #0x00]
_0814BC10:
	add sp, #0x014
	pop {r4, r5}
	pop {r0}
	bx r0
_0814BC18: .4byte 0x0814BE89
	thumb_func_start sub_814BC1C
sub_814BC1C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814BC46
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814BC46:
	adds r0, r4, #0x0
	bl sub_813B564
	adds r0, r4, #0x0
	bl sub_813B6A0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814BC5C
	ldr r0, _0814BC64 @ =0x081494F5
	str r0, [r5, #0x00]
_0814BC5C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BC64: .4byte sub_81494F4
	thumb_func_start sub_814BC68
sub_814BC68:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r0, r4, #0x0
	movs r1, #0x40
	bl sub_813A5C8
	movs r1, #0xD8
	lsls r1, r1, #0x07
	adds r0, r4, #0x0
	movs r2, #0x00
	movs r3, #0x01
	bl sub_813B6DC
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814BCBC @ =0x0814BC1D
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BCBC: .4byte sub_814BC1C
	thumb_func_start sub_814BCC0
sub_814BCC0:
	push {r4, lr}
	adds r4, r1, #0x0
	ldr r0, _0814BCFC @ =0x0000033E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_8139AA0
	movs r0, #0xEA
	lsls r0, r0, #0x01
	adds r1, r4, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0814BD00 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r4, r4, r0
	ldr r0, _0814BD04 @ =0x08148E99
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BCFC: .4byte 0x0000033E
_0814BD00: .4byte sub_813B380
_0814BD04: .4byte sub_8148E98
	thumb_func_start sub_814BD08
sub_814BD08:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r6, r0, #0x0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	add r4, sp, #0x010
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814BD72
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r6
	ldr r4, [r0, #0x28]
	mov r0, sp
	adds r1, r5, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814BD7C @ =0x03001038
	ldr r0, _0814BD80 @ =0x0819832C
	ldr r1, _0814BD84 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x01
	bl _call_via_r2
	adds r3, r0, #0x0
	lsls r3, r3, #0x10
	movs r0, #0x80
	lsls r0, r0, #0x0E
	adds r2, r3, r0
	asrs r2, r2, #0x10
	ldr r0, _0814BD88 @ =0xFFE00000
	adds r3, r3, r0
	asrs r3, r3, #0x10
	mov r0, sp
	adds r1, r4, #0x0
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814BD72
	ldr r0, _0814BD8C @ =0x08149B81
	str r0, [r7, #0x00]
_0814BD72:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BD7C: .4byte 0x03001038
_0814BD80: .4byte 0x0819832C
_0814BD84: .4byte 0x08198220
_0814BD88: .4byte 0xFFE00000
_0814BD8C: .4byte sub_8149B80
	thumb_func_start sub_814BD90
sub_814BD90:
	push {r4, r5, lr}
	mov r12, r1
	movs r4, #0xB1
	lsls r4, r4, #0x02
	add r4, r12
	ldr r1, [r1, #0x14]
	mov r5, r12
	ldr r3, [r5, #0x18]
	adds r1, r1, r3
	str r1, [r4, #0x00]
	movs r3, #0xB5
	lsls r3, r3, #0x02
	add r3, r12
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	add r1, r12
	movs r0, #0xC0
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	add r3, r12
	ldrb r1, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r3, #0x00]
	movs r3, #0xEB
	lsls r3, r3, #0x01
	add r3, r12
	ldrb r1, [r3, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r0, _0814BDF8 @ =0x0814BEA9
	str r0, [r2, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_0814BDF8: .4byte sub_814BEA8
	.byte 0xEB, 0x20, 0x40, 0x00, 0x0B, 0x18, 0x19, 0x78, 0x02, 0x20, 0x40, 0x42, 0x08, 0x40, 0x02, 0x21
	.byte 0x08, 0x43, 0x18, 0x70, 0x01, 0x48, 0x10, 0x60, 0x70, 0x47, 0x00, 0x00, 0x29, 0xBF, 0x14, 0x08
	thumb_func_start sub_814BE1C
sub_814BE1C:
	push {r4, r5, lr}
	mov r12, r1
	movs r4, #0xB1
	lsls r4, r4, #0x02
	add r4, r12
	ldr r1, [r1, #0x14]
	mov r5, r12
	ldr r3, [r5, #0x18]
	adds r1, r1, r3
	str r1, [r4, #0x00]
	movs r3, #0xB5
	lsls r3, r3, #0x02
	add r3, r12
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x00]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	add r1, r12
	movs r0, #0xC0
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	add r3, r12
	ldrb r1, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r3, #0x00]
	movs r3, #0xEB
	lsls r3, r3, #0x01
	add r3, r12
	ldrb r1, [r3, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r0, _0814BE84 @ =0x0814BFCD
	str r0, [r2, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_0814BE84: .4byte sub_814BFCC
	.byte 0xEB, 0x20, 0x40, 0x00, 0x0B, 0x18, 0x19, 0x78, 0x02, 0x20, 0x40, 0x42, 0x08, 0x40, 0x02, 0x21
	.byte 0x08, 0x43, 0x18, 0x70, 0x01, 0x48, 0x10, 0x60, 0x70, 0x47, 0x00, 0x00, 0xA5, 0x95, 0x14, 0x08
	thumb_func_start sub_814BEA8
sub_814BEA8:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814BED0
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814BED0:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x18]
	subs r2, r0, r1
	str r2, [r3, #0x18]
	ldr r0, [r3, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	bne _0814BEFC
	ldr r0, [r3, #0x14]
	adds r0, r0, r2
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _0814BF1C
_0814BEFC:
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _0814BF18
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	bge _0814BF18
	ldr r0, _0814BF14 @ =0x0814998D
	b _0814BF1A
_0814BF14: .4byte sub_814998C
_0814BF18:
	ldr r0, _0814BF24 @ =0x0814BA71
_0814BF1A:
	str r0, [r4, #0x00]
_0814BF1C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814BF24: .4byte sub_814BA70
	thumb_func_start sub_814BF28
sub_814BF28:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x18]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	beq _0814BF64
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_8149AC8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814BFBC
	ldr r0, _0814BF60 @ =0x0814998D
	b _0814BFBE
_0814BF60: .4byte sub_814998C
_0814BF64:
	adds r0, r5, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814BF84
	movs r0, #0xEC
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	b _0814BFC0
_0814BF84:
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r1, [r0, #0x28]
	ldr r2, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r2, r2, r0
	ldr r0, [r1, #0x14]
	ldr r1, [r1, #0x18]
	adds r0, r0, r1
	movs r1, #0xB4
	lsls r1, r1, #0x06
	adds r0, r0, r1
	cmp r2, r0
	bgt _0814BFC0
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_8149AC8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814BFBC
	ldr r0, _0814BFB8 @ =0x0814998D
	b _0814BFBE
	.byte 0x00, 0x00
_0814BFB8: .4byte sub_814998C
_0814BFBC:
	ldr r0, _0814BFC8 @ =0x0814BA71
_0814BFBE:
	str r0, [r6, #0x00]
_0814BFC0:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0814BFC8: .4byte sub_814BA70
	thumb_func_start sub_814BFCC
sub_814BFCC:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814BFF4
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814BFF4:
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x18]
	subs r2, r0, r1
	str r2, [r3, #0x18]
	ldr r0, [r3, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	bne _0814C020
	ldr r0, [r3, #0x14]
	adds r0, r0, r2
	movs r2, #0xB5
	lsls r2, r2, #0x02
	adds r1, r3, r2
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bgt _0814C040
_0814C020:
	movs r1, #0xEC
	lsls r1, r1, #0x01
	adds r0, r3, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x1F
	cmp r0, #0x00
	beq _0814C03C
	lsls r0, r1, #0x1E
	cmp r0, #0x00
	bge _0814C03C
	ldr r0, _0814C038 @ =0x08149661
	b _0814C03E
_0814C038: .4byte sub_8149660
_0814C03C:
	ldr r0, _0814C048 @ =0x0814BC69
_0814C03E:
	str r0, [r4, #0x00]
_0814C040:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C048: .4byte sub_814BC68
	thumb_func_start sub_814C04C
sub_814C04C:
	push {r4, lr}
	add sp, #-0x008
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r1, r0, r2
	ldr r4, [r1, #0x00]
	ldr r1, [r0, #0x0C]
	ldr r2, [r0, #0x10]
	ldr r3, [r0, #0x14]
	movs r0, #0x00
	str r0, [sp, #0x000]
	str r0, [sp, #0x004]
	adds r0, r4, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r0, _0814C0BC @ =0x0000020E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r3, #0x05
	negs r3, r3
	adds r0, r3, #0x0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814C0C0 @ =0x0000020D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	ands r0, r3
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	subs r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r2, #0x00]
	ldr r1, _0814C0C4 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r2, _0814C0C8 @ =0x0000020F
	adds r4, r4, r2
	ldrb r0, [r4, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r4, #0x00]
	add sp, #0x008
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C0BC: .4byte 0x0000020E
_0814C0C0: .4byte 0x0000020D
_0814C0C4: .4byte 0xFFFC7FFF
_0814C0C8: .4byte 0x0000020F
	thumb_func_start sub_814C0CC
sub_814C0CC:
	push {r4, r5, r6, r7, lr}
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r4, [r0, #0x30]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r5
	movs r1, #0x00
	ldsh r2, [r0, r1]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_813A5C8
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _0814C18C @ =0x083A05EC
	ldr r3, _0814C190 @ =0x00000216
	adds r0, r6, r3
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0814C194 @ =0x00000242
	adds r3, r6, r1
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0814C198
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814C19A
	.byte 0x00, 0x00
_0814C18C: .4byte 0x083A05EC
_0814C190: .4byte 0x00000216
_0814C194: .4byte 0x00000242
_0814C198:
	movs r0, #0xFF
_0814C19A:
	strb r0, [r6, #0x02]
	ldr r0, _0814C1A8 @ =0x0814C1AD
	str r0, [r7, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C1A8: .4byte sub_814C1AC
	thumb_func_start sub_814C1AC
sub_814C1AC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	movs r0, #0xD8
	lsls r0, r0, #0x01
	adds r6, r5, r0
	add r4, sp, #0x014
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814C254
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r2, [r0, #0x28]
	ldr r3, [r6, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x28
	add r1, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x29
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x04]
	adds r0, r3, #0x0
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x08]
	adds r0, r3, #0x0
	adds r0, #0x2B
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x02]
	adds r0, r3, #0x0
	adds r0, #0x2C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x06]
	adds r0, r3, #0x0
	adds r0, #0x2D
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x0A]
	adds r0, r1, #0x0
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814C254
	ldr r0, _0814C250 @ =0x0814C5C5
	b _0814C282
	.byte 0x00, 0x00
_0814C250: .4byte sub_814C5C4
_0814C254:
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814C286
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _0814C280
	ldr r0, _0814C27C @ =0x0814C299
	b _0814C282
	.byte 0x00, 0x00
_0814C27C: .4byte sub_814C298
_0814C280:
	ldr r0, _0814C294 @ =0x0814C0CD
_0814C282:
	mov r1, r8
	str r0, [r1, #0x00]
_0814C286:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C294: .4byte sub_814C0CC
	thumb_func_start sub_814C298
sub_814C298:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r4, r0, #0x0
	mov r8, r1
	str r2, [sp, #0x008]
	movs r0, #0x58
	add r0, r8
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	add r1, r8
	mov r10, r1
	add r5, sp, #0x004
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814C2D6
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814C2DA
_0814C2D6:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
_0814C2DA:
	strb r0, [r5, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r5, [r0, #0x28]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	add r0, r9
	ldrb r1, [r0, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	beq _0814C32C
	bl sub_8199F30
	adds r1, r0, #0x0
	ldr r0, _0814C318 @ =0x00002710
	bl sub_81DD77C
	movs r1, #0x01
	ands r1, r0
	cmp r1, #0x00
	beq _0814C31C
	mov r3, r8
	ldr r7, [r3, #0x0C]
	ldr r6, [r5, #0x10]
	adds r1, r7, #0x0
	ldr r0, [r3, #0x10]
	b _0814C326
	.byte 0x00, 0x00
_0814C318: .4byte 0x00002710
_0814C31C:
	ldr r7, [r5, #0x0C]
	mov r0, r8
	ldr r6, [r0, #0x10]
	ldr r1, [r0, #0x0C]
	adds r0, r6, #0x0
_0814C326:
	subs r7, r7, r1
	subs r6, r6, r0
	b _0814C380
_0814C32C:
	ldr r6, [r5, #0x0C]
	mov r1, r8
	ldr r0, [r1, #0x0C]
	subs r4, r6, r0
	adds r1, r0, #0x0
	cmp r4, #0x00
	bge _0814C33C
	negs r4, r4
_0814C33C:
	ldr r2, [r5, #0x10]
	mov r3, r8
	ldr r0, [r3, #0x10]
	subs r3, r2, r0
	cmp r3, #0x00
	bge _0814C34A
	negs r3, r3
_0814C34A:
	cmp r4, r3
	blt _0814C354
	adds r7, r6, #0x0
	adds r6, r0, #0x0
	b _0814C358
_0814C354:
	adds r7, r1, #0x0
	adds r6, r2, #0x0
_0814C358:
	ldr r5, _0814C444 @ =0x03001038
	ldr r4, _0814C448 @ =0x0819832C
	ldr r0, _0814C44C @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	subs r0, r7, r1
	movs r1, #0x02
	bl _call_via_r2
	adds r7, r0, #0x0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	mov r1, r8
	ldr r0, [r1, #0x10]
	subs r0, r6, r0
	movs r1, #0x02
	bl _call_via_r2
	adds r6, r0, #0x0
_0814C380:
	movs r2, #0xBF
	lsls r2, r2, #0x01
	add r2, r9
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	movs r1, #0x09
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r1, #0xAC
	lsls r1, r1, #0x01
	add r1, r9
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r3, [r0, #0x22]
	mov r1, sp
	movs r0, #0x01
	strb r0, [r1, #0x00]
	mov r0, r8
	adds r1, r7, #0x0
	adds r2, r6, #0x0
	bl sub_813A284
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xA5
	lsls r1, r1, #0x02
	add r1, r8
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, _0814C450 @ =0x083A05EC
	ldr r0, _0814C454 @ =0x00000216
	add r0, r8
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	mov r0, r8
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	mov r0, r8
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r8
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r3, _0814C458 @ =0x00000242
	add r3, r8
	movs r2, #0x91
	lsls r2, r2, #0x02
	add r2, r8
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0814C45C
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814C45E
_0814C444: .4byte 0x03001038
_0814C448: .4byte 0x0819832C
_0814C44C: .4byte 0x08198220
_0814C450: .4byte 0x083A05EC
_0814C454: .4byte 0x00000216
_0814C458: .4byte 0x00000242
_0814C45C:
	movs r0, #0xFF
_0814C45E:
	mov r1, r8
	strb r0, [r1, #0x02]
	ldr r0, _0814C478 @ =0x0814C47D
	ldr r2, [sp, #0x008]
	str r0, [r2, #0x00]
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814C478: .4byte sub_814C47C
	thumb_func_start sub_814C47C
sub_814C47C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	mov r8, r0
	adds r5, r1, #0x0
	adds r7, r2, #0x0
	adds r6, r5, #0x0
	adds r6, #0x58
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814C538
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	add r0, r8
	ldr r2, [r0, #0x28]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r5, r1
	ldr r3, [r0, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x28
	add r1, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	adds r0, r3, #0x0
	adds r0, #0x29
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x04]
	adds r0, r3, #0x0
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x08]
	adds r0, r3, #0x0
	adds r0, #0x2B
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x02]
	adds r0, r3, #0x0
	adds r0, #0x2C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x06]
	adds r0, r3, #0x0
	adds r0, #0x2D
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	lsls r0, r0, #0x04
	strh r0, [r1, #0x0A]
	adds r0, r1, #0x0
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r1, #0x0A
	ldsh r0, [r0, r1]
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	bl sub_80FBC14
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814C538
	ldr r0, _0814C530 @ =0x0000020D
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814C534 @ =0x0814C5C5
	b _0814C5B2
	.byte 0x00, 0x00
_0814C530: .4byte 0x0000020D
_0814C534: .4byte sub_814C5C4
_0814C538:
	adds r3, r5, #0x0
	adds r3, #0x4D
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1C
	movs r1, #0x0A
	ands r0, r1
	cmp r0, #0x00
	beq _0814C558
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r6, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814C558:
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1C
	movs r1, #0x05
	ands r0, r1
	cmp r0, #0x00
	beq _0814C574
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814C574:
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x00
	bne _0814C5B0
	adds r0, r5, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814C5B4
	mov r0, r8
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	beq _0814C5B0
	ldr r0, _0814C5AC @ =0x0814C299
	b _0814C5B2
	.byte 0x00, 0x00
_0814C5AC: .4byte sub_814C298
_0814C5B0:
	ldr r0, _0814C5C0 @ =0x0814C0CD
_0814C5B2:
	str r0, [r7, #0x00]
_0814C5B4:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814C5C0: .4byte sub_814C0CC
	thumb_func_start sub_814C5C4
sub_814C5C4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	adds r7, r5, #0x0
	adds r7, #0x58
	mov r6, sp
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814C5F2
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814C5F6
_0814C5F2:
	mov r0, sp
	ldrb r0, [r0, #0x00]
_0814C5F6:
	strb r0, [r6, #0x00]
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	adds r0, r5, #0x0
	movs r1, #0x28
	bl sub_804790C__11FieldObjectSc
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r3, r2, #0x0
	cmp r2, #0x00
	bge _0814C61E
	negs r3, r2
_0814C61E:
	adds r0, r1, #0x0
	cmp r1, #0x00
	bge _0814C626
	negs r0, r1
_0814C626:
	cmp r3, r0
	ble _0814C646
	movs r3, #0x02
	cmp r2, #0x00
	bge _0814C632
	movs r3, #0x06
_0814C632:
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r2, [r0, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	orrs r1, r3
	strb r1, [r0, #0x00]
	adds r3, r0, #0x0
	b _0814C65E
_0814C646:
	mvns r1, r1
	asrs r1, r1, #0x1F
	movs r0, #0x04
	adds r2, r5, #0x0
	adds r2, #0x24
	ands r1, r0
	ldrb r3, [r2, #0x00]
	subs r0, #0x0C
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r3, r2, #0x0
_0814C65E:
	ldr r2, _0814C6BC @ =0x03001038
	ldr r0, _0814C6C0 @ =0x0819832C
	ldr r1, _0814C6C4 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldrb r0, [r3, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r1, #0x04
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814C6C8
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814C6CA
	.byte 0x00, 0x00
_0814C6BC: .4byte 0x03001038
_0814C6C0: .4byte 0x0819832C
_0814C6C4: .4byte 0x08198220
_0814C6C8:
	movs r0, #0xFF
_0814C6CA:
	strb r0, [r5, #0x02]
	movs r0, #0xBD
	lsls r0, r0, #0x01
	adds r1, r7, r0
	movs r0, #0x06
	strh r0, [r1, #0x00]
	movs r0, #0xBE
	lsls r0, r0, #0x01
	adds r1, r7, r0
	movs r0, #0x04
	strh r0, [r1, #0x00]
	ldr r0, _0814C6F4 @ =0x0814C6F9
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C6F4: .4byte sub_814C6F8
	thumb_func_start sub_814C6F8
sub_814C6F8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r6, r1, #0x0
	mov r8, r2
	adds r5, r6, #0x0
	adds r5, #0x58
	add r7, sp, #0x004
	adds r1, r7, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814C726
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814C72A
_0814C726:
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
_0814C72A:
	strb r0, [r7, #0x00]
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r3, [r0, #0x28]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldrh r0, [r0, #0x00]
	cmp r0, #0x0C
	beq _0814C7AA
	ldr r1, [r3, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r2, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r6, #0x10]
	subs r0, r1, r0
	adds r3, r2, #0x0
	cmp r2, #0x00
	bge _0814C756
	negs r3, r2
_0814C756:
	adds r1, r0, #0x0
	cmp r0, #0x00
	bge _0814C75E
	negs r1, r0
_0814C75E:
	cmp r3, r1
	ble _0814C77C
	movs r3, #0x02
	cmp r2, #0x00
	bge _0814C76A
	movs r3, #0x06
_0814C76A:
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r2, [r0, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	orrs r1, r3
	strb r1, [r0, #0x00]
	b _0814C794
_0814C77C:
	mvns r1, r0
	asrs r1, r1, #0x1F
	movs r0, #0x04
	adds r2, r6, #0x0
	adds r2, #0x24
	ands r1, r0
	ldrb r3, [r2, #0x00]
	subs r0, #0x0C
	ands r0, r3
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r2, #0x0
_0814C794:
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1D
	adds r3, r6, #0x0
	adds r3, #0x4C
	lsrs r1, r1, #0x1D
	ldrb r2, [r3, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
_0814C7AA:
	movs r3, #0xBE
	lsls r3, r3, #0x01
	adds r0, r5, r3
	ldrh r0, [r0, #0x00]
	cmp r0, #0x04
	bne _0814C894
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r6, r4
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _0814C894
	adds r0, r1, #0x0
	adds r0, #0x20
	movs r2, #0x2A
	ldsh r1, [r1, r2]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bgt _0814C894
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r3, #0xAC
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldr r2, [r1, #0x00]
	adds r1, r2, #0x0
	adds r1, #0x34
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	cmp r0, r1
	bcs _0814C814
	adds r0, r2, #0x0
	adds r0, #0x37
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r4, #0xBD
	lsls r4, r4, #0x01
	adds r0, r5, r4
	strh r1, [r0, #0x00]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r5, r2
	b _0814C82A
_0814C814:
	adds r0, r2, #0x0
	adds r0, #0x36
	movs r1, #0x00
	ldsb r1, [r0, r1]
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r0, r5, r3
	strh r1, [r0, #0x00]
	movs r4, #0xBC
	lsls r4, r4, #0x01
	adds r0, r5, r4
_0814C82A:
	strh r1, [r0, #0x00]
	ldr r2, _0814C888 @ =0x03001038
	ldr r0, _0814C88C @ =0x0819832C
	ldr r1, _0814C890 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r1, #0x08
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r2, [r1, #0x00]
	movs r3, #0xAC
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x2E
	ldrb r0, [r0, #0x00]
	adds r2, #0x20
	strb r0, [r2, #0x00]
	movs r4, #0xBE
	lsls r4, r4, #0x01
	adds r1, r5, r4
	movs r0, #0x08
	strh r0, [r1, #0x00]
	b _0814C9D6
	.byte 0x00, 0x00
_0814C888: .4byte 0x03001038
_0814C88C: .4byte 0x0819832C
_0814C890: .4byte 0x08198220
_0814C894:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldr r0, [r2, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814C93C
	movs r1, #0xBE
	lsls r1, r1, #0x01
	adds r7, r5, r1
	ldrh r0, [r7, #0x00]
	cmp r0, #0x08
	bne _0814C93C
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r1, r5, r3
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	cmp r3, #0x00
	beq _0814C8C8
	b _0814C9D6
_0814C8C8:
	movs r4, #0xBC
	lsls r4, r4, #0x01
	adds r0, r5, r4
	ldrh r1, [r0, #0x00]
	subs r4, #0x20
	adds r0, r5, r4
	ldr r0, [r0, #0x00]
	adds r0, #0x37
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bne _0814C902
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r4, #0x0C
	strb r4, [r0, #0x00]
	ldr r0, [r2, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r3, [sp, #0x000]
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	strh r4, [r7, #0x00]
	b _0814C9D6
_0814C902:
	ldr r2, _0814C930 @ =0x03001038
	ldr r0, _0814C934 @ =0x0819832C
	ldr r1, _0814C938 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r1, #0x0C
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x0C
	strh r0, [r7, #0x00]
	b _0814C9D6
_0814C930: .4byte 0x03001038
_0814C934: .4byte 0x0819832C
_0814C938: .4byte 0x08198220
_0814C93C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r2, [r0, #0x00]
	adds r0, r2, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0C
	beq _0814C9A0
	movs r3, #0xBE
	lsls r3, r3, #0x01
	adds r0, r5, r3
	ldrh r0, [r0, #0x00]
	cmp r0, #0x0C
	bne _0814C990
	adds r0, r2, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bne _0814C990
	adds r0, r2, #0x0
	adds r0, #0x20
	movs r4, #0x2A
	ldsh r1, [r2, r4]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bgt _0814C990
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0814C98C @ =0x0814C9E9
	mov r1, r8
	str r0, [r1, #0x00]
	b _0814C9D6
_0814C98C: .4byte sub_814C9E8
_0814C990:
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r0, [r0, #0x00]
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	cmp r0, #0x0C
	bne _0814C9D6
_0814C9A0:
	movs r3, #0xBE
	lsls r3, r3, #0x01
	adds r0, r5, r3
	ldrh r0, [r0, #0x00]
	cmp r0, #0x0C
	bne _0814C9D6
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r6, r4
	ldr r1, [r0, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x02
	bne _0814C9D6
	adds r0, r1, #0x0
	adds r0, #0x20
	movs r2, #0x2A
	ldsh r1, [r1, r2]
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r1, r0
	bgt _0814C9D6
	ldr r0, _0814C9E4 @ =0x0814CC85
	mov r3, r8
	str r0, [r3, #0x00]
_0814C9D6:
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814C9E4: .4byte sub_814CC84
	thumb_func_start sub_814C9E8
sub_814C9E8:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r7, r1, #0x0
	mov r8, r2
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r6, [r0, #0x00]
	ldr r2, _0814CA54 @ =0x083A05EC
	ldr r1, _0814CA58 @ =0x00000216
	adds r0, r7, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r7, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r4, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r3, [r0, #0x30]
	ldr r0, _0814CA5C @ =0x0000020D
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	cmp r4, #0x01
	beq _0814CA78
	cmp r4, #0x01
	bgt _0814CA60
	cmp r4, #0x00
	beq _0814CA6A
	b _0814CB78
	.byte 0x00, 0x00
_0814CA54: .4byte 0x083A05EC
_0814CA58: .4byte 0x00000216
_0814CA5C: .4byte 0x0000020D
_0814CA60:
	cmp r4, #0x02
	beq _0814CA90
	cmp r4, #0x03
	beq _0814CAA8
	b _0814CB78
_0814CA6A:
	ldr r1, _0814CA74 @ =0x00000242
	adds r0, r6, r1
	strh r4, [r0, #0x00]
	negs r1, r3
	b _0814CA80
_0814CA74: .4byte 0x00000242
_0814CA78:
	ldr r1, _0814CA8C @ =0x00000242
	adds r0, r6, r1
	movs r1, #0x00
	strh r3, [r0, #0x00]
_0814CA80:
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	b _0814CABA
	.byte 0x00, 0x00
_0814CA8C: .4byte 0x00000242
_0814CA90:
	ldr r1, _0814CAA4 @ =0x00000242
	adds r0, r6, r1
	movs r1, #0x00
	strh r1, [r0, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r6, r2
	strh r3, [r0, #0x00]
	b _0814CABA
	.byte 0x00, 0x00
_0814CAA4: .4byte 0x00000242
_0814CAA8:
	negs r1, r3
	ldr r2, _0814CADC @ =0x00000242
	adds r0, r6, r2
	movs r2, #0x00
	strh r1, [r0, #0x00]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r6, r1
	strh r2, [r0, #0x00]
_0814CABA:
	adds r0, r6, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	ldr r1, [r7, #0x0C]
	ldr r2, [r7, #0x10]
	cmp r4, #0x01
	beq _0814CAF4
	cmp r4, #0x01
	bgt _0814CAE0
	cmp r4, #0x00
	beq _0814CAEA
	b _0814CB06
_0814CADC: .4byte 0x00000242
_0814CAE0:
	cmp r4, #0x02
	beq _0814CAFA
	cmp r4, #0x03
	beq _0814CB02
	b _0814CB06
_0814CAEA:
	ldr r0, _0814CAF0 @ =0xFFFFFF00
	adds r2, r2, r0
	b _0814CB06
_0814CAF0: .4byte 0xFFFFFF00
_0814CAF4:
	movs r0, #0xA8
	lsls r0, r0, #0x05
	b _0814CB04
_0814CAFA:
	movs r0, #0x80
	lsls r0, r0, #0x04
	adds r2, r2, r0
	b _0814CB06
_0814CB02:
	ldr r0, _0814CB84 @ =0xFFFFEB00
_0814CB04:
	adds r1, r1, r0
_0814CB06:
	ldr r3, [r7, #0x14]
	movs r0, #0xC0
	lsls r0, r0, #0x03
	adds r3, r3, r0
	ldr r0, [r7, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r5, #0x00
	str r5, [sp, #0x004]
	adds r0, r6, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r6, r1
	movs r1, #0x80
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	ldr r2, _0814CB88 @ =0x00000272
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	adds r2, #0x08
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	adds r2, #0x08
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r6, r4
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r5, [sp, #0x000]
	movs r1, #0x0D
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	adds r4, r7, r4
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r0, _0814CB8C @ =0x0814CB91
	mov r1, r8
	str r0, [r1, #0x00]
_0814CB78:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814CB84: .4byte 0xFFFFEB00
_0814CB88: .4byte 0x00000272
_0814CB8C: .4byte sub_814CB90
	thumb_func_start sub_814CB90
sub_814CB90:
	push {r4, r5, r6, lr}
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r4, [r0, #0x00]
	ldr r2, _0814CC64 @ =0x03001038
	ldr r0, _0814CC68 @ =0x0819832C
	ldr r1, _0814CC6C @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r1, _0814CC70 @ =0x00000282
	adds r0, r5, r1
	ldrb r0, [r0, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814CBD8
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814CBD8:
	ldr r1, _0814CC74 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r4, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldr r1, _0814CC78 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0814CC3C
	movs r2, #0xCE
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r4, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814CC3C
	ldr r0, [r4, #0x24]
	movs r1, #0xC0
	lsls r1, r1, #0x09
	ands r0, r1
	cmp r0, #0x00
	bne _0814CC3C
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldr r1, _0814CC7C @ =0x02000001
	ands r0, r1
	cmp r0, r1
	beq _0814CC5C
_0814CC3C:
	ldr r0, _0814CC80 @ =0x0000020D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, [r6, #0x04]
	str r0, [r6, #0x00]
_0814CC5C:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814CC64: .4byte 0x03001038
_0814CC68: .4byte 0x0819832C
_0814CC6C: .4byte 0x08198220
_0814CC70: .4byte 0x00000282
_0814CC74: .4byte 0x00000242
_0814CC78: .4byte 0x00000216
_0814CC7C: .4byte 0x02000001
_0814CC80: .4byte 0x0000020D
	thumb_func_start sub_814CC84
sub_814CC84:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r6, r1, #0x0
	mov r8, r2
	adds r7, r6, #0x0
	adds r7, #0x58
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r5, [r0, #0x00]
	ldr r0, _0814CCD4 @ =0x0000020D
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x11]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0814CCDC
	ldr r0, [r6, #0x0C]
	ldr r2, _0814CCD8 @ =0xFFFFFD00
	b _0814CCE2
	.byte 0x00, 0x00
_0814CCD4: .4byte 0x0000020D
_0814CCD8: .4byte 0xFFFFFD00
_0814CCDC:
	ldr r0, [r6, #0x0C]
	movs r2, #0xC0
	lsls r2, r2, #0x02
_0814CCE2:
	adds r1, r0, r2
	ldr r2, [r6, #0x10]
	ldr r3, [r6, #0x14]
	movs r0, #0xC8
	lsls r0, r0, #0x05
	adds r3, r3, r0
	ldr r0, [r6, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r4, #0x00
	str r4, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r1, #0x80
	lsls r1, r1, #0x05
	strh r1, [r0, #0x00]
	ldr r2, _0814CD9C @ =0x00000272
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	ldr r1, _0814CDA0 @ =0x0000027A
	adds r0, r5, r1
	movs r1, #0xA0
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r2, #0x02
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	movs r1, #0x9F
	lsls r1, r1, #0x02
	adds r0, r5, r1
	movs r1, #0x80
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r2, #0x02
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r1, [r0, #0x38]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	subs r2, #0x48
	adds r0, r6, r2
	ldr r3, [r0, #0x00]
	ldrb r1, [r3, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x12]
	adds r2, r5, r2
	ldr r0, [r2, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r4, [sp, #0x000]
	movs r1, #0x0E
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, _0814CDA4 @ =0x0000020E
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814CDA8 @ =0x0814CDAD
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814CD9C: .4byte 0x00000272
_0814CDA0: .4byte 0x0000027A
_0814CDA4: .4byte 0x0000020E
_0814CDA8: .4byte sub_814CDAC
	thumb_func_start sub_814CDAC
sub_814CDAC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	mov r8, r2
	adds r7, r6, #0x0
	adds r7, #0x58
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	mov r12, r0
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r4, [r0, #0x00]
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r1, #0x81
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x14]
	ldr r2, [r0, #0x18]
	adds r1, r1, r2
	adds r5, r0, #0x0
	cmp r3, r1
	blt _0814CDEA
	adds r5, r4, #0x0
_0814CDEA:
	movs r0, #0xB7
	lsls r0, r0, #0x02
	add r0, r12
	movs r2, #0x00
	ldsh r1, [r0, r2]
	mov r3, r12
	ldr r0, [r3, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x18]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	adds r2, r1, #0x0
	adds r2, #0x23
	ldrb r0, [r2, #0x00]
	cmp r0, #0x04
	bls _0814CE34
	movs r3, #0x2A
	ldsh r0, [r1, r3]
	adds r1, #0x20
	ldrb r1, [r1, #0x00]
	lsls r1, r1, #0x18
	asrs r1, r1, #0x18
	subs r0, r0, r1
	cmp r0, #0x00
	bgt _0814CE34
	movs r0, #0x06
	strb r0, [r2, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
_0814CE34:
	ldr r0, _0814CED8 @ =0x00000216
	add r0, r12
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0814CE88
	mov r0, r12
	adds r0, #0x25
	ldrb r1, [r0, #0x00]
	movs r0, #0x78
	ands r0, r1
	cmp r0, #0x00
	bne _0814CE88
	movs r0, #0x83
	lsls r0, r0, #0x02
	add r0, r12
	ldr r0, [r0, #0x00]
	ldr r1, _0814CEDC @ =0x02000001
	ands r0, r1
	cmp r0, r1
	bne _0814CE88
	mov r1, r12
	ldr r2, [r1, #0x14]
	ldr r0, [r1, #0x18]
	adds r2, r2, r0
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	movs r3, #0xF0
	lsls r3, r3, #0x08
	adds r0, r0, r3
	cmp r2, r0
	bge _0814CE88
	mov r0, r12
	adds r0, #0x52
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	blt _0814CE88
	cmp r0, #0x9F
	ble _0814CECC
_0814CE88:
	mov r0, r12
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r2, #0xAC
	lsls r2, r2, #0x01
	adds r1, r7, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x3C
	ldrb r0, [r0, #0x00]
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r1, r7, r3
	strh r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814CEE0 @ =0x0813B1E9
	mov r1, r8
	str r0, [r1, #0x00]
	ldr r0, _0814CEE4 @ =0x0814CEE9
	str r0, [r1, #0x0C]
_0814CECC:
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814CED8: .4byte 0x00000216
_0814CEDC: .4byte 0x02000001
_0814CEE0: .4byte sub_813B1E8
_0814CEE4: .4byte sub_814CEE8
	thumb_func_start sub_814CEE8
sub_814CEE8:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	str r2, [sp, #0x018]
	movs r0, #0x58
	adds r0, r0, r5
	mov r10, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r6, [r0, #0x00]
	adds r0, r4, #0x0
	add r1, sp, #0x008
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814CFEC
	add r0, sp, #0x008
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	ldr r2, _0814CFA8 @ =0x00000242
	adds r2, r2, r4
	mov r9, r2
	movs r0, #0x00
	ldsh r1, [r2, r0]
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x03
	ldr r1, [r4, #0x0C]
	adds r1, r1, r0
	cmp r1, #0x00
	bge _0814CF3C
	ldr r2, _0814CFAC @ =0x00000FFF
	adds r1, r1, r2
_0814CF3C:
	asrs r7, r1, #0x0C
	movs r0, #0x91
	lsls r0, r0, #0x02
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
	cmp r0, #0x00
	bge _0814CF5C
	ldr r2, _0814CFAC @ =0x00000FFF
	adds r0, r0, r2
_0814CF5C:
	asrs r2, r0, #0x0C
	add r3, sp, #0x00C
	add r0, sp, #0x010
	str r0, [sp, #0x000]
	add r0, sp, #0x014
	str r0, [sp, #0x004]
	adds r0, r5, #0x0
	adds r1, r7, #0x0
	bl sub_80457E8__11FieldObjectiiPiN23
	ldr r0, [sp, #0x00C]
	ldr r1, _0814CFB0 @ =0x7FFFFFFF
	cmp r0, r1
	beq _0814CF84
	ldr r0, [sp, #0x010]
	cmp r0, r1
	beq _0814CFB4
	ldr r0, [sp, #0x014]
	cmp r0, r1
	bne _0814CFB4
_0814CF84:
	mov r1, r9
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	ldr r0, [r4, #0x0C]
	subs r0, r0, r1
	str r0, [r6, #0x0C]
	mov r1, r8
	movs r2, #0x00
	ldsh r0, [r1, r2]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	ldr r0, [r4, #0x10]
	subs r0, r0, r1
	b _0814CFDC
_0814CFA8: .4byte 0x00000242
_0814CFAC: .4byte 0x00000FFF
_0814CFB0: .4byte 0x7FFFFFFF
_0814CFB4:
	ldr r1, _0814CFE8 @ =0x00000242
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	ldr r0, [r4, #0x0C]
	adds r0, r0, r1
	str r0, [r6, #0x0C]
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	lsls r1, r0, #0x01
	adds r1, r1, r0
	lsls r1, r1, #0x03
	ldr r0, [r4, #0x10]
	adds r0, r0, r1
_0814CFDC:
	str r0, [r6, #0x10]
	ldr r0, [r4, #0x14]
	str r0, [r6, #0x14]
	movs r0, #0xF0
	lsls r0, r0, #0x08
	b _0814D006
_0814CFE8: .4byte 0x00000242
_0814CFEC:
	ldr r0, [r5, #0x0C]
	movs r1, #0x80
	lsls r1, r1, #0x06
	adds r0, r0, r1
	str r0, [r6, #0x0C]
	ldr r0, [r5, #0x10]
	str r0, [r6, #0x10]
	ldr r0, [r5, #0x14]
	str r0, [r6, #0x14]
	ldr r0, [r5, #0x18]
	movs r2, #0xF0
	lsls r2, r2, #0x08
	adds r0, r0, r2
_0814D006:
	str r0, [r6, #0x18]
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r2, r6, r1
	movs r4, #0xAC
	lsls r4, r4, #0x01
	add r4, r10
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x3E]
	str r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	adds r0, r0, r1
	adds r0, #0x42
	ldrb r1, [r0, #0x00]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	ldr r0, _0814D064 @ =0x0814D069
	ldr r1, [sp, #0x018]
	str r0, [r1, #0x00]
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814D064: .4byte sub_814D068
	thumb_func_start sub_814D068
sub_814D068:
	push {r4, r5, r6, r7, lr}
	adds r3, r1, #0x0
	adds r7, r2, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r4, [r0, #0x00]
	movs r2, #0x83
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0814D0D0
	movs r3, #0x92
	lsls r3, r3, #0x02
	adds r2, r4, r3
	ldr r0, [r4, #0x18]
	ldr r1, [r2, #0x00]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	movs r1, #0xB7
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r3, #0x00
	ldsh r1, [r0, r3]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, [r4, #0x18]
	cmp r0, #0x00
	bgt _0814D126
	movs r0, #0x00
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x80
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r4, r0
	ldr r2, [r1, #0x04]
	movs r1, #0x02
	bl _call_via_r2
	b _0814D126
_0814D0D0:
	ldr r0, _0814D12C @ =0x00000212
	adds r5, r4, r0
	ldrh r0, [r5, #0x00]
	movs r6, #0xC0
	lsls r6, r6, #0x01
	ands r6, r0
	cmp r6, #0x00
	bne _0814D126
	ldr r1, _0814D130 @ =0x0000020D
	adds r2, r3, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r3, #0x0C]
	str r0, [r4, #0x0C]
	ldr r0, [r3, #0x10]
	str r0, [r4, #0x10]
	ldr r0, [r3, #0x14]
	str r0, [r4, #0x14]
	ldr r0, [r3, #0x18]
	str r0, [r4, #0x18]
	ldrh r1, [r5, #0x00]
	ldr r0, _0814D134 @ =0xFFFFFE7F
	ands r0, r1
	strh r0, [r5, #0x00]
	movs r2, #0xB7
	lsls r2, r2, #0x02
	adds r0, r3, r2
	strh r6, [r0, #0x00]
	ldr r0, _0814D138 @ =0x0000020E
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, [r7, #0x08]
	str r0, [r7, #0x00]
_0814D126:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814D12C: .4byte 0x00000212
_0814D130: .4byte 0x0000020D
_0814D134: .4byte 0xFFFFFE7F
_0814D138: .4byte 0x0000020E
	thumb_func_start sub_814D13C
sub_814D13C:
	.byte 0x30, 0xB5, 0x81, 0xB0, 0x0C, 0x1C, 0x29, 0x48, 0x22, 0x18, 0x11, 0x78, 0x11, 0x20, 0x40, 0x42
	.byte 0x08, 0x40, 0x10, 0x70, 0x20, 0x1C, 0x00, 0xF0, 0x09, 0xFC, 0xA5, 0x21, 0x89, 0x00, 0x60, 0x18
	.byte 0x00, 0x68, 0x01, 0x22, 0x52, 0x42, 0x00, 0x21, 0x00, 0x91, 0x09, 0x21, 0x00, 0x23, 0xD0, 0xF6
	.byte 0xF1, 0xFF, 0x01, 0x25, 0x00, 0x95, 0x20, 0x1C, 0x02, 0x21, 0x00, 0x22, 0x10, 0x23, 0xF9, 0xF6
	.byte 0x89, 0xFC, 0x00, 0x95, 0x20, 0x1C, 0x02, 0x21, 0x00, 0x22, 0x10, 0x23, 0xF9, 0xF6, 0xD2, 0xFC
	.byte 0x20, 0x1C, 0xF9, 0xF6, 0xC3, 0xFD, 0x20, 0x1C, 0xFA, 0xF6, 0x08, 0xFC, 0x20, 0x1C, 0xFA, 0xF6
	.byte 0xFB, 0xFB, 0x20, 0x1C, 0x00, 0x21, 0xFA, 0xF6, 0x3B, 0xFA, 0x83, 0x20, 0x80, 0x00, 0x22, 0x18
	.byte 0x11, 0x78, 0x7F, 0x20, 0x08, 0x40, 0x41, 0x21, 0x49, 0x42, 0x08, 0x40, 0x20, 0x31, 0x08, 0x40
	.byte 0x10, 0x70, 0x0B, 0x49, 0x62, 0x18, 0x11, 0x78, 0x05, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70
	.byte 0xCC, 0x20, 0x40, 0x00, 0x21, 0x18, 0x07, 0x48, 0x08, 0x60, 0xD0, 0x21, 0x49, 0x00, 0x64, 0x18
	.byte 0x05, 0x48, 0x20, 0x60, 0x01, 0xB0, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x3E, 0x03, 0x00, 0x00
	.byte 0x0D, 0x02, 0x00, 0x00, 0x81, 0xB3, 0x13, 0x08, 0xF9, 0xD1, 0x14, 0x08
	thumb_func_start sub_814D1F8
sub_814D1F8:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x018
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	add r4, sp, #0x014
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D288
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r4, [r0, #0x28]
	add r0, sp, #0x004
	adds r1, r6, #0x0
	movs r2, #0x22
	movs r3, #0x10
	bl sub_8139BB0
	ldr r2, _0814D290 @ =0x00007FFF
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D288
	adds r0, r6, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x20
	movs r5, #0x80
	lsls r5, r5, #0x01
	movs r4, #0x00
	ldsb r4, [r0, r4]
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r5, #0x0
	bl sub_8046A90__11FieldObjectiiUsUs
	str r4, [sp, #0x000]
	adds r0, r6, #0x0
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r5, #0x0
	bl sub_8046B30__11FieldObjectiiUsUs
	adds r0, r6, #0x0
	bl sub_8046D18__11FieldObject
	ldr r0, _0814D294 @ =0x0814D299
	str r0, [r7, #0x00]
_0814D288:
	add sp, #0x018
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814D290: .4byte 0x00007FFF
_0814D294: .4byte sub_814D298
	thumb_func_start sub_814D298
sub_814D298:
	push {r4, r5, r6, lr}
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r0, r4, #0x0
	bl sub_8047A3C__11FieldObject
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D2BE
	adds r0, r4, #0x0
	bl sub_80479A8__11FieldObject
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814D2BE:
	adds r0, r4, #0x0
	bl sub_8047A1C__11FieldObject
	lsls r0, r0, #0x18
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r5, r4, r1
	cmp r0, #0x00
	bne _0814D2DE
	adds r0, r4, #0x0
	bl sub_8047994__11FieldObject
	ldrb r0, [r5, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r5, #0x00]
_0814D2DE:
	ldrb r0, [r5, #0x00]
	lsls r1, r0, #0x1D
	lsrs r1, r1, #0x1F
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r0, r1
	cmp r0, #0x00
	beq _0814D344
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0814D34C @ =0x0000020D
	adds r2, r4, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	negs r1, r1
	ands r0, r1
	strb r0, [r5, #0x00]
	ldr r0, _0814D350 @ =0x00000272
	adds r1, r4, r0
	movs r0, #0xE0
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	ldr r0, _0814D354 @ =0x00000276
	adds r1, r4, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	ldr r0, _0814D358 @ =0x0814D35D
	str r0, [r6, #0x00]
_0814D344:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814D34C: .4byte 0x0000020D
_0814D350: .4byte 0x00000272
_0814D354: .4byte 0x00000276
_0814D358: .4byte sub_814D35C
	thumb_func_start sub_814D35C
sub_814D35C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x014
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r7, r5, r1
	ldr r0, [r4, #0x28]
	movs r2, #0x83
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0814D39E
	ldr r0, [r4, #0x2C]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _0814D3B8
_0814D39E:
	movs r0, #0x08
	str r0, [sp, #0x000]
	adds r0, r5, #0x0
	movs r1, #0x00
	movs r2, #0x0E
	movs r3, #0x02
	bl sub_804173C__11FieldObjectiUcUcUc
	ldr r0, _0814D3B4 @ =0x0814DC6D
	b _0814D4FC
	.byte 0x00, 0x00
_0814D3B4: .4byte sub_814DC6C
_0814D3B8:
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r1, r0, #0x18
	cmp r1, #0x00
	beq _0814D424
	cmp r1, #0x00
	bgt _0814D3D8
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	beq _0814D3E2
	b _0814D42A
_0814D3D8:
	cmp r1, #0x01
	beq _0814D428
	cmp r1, #0x02
	beq _0814D424
	b _0814D42A
_0814D3E2:
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r6, [r0, #0x00]
	add r0, sp, #0x004
	adds r1, r5, #0x0
	movs r2, #0x28
	movs r3, #0x08
	bl sub_8139BB0
	add r1, sp, #0x004
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x00]
	negs r0, r0
	movs r2, #0x00
	strh r0, [r1, #0x00]
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x06]
	negs r0, r0
	strh r0, [r1, #0x06]
	ldr r3, _0814D420 @ =0x00007FFF
	str r2, [sp, #0x000]
	adds r0, r1, #0x0
	adds r1, r5, #0x0
	adds r2, r6, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D500
	b _0814D42A
_0814D420: .4byte 0x00007FFF
_0814D424:
	ldr r6, [r4, #0x28]
	b _0814D42A
_0814D428:
	ldr r6, [r4, #0x2C]
_0814D42A:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	movs r2, #0xD8
	lsls r2, r2, #0x01
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	adds r0, #0x24
	ldrb r4, [r0, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	ldr r0, _0814D474 @ =0x000003E9
	bl sub_81DD77C
	lsls r1, r4, #0x02
	adds r1, r1, r4
	lsls r1, r1, #0x01
	cmp r0, r1
	bhi _0814D478
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	movs r1, #0x00
	ldsh r3, [r0, r1]
	ldr r1, [r6, #0x0C]
	ldr r2, [r6, #0x10]
	b _0814D4AC
_0814D474: .4byte 0x000003E9
_0814D478:
	ldr r1, [r5, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r2, r1, r0
	cmp r2, #0x00
	bge _0814D484
	negs r2, r2
_0814D484:
	ldr r1, [r5, #0x10]
	ldr r0, [r6, #0x10]
	subs r1, r1, r0
	cmp r1, #0x00
	bge _0814D490
	negs r1, r1
_0814D490:
	cmp r2, r1
	blt _0814D4BA
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	movs r2, #0x00
	ldsh r3, [r0, r2]
	ldr r1, [r6, #0x0C]
	ldr r2, [r5, #0x10]
_0814D4AC:
	mov r4, sp
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
	b _0814D4DE
_0814D4BA:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	movs r1, #0x00
	ldsh r3, [r0, r1]
	ldr r1, [r5, #0x0C]
	ldr r2, [r6, #0x10]
	mov r4, sp
	movs r0, #0x00
	strb r0, [r4, #0x00]
	adds r0, r5, #0x0
	bl sub_813A284
_0814D4DE:
	movs r1, #0xC2
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r5, #0x0C]
	str r0, [r1, #0x00]
	movs r1, #0xC4
	lsls r1, r1, #0x01
	add r1, r8
	ldr r0, [r5, #0x10]
	str r0, [r1, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_814DB8C
	ldr r0, _0814D510 @ =0x0814D515
_0814D4FC:
	mov r2, r9
	str r0, [r2, #0x00]
_0814D500:
	add sp, #0x014
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814D510: .4byte sub_814D514
	thumb_func_start sub_814D514
sub_814D514:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x01C
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	adds r0, r4, #0x0
	adds r0, #0x58
	str r0, [sp, #0x014]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r4, r1
	str r1, [sp, #0x018]
	ldr r2, _0814D5C4 @ =0x00000272
	adds r1, r4, r2
	ldrh r5, [r1, #0x00]
	mov r8, r5
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrh r5, [r2, #0x00]
	mov r9, r5
	adds r0, #0x02
	adds r3, r4, r0
	ldrh r5, [r3, #0x00]
	mov r10, r5
	movs r0, #0x80
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x03
	strh r0, [r2, #0x00]
	movs r0, #0xC0
	lsls r0, r0, #0x03
	strh r0, [r3, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x02
	adds r5, r6, r0
	ldr r1, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B8A8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D582
	ldr r1, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B878
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D5A4
_0814D582:
	movs r1, #0x81
	lsls r1, r1, #0x02
	adds r5, r6, r1
	ldr r1, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B8A8
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D5D0
	ldr r1, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813B878
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814D5D0
_0814D5A4:
	ldr r2, _0814D5C4 @ =0x00000272
	adds r0, r4, r2
	mov r5, r8
	strh r5, [r0, #0x00]
	movs r1, #0x9D
	lsls r1, r1, #0x02
	adds r0, r4, r1
	mov r2, r9
	strh r2, [r0, #0x00]
	ldr r5, _0814D5C8 @ =0x00000276
	adds r0, r4, r5
	mov r1, r10
	strh r1, [r0, #0x00]
	ldr r0, _0814D5CC @ =0x0814D671
	b _0814D65A
	.byte 0x00, 0x00
_0814D5C4: .4byte 0x00000272
_0814D5C8: .4byte 0x00000276
_0814D5CC: .4byte sub_814D670
_0814D5D0:
	ldr r2, _0814D644 @ =0x00000272
	adds r0, r4, r2
	mov r5, r8
	strh r5, [r0, #0x00]
	movs r1, #0x9D
	lsls r1, r1, #0x02
	adds r0, r4, r1
	mov r2, r9
	strh r2, [r0, #0x00]
	ldr r5, _0814D648 @ =0x00000276
	adds r0, r4, r5
	mov r1, r10
	strh r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D65C
	adds r0, r4, #0x0
	bl sub_814DCC4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D650
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x018]
	adds r0, r0, r2
	movs r5, #0x08
	ldsh r3, [r0, r5]
	ldr r1, [sp, #0x014]
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldr r1, [r0, #0x00]
	ldr r5, [sp, #0x014]
	adds r2, #0x04
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	adds r0, r4, #0x0
	movs r1, #0x02
	bl sub_814DB8C
	ldr r0, _0814D64C @ =0x0814DD15
	b _0814D65A
_0814D644: .4byte 0x00000272
_0814D648: .4byte 0x00000276
_0814D64C: .4byte sub_814DD14
_0814D650:
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_814DB8C
	ldr r0, _0814D66C @ =0x0814D35D
_0814D65A:
	str r0, [r7, #0x00]
_0814D65C:
	add sp, #0x01C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814D66C: .4byte sub_814D35C
	thumb_func_start sub_814D670
sub_814D670:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	mov r8, r2
	bl sub_814DA18
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	mov r6, sp
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D6A6
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814D6AA
_0814D6A6:
	mov r0, sp
	ldrb r0, [r0, #0x00]
_0814D6AA:
	strb r0, [r6, #0x00]
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r6, [r0, #0x28]
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814D6E2
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0814D6E6
_0814D6E2:
	movs r3, #0x01
	negs r3, r3
_0814D6E6:
	adds r2, r5, #0x0
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r4, #0x08
	negs r4, r4
	adds r0, r4, #0x0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r3, _0814D780 @ =0x03001038
	ldr r1, _0814D784 @ =0x0819832C
	ldr r2, _0814D788 @ =0x08198220
	subs r1, r1, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r1
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r1, r5, r0
	ldrb r0, [r1, #0x00]
	ands r4, r0
	movs r0, #0x01
	orrs r4, r0
	strb r4, [r1, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r5, r1
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x28]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814D78C
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814D78E
	.byte 0x00, 0x00
_0814D780: .4byte 0x03001038
_0814D784: .4byte 0x0819832C
_0814D788: .4byte 0x08198220
_0814D78C:
	movs r0, #0xFF
_0814D78E:
	strb r0, [r5, #0x02]
	ldr r0, _0814D7A4 @ =0x0814D7A9
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814D7A4: .4byte sub_814D7A8
	thumb_func_start sub_814D7A8
sub_814D7A8:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bls _0814D7E4
	ldr r2, _0814D7DC @ =0x00000272
	adds r0, r3, r2
	movs r1, #0xC0
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r2, #0x02
	adds r0, r3, r2
	strh r1, [r0, #0x00]
	ldr r0, _0814D7E0 @ =0x00000276
	adds r1, r3, r0
	movs r0, #0x80
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	b _0814D804
	.byte 0x00, 0x00
_0814D7DC: .4byte 0x00000272
_0814D7E0: .4byte 0x00000276
_0814D7E4:
	cmp r0, #0x00
	beq _0814D804
	ldr r2, _0814D830 @ =0x00000272
	adds r1, r3, r2
	movs r0, #0xC0
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r1, #0x9D
	lsls r1, r1, #0x02
	adds r0, r3, r1
	movs r1, #0x80
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r3, r2
	strh r1, [r0, #0x00]
_0814D804:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814D82A
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814D834 @ =0x0814DCFD
	str r0, [r4, #0x00]
_0814D82A:
	pop {r4}
	pop {r0}
	bx r0
_0814D830: .4byte 0x00000272
_0814D834: .4byte sub_814DCFC
	thumb_func_start sub_814D838
sub_814D838:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	adds r5, r4, #0x0
	adds r5, #0x58
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r4, r0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0814D880
	ldr r2, _0814D87C @ =0x00000272
	adds r1, r4, r2
	movs r0, #0xC0
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0xC0
	lsls r0, r0, #0x03
	strh r0, [r1, #0x00]
	adds r2, #0x04
	adds r1, r4, r2
	movs r0, #0x80
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	b _0814D8A0
_0814D87C: .4byte 0x00000272
_0814D880:
	cmp r0, #0x01
	bhi _0814D95C
	ldr r0, _0814D94C @ =0x00000272
	adds r1, r4, r0
	movs r0, #0xC0
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r1, #0x9D
	lsls r1, r1, #0x02
	adds r0, r4, r1
	movs r1, #0x80
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	ldr r2, _0814D950 @ =0x00000276
	adds r0, r4, r2
	strh r1, [r0, #0x00]
_0814D8A0:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r3, r4, r0
	ldr r1, [r3, #0x00]
	adds r0, r1, #0x0
	adds r0, #0x23
	ldrb r0, [r0, #0x00]
	cmp r0, #0x01
	bhi _0814D95C
	movs r0, #0x2A
	ldsh r2, [r1, r0]
	adds r0, r1, #0x0
	adds r0, #0x20
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x00
	bge _0814D8C6
	negs r0, r0
_0814D8C6:
	cmp r2, r0
	bgt _0814D95C
	movs r1, #0x85
	lsls r1, r1, #0x02
	adds r2, r4, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r3, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x09
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r2, _0814D94C @ =0x00000272
	adds r1, r4, r2
	movs r0, #0xE0
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	movs r0, #0x9D
	lsls r0, r0, #0x02
	adds r1, r4, r0
	movs r0, #0x80
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	adds r2, #0x04
	adds r1, r4, r2
	movs r0, #0x80
	lsls r0, r0, #0x04
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	bl sub_814DCC4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814D958
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r7
	movs r1, #0x08
	ldsh r3, [r0, r1]
	movs r2, #0xC2
	lsls r2, r2, #0x01
	adds r0, r5, r2
	ldr r1, [r0, #0x00]
	adds r2, #0x04
	adds r0, r5, r2
	ldr r2, [r0, #0x00]
	mov r12, sp
	movs r0, #0x00
	mov r5, r12
	strb r0, [r5, #0x00]
	adds r0, r4, #0x0
	bl sub_813A284
	ldr r0, _0814D954 @ =0x0814DD15
	b _0814D95A
_0814D94C: .4byte 0x00000272
_0814D950: .4byte 0x00000276
_0814D954: .4byte sub_814DD14
_0814D958:
	ldr r0, _0814D964 @ =0x0814D35D
_0814D95A:
	str r0, [r6, #0x00]
_0814D95C:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814D964: .4byte sub_814D35C
	thumb_func_start sub_814D968
sub_814D968:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r6, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r4, [r0, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
	movs r0, #0x84
	lsls r0, r0, #0x01
	adds r1, r6, r0
	adds r0, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r4, #0x08
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x10]
	movs r0, #0x01
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x12]
	adds r4, #0x02
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x14]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x16]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x18]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x1A]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x1C]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x1E]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x20]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x22]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x24]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x26]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x28]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x2A]
	adds r4, #0x01
	movs r0, #0x00
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x2C]
	movs r0, #0x01
	ldsb r0, [r4, r0]
	strh r0, [r5, #0x2E]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814DA18
sub_814DA18:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	mov r6, sp
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814DA44
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
	b _0814DA48
_0814DA44:
	mov r0, sp
	ldrb r0, [r0, #0x00]
_0814DA48:
	strb r0, [r6, #0x00]
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r4, [r0, #0x28]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r5, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814DA9C @ =0x00000242
	adds r3, r5, r0
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r2, r5, r1
	ldrh r0, [r3, #0x00]
	ldrh r1, [r2, #0x00]
	orrs r0, r1
	cmp r0, #0x00
	beq _0814DAA0
	movs r1, #0x00
	ldsh r0, [r3, r1]
	movs r3, #0x00
	ldsh r1, [r2, r3]
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r3, r0, #0x0D
	movs r0, #0x07
	ands r3, r0
	b _0814DAA4
	.byte 0x00, 0x00
_0814DA9C: .4byte 0x00000242
_0814DAA0:
	movs r3, #0x01
	negs r3, r3
_0814DAA4:
	adds r2, r5, #0x0
	adds r2, #0x24
	movs r0, #0x07
	ands r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	ldr r3, _0814DB1C @ =0x03001038
	ldr r1, _0814DB20 @ =0x0819832C
	ldr r2, _0814DB24 @ =0x08198220
	subs r1, r1, r2
	ldr r2, [r3, #0x00]
	adds r2, r2, r1
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	movs r1, #0x02
	bl _call_via_r2
	adds r1, r0, #0x0
	adds r0, r5, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x28]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814DB28
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814DB2A
	.byte 0x00, 0x00
_0814DB1C: .4byte 0x03001038
_0814DB20: .4byte 0x0819832C
_0814DB24: .4byte 0x08198220
_0814DB28:
	movs r0, #0xFF
_0814DB2A:
	strb r0, [r5, #0x02]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_814DB34
sub_814DB34:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r5, r1, #0x0
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r4, r5, r0
	movs r2, #0x00
	ldr r0, [r4, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	str r2, [sp, #0x000]
	movs r2, #0x05
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	ldr r1, [r4, #0x00]
	adds r1, #0x20
	ldrb r0, [r1, #0x00]
	negs r0, r0
	strb r0, [r1, #0x00]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814DB8C
sub_814DB8C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r5, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r6, r1, #0x18
	mov r8, r6
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r7, r5, r0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r4, r5, r1
	ldr r0, [r4, #0x00]
	movs r1, #0x01
	negs r1, r1
	mov r10, r1
	movs r1, #0x00
	mov r9, r1
	str r1, [sp, #0x000]
	movs r1, #0x09
	mov r2, r10
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	cmp r6, #0x01
	beq _0814DC16
	cmp r6, #0x01
	bgt _0814DBF8
	cmp r6, #0x00
	beq _0814DC00
	b _0814DC5A
_0814DBF8:
	mov r1, r8
	cmp r1, #0x02
	beq _0814DC2C
	b _0814DC5A
_0814DC00:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x10]
	b _0814DC56
_0814DC16:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x18]
	b _0814DC56
_0814DC2C:
	ldr r0, [r4, #0x00]
	mov r1, r9
	str r1, [sp, #0x000]
	movs r1, #0x09
	mov r2, r10
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	ldr r1, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r7
	ldrh r0, [r0, #0x24]
_0814DC56:
	adds r1, #0x20
	strb r0, [r1, #0x00]
_0814DC5A:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814DC6C
sub_814DC6C:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	ands r1, r0
	cmp r1, #0x00
	beq _0814DC94
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r0, r4, #0x0
	movs r1, #0x10
	bl sub_813A5C8
	b _0814DCA0
_0814DC94:
	movs r2, #0x80
	lsls r2, r2, #0x01
	adds r0, r4, #0x0
	movs r1, #0x10
	bl sub_813A818
_0814DCA0:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814DCC0 @ =0x0814DDF9
	str r0, [r5, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814DCC0: .4byte sub_814DDF8
	thumb_func_start sub_814DCC4
sub_814DCC4:
	push {r4, lr}
	add sp, #-0x010
	adds r4, r0, #0x0
	mov r0, sp
	adds r1, r4, #0x0
	movs r2, #0x22
	movs r3, #0x00
	bl sub_8139BB0
	ldr r2, _0814DCF8 @ =0x00007FFF
	mov r0, sp
	adds r1, r4, #0x0
	movs r3, #0x00
	bl sub_80FBDE0
	adds r1, r0, #0x0
	lsls r0, r1, #0x18
	cmp r0, #0x00
	beq _0814DCEC
	movs r1, #0x01
_0814DCEC:
	adds r0, r1, #0x0
	add sp, #0x010
	pop {r4}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0814DCF8: .4byte 0x00007FFF
	thumb_func_start sub_814DCFC
sub_814DCFC:
	push {r4, lr}
	adds r4, r2, #0x0
	bl sub_814DB34
	ldr r0, _0814DD10 @ =0x0814D839
	str r0, [r4, #0x00]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814DD10: .4byte sub_814D838
	thumb_func_start sub_814DD14
sub_814DD14:
	push {r4, lr}
	adds r0, r1, #0x0
	adds r4, r2, #0x0
	bl sub_813B650
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814DD28
	ldr r0, _0814DD30 @ =0x0814D35D
	str r0, [r4, #0x00]
_0814DD28:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814DD30: .4byte sub_814D35C
	thumb_func_start sub_814DD34
sub_814DD34:
	.byte 0x70, 0x47, 0x00, 0x00
	thumb_func_start sub_814DD38
sub_814DD38:
	.byte 0x10, 0xB5, 0x0C, 0x1C, 0x12, 0x48, 0x22, 0x18, 0x10, 0x78, 0x10, 0x21
	.byte 0x08, 0x43, 0x10, 0x70, 0x20, 0x1C, 0xEB, 0xF7, 0xA9, 0xFE, 0x0F, 0x49, 0x62, 0x18, 0x10, 0x78
	.byte 0x08, 0x21, 0x08, 0x43, 0x10, 0x70, 0x20, 0x1C, 0xFE, 0xF7, 0x76, 0xF9, 0xCC, 0x22, 0x52, 0x00
	.byte 0xA1, 0x18, 0x0A, 0x48, 0x08, 0x60, 0xD0, 0x21, 0x49, 0x00, 0x60, 0x18, 0x08, 0x49, 0x01, 0x60
	.byte 0x0C, 0x32, 0xA0, 0x18, 0x01, 0x60, 0xD4, 0x20, 0x40, 0x00, 0x24, 0x18, 0x21, 0x60, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x3E, 0x03, 0x00, 0x00, 0x3D, 0x03, 0x00, 0x00, 0x81, 0xB3, 0x13, 0x08
	.byte 0xC5, 0xC5, 0x14, 0x08
	thumb_func_start sub_814DD98
sub_814DD98:
	.byte 0x10, 0xB5, 0x0C, 0x1C, 0x12, 0x48, 0x22, 0x18, 0x10, 0x78, 0x10, 0x21
	.byte 0x08, 0x43, 0x10, 0x70, 0x20, 0x1C, 0xEB, 0xF7, 0x79, 0xFE, 0x0F, 0x49, 0x62, 0x18, 0x10, 0x78
	.byte 0x08, 0x21, 0x08, 0x43, 0x10, 0x70, 0x20, 0x1C, 0xFE, 0xF7, 0x46, 0xF9, 0xCC, 0x22, 0x52, 0x00
	.byte 0xA1, 0x18, 0x0A, 0x48, 0x08, 0x60, 0xD0, 0x21, 0x49, 0x00, 0x60, 0x18, 0x08, 0x49, 0x01, 0x60
	.byte 0x0C, 0x32, 0xA0, 0x18, 0x01, 0x60, 0xD4, 0x20, 0x40, 0x00, 0x24, 0x18, 0x21, 0x60, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47, 0x3E, 0x03, 0x00, 0x00, 0x3D, 0x03, 0x00, 0x00, 0x81, 0xB3, 0x13, 0x08
	.byte 0xCD, 0xC0, 0x14, 0x08
	thumb_func_start sub_814DDF8
sub_814DDF8:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	adds r5, r1, #0x0
	adds r4, r2, #0x0
	ldr r0, [r3, #0x28]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r2, #0x01
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0814DE30
	ldr r0, [r3, #0x2C]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0814DE30
	ldr r0, _0814DE2C @ =0x0814D35D
	b _0814DE3E
	.byte 0x00, 0x00
_0814DE2C: .4byte sub_814D35C
_0814DE30:
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814DE40
	ldr r0, _0814DE48 @ =0x0814DC6D
_0814DE3E:
	str r0, [r4, #0x00]
_0814DE40:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814DE48: .4byte sub_814DC6C
	thumb_func_start sub_814DE4C
sub_814DE4C:
	.byte 0xF0, 0xB5, 0x47, 0x46, 0x80, 0xB4, 0x80, 0x46, 0x0D, 0x1C, 0xD1, 0x21, 0x89, 0x00, 0x68, 0x18
	.byte 0x07, 0x68, 0x3F, 0x48, 0x2A, 0x18, 0x10, 0x78, 0x10, 0x21, 0x08, 0x43, 0x10, 0x70, 0xA5, 0x21
	.byte 0x89, 0x00, 0x6E, 0x18, 0x30, 0x68, 0x21, 0x30, 0x00, 0x78, 0x01, 0x28, 0x0D, 0xD1, 0x39, 0x4A
	.byte 0xA8, 0x18, 0xA0, 0x22, 0x12, 0x01, 0x02, 0x80, 0x9D, 0x20, 0x80, 0x00, 0x29, 0x18, 0x80, 0x20
	.byte 0x40, 0x01, 0x08, 0x80, 0x34, 0x49, 0x68, 0x18, 0x02, 0x80, 0x28, 0x1C, 0x00, 0xF0, 0x6E, 0xFA
	.byte 0x85, 0x20, 0x80, 0x00, 0x2A, 0x18, 0x11, 0x78, 0x08, 0x20, 0x40, 0x42, 0x08, 0x40, 0x01, 0x24
	.byte 0x20, 0x43, 0x10, 0x70, 0x2D, 0x49, 0x6A, 0x18, 0x10, 0x78, 0x08, 0x21, 0x08, 0x43, 0x10, 0x70
	.byte 0x38, 0x1C, 0x00, 0xF0, 0xF1, 0xFA, 0x33, 0x68, 0xDA, 0x22, 0x52, 0x00, 0xA8, 0x18, 0x00, 0x68
	.byte 0x08, 0x21, 0x41, 0x56, 0x21, 0x40, 0x89, 0x01, 0x5A, 0x7C, 0x41, 0x20, 0x40, 0x42, 0x10, 0x40
	.byte 0x08, 0x43, 0x58, 0x74, 0x30, 0x68, 0x21, 0x30, 0x00, 0x78, 0xDF, 0x22, 0x52, 0x00, 0xA9, 0x18
	.byte 0x00, 0x24, 0x08, 0x80, 0xEE, 0x20, 0x40, 0x00, 0x29, 0x18, 0xE8, 0x68, 0x08, 0x60, 0x22, 0x32
	.byte 0xA9, 0x18, 0x28, 0x69, 0x08, 0x60, 0x4C, 0xF0, 0x15, 0xF8, 0x01, 0x1C, 0x04, 0x20, 0x8F, 0xF0
	.byte 0x37, 0xFC, 0xE8, 0x22, 0x52, 0x00, 0xA9, 0x18, 0x08, 0x80, 0xD0, 0x21, 0x49, 0x00, 0x78, 0x18
	.byte 0x04, 0x60, 0x38, 0x3A, 0xA9, 0x18, 0x12, 0x48, 0x08, 0x60, 0xD0, 0x20, 0x40, 0x00, 0x2A, 0x18
	.byte 0x10, 0x4B, 0x13, 0x60, 0x7C, 0x38, 0x40, 0x44, 0x01, 0x88, 0x0F, 0x48, 0x81, 0x42, 0x09, 0xD1
	.byte 0x3B, 0x30, 0x29, 0x18, 0x0F, 0x20, 0x08, 0x80, 0x0C, 0x48, 0x10, 0x60, 0xD6, 0x21, 0x49, 0x00
	.byte 0x68, 0x18, 0x03, 0x60, 0x08, 0xBC, 0x98, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	.byte 0x3E, 0x03, 0x00, 0x00, 0x72, 0x02, 0x00, 0x00, 0x76, 0x02, 0x00, 0x00, 0x3D, 0x03, 0x00, 0x00
	.byte 0x7D, 0xDF, 0x14, 0x08, 0x61, 0xE0, 0x14, 0x08, 0x97, 0x01, 0x00, 0x00, 0xE9, 0xB1, 0x13, 0x08
	thumb_func_start sub_814DF7C
sub_814DF7C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x00C
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r5, [r0, #0x00]
	movs r2, #0x58
	adds r2, r2, r6
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r5
	mov r8, r0
	movs r1, #0xD0
	lsls r1, r1, #0x01
	adds r2, r6, r1
	ldr r3, [r2, #0x00]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	bl _call_via_r3
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldr r3, [r2, #0x00]
	cmp r3, #0x00
	beq _0814E04A
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	bl _call_via_r3
	movs r1, #0xCE
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	adds r1, #0x68
	movs r2, #0x00
	ldsh r0, [r1, r2]
	adds r0, r5, r0
	ldr r1, [r1, #0x04]
	bl _call_via_r1
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814E022
	ldr r1, _0814E058 @ =0x00000216
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	bne _0814E022
	movs r2, #0x83
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	mov r12, r0
	ands r0, r1
	cmp r0, #0x00
	beq _0814E022
	ldr r2, [r5, #0x0C]
	ldr r3, [r5, #0x10]
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	str r0, [sp, #0x000]
	mov r1, r12
	str r1, [sp, #0x004]
	str r4, [sp, #0x008]
	adds r0, r7, #0x0
	adds r1, r5, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814E04A
_0814E022:
	movs r4, #0xA4
	lsls r4, r4, #0x01
	mov r2, r8
	adds r1, r2, r4
	movs r0, #0x00
	str r0, [r1, #0x00]
	ldr r0, _0814E05C @ =0x0000020D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	bl sub_8150590
	add r4, r9
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	bl sub_814E410
_0814E04A:
	add sp, #0x00C
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814E058: .4byte 0x00000216
_0814E05C: .4byte 0x0000020D
	thumb_func_start sub_814E060
sub_814E060:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x014
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r7, r2, #0x0
	add r4, sp, #0x010
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814E0FC
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	adds r0, r6, #0x0
	adds r1, r2, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814E098
	ldr r0, _0814E094 @ =0x081505A9
	b _0814E0FA
	.byte 0x00, 0x00
_0814E094: .4byte sub_81505A8
_0814E098:
	movs r1, #0x00
	ldrb r0, [r4, #0x00]
	cmp r0, #0x00
	bne _0814E0A2
	movs r1, #0x01
_0814E0A2:
	strb r1, [r4, #0x00]
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r2, [r0, #0x28]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	ldr r3, _0814E0DC @ =0x00000352
	adds r0, r2, r3
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r1, r0
	cmp r1, #0x00
	beq _0814E0E4
	adds r0, r6, #0x0
	adds r1, r2, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814E0E4
	ldr r0, _0814E0E0 @ =0x081505A9
	b _0814E0FA
	.byte 0x00, 0x00
_0814E0DC: .4byte 0x00000352
_0814E0E0: .4byte sub_81505A8
_0814E0E4:
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r0, [r0, #0x00]
	movs r3, #0xD0
	lsls r3, r3, #0x01
	adds r0, r0, r3
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0814E0FC
	ldr r0, _0814E104 @ =0x0814E109
_0814E0FA:
	str r0, [r7, #0x00]
_0814E0FC:
	add sp, #0x014
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814E104: .4byte sub_814E108
	thumb_func_start sub_814E108
sub_814E108:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r6, r1, #0x0
	mov r8, r2
	adds r7, r6, #0x0
	adds r7, #0x58
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r6, r0
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r5, r6, r1
	ldr r2, [r5, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r5, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	movs r3, #0x00
	strb r0, [r1, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x01
	adds r0, r6, r2
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _0814E162
	cmp r0, #0x01
	beq _0814E174
	b _0814E184
_0814E162:
	ldr r0, [r5, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r3, [sp, #0x000]
	movs r1, #0x04
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	b _0814E184
_0814E174:
	ldr r0, [r5, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r3, [sp, #0x000]
	movs r1, #0x05
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
_0814E184:
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r0, [r0, #0x00]
	bl sprite_update__FP6Sprite
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, _0814E1B8 @ =0x08150619
	mov r1, r8
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814E1B8: .4byte sub_8150618
	thumb_func_start sub_814E1BC
sub_814E1BC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	mov r8, r2
	movs r0, #0x58
	adds r0, r0, r6
	mov r9, r0
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r6
	mov r10, r1
	add r4, sp, #0x010
	adds r0, r7, #0x0
	adds r1, r4, #0x0
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814E2AA
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x28]
	movs r1, #0xDF
	lsls r1, r1, #0x01
	adds r0, r6, r1
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	beq _0814E208
	cmp r0, #0x01
	beq _0814E24C
	b _0814E2B8
_0814E208:
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814E2B8
	movs r1, #0x00
	ldrb r0, [r4, #0x00]
	cmp r0, #0x00
	bne _0814E220
	movs r1, #0x01
_0814E220:
	strb r1, [r4, #0x00]
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x28]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	ldr r2, _0814E248 @ =0x00000352
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r1, r0
	cmp r1, #0x00
	beq _0814E28A
	b _0814E29C
_0814E248: .4byte 0x00000352
_0814E24C:
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814E2B8
	movs r1, #0x00
	ldrb r0, [r4, #0x00]
	cmp r0, #0x00
	bne _0814E264
	movs r1, #0x01
_0814E264:
	strb r1, [r4, #0x00]
	ldrb r0, [r4, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r5, [r0, #0x28]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1F
	lsrs r1, r1, #0x1F
	ldr r2, _0814E294 @ =0x00000352
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	ands r1, r0
	cmp r1, #0x00
	bne _0814E29C
_0814E28A:
	ldr r0, _0814E298 @ =0x0814E061
	mov r1, r8
	str r0, [r1, #0x00]
	b _0814E364
	.byte 0x00, 0x00
_0814E294: .4byte 0x00000352
_0814E298: .4byte sub_814E060
_0814E29C:
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814E2B8
_0814E2AA:
	ldr r0, _0814E2B4 @ =0x0814E061
	mov r2, r8
	str r0, [r2, #0x00]
	b _0814E364
	.byte 0x00, 0x00
_0814E2B4: .4byte sub_814E060
_0814E2B8:
	movs r0, #0xB3
	lsls r0, r0, #0x01
	add r0, r9
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	beq _0814E2CC
	cmp r0, #0x01
	beq _0814E316
	b _0814E364
_0814E2CC:
	ldr r1, [r6, #0x10]
	ldr r0, [r5, #0x10]
	cmp r1, r0
	bgt _0814E2EC
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r1, [r0, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	b _0814E304
_0814E2EC:
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	negs r0, r0
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r6, r2
	strh r0, [r1, #0x00]
_0814E304:
	movs r1, #0x91
	lsls r1, r1, #0x02
	adds r0, r6, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r6, #0x10]
	adds r0, r0, r1
	str r0, [r6, #0x10]
	b _0814E364
_0814E316:
	ldr r1, [r5, #0x10]
	ldr r0, [r6, #0x10]
	cmp r1, r0
	ble _0814E364
	ldr r1, [r6, #0x0C]
	ldr r0, [r5, #0x0C]
	cmp r1, r0
	bgt _0814E340
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r1, [r0, #0x00]
	ldr r2, _0814E33C @ =0x00000242
	adds r0, r6, r2
	strh r1, [r0, #0x00]
	b _0814E356
_0814E33C: .4byte 0x00000242
_0814E340:
	movs r0, #0xBC
	lsls r0, r0, #0x01
	add r0, r9
	ldrh r0, [r0, #0x00]
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r0, [r0, #0x00]
	negs r0, r0
	ldr r2, _0814E374 @ =0x00000242
	adds r1, r6, r2
	strh r0, [r1, #0x00]
_0814E356:
	ldr r1, _0814E374 @ =0x00000242
	adds r0, r6, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r6, #0x0C]
	adds r0, r0, r1
	str r0, [r6, #0x0C]
_0814E364:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814E374: .4byte 0x00000242
	thumb_func_start sub_814E378
sub_814E378:
	push {r4, r5, r6, r7, lr}
	adds r2, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r2, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldr r7, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r7, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r2, r1
	ldr r6, [r0, #0x00]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r6, #0x08
	movs r0, #0x00
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x08]
	movs r0, #0x01
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x0A]
	adds r6, #0x02
	movs r0, #0x00
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x0C]
	adds r6, #0x01
	movs r0, #0x00
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x0E]
	adds r6, #0x01
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r6, #0x08
	movs r0, #0x8C
	lsls r0, r0, #0x01
	adds r1, r7, r0
	adds r0, r6, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r6, #0x08
	movs r0, #0x90
	lsls r0, r0, #0x01
	adds r1, r7, r0
	adds r0, r6, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r6, #0x08
	movs r0, #0x00
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x28]
	movs r0, #0x01
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x2A]
	adds r6, #0x02
	movs r0, #0x00
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x2C]
	movs r0, #0x01
	ldsb r0, [r6, r0]
	strh r0, [r4, #0x2E]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814E410
sub_814E410:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r7, r0, #0x0
	adds r5, r1, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r7, r0
	ldr r0, _0814E498 @ =0x0000020D
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r4, r7, r2
	ldr r2, [r4, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x12]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x01
	adds r1, r7, r2
	movs r2, #0x00
	ldsh r1, [r1, r2]
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	str r3, [sp, #0x000]
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r4, #0x00]
	bl sprite_update__FP6Sprite
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x28]
	movs r2, #0xE9
	lsls r2, r2, #0x01
	adds r1, r7, r2
	strh r0, [r1, #0x00]
	ldr r0, _0814E49C @ =0x0813B1E9
	str r0, [r5, #0x00]
	ldr r0, _0814E4A0 @ =0x0814E061
	str r0, [r5, #0x0C]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814E498: .4byte 0x0000020D
_0814E49C: .4byte sub_813B1E8
_0814E4A0: .4byte sub_814E060
	thumb_func_start sub_814E4A4
sub_814E4A4:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r6, #0x04
	orrs r0, r6
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r5, r4, r1
	ldr r0, [r5, #0x00]
	adds r0, #0x20
	movs r3, #0x00
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, [r5, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r3, [sp, #0x000]
	movs r1, #0x08
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r5, #0x00]
	bl sprite_update__FP6Sprite
	movs r2, #0x9E
	lsls r2, r2, #0x02
	adds r0, r4, r2
	movs r1, #0x80
	lsls r1, r1, #0x04
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	ldr r1, _0814E544 @ =0x0000027A
	adds r0, r4, r1
	movs r1, #0xC0
	lsls r1, r1, #0x03
	strh r1, [r0, #0x00]
	adds r2, #0x02
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	adds r2, #0x08
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	subs r2, #0x06
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	ldr r0, _0814E548 @ =0x0000020D
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	adds r1, #0x1C
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814E54C @ =0x0000020E
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	ands r1, r0
	strb r1, [r2, #0x00]
	ldr r1, _0814E550 @ =0x0000020F
	adds r4, r4, r1
	ldrb r0, [r4, #0x00]
	orrs r0, r6
	strb r0, [r4, #0x00]
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814E544: .4byte 0x0000027A
_0814E548: .4byte 0x0000020D
_0814E54C: .4byte 0x0000020E
_0814E550: .4byte 0x0000020F
	thumb_func_start sub_814E554
sub_814E554:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r5, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r0, [r0, #0x00]
	adds r6, r0, #0x0
	adds r6, #0x58
	movs r3, #0x80
	lsls r3, r3, #0x01
	adds r4, r5, r3
	cmp r1, #0x00
	bne _0814E5AA
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r1, #0xB2
	lsls r1, r1, #0x02
	adds r2, r5, r1
	movs r3, #0x92
	lsls r3, r3, #0x02
	adds r1, r5, r3
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r0, [r0, #0x18]
	str r0, [r1, #0x00]
	str r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r7, [r0, #0x20]
	b _0814E5C0
_0814E5AA:
	cmp r1, #0x01
	bne _0814E5C0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r4
	ldrh r7, [r0, #0x00]
_0814E5C0:
	movs r4, #0xB3
	lsls r4, r4, #0x01
	adds r0, r6, r4
	movs r1, #0x00
	ldsh r6, [r0, r1]
	cmp r6, #0x00
	beq _0814E5D4
	cmp r6, #0x01
	beq _0814E660
	b _0814E698
_0814E5D4:
	movs r2, #0xD1
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldr r4, [r0, #0x00]
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r4, r3
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x11]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _0814E628
	ldr r1, [r4, #0x0C]
	ldr r0, _0814E620 @ =0xFFFFEC00
	adds r1, r1, r0
	ldr r2, [r4, #0x10]
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r4, #0xB0
	lsls r4, r4, #0x04
	adds r3, r3, r4
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r6, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	negs r1, r7
	ldr r2, _0814E624 @ =0x00000242
	adds r0, r5, r2
	strh r1, [r0, #0x00]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r5, r3
	strh r6, [r0, #0x00]
	b _0814E698
_0814E620: .4byte 0xFFFFEC00
_0814E624: .4byte 0x00000242
_0814E628:
	ldr r1, [r4, #0x0C]
	movs r0, #0xA0
	lsls r0, r0, #0x05
	adds r1, r1, r0
	ldr r2, [r4, #0x10]
	ldr r3, [r4, #0x14]
	movs r0, #0xB0
	lsls r0, r0, #0x04
	adds r3, r3, r0
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	str r6, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r1, _0814E65C @ =0x00000242
	adds r0, r5, r1
	strh r7, [r0, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r5, r2
	strh r6, [r0, #0x00]
	b _0814E698
	.byte 0x00, 0x00
_0814E65C: .4byte 0x00000242
_0814E660:
	movs r3, #0xD1
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x0C]
	ldr r2, [r0, #0x10]
	movs r4, #0x80
	lsls r4, r4, #0x04
	adds r2, r2, r4
	ldr r3, [r0, #0x14]
	movs r4, #0xB0
	lsls r4, r4, #0x04
	adds r3, r3, r4
	ldr r0, [r0, #0x18]
	adds r3, r3, r0
	str r6, [sp, #0x000]
	movs r4, #0x00
	str r4, [sp, #0x004]
	adds r0, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	ldr r1, _0814E6D4 @ =0x00000242
	adds r0, r5, r1
	strh r4, [r0, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r5, r2
	strh r7, [r0, #0x00]
_0814E698:
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r0, r5, r3
	ldr r0, [r0, #0x00]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	movs r4, #0x85
	lsls r4, r4, #0x02
	adds r2, r5, r4
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r0, r5, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r5, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814E6D4: .4byte 0x00000242
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x82, 0xB0, 0x0F, 0x1C, 0x90, 0x46
	.byte 0x1D, 0x4E, 0x1E, 0x4C, 0x1E, 0x48, 0x24, 0x1A, 0x32, 0x68, 0x12, 0x19, 0xF8, 0x68, 0x80, 0x25
	.byte 0x6D, 0x00, 0x29, 0x1C, 0x8C, 0xF0, 0xB8, 0xF9, 0x32, 0x68, 0x12, 0x19, 0x38, 0x69, 0x29, 0x1C
	.byte 0x8C, 0xF0, 0xB2, 0xF9, 0x32, 0x68, 0x12, 0x19, 0x78, 0x69, 0xB9, 0x69, 0x40, 0x18, 0x29, 0x1C
	.byte 0x8C, 0xF0, 0xAA, 0xF9, 0x32, 0x68, 0x12, 0x19, 0x41, 0x46, 0xC8, 0x68, 0x29, 0x1C, 0x8C, 0xF0
	.byte 0xA3, 0xF9, 0x32, 0x68, 0x12, 0x19, 0x43, 0x46, 0x18, 0x69, 0x29, 0x1C, 0x8C, 0xF0, 0x9C, 0xF9
	.byte 0x32, 0x68, 0x12, 0x19, 0x44, 0x46, 0x60, 0x69, 0xA1, 0x69, 0x40, 0x18, 0x29, 0x1C, 0x8C, 0xF0
	.byte 0x93, 0xF9, 0xDF, 0x21, 0x49, 0x00, 0x78, 0x18, 0x00, 0x22, 0x80, 0x5E, 0x00, 0x28, 0x09, 0xD0
	.byte 0x01, 0x28, 0x26, 0xD0, 0x2F, 0xE0, 0x00, 0x00, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0xA5, 0x23, 0x9B, 0x00, 0xF8, 0x18, 0x00, 0x68, 0x41, 0x7C, 0x40, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x0A, 0xD0, 0xC8, 0x24, 0xE4, 0x01, 0xA1, 0x46, 0x00, 0x20, 0x00, 0x90
	.byte 0x80, 0x21, 0xC9, 0x00, 0x8A, 0x46, 0x52, 0x46, 0x01, 0x92, 0x14, 0xE0, 0x00, 0x23, 0x99, 0x46
	.byte 0xC8, 0x24, 0xE4, 0x01, 0x00, 0x94, 0x80, 0x20, 0xC0, 0x00, 0x82, 0x46, 0x51, 0x46, 0x01, 0x91
	.byte 0x09, 0xE0, 0x80, 0x22, 0xD2, 0x00, 0x91, 0x46, 0x4B, 0x46, 0x00, 0x93, 0x00, 0x24, 0xA2, 0x46
	.byte 0xC8, 0x20, 0xC0, 0x01, 0x01, 0x90, 0xFA, 0x68, 0x00, 0x99, 0x50, 0x18, 0x43, 0x46, 0xD9, 0x68
	.byte 0x88, 0x42, 0x1F, 0xDB, 0x4C, 0x46, 0x10, 0x1B, 0x88, 0x42, 0x1B, 0xDC, 0x3A, 0x69, 0x01, 0x99
	.byte 0x50, 0x18, 0x19, 0x69, 0x88, 0x42, 0x15, 0xDB, 0x53, 0x46, 0xD0, 0x1A, 0x88, 0x42, 0x11, 0xDC
	.byte 0x79, 0x69, 0xB8, 0x69, 0x0B, 0x18, 0x80, 0x24, 0xE4, 0x00, 0x1A, 0x19, 0x40, 0x46, 0x41, 0x69
	.byte 0x80, 0x69, 0x09, 0x18, 0x8A, 0x42, 0x05, 0xDB, 0x00, 0x22, 0x98, 0x1A, 0x88, 0x42, 0x01, 0xDC
	.byte 0x01, 0x20, 0x00, 0xE0, 0x00, 0x20, 0x02, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46
	.byte 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	thumb_func_start sub_814E820
sub_814E820:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r2, #0xDF
	lsls r2, r2, #0x01
	adds r1, r4, r2
	movs r3, #0x00
	ldsh r1, [r1, r3]
	cmp r1, #0x00
	bne _0814E884
	ldrb r0, [r0, #0x09]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0814E8A8
	ldr r2, _0814E878 @ =0x03001038
	ldr r0, _0814E87C @ =0x0819832C
	ldr r1, _0814E880 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	movs r1, #0x9E
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldrh r0, [r0, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	ldr r2, [r4, #0x0C]
	subs r0, r2, r3
	ldr r1, [r5, #0x0C]
	cmp r0, r1
	bgt _0814E8A8
	adds r0, r2, r3
	cmp r0, r1
	blt _0814E8A8
_0814E874:
	movs r0, #0x01
	b _0814E8AA
_0814E878: .4byte 0x03001038
_0814E87C: .4byte 0x0819832C
_0814E880: .4byte 0x08198220
_0814E884:
	cmp r1, #0x01
	bne _0814E8A8
	ldrb r0, [r0, #0x09]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0814E8A8
	ldr r2, [r4, #0x10]
	ldr r1, [r5, #0x10]
	cmp r2, r1
	blt _0814E8A8
	movs r3, #0x9F
	lsls r3, r3, #0x02
	adds r0, r4, r3
	ldrh r0, [r0, #0x00]
	subs r0, r2, r0
	cmp r0, r1
	ble _0814E874
_0814E8A8:
	movs r0, #0x00
_0814E8AA:
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start sub_814E8B0
sub_814E8B0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x018
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	mov r9, r2
	movs r0, #0x58
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r1, r0, #0x18
	cmp r1, #0x00
	beq _0814E900
	cmp r1, #0x00
	bgt _0814E8EE
	movs r0, #0x01
	negs r0, r0
	cmp r1, r0
	beq _0814E91C
	b _0814E906
_0814E8EE:
	cmp r1, #0x01
	beq _0814E904
	cmp r1, #0x02
	bne _0814E906
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r5, [r0, #0x00]
	b _0814E906
_0814E900:
	ldr r5, [r6, #0x28]
	b _0814E906
_0814E904:
	ldr r5, [r6, #0x2C]
_0814E906:
	ldrh r0, [r7, #0x18]
	lsls r0, r0, #0x08
	ldr r2, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r2, r2, r1
	cmp r0, r2
	bgt _0814E91C
	ldrh r0, [r7, #0x1A]
	lsls r0, r0, #0x08
	cmp r0, r2
	bge _0814E926
_0814E91C:
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_815033C
	b _0814EACE
_0814E926:
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r6, r1, r0
	ldr r1, [r5, #0x10]
	ldr r0, [r4, #0x10]
	subs r2, r1, r0
	adds r1, r6, #0x0
	cmp r6, #0x00
	bge _0814E93A
	negs r1, r6
_0814E93A:
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0814E942
	negs r0, r2
_0814E942:
	cmp r1, r0
	ble _0814E980
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x01
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r6, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	movs r3, #0x02
	cmp r6, #0x00
	bge _0814E96E
	movs r3, #0x06
_0814E96E:
	adds r2, r4, #0x0
	adds r2, #0x24
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	b _0814E9A8
_0814E980:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r1, [r0, #0x00]
	mvns r2, r2
	asrs r2, r2, #0x1F
	movs r3, #0x02
	adds r0, r2, #0x0
	ands r0, r3
	adds r1, #0x21
	strb r0, [r1, #0x00]
	movs r0, #0x04
	adds r3, r4, #0x0
	adds r3, #0x24
	ands r2, r0
	ldrb r1, [r3, #0x00]
	subs r0, #0x0C
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
_0814E9A8:
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl sub_814EE18
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814EA0C
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r8
	ldrh r1, [r0, #0x00]
	movs r5, #0xAC
	lsls r5, r5, #0x01
	add r5, r8
	ldr r3, [r5, #0x00]
	movs r2, #0x1A
	ldsh r0, [r3, r2]
	cmp r1, r0
	blt _0814E9EC
	movs r2, #0xBC
	lsls r2, r2, #0x01
	add r2, r8
	ldrh r0, [r3, #0x1C]
	ldrh r1, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	ldrh r1, [r2, #0x00]
	ldr r3, [r5, #0x00]
	movs r5, #0x1E
	ldsh r0, [r3, r5]
	cmp r1, r0
	ble _0814E9EC
	ldrh r0, [r3, #0x1E]
	strh r0, [r2, #0x00]
_0814E9EC:
	movs r0, #0xBE
	lsls r0, r0, #0x01
	add r0, r8
	movs r1, #0x00
	strh r1, [r0, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x04
	bl sub_815041C
	ldr r0, _0814EA08 @ =0x08150499
	mov r1, r9
	str r0, [r1, #0x00]
	b _0814EACE
	.byte 0x00, 0x00
_0814EA08: .4byte sub_8150498
_0814EA0C:
	ldr r1, [r5, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r2, r1, r0
	ldr r1, [r5, #0x10]
	ldr r0, [r4, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814EA30
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	adds r0, #0x10
	lsrs r0, r0, #0x08
	b _0814EA32
_0814EA30:
	movs r0, #0xFF
_0814EA32:
	strb r0, [r4, #0x02]
	add r0, sp, #0x008
	adds r1, r4, #0x0
	movs r2, #0x28
	movs r3, #0x10
	bl sub_8139BB0
	add r1, sp, #0x008
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x00]
	negs r0, r0
	strh r0, [r1, #0x00]
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x06]
	negs r0, r0
	strh r0, [r1, #0x06]
	ldr r3, _0814EA70 @ =0x00007FFF
	str r3, [sp, #0x000]
	adds r0, r1, #0x0
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814EA74
	movs r2, #0xBE
	lsls r2, r2, #0x02
	adds r0, r4, r2
	b _0814EA78
	.byte 0x00, 0x00
_0814EA70: .4byte 0x00007FFF
_0814EA74:
	ldr r1, _0814EA98 @ =0x0000023E
	adds r0, r4, r1
_0814EA78:
	ldrh r7, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_813B178
	movs r1, #0x80
	lsls r1, r1, #0x06
	cmp r0, r1
	bgt _0814EA9C
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	movs r2, #0x80
	lsls r2, r2, #0x04
	adds r6, r0, r2
	b _0814EAA8
_0814EA98: .4byte 0x0000023E
_0814EA9C:
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	movs r1, #0xA4
	lsls r1, r1, #0x06
	adds r6, r0, r1
_0814EAA8:
	ldr r1, [r5, #0x0C]
	ldr r2, [r5, #0x10]
	str r7, [sp, #0x000]
	add r3, sp, #0x004
	movs r0, #0x00
	strb r0, [r3, #0x00]
	adds r0, r4, #0x0
	adds r3, r6, #0x0
	bl sub_813A44C
	adds r0, r4, #0x0
	bl sub_813B5B4
	movs r1, #0xBE
	lsls r1, r1, #0x01
	add r1, r8
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
_0814EACE:
	add sp, #0x018
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_814EADC
sub_814EADC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r0, r0, r4
	mov r8, r0
	movs r1, #0xDA
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	bne _0814EB10
	b _0814EC3C
_0814EB10:
	adds r0, r5, #0x0
	add r1, sp, #0x004
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814EB24
	add r0, sp, #0x004
	ldrb r0, [r0, #0x00]
	b _0814EB30
_0814EB24:
	movs r2, #0x82
	lsls r2, r2, #0x02
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814EB30:
	lsls r0, r0, #0x02
	adds r0, r0, r5
	ldr r6, [r0, #0x28]
	ldrh r0, [r7, #0x18]
	lsls r0, r0, #0x08
	ldr r2, [r6, #0x14]
	ldr r1, [r6, #0x18]
	adds r2, r2, r1
	cmp r0, r2
	bgt _0814EC3C
	ldrh r0, [r7, #0x1A]
	lsls r0, r0, #0x08
	cmp r0, r2
	blt _0814EC3C
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x18
	movs r5, #0xAF
	lsls r5, r5, #0x02
	adds r3, r4, r5
	lsrs r0, r0, #0x17
	add r0, r8
	ldrh r2, [r0, #0x00]
	subs r5, #0x7E
	adds r1, r4, r5
	strh r2, [r1, #0x00]
	movs r2, #0x00
	ldsh r1, [r0, r2]
	str r1, [r3, #0x00]
	ldrh r2, [r0, #0x10]
	movs r3, #0xBE
	lsls r3, r3, #0x02
	adds r1, r4, r3
	strh r2, [r1, #0x00]
	adds r5, #0x0A
	adds r1, r4, r5
	movs r2, #0x18
	ldsh r0, [r0, r2]
	str r0, [r1, #0x00]
	ldr r1, [r6, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r5, r1, r0
	ldr r1, [r6, #0x10]
	ldr r0, [r4, #0x10]
	subs r2, r1, r0
	adds r1, r5, #0x0
	cmp r5, #0x00
	bge _0814EB9A
	negs r1, r5
_0814EB9A:
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0814EBA2
	negs r0, r2
_0814EBA2:
	cmp r1, r0
	ble _0814EBE2
	movs r3, #0xA5
	lsls r3, r3, #0x02
	adds r2, r4, r3
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x01
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r5, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	movs r3, #0x02
	cmp r5, #0x00
	bge _0814EBCE
	movs r3, #0x06
_0814EBCE:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r2, [r0, #0x00]
	movs r1, #0x08
	negs r1, r1
	ands r1, r2
	orrs r1, r3
	strb r1, [r0, #0x00]
	adds r5, r0, #0x0
	b _0814EC0C
_0814EBE2:
	movs r5, #0xA5
	lsls r5, r5, #0x02
	adds r0, r4, r5
	ldr r1, [r0, #0x00]
	mvns r2, r2
	asrs r2, r2, #0x1F
	movs r3, #0x02
	adds r0, r2, #0x0
	ands r0, r3
	adds r1, #0x21
	strb r0, [r1, #0x00]
	movs r0, #0x04
	adds r1, r4, #0x0
	adds r1, #0x24
	ands r2, r0
	ldrb r3, [r1, #0x00]
	subs r0, #0x0C
	ands r0, r3
	orrs r0, r2
	strb r0, [r1, #0x00]
	adds r5, r1, #0x0
_0814EC0C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	adds r1, r0, #0x0
	adds r1, #0x21
	ldrb r1, [r1, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	str r3, [sp, #0x000]
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldrb r1, [r5, #0x00]
	lsls r1, r1, #0x1D
	lsrs r1, r1, #0x1E
	adds r0, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_815033C
_0814EC3C:
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_814EC48
sub_814EC48:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r4, r0
	adds r0, #0xD6
	adds r5, r4, r0
	ldrb r1, [r5, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _0814EC9C
	adds r0, r4, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x28]
	movs r3, #0x80
	lsls r3, r3, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	bl sub_8046A90__11FieldObjectiiUsUs
	adds r0, r4, #0x0
	bl sub_8046D18__11FieldObject
	ldrb r0, [r5, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r5, #0x00]
_0814EC9C:
	adds r0, r4, #0x0
	bl sub_8047A3C__11FieldObject
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814ECD2
	adds r0, r4, #0x0
	bl sub_80479A8__11FieldObject
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r5, #0x00]
	ldr r0, _0814ECDC @ =0x0814E8B1
	str r0, [r7, #0x00]
_0814ECD2:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814ECDC: .4byte sub_814E8B0
	thumb_func_start sub_814ECE0
sub_814ECE0:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r7, r2, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r6, r4, r0
	movs r1, #0xEB
	lsls r1, r1, #0x01
	adds r5, r4, r1
	ldrb r1, [r5, #0x00]
	movs r0, #0x04
	ands r0, r1
	cmp r0, #0x00
	bne _0814ED2C
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	adds r0, r0, r6
	ldrh r0, [r0, #0x28]
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x10
	bl sub_8046A90__11FieldObjectiiUsUs
	adds r0, r4, #0x0
	bl sub_8046D18__11FieldObject
	ldrb r0, [r5, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r5, #0x00]
_0814ED2C:
	adds r0, r4, #0x0
	bl sub_8047A3C__11FieldObject
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814ED9E
	adds r0, r4, #0x0
	bl sub_80479A8__11FieldObject
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x0C]
	movs r1, #0xF0
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x10]
	adds r2, #0x08
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x14]
	adds r1, #0x08
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	str r0, [r4, #0x18]
	subs r2, #0x34
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	ldrh r1, [r0, #0x18]
	adds r2, #0x20
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x7F
	ands r0, r1
	movs r1, #0x41
	negs r1, r1
	ands r0, r1
	adds r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	ldrb r1, [r5, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r5, #0x00]
	ldr r0, _0814EDA8 @ =0x0814EADD
	str r0, [r7, #0x00]
_0814ED9E:
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814EDA8: .4byte sub_814EADC
	thumb_func_start sub_814EDAC
sub_814EDAC:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r6, r0
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r6, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r5, #0x08
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x08]
	movs r0, #0x01
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x0A]
	adds r5, #0x02
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x0C]
	adds r5, #0x01
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x0E]
	adds r5, #0x01
	movs r0, #0x88
	lsls r0, r0, #0x01
	adds r1, r6, r0
	adds r0, r5, #0x0
	movs r2, #0x04
	bl CpuSet
	adds r5, #0x08
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x28]
	movs r0, #0x01
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x2A]
	adds r5, #0x02
	movs r0, #0x00
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x2C]
	movs r0, #0x01
	ldsb r0, [r5, r0]
	strh r0, [r4, #0x2E]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_814EE18
sub_814EE18:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x020
	adds r4, r0, #0x0
	mov r8, r1
	ldr r0, [r1, #0x0C]
	mov r10, r0
	ldr r6, [r1, #0x10]
	ldr r1, [r4, #0x0C]
	str r1, [sp, #0x018]
	ldr r0, [r4, #0x10]
	mov r9, r0
	add r0, sp, #0x008
	adds r1, r4, #0x0
	movs r2, #0x28
	movs r3, #0x08
	bl sub_8139BB0
	add r1, sp, #0x008
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x00]
	negs r0, r0
	strh r0, [r1, #0x00]
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x06]
	negs r0, r0
	strh r0, [r1, #0x06]
	ldr r3, _0814EEC4 @ =0x00007FFF
	str r3, [sp, #0x000]
	adds r0, r1, #0x0
	adds r1, r4, #0x0
	mov r2, r8
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814EE6A
	b _0814F058
_0814EE6A:
	mov r1, r10
	ldr r0, [sp, #0x018]
	subs r5, r1, r0
	adds r1, r5, #0x0
	cmp r5, #0x00
	bge _0814EE78
	negs r1, r5
_0814EE78:
	mov r0, r9
	subs r7, r6, r0
	adds r0, r7, #0x0
	cmp r7, #0x00
	bge _0814EE84
	negs r0, r7
_0814EE84:
	cmp r1, r0
	blt _0814EF44
	adds r3, r5, #0x0
	adds r1, r3, #0x0
	cmp r3, #0x00
	bge _0814EE92
	negs r1, r3
_0814EE92:
	movs r0, #0xC0
	lsls r0, r0, #0x06
	cmp r1, r0
	bgt _0814EEEC
	cmp r3, #0x00
	bge _0814EEC8
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	movs r3, #0x07
	adds r0, r3, #0x0
	ands r0, r1
	mov r2, r8
	adds r2, #0x24
	cmp r0, #0x02
	beq _0814EEBC
	ldrb r1, [r2, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x02
	beq _0814EF88
_0814EEBC:
	cmp r6, r9
	blt _0814EEC2
	b _0814EFC8
_0814EEC2:
	b _0814EF8C
_0814EEC4: .4byte 0x00007FFF
_0814EEC8:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	movs r3, #0x07
	adds r0, r3, #0x0
	ands r0, r1
	mov r2, r8
	adds r2, #0x24
	cmp r0, #0x06
	beq _0814EEE6
	ldrb r1, [r2, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x06
	beq _0814EF88
_0814EEE6:
	cmp r6, r9
	bge _0814EFBC
	b _0814EF7E
_0814EEEC:
	mov r0, r8
	ldr r1, [r0, #0x0C]
	ldr r0, [r4, #0x0C]
	subs r3, r1, r0
	cmp r3, #0x00
	bge _0814EEFA
	negs r3, r3
_0814EEFA:
	ldr r0, _0814EF2C @ =0x00000276
	add r0, r8
	ldrh r0, [r0, #0x00]
	subs r0, r6, r0
	subs r6, r0, r3
	mov r1, r9
	subs r6, r1, r6
	mov r1, r8
	ldr r0, [r1, #0x10]
	adds r2, r0, r3
	mov r0, r9
	subs r2, r2, r0
	cmp r5, #0x00
	bge _0814EF30
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r0, #0x03
	str r0, [sp, #0x004]
	mov r0, r8
	adds r1, r6, #0x0
	movs r3, #0x02
	bl sub_8150388
	b _0814F05A
	.byte 0x00, 0x00
_0814EF2C: .4byte 0x00000276
_0814EF30:
	movs r0, #0x07
	str r0, [sp, #0x000]
	movs r0, #0x05
	str r0, [sp, #0x004]
	mov r0, r8
	adds r1, r6, #0x0
	movs r3, #0x06
	bl sub_8150388
	b _0814F05A
_0814EF44:
	adds r3, r7, #0x0
	adds r1, r7, #0x0
	cmp r7, #0x00
	bge _0814EF4E
	negs r1, r7
_0814EF4E:
	movs r0, #0xC0
	lsls r0, r0, #0x06
	cmp r1, r0
	bgt _0814EFD4
	cmp r7, #0x00
	bge _0814EF98
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	movs r3, #0x07
	adds r0, r3, #0x0
	ands r0, r1
	mov r2, r8
	adds r2, #0x24
	cmp r0, #0x04
	beq _0814EF78
	ldrb r1, [r2, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x04
	beq _0814EF88
_0814EF78:
	ldr r1, [sp, #0x018]
	cmp r10, r1
	blt _0814EF8C
_0814EF7E:
	ldrb r1, [r2, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x05
	bne _0814F058
_0814EF88:
	movs r0, #0x01
	b _0814F05A
_0814EF8C:
	ldrb r1, [r2, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x03
	bne _0814F058
	b _0814EF88
_0814EF98:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	movs r3, #0x07
	adds r0, r3, #0x0
	ands r0, r1
	mov r2, r8
	adds r2, #0x24
	cmp r0, #0x00
	beq _0814EFB6
	ldrb r1, [r2, #0x00]
	adds r0, r3, #0x0
	ands r0, r1
	cmp r0, #0x00
	beq _0814EF88
_0814EFB6:
	ldr r0, [sp, #0x018]
	cmp r10, r0
	blt _0814EFC8
_0814EFBC:
	ldrb r1, [r2, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x07
	bne _0814F058
	b _0814EF88
_0814EFC8:
	ldrb r1, [r2, #0x00]
	movs r0, #0x07
	ands r0, r1
	cmp r0, #0x01
	bne _0814F058
	b _0814EF88
_0814EFD4:
	cmp r7, #0x00
	bge _0814EFDA
	negs r3, r7
_0814EFDA:
	ldr r1, _0814F034 @ =0x03001038
	mov r9, r1
	ldr r4, _0814F038 @ =0x0819832C
	ldr r0, _0814F03C @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldr r5, _0814F040 @ =0x00000272
	add r5, r8
	ldrh r0, [r5, #0x00]
	movs r1, #0x02
	str r3, [sp, #0x01C]
	bl _call_via_r2
	mov r1, r10
	subs r0, r1, r0
	ldr r3, [sp, #0x01C]
	subs r6, r0, r3
	ldr r0, [sp, #0x018]
	subs r6, r0, r6
	mov r1, r9
	ldr r2, [r1, #0x00]
	adds r2, r2, r4
	ldrh r0, [r5, #0x00]
	movs r1, #0x02
	bl _call_via_r2
	add r0, r10
	ldr r3, [sp, #0x01C]
	adds r2, r0, r3
	ldr r0, [sp, #0x018]
	subs r2, r2, r0
	cmp r7, #0x00
	bge _0814F044
	movs r0, #0x05
	str r0, [sp, #0x000]
	movs r0, #0x03
	str r0, [sp, #0x004]
	mov r0, r8
	adds r1, r6, #0x0
	movs r3, #0x04
	bl sub_8150388
	b _0814F05A
	.byte 0x00, 0x00
_0814F034: .4byte 0x03001038
_0814F038: .4byte 0x0819832C
_0814F03C: .4byte 0x08198220
_0814F040: .4byte 0x00000272
_0814F044:
	movs r0, #0x07
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	mov r0, r8
	adds r1, r6, #0x0
	movs r3, #0x00
	bl sub_8150388
	b _0814F05A
_0814F058:
	movs r0, #0x00
_0814F05A:
	add sp, #0x020
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_814F06C
sub_814F06C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	mov r9, r0
	adds r5, r1, #0x0
	str r2, [sp, #0x010]
	adds r0, r5, #0x0
	adds r0, #0x58
	str r0, [sp, #0x014]
	movs r1, #0x80
	lsls r1, r1, #0x01
	adds r1, r1, r5
	mov r10, r1
	mov r0, r9
	add r1, sp, #0x00C
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814F09C
	b _0814F24C
_0814F09C:
	add r0, sp, #0x00C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	add r0, r9
	ldr r4, [r0, #0x28]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_8150270
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814F0B6
	b _0814F24C
_0814F0B6:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	movs r1, #0x01
	ands r1, r0
	cmp r1, #0x00
	beq _0814F174
	ldr r2, _0814F104 @ =0x03001038
	ldr r0, _0814F108 @ =0x0819832C
	ldr r1, _0814F10C @ =0x08198220
	subs r0, r0, r1
	ldr r1, [r2, #0x00]
	adds r1, r1, r0
	mov r8, r1
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814F110
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r0, r2
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0814F114
_0814F104: .4byte 0x03001038
_0814F108: .4byte 0x0819832C
_0814F10C: .4byte 0x08198220
_0814F110:
	movs r1, #0x01
	negs r1, r1
_0814F114:
	adds r0, r1, #0x0
	movs r1, #0x02
	bl _call_via_r8
	cmp r0, #0x01
	beq _0814F14C
	cmp r0, #0x01
	bgt _0814F12A
	cmp r0, #0x00
	beq _0814F134
	b _0814F1F8
_0814F12A:
	cmp r0, #0x02
	beq _0814F160
	cmp r0, #0x03
	beq _0814F168
	b _0814F1F8
_0814F134:
	ldr r0, [r5, #0x0C]
	ldr r1, _0814F144 @ =0xFFFFFA00
	adds r7, r0, r1
	ldr r0, [r5, #0x10]
	ldr r2, _0814F148 @ =0xFFFFEB00
	adds r6, r0, r2
	b _0814F1F8
	.byte 0x00, 0x00
_0814F144: .4byte 0xFFFFFA00
_0814F148: .4byte 0xFFFFEB00
_0814F14C:
	ldr r0, [r5, #0x0C]
	movs r1, #0x90
	lsls r1, r1, #0x05
	adds r7, r0, r1
	ldr r0, [r5, #0x10]
	ldr r2, _0814F15C @ =0xFFFFFA00
	adds r6, r0, r2
	b _0814F1F8
_0814F15C: .4byte 0xFFFFFA00
_0814F160:
	ldr r0, [r5, #0x0C]
	movs r1, #0xA0
	lsls r1, r1, #0x03
	b _0814F1F4
_0814F168:
	ldr r0, [r5, #0x0C]
	ldr r2, _0814F170 @ =0xFFFFEE00
	adds r7, r0, r2
	b _0814F1F6
_0814F170: .4byte 0xFFFFEE00
_0814F174:
	ldr r1, [r4, #0x0C]
	ldr r0, [r5, #0x0C]
	subs r2, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r5, #0x10]
	subs r1, r1, r0
	adds r0, r2, #0x0
	orrs r0, r1
	cmp r0, #0x00
	beq _0814F1A0
	adds r0, r2, #0x0
	bl sub_80E9594
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	asrs r1, r0, #0x0D
	movs r0, #0x07
	ands r1, r0
	b _0814F1A4
_0814F1A0:
	movs r1, #0x01
	negs r1, r1
_0814F1A4:
	cmp r1, #0x01
	beq _0814F1D4
	cmp r1, #0x01
	bgt _0814F1B2
	cmp r1, #0x00
	beq _0814F1BC
	b _0814F1F8
_0814F1B2:
	cmp r1, #0x02
	beq _0814F1DE
	cmp r1, #0x03
	beq _0814F1F0
	b _0814F1F8
_0814F1BC:
	ldr r0, [r5, #0x0C]
	ldr r2, _0814F1CC @ =0xFFFFFA00
	adds r7, r0, r2
	ldr r0, [r5, #0x10]
	ldr r1, _0814F1D0 @ =0xFFFFEB00
	adds r6, r0, r1
	b _0814F1F8
	.byte 0x00, 0x00
_0814F1CC: .4byte 0xFFFFFA00
_0814F1D0: .4byte 0xFFFFEB00
_0814F1D4:
	ldr r0, [r5, #0x0C]
	movs r2, #0x90
	lsls r2, r2, #0x05
	adds r7, r0, r2
	b _0814F1F6
_0814F1DE:
	ldr r0, [r5, #0x0C]
	movs r1, #0xA0
	lsls r1, r1, #0x03
	adds r7, r0, r1
	ldr r0, [r5, #0x10]
	movs r2, #0xA0
	lsls r2, r2, #0x04
	adds r6, r0, r2
	b _0814F1F8
_0814F1F0:
	ldr r0, [r5, #0x0C]
	ldr r1, _0814F244 @ =0xFFFFEE00
_0814F1F4:
	adds r7, r0, r1
_0814F1F6:
	ldr r6, [r5, #0x10]
_0814F1F8:
	ldr r0, [r5, #0x14]
	ldr r1, [r5, #0x18]
	adds r0, r0, r1
	movs r2, #0xC0
	lsls r2, r2, #0x02
	adds r0, r0, r2
	adds r2, #0x44
	adds r1, r5, r2
	ldr r1, [r1, #0x00]
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	movs r0, #0x00
	str r0, [sp, #0x008]
	mov r0, r9
	adds r2, r7, #0x0
	adds r3, r6, #0x0
	bl sub_813A068
	lsls r0, r0, #0x18
	lsrs r4, r0, #0x18
	cmp r4, #0x00
	bne _0814F24C
	mov r0, r9
	adds r1, r5, #0x0
	movs r2, #0x00
	movs r3, #0x01
	bl sub_814FDEC
	ldr r1, [sp, #0x014]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r0, r1, r2
	strh r4, [r0, #0x00]
	ldr r0, _0814F248 @ =0x0814F299
	ldr r1, [sp, #0x010]
	str r0, [r1, #0x00]
	b _0814F286
_0814F244: .4byte 0xFFFFEE00
_0814F248: .4byte sub_814F298
_0814F24C:
	adds r0, r5, #0x0
	bl sub_813B564
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814F286
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x02
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r10
	ldrh r4, [r0, #0x30]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	add r0, r10
	movs r1, #0x00
	ldsh r2, [r0, r1]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_813A5C8
_0814F286:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_814F298
sub_814F298:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	mov r12, r1
	adds r5, r2, #0x0
	movs r4, #0xEA
	lsls r4, r4, #0x01
	add r4, r12
	ldrh r0, [r4, #0x00]
	cmp r0, #0x01
	beq _0814F2D6
	cmp r0, #0x01
	bgt _0814F2B6
	cmp r0, #0x00
	beq _0814F2BC
	b _0814F342
_0814F2B6:
	cmp r0, #0x02
	beq _0814F2FC
	b _0814F342
_0814F2BC:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r12
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814F342
	adds r0, r3, #0x0
	mov r1, r12
	movs r2, #0x01
	b _0814F2EE
_0814F2D6:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r12
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814F342
	adds r0, r3, #0x0
	mov r1, r12
	movs r2, #0x02
_0814F2EE:
	movs r3, #0x01
	bl sub_814FDEC
	ldrh r0, [r4, #0x00]
	adds r0, #0x01
	strh r0, [r4, #0x00]
	b _0814F342
_0814F2FC:
	movs r0, #0xA5
	lsls r0, r0, #0x02
	add r0, r12
	ldr r0, [r0, #0x00]
	movs r1, #0x2C
	ldsh r0, [r0, r1]
	cmp r0, #0x5F
	ble _0814F342
	ldr r4, _0814F348 @ =0x0000020D
	mov r0, r12
	adds r3, r0, r4
	ldrb r2, [r3, #0x00]
	movs r1, #0x05
	negs r1, r1
	adds r0, r1, #0x0
	ands r0, r2
	strb r0, [r3, #0x00]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	add r0, r12
	ldr r0, [r0, #0x00]
	adds r0, r0, r4
	ldrb r2, [r0, #0x00]
	ands r1, r2
	strb r1, [r0, #0x00]
	movs r2, #0x85
	lsls r2, r2, #0x02
	add r2, r12
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _0814F34C @ =0x0814F351
	str r0, [r5, #0x00]
_0814F342:
	pop {r4, r5}
	pop {r0}
	bx r0
_0814F348: .4byte 0x0000020D
_0814F34C: .4byte sub_814F350
	thumb_func_start sub_814F350
sub_814F350:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x02C
	adds r3, r0, #0x0
	mov r9, r1
	str r2, [sp, #0x018]
	mov r0, r9
	adds r0, #0x58
	str r0, [sp, #0x01C]
	movs r7, #0xD1
	lsls r7, r7, #0x02
	add r7, r9
	ldr r5, [r7, #0x00]
	movs r6, #0x80
	lsls r6, r6, #0x01
	adds r1, r5, r6
	str r1, [sp, #0x020]
	movs r2, #0x80
	lsls r2, r2, #0x02
	adds r4, r3, r2
	ldr r0, [r4, #0x00]
	str r0, [sp, #0x024]
	movs r1, #0xEA
	lsls r1, r1, #0x01
	add r1, r9
	str r1, [sp, #0x028]
	ldrh r1, [r1, #0x00]
	cmp r1, #0x05
	bne _0814F392
	b _0814F83E
_0814F392:
	cmp r1, #0x05
	bgt _0814F3AA
	cmp r1, #0x03
	bne _0814F39C
	b _0814F5CC
_0814F39C:
	cmp r1, #0x03
	ble _0814F3A2
	b _0814F6E4
_0814F3A2:
	cmp r1, #0x02
	beq _0814F3D4
	bl _0814FC20
_0814F3AA:
	movs r0, #0x80
	lsls r0, r0, #0x03
	cmp r1, r0
	bne _0814F3B4
	b _0814FB8C
_0814F3B4:
	cmp r1, r0
	bgt _0814F3C2
	cmp r1, #0x06
	bne _0814F3BE
	b _0814FA4A
_0814F3BE:
	bl _0814FC20
_0814F3C2:
	ldr r0, _0814F3D0 @ =0x00000401
	cmp r1, r0
	bne _0814F3CC
	bl _0814FBD0
_0814F3CC:
	bl _0814FC20
_0814F3D0:
	lsls r1, r0, #0x10
	lsls r0, r0, #0x00
_0814F3D4:
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x64
	bl sub_81DD77C
	cmp r0, #0x3B
	bhi _0814F48C
	mov r0, r9
	movs r1, #0x00
	bl sub_814FFAC
	ldr r0, [r7, #0x00]
	movs r4, #0x01
	str r4, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r6, #0x0
	bl sub_8046A90__11FieldObjectiiUsUs
	ldr r0, [r7, #0x00]
	str r4, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r6, #0x0
	bl sub_8046B30__11FieldObjectiiUsUs
	ldr r0, [r7, #0x00]
	bl sub_8046D18__11FieldObject
	ldr r0, [r7, #0x00]
	bl sub_80479A8__11FieldObject
	ldr r0, [r7, #0x00]
	bl sub_8047994__11FieldObject
	ldr r2, [r7, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r7, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r1, r1, r4
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	ldr r6, [sp, #0x020]
	adds r0, r0, r6
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	ldr r2, [r7, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r2, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	movs r1, #0x7F
	ands r0, r1
	subs r1, #0xC0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, [r7, #0x00]
	ldr r2, _0814F488 @ =0x0000020F
	adds r1, r1, r2
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x03
	ldr r3, [sp, #0x028]
	strh r0, [r3, #0x00]
	b _0814FC20
_0814F488:
	lsls r7, r1, #0x08
	lsls r0, r0, #0x00
_0814F48C:
	ldr r2, [r7, #0x00]
	movs r4, #0x83
	lsls r4, r4, #0x02
	adds r2, r2, r4
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	movs r1, #0x80
	orrs r0, r1
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	mov r0, r9
	movs r1, #0x01
	bl sub_814FFAC
	ldr r1, [r7, #0x00]
	ldr r6, _0814F5B8 @ =0x0000020F
	adds r1, r1, r6
	ldrb r0, [r1, #0x00]
	movs r2, #0x04
	orrs r0, r2
	strb r0, [r1, #0x00]
	movs r0, #0x03
	bl sub_8150244
	adds r4, r0, #0x0
	ldr r0, [r7, #0x00]
	lsls r4, r4, #0x10
	asrs r4, r4, #0x10
	movs r5, #0x01
	str r5, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r4, #0x0
	bl sub_8046A90__11FieldObjectiiUsUs
	ldr r0, [r7, #0x00]
	str r5, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	adds r3, r4, #0x0
	bl sub_8046B30__11FieldObjectiiUsUs
	ldr r0, [r7, #0x00]
	bl sub_8046D18__11FieldObject
	ldr r0, [r7, #0x00]
	bl sub_80479A8__11FieldObject
	ldr r0, [r7, #0x00]
	bl sub_8047994__11FieldObject
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r7, #0x00]
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x020]
	adds r0, r0, r2
	ldrh r0, [r0, #0x10]
	movs r3, #0xB7
	lsls r3, r3, #0x02
	adds r1, r1, r3
	strh r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r7, #0x00]
	movs r4, #0x92
	lsls r4, r4, #0x02
	adds r1, r1, r4
	lsls r0, r0, #0x01
	ldr r6, [sp, #0x020]
	adds r0, r0, r6
	movs r2, #0x18
	ldsh r0, [r0, r2]
	str r0, [r1, #0x00]
	ldr r1, [r7, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r4, [sp, #0x024]
	ldr r1, [r4, #0x0C]
	mov r6, r9
	ldr r0, [r6, #0x0C]
	subs r6, r1, r0
	ldr r1, [r4, #0x10]
	mov r2, r9
	ldr r0, [r2, #0x10]
	subs r1, r1, r0
	mov r8, r1
	ldr r3, _0814F5BC @ =0x03001038
	mov r10, r3
	adds r0, r6, #0x0
	muls r0, r6
	adds r4, r1, #0x0
	mov r1, r8
	muls r1, r4
	adds r0, r0, r1
	ldr r1, [r3, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _0814F576
	adds r0, #0xFF
_0814F576:
	asrs r5, r0, #0x08
	ldr r4, _0814F5C0 @ =0x0819832C
	ldr r0, _0814F5C4 @ =0x08198220
	subs r4, r4, r0
	mov r0, r10
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	ldr r2, _0814F5C8 @ =0x00000242
	adds r1, r1, r2
	strh r0, [r1, #0x00]
	mov r3, r10
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	mov r0, r8
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	movs r4, #0x91
	lsls r4, r4, #0x02
	adds r1, r1, r4
	strh r0, [r1, #0x00]
	ldr r6, [sp, #0x028]
	ldrh r0, [r6, #0x00]
	adds r0, #0x01
	strh r0, [r6, #0x00]
	b _0814FC20
	.byte 0x00, 0x00
_0814F5B8: .4byte 0x0000020F
_0814F5BC: .4byte 0x03001038
_0814F5C0: .4byte 0x0819832C
_0814F5C4: .4byte 0x08198220
_0814F5C8: .4byte 0x00000242
_0814F5CC:
	ldr r1, _0814F6D8 @ =0x00000242
	adds r0, r5, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x0C]
	adds r0, r0, r1
	str r0, [r5, #0x0C]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r6, #0x00
	ldsh r1, [r0, r6]
	ldr r0, [r5, #0x10]
	adds r0, r0, r1
	str r0, [r5, #0x10]
	adds r3, #0x98
	adds r2, r5, r3
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r5, #0x18]
	adds r0, r0, r1
	str r0, [r5, #0x18]
	movs r1, #0x92
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	subs r0, r0, r1
	strh r0, [r2, #0x00]
	ldr r0, [r7, #0x00]
	adds r0, r0, r3
	movs r2, #0x00
	ldsh r0, [r0, r2]
	cmp r0, #0x00
	ble _0814F614
	b _0814FC20
_0814F614:
	movs r0, #0x03
	bl sub_8150244
	lsls r0, r0, #0x10
	asrs r1, r0, #0x10
	lsrs r0, r0, #0x1F
	adds r1, r1, r0
	lsls r1, r1, #0x0F
	lsrs r1, r1, #0x10
	ldr r0, [r7, #0x00]
	str r1, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x05
	bl sub_8046A90__11FieldObjectiiUsUs
	movs r0, #0x03
	bl sub_8150244
	lsls r0, r0, #0x10
	asrs r1, r0, #0x10
	lsrs r0, r0, #0x1F
	adds r1, r1, r0
	lsls r1, r1, #0x0F
	lsrs r1, r1, #0x10
	ldr r0, [r7, #0x00]
	str r1, [sp, #0x000]
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x05
	bl sub_8046B30__11FieldObjectiiUsUs
	movs r1, #0xE8
	lsls r1, r1, #0x01
	add r1, r9
	movs r0, #0x1E
	strh r0, [r1, #0x00]
	ldr r2, [r7, #0x00]
	movs r3, #0x85
	lsls r3, r3, #0x02
	adds r2, r2, r3
	ldrb r1, [r2, #0x00]
	subs r0, #0x26
	ands r0, r1
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	ldr r1, [r7, #0x00]
	movs r6, #0xA5
	lsls r6, r6, #0x02
	adds r1, r1, r6
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	ldr r2, [sp, #0x020]
	adds r0, r0, r2
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r3, [sp, #0x020]
	adds r0, r0, r3
	ldrh r0, [r0, #0x28]
	movs r1, #0xE9
	lsls r1, r1, #0x01
	add r1, r9
	strh r0, [r1, #0x00]
	ldr r0, _0814F6DC @ =0x0813B1E9
	ldr r6, [sp, #0x018]
	str r0, [r6, #0x00]
	ldr r0, _0814F6E0 @ =0x0814F351
	str r0, [r6, #0x0C]
	ldr r0, [r7, #0x00]
	movs r1, #0xB3
	lsls r1, r1, #0x02
	adds r0, r0, r1
	ldr r1, [r4, #0x00]
	ldr r1, [r1, #0x0C]
	str r1, [r0, #0x00]
	ldr r0, [r7, #0x00]
	movs r2, #0xB4
	lsls r2, r2, #0x02
	adds r0, r0, r2
	ldr r1, [r4, #0x00]
	ldr r1, [r1, #0x10]
	str r1, [r0, #0x00]
	b _0814FBC2
_0814F6D8: .4byte 0x00000242
_0814F6DC: .4byte sub_813B1E8
_0814F6E0: .4byte sub_814F350
_0814F6E4:
	movs r4, #0xB3
	lsls r4, r4, #0x02
	adds r1, r5, r4
	ldr r6, [sp, #0x024]
	ldr r0, [r6, #0x0C]
	ldr r4, [r1, #0x00]
	subs r0, r0, r4
	movs r1, #0x14
	bl __divsi3
	adds r6, r4, r0
	movs r0, #0xB4
	lsls r0, r0, #0x02
	adds r1, r5, r0
	ldr r2, [sp, #0x024]
	ldr r0, [r2, #0x10]
	ldr r4, [r1, #0x00]
	subs r0, r0, r4
	movs r1, #0x14
	bl __divsi3
	adds r4, r4, r0
	mov r8, r4
	ldr r3, [sp, #0x024]
	ldr r4, [r3, #0x14]
	ldr r0, [r3, #0x18]
	adds r4, r4, r0
	movs r0, #0xF0
	lsls r0, r0, #0x04
	adds r4, r4, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r1, [sp, #0x020]
	adds r0, r0, r1
	ldrh r1, [r0, #0x00]
	ldr r0, [r7, #0x00]
	str r1, [sp, #0x000]
	add r2, sp, #0x004
	movs r1, #0x00
	strb r1, [r2, #0x00]
	adds r1, r6, #0x0
	mov r2, r8
	adds r3, r4, #0x0
	bl sub_813A44C
	ldr r3, [r7, #0x00]
	ldr r2, _0814F7E0 @ =0x00000242
	mov r10, r2
	adds r0, r3, r2
	movs r4, #0x00
	ldsh r0, [r0, r4]
	cmp r0, #0x00
	beq _0814F766
	movs r6, #0x91
	lsls r6, r6, #0x02
	adds r1, r3, r6
	movs r2, #0x00
	ldsh r0, [r1, r2]
	cmp r0, #0x00
	bne _0814F7F0
_0814F766:
	ldr r4, [sp, #0x024]
	ldr r1, [r4, #0x0C]
	ldr r0, [r3, #0x0C]
	subs r6, r1, r0
	ldr r1, [r4, #0x10]
	ldr r0, [r3, #0x10]
	subs r1, r1, r0
	mov r8, r1
	ldr r4, _0814F7E4 @ =0x03001038
	adds r0, r6, #0x0
	muls r0, r6
	adds r2, r1, #0x0
	mov r1, r8
	muls r1, r2
	adds r0, r0, r1
	ldr r1, [r4, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _0814F790
	adds r0, #0xFF
_0814F790:
	asrs r5, r0, #0x08
	ldr r0, [r7, #0x00]
	add r0, r10
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bne _0814F7B6
	ldr r0, _0814F7E8 @ =0x0819832C
	ldr r1, _0814F7EC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r4, #0x00]
	adds r2, r2, r0
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	add r1, r10
	strh r0, [r1, #0x00]
_0814F7B6:
	ldr r0, [r7, #0x00]
	movs r6, #0x91
	lsls r6, r6, #0x02
	adds r0, r0, r6
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bne _0814F830
	ldr r0, _0814F7E8 @ =0x0819832C
	ldr r1, _0814F7EC @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r4, #0x00]
	adds r2, r2, r0
	mov r0, r8
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	adds r1, r1, r6
	strh r0, [r1, #0x00]
	b _0814F830
_0814F7E0: .4byte 0x00000242
_0814F7E4: .4byte 0x03001038
_0814F7E8: .4byte 0x0819832C
_0814F7EC: .4byte 0x08198220
_0814F7F0:
	ldr r5, _0814F890 @ =0x03001038
	ldr r4, _0814F894 @ =0x0819832C
	ldr r0, _0814F898 @ =0x08198220
	subs r4, r4, r0
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	movs r3, #0x00
	ldsh r0, [r1, r3]
	movs r1, #0x02
	bl _call_via_r2
	ldr r2, [r7, #0x00]
	add r2, r10
	ldrh r1, [r2, #0x00]
	subs r1, r1, r0
	strh r1, [r2, #0x00]
	ldr r2, [r5, #0x00]
	adds r2, r2, r4
	ldr r0, [r7, #0x00]
	movs r4, #0x91
	lsls r4, r4, #0x02
	adds r0, r0, r4
	movs r6, #0x00
	ldsh r0, [r0, r6]
	movs r1, #0x02
	bl _call_via_r2
	ldr r2, [r7, #0x00]
	adds r2, r2, r4
	ldrh r1, [r2, #0x00]
	subs r1, r1, r0
	strh r1, [r2, #0x00]
_0814F830:
	ldr r0, [sp, #0x01C]
	movs r2, #0xBE
	lsls r2, r2, #0x01
	adds r1, r0, r2
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
_0814F83E:
	add r0, sp, #0x008
	mov r1, r9
	movs r2, #0x28
	movs r3, #0x10
	bl sub_8139BB0
	add r1, sp, #0x008
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x00]
	negs r0, r0
	strh r0, [r1, #0x00]
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x06]
	negs r0, r0
	strh r0, [r1, #0x06]
	ldr r3, [sp, #0x01C]
	movs r4, #0xBF
	lsls r4, r4, #0x01
	adds r3, r3, r4
	mov r10, r3
	ldrb r1, [r3, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	bne _0814F8A0
	ldr r3, _0814F89C @ =0x00007FFF
	str r3, [sp, #0x000]
	add r0, sp, #0x008
	mov r1, r9
	ldr r2, [sp, #0x024]
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0814F958
	mov r6, r10
	ldrb r0, [r6, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r6, #0x00]
	b _0814F958
_0814F890: .4byte 0x03001038
_0814F894: .4byte 0x0819832C
_0814F898: .4byte 0x08198220
_0814F89C: .4byte 0x00007FFF
_0814F8A0:
	ldr r3, _0814F944 @ =0x00007FFF
	str r3, [sp, #0x000]
	add r0, sp, #0x008
	mov r1, r9
	ldr r2, [sp, #0x024]
	bl sub_80FBB50
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814F958
	ldr r1, [sp, #0x01C]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r0, r1, r2
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	bne _0814F958
	movs r7, #0xD1
	lsls r7, r7, #0x02
	add r7, r9
	ldr r2, [r7, #0x00]
	ldr r3, [sp, #0x024]
	ldr r1, [r3, #0x0C]
	ldr r0, [r2, #0x0C]
	subs r6, r1, r0
	ldr r1, [r3, #0x10]
	ldr r0, [r2, #0x10]
	subs r1, r1, r0
	mov r8, r1
	ldr r4, _0814F948 @ =0x03001038
	mov r9, r4
	adds r0, r6, #0x0
	muls r0, r6
	adds r2, r1, #0x0
	mov r1, r8
	muls r1, r2
	adds r0, r0, r1
	ldr r1, [r4, #0x00]
	bl _call_via_r1
	cmp r0, #0x00
	bge _0814F8F6
	adds r0, #0xFF
_0814F8F6:
	asrs r5, r0, #0x08
	ldr r4, _0814F94C @ =0x0819832C
	ldr r0, _0814F950 @ =0x08198220
	subs r4, r4, r0
	mov r3, r9
	ldr r2, [r3, #0x00]
	adds r2, r2, r4
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	ldr r6, _0814F954 @ =0x00000242
	adds r1, r1, r6
	strh r0, [r1, #0x00]
	mov r0, r9
	ldr r2, [r0, #0x00]
	adds r2, r2, r4
	mov r0, r8
	adds r1, r5, #0x0
	bl _call_via_r2
	ldr r1, [r7, #0x00]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r1, r1, r2
	strh r0, [r1, #0x00]
	mov r3, r10
	ldrb r1, [r3, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	ldr r4, [sp, #0x01C]
	subs r6, #0xC6
	adds r1, r4, r6
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	b _0814FC62
_0814F944: .4byte 0x00007FFF
_0814F948: .4byte 0x03001038
_0814F94C: .4byte 0x0819832C
_0814F950: .4byte 0x08198220
_0814F954: .4byte 0x00000242
_0814F958:
	movs r4, #0xD1
	lsls r4, r4, #0x02
	add r4, r9
	ldr r1, [r4, #0x00]
	ldr r2, _0814FA20 @ =0x00000242
	adds r0, r1, r2
	movs r3, #0x00
	ldsh r2, [r0, r3]
	ldr r0, [r1, #0x0C]
	adds r0, r0, r2
	str r0, [r1, #0x0C]
	ldr r1, [r4, #0x00]
	movs r6, #0x91
	lsls r6, r6, #0x02
	adds r0, r1, r6
	movs r3, #0x00
	ldsh r2, [r0, r3]
	ldr r0, [r1, #0x10]
	adds r0, r0, r2
	str r0, [r1, #0x10]
	ldr r1, [r4, #0x00]
	adds r6, #0x98
	adds r0, r1, r6
	movs r3, #0x00
	ldsh r2, [r0, r3]
	ldr r0, [r1, #0x18]
	adds r0, r0, r2
	str r0, [r1, #0x18]
	ldr r0, [r4, #0x00]
	bl sub_8046D18__11FieldObject
	ldr r1, [r4, #0x00]
	movs r5, #0xA5
	lsls r5, r5, #0x02
	adds r0, r1, r5
	ldr r0, [r0, #0x00]
	movs r6, #0x04
	ldsh r0, [r0, r6]
	cmp r0, #0xA0
	bgt _0814F9BE
	adds r0, r1, #0x0
	bl sub_80479A8__11FieldObject
	ldr r0, [sp, #0x01C]
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r0, r1
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814F9BE:
	ldr r1, [r4, #0x00]
	adds r0, r1, r5
	ldr r0, [r0, #0x00]
	movs r2, #0x06
	ldsh r0, [r0, r2]
	cmp r0, #0xA0
	bgt _0814F9E2
	adds r0, r1, #0x0
	bl sub_8047994__11FieldObject
	ldr r3, [sp, #0x01C]
	movs r6, #0xBF
	lsls r6, r6, #0x01
	adds r2, r3, r6
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814F9E2:
	ldr r2, [r4, #0x00]
	movs r1, #0x83
	lsls r1, r1, #0x02
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0814FA14
	ldr r3, _0814FA24 @ =0x00000216
	adds r0, r2, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0814FA14
	ldr r4, [sp, #0x01C]
	movs r6, #0xBF
	lsls r6, r6, #0x01
	adds r0, r4, r6
	ldrb r1, [r0, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x0C
	bne _0814FA28
_0814FA14:
	ldr r0, [sp, #0x01C]
	movs r1, #0xBF
	lsls r1, r1, #0x01
	adds r2, r0, r1
	b _0814FAFC
	.byte 0x00, 0x00
_0814FA20: .4byte 0x00000242
_0814FA24: .4byte 0x00000216
_0814FA28:
	ldr r0, [sp, #0x01C]
	movs r2, #0xBC
	lsls r2, r2, #0x01
	adds r1, r0, r2
	ldrh r0, [r1, #0x00]
	cmp r0, #0x00
	beq _0814FA3A
	subs r0, #0x01
	strh r0, [r1, #0x00]
_0814FA3A:
	ldr r3, [sp, #0x01C]
	movs r4, #0xBE
	lsls r4, r4, #0x01
	adds r1, r3, r4
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	b _0814FC20
_0814FA4A:
	ldr r6, _0814FB74 @ =0x00000242
	adds r0, r5, r6
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r5, #0x0C]
	adds r0, r0, r1
	str r0, [r5, #0x0C]
	movs r3, #0x91
	lsls r3, r3, #0x02
	adds r0, r5, r3
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r5, #0x10]
	adds r0, r0, r1
	str r0, [r5, #0x10]
	adds r0, r5, #0x0
	bl sub_8046D18__11FieldObject
	ldr r1, [r7, #0x00]
	movs r4, #0xA5
	lsls r4, r4, #0x02
	adds r0, r1, r4
	ldr r0, [r0, #0x00]
	movs r6, #0x04
	ldsh r0, [r0, r6]
	cmp r0, #0xA0
	bgt _0814FA94
	adds r0, r1, #0x0
	bl sub_80479A8__11FieldObject
	movs r2, #0xEB
	lsls r2, r2, #0x01
	add r2, r9
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814FA94:
	ldr r1, [r7, #0x00]
	adds r0, r1, r4
	ldr r0, [r0, #0x00]
	movs r2, #0x06
	ldsh r0, [r0, r2]
	cmp r0, #0xA0
	bgt _0814FAB6
	adds r0, r1, #0x0
	bl sub_8047994__11FieldObject
	movs r2, #0xEB
	lsls r2, r2, #0x01
	add r2, r9
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
_0814FAB6:
	ldr r2, [r7, #0x00]
	movs r3, #0x83
	lsls r3, r3, #0x02
	adds r0, r2, r3
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0814FAE8
	ldr r4, _0814FB78 @ =0x00000216
	adds r0, r2, r4
	ldrb r1, [r0, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _0814FAE8
	movs r0, #0xEB
	lsls r0, r0, #0x01
	add r0, r9
	ldrb r1, [r0, #0x00]
	movs r0, #0x0C
	ands r0, r1
	cmp r0, #0x0C
	beq _0814FAE8
	b _0814FC20
_0814FAE8:
	ldr r2, _0814FB7C @ =0x0000020D
	add r2, r9
	ldrb r0, [r2, #0x00]
	movs r1, #0x04
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r6, [sp, #0x01C]
	movs r0, #0xBF
	lsls r0, r0, #0x01
	adds r2, r6, r0
_0814FAFC:
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	movs r1, #0x05
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r5, #0xD1
	lsls r5, r5, #0x02
	add r5, r9
	ldr r0, [r5, #0x00]
	mov r2, r9
	ldr r1, [r2, #0x0C]
	ldr r2, [r2, #0x10]
	mov r4, r9
	ldr r3, [r4, #0x14]
	ldr r4, [r4, #0x18]
	adds r3, r3, r4
	movs r4, #0x01
	str r4, [sp, #0x000]
	movs r4, #0x00
	str r4, [sp, #0x004]
	bl sub_8047F60__11FieldObjectiiiii
	ldr r0, [r5, #0x00]
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	ldr r0, [r5, #0x00]
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	lsls r0, r0, #0x01
	ldr r6, [sp, #0x020]
	adds r0, r0, r6
	ldrh r0, [r0, #0x28]
	ldr r2, [sp, #0x01C]
	movs r3, #0xBD
	lsls r3, r3, #0x01
	adds r1, r2, r3
	strh r0, [r1, #0x00]
	ldr r0, _0814FB80 @ =0x0813B1E9
	ldr r4, [sp, #0x018]
	str r0, [r4, #0x00]
	ldr r0, _0814FB84 @ =0x0813B361
	str r0, [r4, #0x0C]
	movs r6, #0xA6
	lsls r6, r6, #0x01
	adds r1, r2, r6
	ldr r0, _0814FB88 @ =0x0814F06D
	str r0, [r1, #0x00]
	b _0814FC64
	.byte 0x00, 0x00
_0814FB74: .4byte 0x00000242
_0814FB78: .4byte 0x00000216
_0814FB7C: .4byte 0x0000020D
_0814FB80: .4byte sub_813B1E8
_0814FB84: .4byte sub_813B360
_0814FB88: .4byte sub_814F06C
_0814FB8C:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0814FC20
	adds r0, r5, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	ldr r0, [r7, #0x00]
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	movs r1, #0xE9
	lsls r1, r1, #0x01
	add r1, r9
	movs r0, #0x0F
	strh r0, [r1, #0x00]
	ldr r2, [sp, #0x018]
	ldr r0, [r2, #0x00]
	str r0, [r2, #0x0C]
	ldr r0, _0814FBCC @ =0x0813B1E9
	str r0, [r2, #0x00]
_0814FBC2:
	ldr r3, [sp, #0x028]
	ldrh r0, [r3, #0x00]
	adds r0, #0x01
	strh r0, [r3, #0x00]
	b _0814FC20
_0814FBCC: .4byte sub_813B1E8
_0814FBD0:
	.byte 0x18, 0x1C, 0x49, 0x46, 0x02, 0x22, 0x00, 0x23, 0x00, 0xF0, 0x08, 0xF9, 0x85, 0x22, 0x92, 0x00
	.byte 0x4A, 0x44, 0x11, 0x78, 0x08, 0x20, 0x40, 0x42, 0x08, 0x40, 0x01, 0x21, 0x08, 0x43, 0x10, 0x70
	.byte 0xA5, 0x20, 0x80, 0x00, 0x48, 0x44, 0x02, 0x68, 0x91, 0x7C, 0x07, 0x20, 0x40, 0x42, 0x08, 0x40
	.byte 0x90, 0x74, 0xE9, 0x21, 0x49, 0x00, 0x49, 0x44, 0x3C, 0x20, 0x08, 0x80, 0x19, 0x48, 0x06, 0x9C
	.byte 0x20, 0x60, 0x19, 0x48, 0xE0, 0x60, 0xD2, 0x21, 0x49, 0x00, 0x49, 0x44, 0x17, 0x48, 0x08, 0x60
_0814FC20:
	movs r5, #0xA5
	lsls r5, r5, #0x02
	add r5, r9
	ldr r0, [r5, #0x00]
	movs r6, #0x06
	ldsh r0, [r0, r6]
	bl sub_81501E4
	movs r4, #0xD1
	lsls r4, r4, #0x02
	add r4, r9
	ldr r1, [r4, #0x00]
	ldr r2, _0814FC80 @ =0x00000272
	adds r1, r1, r2
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	movs r3, #0x06
	ldsh r0, [r0, r3]
	bl sub_8150178
	ldr r1, [r4, #0x00]
	movs r6, #0x9D
	lsls r6, r6, #0x02
	adds r1, r1, r6
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x00]
	movs r1, #0x06
	ldsh r0, [r0, r1]
	bl sub_8150118
	ldr r1, [r4, #0x00]
	ldr r2, _0814FC84 @ =0x00000276
	adds r1, r1, r2
_0814FC62:
	strh r0, [r1, #0x00]
_0814FC64:
	add sp, #0x02C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0xE9, 0xB1, 0x13, 0x08, 0x61, 0xB3, 0x13, 0x08, 0x6D, 0xF0, 0x14, 0x08
_0814FC80: .4byte 0x00000272
_0814FC84: .4byte 0x00000276
	thumb_func_start sub_814FC88
sub_814FC88:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x008
	adds r7, r0, #0x0
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r4, r7, r0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	ldr r1, [r0, #0x0C]
	ldr r2, [r0, #0x10]
	ldr r3, [r0, #0x14]
	ldr r0, [r0, #0x18]
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r5, #0x00
	str r5, [sp, #0x004]
	adds r0, r7, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r6, #0x04
	orrs r0, r6
	strb r0, [r2, #0x00]
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r5, [sp, #0x000]
	movs r1, #0x0C
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, _0814FDDC @ =0x0000020D
	adds r2, r7, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	subs r1, #0x20
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _0814FDE0 @ =0x0000020E
	adds r2, r7, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x83
	lsls r0, r0, #0x02
	adds r2, r7, r0
	ldr r0, [r2, #0x00]
	ldr r1, _0814FDE4 @ =0xFFFC7FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x08
	orrs r0, r1
	str r0, [r2, #0x00]
	ldr r2, _0814FDE8 @ =0x0000020F
	adds r1, r7, r2
	ldrb r0, [r1, #0x00]
	orrs r0, r6
	strb r0, [r1, #0x00]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r7, r1
	ldr r5, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x1C
	subs r2, #0xFF
	adds r1, r7, r2
	movs r2, #0x04
	bl CpuSet
	adds r0, r5, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x18]
	adds r0, r5, #0x0
	adds r0, #0x25
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x1A]
	adds r0, r5, #0x0
	adds r0, #0x26
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x1C]
	adds r0, r5, #0x0
	adds r0, #0x27
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x1E]
	adds r0, r5, #0x0
	adds r0, #0x28
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x08]
	adds r0, r5, #0x0
	adds r0, #0x29
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x0A]
	adds r0, r5, #0x0
	adds r0, #0x2A
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x0C]
	adds r0, r5, #0x0
	adds r0, #0x2B
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x0E]
	adds r0, r5, #0x0
	adds r0, #0x2C
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x28]
	adds r0, r5, #0x0
	adds r0, #0x2D
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x2A]
	adds r0, r5, #0x0
	adds r0, #0x2E
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x2C]
	adds r0, r5, #0x0
	adds r0, #0x2F
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	strh r0, [r4, #0x2E]
	adds r0, r5, #0x0
	adds r0, #0x30
	adds r1, r4, #0x0
	movs r2, #0x04
	bl CpuSet
	add sp, #0x008
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0814FDDC: .4byte 0x0000020D
_0814FDE0: .4byte 0x0000020E
_0814FDE4: .4byte 0xFFFC7FFF
_0814FDE8: .4byte 0x0000020F
	thumb_func_start sub_814FDEC
sub_814FDEC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x004
	adds r7, r0, #0x0
	adds r6, r1, #0x0
	adds r4, r3, #0x0
	lsls r2, r2, #0x10
	lsrs r2, r2, #0x10
	mov r8, r2
	lsls r4, r4, #0x18
	lsrs r4, r4, #0x18
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	cmp r4, #0x00
	beq _0814FEE8
	adds r0, r7, #0x0
	mov r1, sp
	bl sub_80FBD44
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0814FE54
	mov r0, sp
	ldrb r0, [r0, #0x00]
	b _0814FE60
_0814FE54:
	movs r1, #0x82
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1E
	lsrs r0, r0, #0x1F
_0814FE60:
	lsls r0, r0, #0x02
	adds r0, r0, r7
	ldr r2, [r0, #0x28]
	ldr r1, [r2, #0x0C]
	ldr r0, [r6, #0x0C]
	subs r4, r1, r0
	ldr r1, [r2, #0x10]
	ldr r0, [r6, #0x10]
	subs r2, r1, r0
	adds r1, r4, #0x0
	cmp r4, #0x00
	bge _0814FE7A
	negs r1, r4
_0814FE7A:
	adds r0, r2, #0x0
	cmp r2, #0x00
	bge _0814FE82
	negs r0, r2
_0814FE82:
	cmp r1, r0
	ble _0814FEC0
	movs r0, #0xA5
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldr r0, [r2, #0x00]
	adds r0, #0x21
	movs r1, #0x01
	strb r1, [r0, #0x00]
	ldr r3, [r2, #0x00]
	lsrs r1, r4, #0x1F
	lsls r1, r1, #0x06
	ldrb r2, [r3, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x11]
	movs r3, #0x02
	cmp r4, #0x00
	bge _0814FEAE
	movs r3, #0x06
_0814FEAE:
	adds r2, r6, #0x0
	adds r2, #0x24
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	orrs r0, r3
	strb r0, [r2, #0x00]
	b _0814FEE8
_0814FEC0:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r6, r1
	ldr r1, [r0, #0x00]
	mvns r2, r2
	asrs r2, r2, #0x1F
	movs r3, #0x02
	adds r0, r2, #0x0
	ands r0, r3
	adds r1, #0x21
	strb r0, [r1, #0x00]
	movs r0, #0x04
	adds r3, r6, #0x0
	adds r3, #0x24
	ands r2, r0
	ldrb r1, [r3, #0x00]
	subs r0, #0x0C
	ands r0, r1
	orrs r0, r2
	strb r0, [r3, #0x00]
_0814FEE8:
	mov r2, r8
	cmp r2, #0x01
	beq _0814FF2C
	cmp r2, #0x01
	bgt _0814FEF8
	cmp r2, #0x00
	beq _0814FF00
	b _0814FF98
_0814FEF8:
	mov r0, r8
	cmp r0, #0x02
	beq _0814FF58
	b _0814FF98
_0814FF00:
	ldr r2, _0814FF24 @ =0x083A05EC
	ldr r1, _0814FF28 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x04
	b _0814FF7A
_0814FF24: .4byte 0x083A05EC
_0814FF28: .4byte 0x00000216
_0814FF2C:
	ldr r2, _0814FF50 @ =0x083A05EC
	ldr r1, _0814FF54 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x08
	b _0814FF7A
_0814FF50: .4byte 0x083A05EC
_0814FF54: .4byte 0x00000216
_0814FF58:
	ldr r2, _0814FFA4 @ =0x083A05EC
	ldr r1, _0814FFA8 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r1, [r1, #0x00]
	adds r1, #0x0C
_0814FF7A:
	adds r0, r6, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r6, r2
	ldr r2, [r0, #0x00]
	ldrb r1, [r2, #0x12]
	movs r0, #0x07
	negs r0, r0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r2, #0x12]
_0814FF98:
	add sp, #0x004
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0814FFA4: .4byte 0x083A05EC
_0814FFA8: .4byte 0x00000216
	thumb_func_start sub_814FFAC
sub_814FFAC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x008
	adds r4, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	mov r8, r1
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r7, [r0, #0x00]
	mov r0, r8
	cmp r0, #0x00
	beq _0815001C
	ldr r2, _0814FFF8 @ =0x083A05EC
	ldr r1, _0814FFFC @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _08150000
	cmp r0, #0x01
	ble _08150044
	cmp r0, #0x02
	beq _08150014
	b _08150058
_0814FFF8: .4byte 0x083A05EC
_0814FFFC: .4byte 0x00000216
_08150000:
	ldr r0, [r4, #0x0C]
	movs r1, #0x90
	lsls r1, r1, #0x05
	adds r6, r0, r1
	ldr r0, [r4, #0x10]
	ldr r1, _08150010 @ =0xFFFFFA00
	adds r5, r0, r1
	b _08150096
_08150010: .4byte 0xFFFFFA00
_08150014:
	ldr r0, [r4, #0x0C]
	movs r1, #0xA0
	lsls r1, r1, #0x03
	b _08150092
_0815001C:
	ldr r2, _0815004C @ =0x083A05EC
	ldr r1, _08150050 @ =0x00000216
	adds r0, r4, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	cmp r0, #0x01
	beq _08150074
	cmp r0, #0x01
	bgt _08150054
_08150044:
	cmp r0, #0x00
	beq _0815005E
	b _08150096
	.byte 0x00, 0x00
_0815004C: .4byte 0x083A05EC
_08150050: .4byte 0x00000216
_08150054:
	cmp r0, #0x02
	beq _0815007C
_08150058:
	cmp r0, #0x03
	beq _0815008E
	b _08150096
_0815005E:
	ldr r0, [r4, #0x0C]
	ldr r1, _0815006C @ =0xFFFFFA00
	adds r6, r0, r1
	ldr r0, [r4, #0x10]
	ldr r1, _08150070 @ =0xFFFFEB00
	adds r5, r0, r1
	b _08150096
_0815006C: .4byte 0xFFFFFA00
_08150070: .4byte 0xFFFFEB00
_08150074:
	ldr r0, [r4, #0x0C]
	movs r1, #0x90
	lsls r1, r1, #0x05
	b _08150092
_0815007C:
	ldr r0, [r4, #0x0C]
	movs r1, #0xA0
	lsls r1, r1, #0x03
	adds r6, r0, r1
	ldr r0, [r4, #0x10]
	movs r1, #0xA0
	lsls r1, r1, #0x04
	adds r5, r0, r1
	b _08150096
_0815008E:
	ldr r0, [r4, #0x0C]
	ldr r1, _081500D4 @ =0xFFFFEE00
_08150092:
	adds r6, r0, r1
	ldr r5, [r4, #0x10]
_08150096:
	ldr r3, [r4, #0x14]
	ldr r0, [r4, #0x18]
	adds r3, r3, r0
	movs r0, #0xC0
	lsls r0, r0, #0x03
	adds r3, r3, r0
	movs r0, #0x01
	str r0, [sp, #0x000]
	movs r4, #0x00
	str r4, [sp, #0x004]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_8047F60__11FieldObjectiiiii
	mov r1, r8
	cmp r1, #0x00
	beq _081500D8
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r4, [sp, #0x000]
	movs r1, #0x0C
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	b _081500F0
	.byte 0x00, 0x00
_081500D4: .4byte 0xFFFFEE00
_081500D8:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	mov r1, r8
	str r1, [sp, #0x000]
	movs r1, #0x0D
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
_081500F0:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r7, r1
	ldr r0, [r0, #0x00]
	bl sprite_update__FP6Sprite
	adds r0, r7, #0x0
	movs r1, #0x01
	bl sub_804776C__11FieldObjecti
	adds r0, r7, #0x0
	movs r1, #0x01
	bl setSpriteActive__11FieldObjectUi
	add sp, #0x008
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8150118
sub_8150118:
	push {lr}
	lsls r0, r0, #0x10
	asrs r1, r0, #0x10
	cmp r1, #0xD0
	bgt _08150128
	movs r0, #0x80
	lsls r0, r0, #0x03
	b _08150172
_08150128:
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _08150138
	movs r0, #0x98
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _0815013E
_08150138:
	movs r0, #0xC0
	lsls r0, r0, #0x03
	b _08150172
_0815013E:
	movs r0, #0xB0
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _0815014C
	movs r0, #0xE0
	lsls r0, r0, #0x03
	b _08150172
_0815014C:
	movs r0, #0xC8
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _0815015C
	movs r0, #0xE0
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _08150162
_0815015C:
	movs r0, #0x80
	lsls r0, r0, #0x04
	b _08150172
_08150162:
	movs r0, #0x80
	lsls r0, r0, #0x02
	cmp r1, r0
	ble _0815016E
	movs r0, #0x00
	b _08150172
_0815016E:
	movs r0, #0xA0
	lsls r0, r0, #0x04
_08150172:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8150178
sub_8150178:
	push {lr}
	lsls r0, r0, #0x10
	asrs r1, r0, #0x10
	cmp r1, #0xD0
	bgt _08150188
	movs r0, #0xA0
	lsls r0, r0, #0x03
	b _081501DE
_08150188:
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _08150196
	movs r0, #0xE0
	lsls r0, r0, #0x03
	b _081501DE
_08150196:
	movs r0, #0x98
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _081501A4
	movs r0, #0x90
	lsls r0, r0, #0x04
	b _081501DE
_081501A4:
	movs r0, #0xB0
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _081501B2
	movs r0, #0xB0
	lsls r0, r0, #0x04
	b _081501DE
_081501B2:
	movs r0, #0xC8
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _081501C0
	movs r0, #0xC0
	lsls r0, r0, #0x04
	b _081501DE
_081501C0:
	movs r0, #0xE0
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _081501CE
	movs r0, #0xD0
	lsls r0, r0, #0x04
	b _081501DE
_081501CE:
	movs r0, #0x80
	lsls r0, r0, #0x02
	cmp r1, r0
	ble _081501DA
	movs r0, #0x00
	b _081501DE
_081501DA:
	movs r0, #0xF0
	lsls r0, r0, #0x04
_081501DE:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_81501E4
sub_81501E4:
	push {lr}
	lsls r0, r0, #0x10
	asrs r1, r0, #0x10
	cmp r1, #0xD0
	bgt _081501F4
	movs r0, #0x80
	lsls r0, r0, #0x04
	b _0815023E
_081501F4:
	movs r0, #0x80
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _08150204
	movs r0, #0x98
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _0815020A
_08150204:
	movs r0, #0xA0
	lsls r0, r0, #0x04
	b _0815023E
_0815020A:
	movs r0, #0xB0
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _0815021A
	movs r0, #0xC8
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _08150220
_0815021A:
	movs r0, #0xC0
	lsls r0, r0, #0x04
	b _0815023E
_08150220:
	movs r0, #0xE0
	lsls r0, r0, #0x01
	cmp r1, r0
	bgt _0815022E
	movs r0, #0x90
	lsls r0, r0, #0x05
	b _0815023E
_0815022E:
	movs r0, #0x80
	lsls r0, r0, #0x02
	cmp r1, r0
	ble _0815023A
	movs r0, #0x00
	b _0815023E
_0815023A:
	movs r0, #0xA0
	lsls r0, r0, #0x05
_0815023E:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8150244
sub_8150244:
	push {lr}
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	cmp r0, #0x00
	bne _08150254
	movs r0, #0x80
	lsls r0, r0, #0x01
	b _0815026A
_08150254:
	cmp r0, #0x01
	bne _0815025E
	movs r0, #0xC0
	lsls r0, r0, #0x01
	b _0815026A
_0815025E:
	cmp r0, #0x01
	bgt _08150266
	movs r0, #0x10
	b _0815026A
_08150266:
	movs r0, #0xB0
	lsls r0, r0, #0x01
_0815026A:
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8150270
sub_8150270:
	push {r4, r5, lr}
	add sp, #-0x014
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r2, #0x28
	movs r3, #0x08
	bl sub_8139CAC
	movs r0, #0x30
	str r0, [sp, #0x000]
	add r0, sp, #0x004
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	movs r3, #0x30
	bl sub_80FBB50
	adds r1, r0, #0x0
	lsls r0, r1, #0x18
	cmp r0, #0x00
	beq _0815029E
	movs r1, #0x01
_0815029E:
	adds r0, r1, #0x0
	add sp, #0x014
	pop {r4, r5}
	pop {r1}
	bx r1
	thumb_func_start sub_81502A8
sub_81502A8:
	push {r4, r5, lr}
	adds r5, r1, #0x0
	ldr r0, _08150324 @ =0x0000033E
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xD1
	lsls r0, r0, #0x02
	adds r4, r5, r0
	ldr r1, [r4, #0x00]
	ldr r0, _08150328 @ =0x0000020D
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	bl sub_8139AA0
	ldr r0, [r4, #0x00]
	bl sub_814FC88
	ldr r0, _0815032C @ =0x0000033D
	adds r2, r5, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xE8
	lsls r0, r0, #0x01
	adds r1, r5, r0
	movs r0, #0x00
	strh r0, [r1, #0x00]
	movs r0, #0xEB
	lsls r0, r0, #0x01
	adds r2, r5, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _08150330 @ =0x0813B381
	str r0, [r1, #0x00]
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _08150334 @ =0x0813B361
	str r0, [r1, #0x00]
	movs r0, #0xD2
	lsls r0, r0, #0x01
	adds r1, r5, r0
	ldr r0, _08150338 @ =0x0814F06D
	str r0, [r1, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
_08150324: .4byte 0x0000033E
_08150328: .4byte 0x0000020D
_0815032C: .4byte 0x0000033D
_08150330: .4byte sub_813B380
_08150334: .4byte sub_813B360
_08150338: .4byte sub_814F06C
	thumb_func_start sub_815033C
sub_815033C:
	push {lr}
	mov r12, r0
	lsls r1, r1, #0x18
	ldr r3, _08150368 @ =0x00000212
	add r3, r12
	ldrh r2, [r3, #0x00]
	ldr r0, _0815036C @ =0xFFFFFE7F
	ands r0, r2
	strh r0, [r3, #0x00]
	movs r2, #0xAD
	lsls r2, r2, #0x02
	add r2, r12
	movs r0, #0x00
	strb r0, [r2, #0x00]
	cmp r1, #0x00
	bne _08150374
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r0, _08150370 @ =0x0814EC49
	b _0815037C
	.byte 0x00, 0x00
_08150368: .4byte 0x00000212
_0815036C: .4byte 0xFFFFFE7F
_08150370: .4byte sub_814EC48
_08150374:
	movs r1, #0xD0
	lsls r1, r1, #0x01
	add r1, r12
	ldr r0, _08150384 @ =0x0814ECE1
_0815037C:
	str r0, [r1, #0x00]
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08150384: .4byte sub_814ECE0
	thumb_func_start sub_8150388
sub_8150388:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r4, r0, #0x0
	adds r5, r2, #0x0
	ldr r0, [sp, #0x01C]
	ldr r2, [sp, #0x020]
	lsls r3, r3, #0x18
	lsrs r6, r3, #0x18
	mov r8, r6
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	mov r12, r3
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	mov r9, r2
	ldr r7, _081503D4 @ =0x00000283
	adds r0, r4, r7
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x08
	cmp r1, r0
	bgt _081503EA
	cmp r5, r0
	bgt _081503D8
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, r6
	beq _081503E6
	cmp r0, r3
	beq _081503E6
	cmp r0, r2
	bne _0815040C
	b _081503E6
	.byte 0x00, 0x00
_081503D4: .4byte 0x00000283
_081503D8:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, r12
	bne _0815040C
_081503E6:
	movs r0, #0x01
	b _0815040E
_081503EA:
	cmp r5, r0
	bgt _081503FE
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, r9
	bne _0815040C
	b _081503E6
_081503FE:
	adds r0, r4, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	cmp r0, r8
	beq _081503E6
_0815040C:
	movs r0, #0x00
_0815040E:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_815041C
sub_815041C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	lsls r4, r1, #0x18
	lsrs r4, r4, #0x18
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r5, r6, r0
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0x04
	bl sub_81DD77C
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r1, r6, r2
	ldr r1, [r1, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r5
	ldrh r0, [r0, #0x08]
	adds r1, #0x20
	strb r0, [r1, #0x00]
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08150490 @ =0x083A05EC
	ldr r1, _08150494 @ =0x00000216
	adds r0, r6, r1
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x1C
	lsrs r1, r1, #0x1E
	lsls r1, r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0x24
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1D
	lsrs r0, r0, #0x1D
	adds r1, r1, r0
	adds r1, #0x08
	adds r1, r1, r2
	ldrb r0, [r1, #0x00]
	adds r4, r4, r0
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	movs r2, #0x00
	bl sub_8047154__11FieldObjectii
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08150490: .4byte 0x083A05EC
_08150494: .4byte 0x00000216
	thumb_func_start sub_8150498
sub_8150498:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	adds r6, r2, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	bne _081504BC
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_815033C
	b _081504E6
_081504BC:
	movs r1, #0x80
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r1, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_814EE18
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081504E6
	movs r2, #0xE8
	lsls r2, r2, #0x01
	adds r0, r4, r2
	ldrh r0, [r0, #0x00]
	adds r2, #0x02
	adds r1, r4, r2
	strh r0, [r1, #0x00]
	ldr r0, _081504EC @ =0x081506DD
	str r0, [r6, #0x00]
	ldr r0, _081504F0 @ =0x081506B5
	str r0, [r6, #0x0C]
_081504E6:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081504EC: .4byte sub_81506DC
_081504F0: .4byte sub_81506B4
	thumb_func_start sub_81504F4
sub_81504F4:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	ldr r0, _08150584 @ =0x0000033E
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x11
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_814EDAC
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x10
	bl sub_8046A90__11FieldObjectiiUsUs
	adds r0, r4, #0x0
	bl sub_8046D18__11FieldObject
	adds r0, r4, #0x0
	bl sub_80479A8__11FieldObject
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	movs r2, #0xEE
	lsls r2, r2, #0x01
	adds r1, r4, r2
	ldr r0, [r4, #0x0C]
	str r0, [r1, #0x00]
	movs r0, #0xF0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	adds r2, #0x08
	adds r1, r4, r2
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	movs r0, #0xF4
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, [r4, #0x18]
	str r0, [r1, #0x00]
	movs r1, #0xD8
	lsls r1, r1, #0x01
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	ldrh r1, [r0, #0x18]
	subs r2, #0x14
	adds r0, r4, r2
	strh r1, [r0, #0x00]
	movs r0, #0xCC
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _08150588 @ =0x0813B381
	str r0, [r1, #0x00]
	subs r2, #0x30
	adds r1, r4, r2
	ldr r0, _0815058C @ =0x0814EADD
	str r0, [r1, #0x00]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08150584: .4byte 0x0000033E
_08150588: .4byte sub_813B380
_0815058C: .4byte sub_814EADC
	thumb_func_start sub_8150590
sub_8150590:
	push {r4, lr}
	adds r4, r0, #0x0
	movs r1, #0x00
	bl sub_804776C__11FieldObjecti
	adds r0, r4, #0x0
	movs r1, #0x00
	bl setSpriteActive__11FieldObjectUi
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81505A8
sub_81505A8:
	push {r4, r5, lr}
	add sp, #-0x004
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xDF
	lsls r1, r1, #0x01
	adds r0, r4, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	cmp r1, #0x00
	beq _081505C4
	cmp r1, #0x01
	beq _081505DC
	b _081505F4
_081505C4:
	movs r2, #0xA5
	lsls r2, r2, #0x02
	adds r0, r4, r2
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	str r1, [sp, #0x000]
	movs r1, #0x06
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	b _081505F4
_081505DC:
	movs r1, #0xA5
	lsls r1, r1, #0x02
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	movs r2, #0x01
	negs r2, r2
	movs r1, #0x00
	str r1, [sp, #0x000]
	movs r1, #0x07
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
_081505F4:
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	movs r1, #0x01
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08150614 @ =0x0814E1BD
	str r0, [r5, #0x00]
	add sp, #0x004
	pop {r4, r5}
	pop {r0}
	bx r0
_08150614: .4byte sub_814E1BC
	thumb_func_start sub_8150618
sub_8150618:
	push {r4, r5, lr}
	adds r3, r1, #0x0
	adds r5, r2, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r3, r1
	ldr r4, [r0, #0x00]
	subs r1, #0xB0
	adds r0, r3, r1
	ldr r0, [r0, #0x00]
	movs r1, #0x2C
	ldsh r0, [r0, r1]
	cmp r0, #0xDF
	ble _081506A6
	movs r0, #0x85
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x08
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _08150684 @ =0x0000020D
	adds r2, r3, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x05
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _08150688 @ =0x00000216
	adds r2, r4, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	bl sub_8199F30
	adds r1, r0, #0x0
	movs r0, #0xFA
	lsls r0, r0, #0x02
	bl sub_81DD77C
	cmp r0, #0xF9
	bls _08150690
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_814E554
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _0815068C @ =0x08150729
	b _081506A0
_08150684: .4byte 0x0000020D
_08150688: .4byte 0x00000216
_0815068C: .4byte 0x08150729
_08150690:
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_814E554
	movs r0, #0xD0
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldr r0, _081506AC @ =0x0815071D
_081506A0:
	str r0, [r1, #0x00]
	ldr r0, _081506B0 @ =0x08150735
	str r0, [r5, #0x00]
_081506A6:
	pop {r4, r5}
	pop {r0}
	bx r0
_081506AC: .4byte sub_815071C
_081506B0: .4byte sub_8150734
	thumb_func_start sub_81506B4
sub_81506B4:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_815041C
	ldr r3, _081506D8 @ =0x0814E8B1
	str r3, [r5, #0x0C]
	adds r0, r6, #0x0
	adds r1, r4, #0x0
	adds r2, r5, #0x0
	bl _call_via_r3
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081506D8: .4byte sub_814E8B0
	thumb_func_start sub_81506DC
sub_81506DC:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	movs r2, #0x00
	bl sub_8139E88
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
	movs r1, #0x01
	negs r1, r1
	cmp r0, r1
	bne _081506FE
	adds r0, r4, #0x0
	movs r1, #0x01
	bl sub_815033C
	b _08150714
_081506FE:
	movs r0, #0xE9
	lsls r0, r0, #0x01
	adds r1, r4, r0
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bne _08150714
	ldr r0, [r5, #0x0C]
	str r0, [r5, #0x00]
_08150714:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_815071C
sub_815071C:
	ldr r0, _08150724 @ =0x081507A9
	str r0, [r2, #0x00]
	bx lr
	.byte 0x00, 0x00
_08150724: .4byte sub_81507A8
	.byte 0x01, 0x48, 0x10, 0x60, 0x70, 0x47, 0x00, 0x00, 0xED, 0x07, 0x15, 0x08
	thumb_func_start sub_8150734
sub_8150734:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	adds r6, r2, #0x0
	movs r1, #0xD1
	lsls r1, r1, #0x02
	adds r0, r5, r1
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08150754
	ldr r0, _08150750 @ =0x0814E061
	b _0815079A
	.byte 0x00, 0x00
_08150750: .4byte sub_814E060
_08150754:
	adds r0, r4, #0x0
	mov r1, sp
	bl sub_80FBD44
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r1, [r0, #0x28]
	adds r0, r5, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08150798
	mov r1, sp
	movs r2, #0x00
	mov r0, sp
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08150780
	movs r2, #0x01
_08150780:
	strb r2, [r1, #0x00]
	mov r0, sp
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x02
	adds r0, r0, r4
	ldr r1, [r0, #0x28]
	adds r0, r5, #0x0
	bl sub_814E820
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0815079C
_08150798:
	ldr r0, _081507A4 @ =0x081505A9
_0815079A:
	str r0, [r6, #0x00]
_0815079C:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081507A4: .4byte sub_81505A8
	thumb_func_start sub_81507A8
sub_81507A8:
	push {r4, lr}
	adds r3, r1, #0x0
	adds r4, r2, #0x0
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r2, r3, r0
	ldr r0, [r3, #0x18]
	ldr r1, [r2, #0x00]
	subs r0, r0, r1
	str r0, [r3, #0x18]
	cmp r0, #0x00
	bgt _081507E0
	movs r0, #0x00
	str r0, [r3, #0x18]
	ldr r0, _081507D8 @ =0x0000020D
	adds r2, r3, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r0, _081507DC @ =0x08150811
	str r0, [r4, #0x00]
	b _081507E6
_081507D8: .4byte 0x0000020D
_081507DC: .4byte sub_8150810
_081507E0:
	ldr r0, [r2, #0x00]
	adds r0, #0x20
	str r0, [r2, #0x00]
_081507E6:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81507EC
sub_81507EC:
	ldr r2, _0815080C @ =0x00000242
	adds r0, r1, r2
	movs r3, #0x00
	ldsh r2, [r0, r3]
	ldr r0, [r1, #0x0C]
	adds r0, r0, r2
	str r0, [r1, #0x0C]
	movs r2, #0x91
	lsls r2, r2, #0x02
	adds r0, r1, r2
	movs r3, #0x00
	ldsh r2, [r0, r3]
	ldr r0, [r1, #0x10]
	adds r0, r0, r2
	str r0, [r1, #0x10]
	bx lr
_0815080C: .4byte 0x00000242
	thumb_func_start sub_8150810
sub_8150810:
	push {r4, lr}
	adds r3, r1, #0x0
	ldr r0, [r3, #0x18]
	cmp r0, #0xFF
	ble _08150834
	movs r0, #0x92
	lsls r0, r0, #0x02
	adds r1, r3, r0
	movs r4, #0xB2
	lsls r4, r4, #0x02
	adds r0, r3, r4
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	ldr r0, _08150830 @ =0x081507A9
	str r0, [r2, #0x00]
	b _08150852
_08150830: .4byte sub_81507A8
_08150834:
	ldr r1, _08150858 @ =0x00000242
	adds r0, r3, r1
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x0C]
	adds r0, r0, r1
	str r0, [r3, #0x0C]
	movs r4, #0x91
	lsls r4, r4, #0x02
	adds r0, r3, r4
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r3, #0x10]
	adds r0, r0, r1
	str r0, [r3, #0x10]
_08150852:
	pop {r4}
	pop {r0}
	bx r0
_08150858: .4byte 0x00000242

	.data
	.align 2, 0

	.global off_83C9FC0
off_83C9FC0:
	.4byte sub_8139A6C
	.4byte sub_8139A38
	.4byte sub_8139A04
	.4byte sub_81399C4
	.4byte sub_8139988
	.4byte sub_8139970
	.4byte sub_813993C
	.4byte sub_81398FC
	.4byte sub_81394EC
	.4byte sub_81394CC
	.4byte sub_813C7D8
	.4byte sub_813C72C
	.4byte sub_813D8A0
	.4byte sub_813D74C
	.4byte sub_813D6A8
	.4byte sub_813D570
	.4byte sub_813DEE4
	.4byte sub_814294C
	.4byte sub_81403BC
	.4byte sub_8142B04
	.4byte sub_813FB44
	.4byte sub_81427E0
	.4byte sub_81426A4
	.4byte sub_8142E6C
	.4byte sub_813E468
	.4byte sub_81433D0
	.4byte sub_8144428
	.4byte sub_8143894
	.4byte sub_8145B00
	.4byte sub_8145920
	.4byte sub_8147010
	.4byte sub_8145DD4
	.4byte sub_81470F8
	.4byte sub_8148BBC
	.4byte sub_814BCC0
	.4byte sub_814BAC8
	.4byte sub_814B8C8
	.4byte sub_8148A38
	.4byte sub_814B5F4
	.4byte sub_814DD98
	.4byte sub_814DD38
	.4byte sub_814D13C
	.4byte sub_814DD34
	.4byte sub_814DE4C
	.4byte sub_81502A8
	.4byte sub_81504F4
	.4byte sub_8142EB4
	.4byte sub_813C420
	.4byte sub_813C3C8
	.4byte sub_813C394
	.4byte sub_813C368
	.4byte sub_8051608
