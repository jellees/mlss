	.include "asm/macros.inc"

	.syntax unified
	.text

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
