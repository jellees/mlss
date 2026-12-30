	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start copy_callarm_fill_memory
copy_callarm_fill_memory: @ 08199424
	push {r4, r5, lr}
	cmp r0, #0x00
	beq _08199458
	adds r4, r0, #0x3
	movs r0, #0x04
	negs r0, r0
	ands r4, r0
	ldr r0, _0819944C @ =loc_81980D8
	ldr r5, _08199450 @ =loc_8198220_2
	subs r5, r5, r0
	lsls r2, r5, #0x0A
	lsrs r2, r2, #0x0B
	adds r1, r4, #0x0
	bl CpuSet
	ldr r0, _08199454 @ =0x03001034
	str r4, [r0, #0x00]
	adds r4, r4, r5
	adds r0, r4, #0x0
	b _08199460
_0819944C: .4byte loc_81980D8
_08199450: .4byte loc_8198220_2
_08199454: .4byte 0x03001034
_08199458:
	ldr r1, _08199468 @ =0x03001034
	ldr r0, _0819946C @ =loc_81980D8
	str r0, [r1, #0x00]
	movs r0, #0x00
_08199460:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08199468: .4byte 0x03001034
_0819946C: .4byte loc_81980D8
	thumb_func_start sub_8199470
sub_8199470:
	ldr r1, _0819947C @ =0x04000006
	ldrh r1, [r1, #0x00]
	strb r1, [r0, #0x00]
	ldrb r0, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
_0819947C: .4byte 0x04000006
	thumb_func_start sub_8199480
sub_8199480:
	push {lr}
	lsls r0, r0, #0x10
	asrs r0, r0, #0x10
	lsls r1, r1, #0x10
	asrs r1, r1, #0x10
	bl ArcTan2
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x18
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_8199498
sub_8199498:
	push {r4, r5, lr}
	cmp r0, #0x00
	beq _081994D4
	adds r4, r0, #0x3
	movs r0, #0x04
	negs r0, r0
	ands r4, r0
	ldr r0, _081994C8 @ =loc_8198220
	ldr r5, _081994CC @ =word_8198504
	subs r5, r5, r0
	lsls r2, r5, #0x09
	lsrs r2, r2, #0x0B
	movs r1, #0x80
	lsls r1, r1, #0x13
	orrs r2, r1
	adds r1, r4, #0x0
	bl CpuSet
	ldr r0, _081994D0 @ =0x03001038
	str r4, [r0, #0x00]
	adds r4, r4, r5
	adds r0, r4, #0x0
	b _081994DC
	.byte 0x00, 0x00
_081994C8: .4byte loc_8198220
_081994CC: .4byte word_8198504
_081994D0: .4byte 0x03001038
_081994D4:
	ldr r1, _081994E4 @ =0x03001038
	ldr r0, _081994E8 @ =loc_8198220
	str r0, [r1, #0x00]
	movs r0, #0x00
_081994DC:
	pop {r4, r5}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081994E4: .4byte 0x03001038
_081994E8: .4byte loc_8198220
	thumb_func_start sub_81994EC
sub_81994EC:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r0, _08199574 @ =0x03001070
	str r1, [r0, #0x00]
	ldr r1, _08199578 @ =0x03001074
	movs r0, #0x00
	str r0, [r1, #0x00]
	cmp r6, #0x00
	beq _081995B4
	ldr r4, _0819957C @ =sub_8198784
	ldr r5, _08199580 @ =sub_819941C
	subs r5, r5, r4
	lsls r2, r5, #0x0A
	lsrs r2, r2, #0x0B
	adds r0, r4, #0x0
	adds r1, r6, #0x0
	bl CpuSet
	ldr r1, _08199584 @ =0x03001040
	str r6, [r1, #0x00]
	ldr r0, _08199588 @ =sub_8198958
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x04]
	ldr r0, _0819958C @ =sub_8198BE0
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x08]
	ldr r0, _08199590 @ =sub_8198C78
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x0C]
	ldr r0, _08199594 @ =sub_81987F4
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x10]
	ldr r0, _08199598 @ =sub_81989F4
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x14]
	ldr r0, _0819959C @ =sub_8198D58
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x18]
	ldr r0, _081995A0 @ =sub_8198E54
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x1C]
	ldr r0, _081995A4 @ =sub_81988A8
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x20]
	ldr r0, _081995A8 @ =sub_8198AEC
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x24]
	ldr r0, _081995AC @ =sub_8198FC4
	subs r0, r4, r0
	subs r0, r6, r0
	str r0, [r1, #0x28]
	ldr r0, _081995B0 @ =sub_81990EC
	subs r4, r4, r0
	subs r4, r6, r4
	str r4, [r1, #0x2C]
	adds r5, r6, r5
	adds r0, r5, #0x0
	b _081995E8
	.byte 0x00, 0x00
_08199574: .4byte 0x03001070
_08199578: .4byte 0x03001074
_0819957C: .4byte sub_8198784
_08199580: .4byte sub_819941C
_08199584: .4byte 0x03001040
_08199588: .4byte sub_8198958
_0819958C: .4byte sub_8198BE0
_08199590: .4byte sub_8198C78
_08199594: .4byte sub_81987F4
_08199598: .4byte sub_81989F4
_0819959C: .4byte sub_8198D58
_081995A0: .4byte sub_8198E54
_081995A4: .4byte sub_81988A8
_081995A8: .4byte sub_8198AEC
_081995AC: .4byte sub_8198FC4
_081995B0: .4byte sub_81990EC
_081995B4:
	ldr r1, _081995F0 @ =0x03001040
	ldr r0, _081995F4 @ =sub_8198784
	str r0, [r1, #0x00]
	ldr r0, _081995F8 @ =sub_8198958
	str r0, [r1, #0x04]
	ldr r0, _081995FC @ =sub_8198BE0
	str r0, [r1, #0x08]
	ldr r0, _08199600 @ =sub_8198C78
	str r0, [r1, #0x0C]
	ldr r0, _08199604 @ =sub_81987F4
	str r0, [r1, #0x10]
	ldr r0, _08199608 @ =sub_81989F4
	str r0, [r1, #0x14]
	ldr r0, _0819960C @ =sub_8198D58
	str r0, [r1, #0x18]
	ldr r0, _08199610 @ =sub_8198E54
	str r0, [r1, #0x1C]
	ldr r0, _08199614 @ =sub_81988A8
	str r0, [r1, #0x20]
	ldr r0, _08199618 @ =sub_8198AEC
	str r0, [r1, #0x24]
	ldr r0, _0819961C @ =sub_8198FC4
	str r0, [r1, #0x28]
	ldr r0, _08199620 @ =sub_81990EC
	str r0, [r1, #0x2C]
	movs r0, #0x00
_081995E8:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081995F0: .4byte 0x03001040
_081995F4: .4byte sub_8198784
_081995F8: .4byte sub_8198958
_081995FC: .4byte sub_8198BE0
_08199600: .4byte sub_8198C78
_08199604: .4byte sub_81987F4
_08199608: .4byte sub_81989F4
_0819960C: .4byte sub_8198D58
_08199610: .4byte sub_8198E54
_08199614: .4byte sub_81988A8
_08199618: .4byte sub_8198AEC
_0819961C: .4byte sub_8198FC4
_08199620: .4byte sub_81990EC
	thumb_func_start sub_8199624
sub_8199624:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x048
	adds r5, r0, #0x0
	ldr r0, [r5, #0x08]
	cmp r0, #0x00
	beq _08199640
	ldrb r0, [r0, #0x00]
	mov r8, r0
	cmp r0, #0x00
	bne _08199644
_08199640:
	movs r0, #0x00
	b _08199878
_08199644:
	ldrb r1, [r5, #0x12]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _081996BC
	movs r0, #0x20
	orrs r0, r1
	strb r0, [r5, #0x12]
	add r0, sp, #0x00C
	adds r1, r5, #0x0
	movs r2, #0x14
	bl memcpy
	ldr r0, [sp, #0x01C]
	str r0, [sp, #0x000]
	ldr r0, [sp, #0x00C]
	ldr r1, [sp, #0x010]
	ldr r2, [sp, #0x014]
	ldr r3, [sp, #0x018]
	bl sub_8199A28
	adds r2, r0, #0x0
	ldrb r0, [r5, #0x10]
	lsls r0, r0, #0x18
	asrs r0, r0, #0x1C
	adds r0, r2, r0
	ldrb r1, [r5, #0x0D]
	adds r0, r0, r1
	strb r0, [r5, #0x0D]
	ldrb r0, [r5, #0x12]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _08199696
	cmp r0, #0x01
	bcc _08199692
	cmp r0, #0x02
	beq _081996AC
	b _081996BC
_08199692:
	ldrb r0, [r5, #0x0E]
	b _081996BA
_08199696:
	ldrb r0, [r5, #0x13]
	lsrs r0, r0, #0x02
	lsls r0, r0, #0x03
	ldrb r3, [r5, #0x0E]
	adds r0, r0, r3
	ldrb r1, [r5, #0x0F]
	subs r0, r0, r1
	lsrs r1, r2, #0x10
	subs r0, r0, r1
	lsrs r0, r0, #0x01
	b _081996BA
_081996AC:
	ldrb r0, [r5, #0x13]
	lsrs r0, r0, #0x02
	lsls r0, r0, #0x03
	ldrb r1, [r5, #0x0F]
	subs r0, r0, r1
	lsrs r1, r2, #0x10
	subs r0, r0, r1
_081996BA:
	strb r0, [r5, #0x0C]
_081996BC:
	mov r4, r8
	cmp r4, #0xFF
	bne _081996E2
	ldr r0, [r5, #0x08]
	ldrb r1, [r0, #0x01]
	mov r8, r1
	movs r2, #0xFF
	lsls r2, r2, #0x08
	adds r1, r2, #0x0
	mov r3, r8
	orrs r3, r1
	mov r8, r3
	adds r0, #0x02
	str r0, [r5, #0x08]
	adds r0, r5, #0x0
	movs r1, #0x00
	bl sub_8199888
	b _08199876
_081996E2:
	mov r4, r8
	cmp r4, #0x20
	bne _081996F4
	ldrh r0, [r5, #0x12]
	lsls r0, r0, #0x16
	lsrs r0, r0, #0x1C
	ldrb r1, [r5, #0x0C]
	adds r0, r0, r1
	b _0819986E
_081996F4:
	movs r0, #0xFF
	mov r2, r8
	subs r0, r0, r2
	ldr r1, [r5, #0x04]
	cmp r0, #0x05
	bgt _08199722
	lsls r0, r0, #0x02
	adds r0, r0, r1
	ldr r3, [r0, #0x00]
	cmp r3, #0x00
	beq _08199722
	lsls r2, r2, #0x18
	ldr r1, [r5, #0x08]
	adds r0, r1, #0x1
	str r0, [r5, #0x08]
	ldrb r0, [r1, #0x01]
	lsrs r2, r2, #0x10
	mov r8, r2
	mov r4, r8
	orrs r4, r0
	mov r8, r4
	str r3, [sp, #0x020]
	b _08199726
_08199722:
	ldr r1, [r1, #0x00]
	str r1, [sp, #0x020]
_08199726:
	mov r0, r8
	lsls r1, r0, #0x18
	lsrs r0, r1, #0x18
	str r0, [sp, #0x024]
	ldr r2, [sp, #0x020]
	ldr r0, [r2, #0x00]
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	str r3, [sp, #0x030]
	lsrs r0, r0, #0x1C
	str r0, [sp, #0x034]
	lsls r2, r0, #0x02
	str r2, [sp, #0x028]
	lsrs r1, r1, #0x1B
	lsls r1, r1, #0x02
	ldr r4, [sp, #0x020]
	adds r1, r1, r4
	ldr r0, [sp, #0x024]
	movs r3, #0x07
	ands r0, r3
	lsls r0, r0, #0x02
	ldr r1, [r1, #0x04]
	lsrs r1, r0
	movs r0, #0x0F
	ands r1, r0
	adds r1, #0x01
	str r1, [sp, #0x02C]
	ldrb r4, [r5, #0x0C]
	mov r9, r4
	ldrb r4, [r5, #0x12]
	movs r0, #0x10
	ands r0, r4
	cmp r0, #0x00
	bne _0819977A
	subs r0, r2, r1
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	add r0, r9
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r9, r0
_0819977A:
	ldrb r1, [r5, #0x13]
	ldrb r3, [r5, #0x11]
	lsls r2, r4, #0x1F
	lsrs r2, r2, #0x1F
	add r0, sp, #0x044
	strb r2, [r0, #0x00]
	lsls r0, r4, #0x1E
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x01
	str r0, [sp, #0x038]
	ldr r6, [r5, #0x00]
	lsrs r1, r1, #0x02
	mov r12, r1
	ldrb r4, [r5, #0x0D]
	lsrs r7, r3, #0x04
	movs r0, #0x0F
	ldr r1, [sp, #0x030]
	ands r0, r1
	lsls r2, r0, #0x02
	mov r10, r2
	ldr r1, [sp, #0x024]
	ldr r2, [sp, #0x034]
	adds r3, r1, #0x0
	muls r3, r2
	muls r0, r3
	lsls r0, r0, #0x02
	adds r0, #0x84
	ldr r3, [sp, #0x020]
	adds r0, r3, r0
	str r0, [sp, #0x03C]
	mov r0, r10
	subs r4, r4, r0
	ldr r1, [sp, #0x038]
	add r2, sp, #0x044
	ldrb r2, [r2, #0x00]
	orrs r1, r2
	str r1, [sp, #0x038]
	add r3, sp, #0x044
	ldrb r3, [r3, #0x00]
	cmp r3, #0x00
	beq _081997CE
	subs r4, r4, r0
_081997CE:
	movs r1, #0x08
	negs r1, r1
	mov r0, r9
	ands r0, r1
	lsls r0, r0, #0x02
	adds r6, r6, r0
	adds r0, r4, #0x0
	movs r2, #0x07
	ands r0, r2
	lsls r0, r0, #0x02
	adds r6, r6, r0
	ands r4, r1
	mov r0, r12
	muls r0, r4
	lsls r0, r0, #0x02
	adds r6, r6, r0
	mov r0, r12
	subs r0, #0x01
	lsls r0, r0, #0x05
	mov r12, r0
	movs r3, #0x07
	mov r4, r9
	ands r3, r4
	cmp r7, #0x0D
	bls _08199802
	movs r7, #0x0E
_08199802:
	lsls r0, r7, #0x04
	adds r0, r0, r7
	lsls r1, r0, #0x08
	adds r0, r0, r1
	lsls r1, r0, #0x10
	adds r7, r0, r1
	ldr r2, _0819985C @ =0x03001040
	movs r0, #0xF0
	ldr r1, [sp, #0x030]
	ands r0, r1
	subs r0, #0x20
	ldr r4, [sp, #0x038]
	lsls r1, r4, #0x02
	orrs r1, r0
	adds r1, r1, r2
	lsls r3, r3, #0x02
	mov r0, r12
	str r0, [sp, #0x000]
	ldr r2, [sp, #0x03C]
	str r2, [sp, #0x004]
	ldr r0, _08199860 @ =0x11111111
	str r0, [sp, #0x008]
	ldr r4, [r1, #0x00]
	adds r0, r6, #0x0
	mov r1, r10
	adds r2, r7, #0x0
	bl _call_via_r4
	ldrb r0, [r5, #0x10]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	ldrb r3, [r5, #0x0C]
	adds r2, r0, r3
	strb r2, [r5, #0x0C]
	ldrb r1, [r5, #0x12]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08199864
	lsls r0, r1, #0x1E
	lsrs r0, r0, #0x1F
	ldr r4, [sp, #0x02C]
	lsls r4, r0
	adds r0, r2, r4
	b _0819986E
_0819985C: .4byte 0x03001040
_08199860: .4byte 0x11111111
_08199864:
	lsls r0, r1, #0x1E
	lsrs r0, r0, #0x1F
	ldr r1, [sp, #0x028]
	lsls r1, r0
	adds r0, r2, r1
_0819986E:
	strb r0, [r5, #0x0C]
	ldr r0, [r5, #0x08]
	adds r0, #0x01
	str r0, [r5, #0x08]
_08199876:
	mov r0, r8
_08199878:
	add sp, #0x048
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8199888
sub_8199888:
	push {r4, r5, r6, lr}
	add sp, #-0x018
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	subs r0, #0x01
	ldrb r2, [r0, #0x00]
	adds r3, r2, #0x0
	cmp r2, #0x1F
	bhi _081998C4
	movs r0, #0x1F
	ands r2, r0
	cmp r2, #0x00
	bne _081998AC
	ldrb r1, [r4, #0x12]
	subs r0, #0x40
	ands r0, r1
	strb r0, [r4, #0x12]
	b _08199A1E
_081998AC:
	ldr r0, _081998C0 @ =0x03001074
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	bne _081998B6
	b _08199A1E
_081998B6:
	adds r0, r4, #0x0
	bl _call_via_r2
	b _08199A1E
	.byte 0x00, 0x00
_081998C0: .4byte 0x03001074
_081998C4:
	cmp r2, #0x2F
	bhi _081998F2
	ldrb r1, [r4, #0x11]
	lsls r0, r1, #0x1C
	lsrs r0, r0, #0x1C
	movs r5, #0x0F
	ands r2, r5
	adds r0, r0, r2
	lsls r0, r0, #0x04
	adds r3, r5, #0x0
	ands r3, r1
	orrs r3, r0
	strb r3, [r4, #0x11]
	lsls r0, r3, #0x18
	lsrs r0, r0, #0x1C
	cmp r0, #0x0E
	bhi _081998E8
	b _08199A1E
_081998E8:
	ands r3, r5
	movs r0, #0xE0
	orrs r3, r0
	strb r3, [r4, #0x11]
	b _08199A1E
_081998F2:
	cmp r2, #0x3F
	bhi _081999BC
	movs r0, #0x0F
	ands r2, r0
	lsls r6, r2, #0x18
	lsrs r5, r6, #0x18
	cmp r5, #0x03
	bhi _08199922
	movs r1, #0x01
	movs r3, #0x01
	ands r1, r5
	ldrb r2, [r4, #0x12]
	subs r0, #0x11
	ands r0, r2
	orrs r0, r1
	lsrs r1, r6, #0x19
	ands r1, r3
	lsls r1, r1, #0x01
	movs r2, #0x03
	negs r2, r2
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x12]
	b _08199A1E
_08199922:
	cmp r5, #0x06
	bhi _081999A4
	cmp r1, #0x00
	bne _08199A1E
	add r0, sp, #0x004
	adds r1, r4, #0x0
	movs r2, #0x14
	bl memcpy
	ldr r0, [sp, #0x014]
	str r0, [sp, #0x000]
	ldr r0, [sp, #0x004]
	ldr r1, [sp, #0x008]
	ldr r2, [sp, #0x00C]
	ldr r3, [sp, #0x010]
	bl sub_8199A28
	adds r3, r0, #0x0
	ldrb r2, [r4, #0x12]
	lsls r0, r2, #0x1C
	lsrs r0, r0, #0x1E
	subs r1, r5, #0x4
	cmp r0, r1
	beq _08199A1E
	movs r0, #0x03
	ands r1, r0
	lsls r1, r1, #0x02
	movs r0, #0x0D
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r4, #0x12]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1E
	cmp r0, #0x01
	beq _0819997A
	cmp r0, #0x01
	bcc _08199974
	cmp r0, #0x02
	beq _08199992
	b _08199A1E
_08199974:
	ldrb r0, [r4, #0x0E]
	strb r0, [r4, #0x0C]
	b _08199A1E
_0819997A:
	ldrb r0, [r4, #0x13]
	lsrs r0, r0, #0x02
	lsls r0, r0, #0x03
	ldrb r1, [r4, #0x0E]
	adds r0, r0, r1
	ldrb r1, [r4, #0x0F]
	subs r0, r0, r1
	lsrs r1, r3, #0x10
	subs r0, r0, r1
	lsrs r0, r0, #0x01
	strb r0, [r4, #0x0C]
	b _08199A1E
_08199992:
	ldrb r0, [r4, #0x13]
	lsrs r0, r0, #0x02
	lsls r0, r0, #0x03
	ldrb r1, [r4, #0x0F]
	subs r0, r0, r1
	lsrs r1, r3, #0x10
	subs r0, r0, r1
	strb r0, [r4, #0x0C]
	b _08199A1E
_081999A4:
	cmp r5, #0x08
	bhi _08199A1E
	movs r0, #0x01
	ands r0, r5
	lsls r0, r0, #0x04
	ldrb r2, [r4, #0x12]
	movs r1, #0x11
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r4, #0x12]
	b _08199A1E
_081999BC:
	cmp r2, #0x4F
	bhi _081999CE
	movs r0, #0x0F
	ands r2, r0
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	bl sub_8199D48
	b _08199A1E
_081999CE:
	cmp r2, #0x5F
	bhi _081999E8
	movs r0, #0x0F
	ands r2, r0
	lsls r2, r2, #0x06
	ldrh r1, [r4, #0x12]
	ldr r0, _081999E4 @ =0xFFFFFC3F
	ands r0, r1
	orrs r0, r2
	strh r0, [r4, #0x12]
	b _08199A1E
_081999E4: .4byte 0xFFFFFC3F
_081999E8:
	lsls r0, r2, #0x18
	cmp r0, #0x00
	blt _081999F8
	ldrb r0, [r4, #0x0C]
	adds r0, #0xA1
	adds r0, r2, r0
	strb r0, [r4, #0x0C]
	b _08199A1E
_081999F8:
	cmp r2, #0x9F
	bhi _08199A06
	ldrb r0, [r4, #0x0C]
	adds r0, #0x7F
	subs r0, r0, r2
	strb r0, [r4, #0x0C]
	b _08199A1E
_08199A06:
	cmp r2, #0xBF
	bhi _08199A12
	ldrb r0, [r4, #0x0D]
	adds r0, #0x61
	adds r0, r2, r0
	b _08199A1C
_08199A12:
	cmp r3, #0xDF
	bhi _08199A1E
	ldrb r0, [r4, #0x0D]
	subs r0, #0x41
	subs r0, r0, r3
_08199A1C:
	strb r0, [r4, #0x0D]
_08199A1E:
	add sp, #0x018
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8199A28
sub_8199A28:
	add sp, #-0x010
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	str r0, [sp, #0x01C]
	str r1, [sp, #0x020]
	str r2, [sp, #0x024]
	str r3, [sp, #0x028]
	adds r0, r2, #0x0
	cmp r0, #0x00
	bne _08199A44
	movs r0, #0x00
	b _08199B5C
_08199A44:
	add r1, sp, #0x01C
	movs r0, #0x00
	strb r0, [r1, #0x0C]
	mov r9, r0
	ldr r0, [sp, #0x020]
	ldr r0, [r0, #0x00]
	ldr r0, [r0, #0x00]
	movs r1, #0x0F
	ands r0, r1
	lsls r0, r0, #0x02
	mov r8, r0
	add r2, sp, #0x01C
	ldrb r0, [r2, #0x12]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x12]
_08199A64:
	ldr r3, [sp, #0x024]
	ldrb r4, [r3, #0x00]
	cmp r4, #0x00
	beq _08199A78
	add r0, sp, #0x01C
	ldrb r1, [r0, #0x12]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	bne _08199A8C
_08199A78:
	ldr r1, _08199A88 @ =0x0000FFFF
	mov r0, r8
	ands r1, r0
	mov r2, r9
	lsls r0, r2, #0x10
	orrs r0, r1
	b _08199B5C
	.byte 0x00, 0x00
_08199A88: .4byte 0x0000FFFF
_08199A8C:
	cmp r4, #0xFF
	bne _08199A9E
	adds r0, r3, #0x2
	str r0, [sp, #0x024]
	add r0, sp, #0x01C
	movs r1, #0x01
	bl sub_8199888
	b _08199A64
_08199A9E:
	cmp r4, #0x20
	bne _08199AB4
	add r2, sp, #0x01C
	adds r1, r2, #0x0
	adds r0, r1, #0x0
	ldrh r0, [r0, #0x12]
	lsls r0, r0, #0x16
	lsrs r0, r0, #0x1C
	ldrb r1, [r1, #0x0C]
	adds r0, r0, r1
	b _08199B48
_08199AB4:
	movs r0, #0xFF
	subs r0, r0, r4
	ldr r2, [sp, #0x020]
	cmp r0, #0x05
	bgt _08199AD0
	lsls r0, r0, #0x02
	adds r0, r0, r2
	ldr r1, [r0, #0x00]
	cmp r1, #0x00
	beq _08199AD0
	adds r0, r3, #0x1
	str r0, [sp, #0x024]
	adds r6, r1, #0x0
	b _08199AD2
_08199AD0:
	ldr r6, [r2, #0x00]
_08199AD2:
	ldr r0, [r6, #0x00]
	lsls r7, r0, #0x18
	ldr r0, [sp, #0x024]
	ldrb r4, [r0, #0x00]
	movs r0, #0x0F
	mov r12, r0
	lsrs r2, r7, #0x18
	ands r2, r0
	lsls r3, r2, #0x02
	add r0, sp, #0x01C
	ldrb r1, [r0, #0x12]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08199AF2
	lsls r3, r2, #0x03
_08199AF2:
	cmp r8, r3
	bcs _08199AF8
	mov r8, r3
_08199AF8:
	add r2, sp, #0x01C
	adds r1, r2, #0x0
	adds r0, r1, #0x0
	ldrb r0, [r0, #0x10]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1C
	ldrb r1, [r1, #0x0C]
	adds r5, r0, r1
	strb r5, [r2, #0x0C]
	adds r0, r2, #0x0
	ldrb r3, [r0, #0x12]
	movs r0, #0x10
	ands r0, r3
	cmp r0, #0x00
	beq _08199B3A
	lsrs r1, r4, #0x03
	lsls r1, r1, #0x02
	adds r1, r1, r6
	movs r0, #0x07
	ands r4, r0
	lsls r0, r4, #0x02
	ldr r1, [r1, #0x04]
	lsrs r1, r0
	mov r2, r12
	ands r1, r2
	adds r1, #0x01
	add r2, sp, #0x01C
	lsls r0, r3, #0x1E
	lsrs r0, r0, #0x1F
	lsls r1, r0
	adds r1, r5, r1
	strb r1, [r2, #0x0C]
	b _08199B4A
_08199B3A:
	lsrs r0, r7, #0x1C
	lsls r0, r0, #0x02
	add r2, sp, #0x01C
	lsls r1, r3, #0x1E
	lsrs r1, r1, #0x1F
	lsls r0, r1
	adds r0, r5, r0
_08199B48:
	strb r0, [r2, #0x0C]
_08199B4A:
	ldr r0, [sp, #0x024]
	adds r0, #0x01
	str r0, [sp, #0x024]
	add r0, sp, #0x01C
	ldrb r0, [r0, #0x0C]
	cmp r9, r0
	bcs _08199A64
	mov r9, r0
	b _08199A64
_08199B5C:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r3}
	add sp, #0x010
	bx r3
	.byte 0x00, 0x00, 0x84, 0xB0, 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x87, 0xB0
	.byte 0x0F, 0x90, 0x10, 0x91, 0x11, 0x92, 0x12, 0x93, 0x10, 0x1C, 0x00, 0x28, 0x01, 0xD1, 0x00, 0x20
	.byte 0xD4, 0xE0, 0x0F, 0xA9, 0x08, 0x1C, 0x40, 0x7B, 0x20, 0x30, 0x48, 0x73, 0x00, 0x20, 0x06, 0x90
	.byte 0x82, 0x46, 0x10, 0x98, 0x00, 0x68, 0x00, 0x68, 0x0F, 0x21, 0x08, 0x40, 0x80, 0x00, 0x80, 0x46
	.byte 0x0F, 0xA8, 0x82, 0x7C, 0x20, 0x20, 0x10, 0x40, 0x00, 0x28, 0x12, 0xD0, 0x01, 0xA8, 0x0F, 0xA9
	.byte 0x14, 0x22, 0x43, 0xF0, 0xBC, 0xF8, 0x05, 0x98, 0x00, 0x90, 0x01, 0x98, 0x02, 0x99, 0x03, 0x9A
	.byte 0x04, 0x9B, 0xFF, 0xF7, 0x2C, 0xFF, 0x0F, 0xAA, 0x11, 0x1C, 0x49, 0x7B, 0x09, 0x1A, 0x51, 0x73
	.byte 0x03, 0xE0, 0x0F, 0xA8, 0x20, 0x21, 0x11, 0x43, 0x81, 0x74, 0x11, 0x98, 0x05, 0x78, 0x0F, 0xA8
	.byte 0x00, 0x7B, 0x06, 0x99, 0x81, 0x42, 0x00, 0xD2, 0x06, 0x90, 0x0F, 0xA8, 0x81, 0x7C, 0x20, 0x23
	.byte 0x20, 0x20, 0x08, 0x40, 0x00, 0x06, 0x01, 0x0E, 0x00, 0x29, 0x15, 0xD1, 0x0F, 0xA8, 0x01, 0x73
	.byte 0x02, 0x1C, 0x01, 0x1C, 0x00, 0x7C, 0x00, 0x06, 0x00, 0x17, 0x40, 0x44, 0x49, 0x7B, 0x40, 0x18
	.byte 0x50, 0x73, 0x10, 0x98, 0x00, 0x68, 0x00, 0x68, 0x0F, 0x21, 0x08, 0x40, 0x80, 0x00, 0x80, 0x46
	.byte 0x11, 0x1C, 0x88, 0x7C, 0x18, 0x43, 0x88, 0x74, 0x0F, 0xA8, 0x40, 0x7B, 0x40, 0x44, 0x82, 0x45
	.byte 0x00, 0xD2, 0x82, 0x46, 0x00, 0x2D, 0x10, 0xD1, 0x0F, 0xA8, 0xC0, 0x7B, 0x06, 0x9A, 0x12, 0x18
	.byte 0x06, 0x92, 0x20, 0x20, 0x40, 0x42, 0x82, 0x44, 0x03, 0x49, 0x52, 0x46, 0x11, 0x40, 0x06, 0x9A
	.byte 0x10, 0x04, 0x08, 0x43, 0x6A, 0xE0, 0xFF, 0xFF, 0x00, 0x00, 0xFF, 0x2D, 0x07, 0xD1, 0x11, 0x98
	.byte 0x02, 0x30, 0x11, 0x90, 0x0F, 0xA8, 0x01, 0x21, 0xFF, 0xF7, 0x09, 0xFE, 0xB5, 0xE7, 0x20, 0x2D
	.byte 0x08, 0xD1, 0x0F, 0xAA, 0x11, 0x1C, 0x08, 0x1C, 0x40, 0x8A, 0x80, 0x05, 0x00, 0x0F, 0x09, 0x7B
	.byte 0x40, 0x18, 0x4E, 0xE0, 0xFF, 0x20, 0x40, 0x1B, 0x10, 0x9A, 0x05, 0x28, 0x09, 0xDC, 0x80, 0x00
	.byte 0x80, 0x18, 0x01, 0x68, 0x00, 0x29, 0x04, 0xD0, 0x11, 0x98, 0x01, 0x30, 0x11, 0x90, 0x0F, 0x1C
	.byte 0x00, 0xE0, 0x17, 0x68, 0x38, 0x68, 0x00, 0x06, 0x84, 0x46, 0x11, 0x98, 0x05, 0x78, 0x0F, 0x20
	.byte 0x81, 0x46, 0x61, 0x46, 0x0A, 0x0E, 0x02, 0x40, 0x93, 0x00, 0x0F, 0xA8, 0x81, 0x7C, 0x01, 0x20
	.byte 0x08, 0x40, 0x00, 0x28, 0x00, 0xD0, 0xD3, 0x00, 0x98, 0x45, 0x00, 0xD2, 0x98, 0x46, 0x0F, 0xAA
	.byte 0x11, 0x1C, 0x08, 0x1C, 0x00, 0x7C, 0x00, 0x07, 0x00, 0x0F, 0x09, 0x7B, 0x46, 0x18, 0x16, 0x73
	.byte 0x10, 0x1C, 0x84, 0x7C, 0x10, 0x20, 0x20, 0x40, 0x00, 0x28, 0x11, 0xD0, 0x13, 0x1C, 0xE9, 0x08
	.byte 0x89, 0x00, 0xC9, 0x19, 0x07, 0x20, 0x05, 0x40, 0xAA, 0x00, 0x48, 0x68, 0xD0, 0x40, 0x4A, 0x46
	.byte 0x10, 0x40, 0x01, 0x30, 0xA1, 0x07, 0xC9, 0x0F, 0x88, 0x40, 0x30, 0x18, 0x18, 0x73, 0x09, 0xE0
	.byte 0x0F, 0xAA, 0x60, 0x46, 0x01, 0x0F, 0xA0, 0x07, 0xC0, 0x0F, 0x01, 0x30, 0x80, 0x00, 0x48, 0x43
	.byte 0x30, 0x18, 0x10, 0x73, 0x11, 0x98, 0x01, 0x30, 0x11, 0x90, 0x56, 0xE7, 0x07, 0xB0, 0x38, 0xBC
	.byte 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x08, 0xBC, 0x04, 0xB0, 0x18, 0x47
	thumb_func_start sub_8199D48
sub_8199D48:
	ldr r2, _08199D58 @ =0x03001070
	ldr r2, [r2, #0x00]
	lsls r1, r1, #0x02
	adds r1, r1, r2
	ldr r1, [r1, #0x00]
	str r1, [r0, #0x04]
	movs r0, #0x00
	bx lr
_08199D58: .4byte 0x03001070
	thumb_func_start sub_8199D5C
sub_8199D5C:
	push {r4, lr}
	ldr r4, [r0, #0x08]
	strb r1, [r0, #0x0C]
	strb r2, [r0, #0x0D]
	str r3, [r0, #0x08]
	ldrb r2, [r0, #0x12]
	movs r1, #0x21
	negs r1, r1
	ands r1, r2
	strb r1, [r0, #0x12]
	adds r0, r4, #0x0
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_8199D78
sub_8199D78:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	mov r10, r2
	ldr r0, [sp, #0x02C]
	ldr r1, [sp, #0x030]
	ldr r2, [sp, #0x034]
	ldr r5, [sp, #0x038]
	mov r8, r5
	ldr r5, [sp, #0x03C]
	ldr r6, [sp, #0x040]
	lsls r3, r3, #0x18
	lsrs r3, r3, #0x18
	mov r9, r3
	lsls r0, r0, #0x18
	lsrs r3, r0, #0x18
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	mov r12, r1
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	str r2, [sp, #0x000]
	mov r0, r8
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	mov r8, r0
	lsls r5, r5, #0x18
	lsrs r5, r5, #0x18
	lsls r6, r6, #0x18
	lsrs r6, r6, #0x18
	str r6, [sp, #0x008]
	movs r0, #0x1F
	ands r0, r4
	cmp r0, #0x00
	bne _08199E34
	str r4, [r7, #0x00]
	mov r0, r10
	lsls r2, r0, #0x02
	ldrb r1, [r7, #0x13]
	movs r0, #0x03
	ands r0, r1
	orrs r0, r2
	strb r0, [r7, #0x13]
	mov r0, r9
	strb r0, [r7, #0x0E]
	strb r3, [r7, #0x0F]
	movs r6, #0x0F
	ldr r0, [sp, #0x000]
	lsls r1, r0, #0x18
	asrs r1, r1, #0x14
	mov r0, r12
	ands r0, r6
	orrs r0, r1
	strb r0, [r7, #0x10]
	movs r0, #0x0F
	mov r1, r8
	ands r1, r0
	lsls r1, r1, #0x06
	ldrh r2, [r7, #0x12]
	ldr r0, _08199E30 @ =0xFFFFFC3F
	ands r0, r2
	orrs r0, r1
	strh r0, [r7, #0x12]
	adds r0, r7, #0x0
	ldr r1, [sp, #0x008]
	bl sub_8199D48
	lsls r1, r5, #0x04
	adds r0, r5, #0x0
	ands r0, r6
	orrs r0, r1
	strb r0, [r7, #0x11]
	ldrb r1, [r7, #0x12]
	movs r0, #0x02
	negs r0, r0
	ands r0, r1
	movs r1, #0x03
	negs r1, r1
	ands r0, r1
	subs r1, #0x0A
	ands r0, r1
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r7, #0x12]
	movs r0, #0x00
	b _08199E38
	.byte 0x00, 0x00
_08199E30: .4byte 0xFFFFFC3F
_08199E34:
	movs r0, #0x01
	negs r0, r0
_08199E38:
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	thumb_func_start sub_8199E48
sub_8199E48:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	adds r6, r0, #0x0
	mov r8, r1
	mov r10, r2
	adds r4, r3, #0x0
	ldr r0, [sp, #0x034]
	mov r12, r0
	ldr r3, [sp, #0x038]
	ldr r7, [sp, #0x03C]
	ldr r0, [sp, #0x040]
	lsls r3, r3, #0x18
	lsrs r3, r3, #0x18
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x00C]
	mov r1, r12
	ldr r2, [r1, #0x00]
	lsls r2, r2, #0x18
	lsrs r0, r2, #0x18
	mov r9, r0
	movs r1, #0x0F
	ands r1, r0
	lsls r5, r1, #0x02
	str r5, [sp, #0x010]
	lsrs r2, r2, #0x1C
	adds r0, r3, #0x0
	muls r0, r2
	muls r0, r1
	lsls r0, r0, #0x02
	adds r0, #0x84
	add r12, r0
	subs r4, r4, r5
	movs r0, #0x01
	ldr r1, [sp, #0x00C]
	ands r0, r1
	cmp r0, #0x00
	beq _08199E9E
	subs r4, r4, r5
_08199E9E:
	movs r1, #0x08
	negs r1, r1
	mov r0, r10
	ands r0, r1
	lsls r0, r0, #0x02
	adds r6, r6, r0
	movs r2, #0x07
	adds r0, r4, #0x0
	ands r0, r2
	lsls r0, r0, #0x02
	adds r6, r6, r0
	ands r4, r1
	mov r0, r8
	muls r0, r4
	lsls r0, r0, #0x02
	adds r6, r6, r0
	mov r0, r8
	subs r0, #0x01
	lsls r0, r0, #0x05
	mov r8, r0
	adds r3, r2, #0x0
	mov r4, r10
	ands r3, r4
	cmp r7, #0x0D
	bls _08199ED2
	movs r7, #0x0E
_08199ED2:
	lsls r0, r7, #0x04
	adds r0, r0, r7
	lsls r1, r0, #0x08
	adds r0, r0, r1
	lsls r1, r0, #0x10
	adds r7, r0, r1
	ldr r2, _08199F1C @ =0x03001040
	movs r0, #0xF0
	mov r1, r9
	ands r0, r1
	subs r0, #0x20
	ldr r4, [sp, #0x00C]
	lsls r1, r4, #0x02
	orrs r1, r0
	adds r1, r1, r2
	lsls r3, r3, #0x02
	mov r0, r8
	str r0, [sp, #0x000]
	mov r4, r12
	str r4, [sp, #0x004]
	ldr r0, _08199F20 @ =0x11111111
	str r0, [sp, #0x008]
	ldr r4, [r1, #0x00]
	adds r0, r6, #0x0
	ldr r1, [sp, #0x010]
	adds r2, r7, #0x0
	bl _call_via_r4
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08199F1C: .4byte 0x03001040
_08199F20: .4byte 0x11111111
	thumb_func_start sub_8199F24
sub_8199F24:
	ldr r1, _08199F2C @ =0x03001074
	str r0, [r1, #0x00]
	bx lr
	.byte 0x00, 0x00
_08199F2C: .4byte 0x03001074
