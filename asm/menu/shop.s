	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_812EF44__4ShopUsUcUcUc
sub_812EF44__4ShopUsUcUcUc:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x014
	ldr r0, [sp, #0x034]
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	str r1, [sp, #0x000]
	lsls r2, r2, #0x18
	lsrs r2, r2, #0x18
	mov r10, r2
	lsls r3, r3, #0x18
	lsrs r1, r3, #0x18
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	str r0, [sp, #0x004]
	cmp r1, #0x03
	bne _0812EFA0
	ldr r2, _0812EF90 @ =0x03001038
	ldr r0, _0812EF94 @ =0x0819832C
	ldr r1, _0812EF98 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r0, _0812EF9C @ =0x03000FF4
	ldr r1, [r0, #0x00]
	ldrh r0, [r1, #0x28]
	adds r1, #0x64
	ldrh r1, [r1, #0x00]
	adds r0, r0, r1
	movs r1, #0x02
	bl _call_via_r2
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	b _0812EFB0
_0812EF90: .4byte 0x03001038
_0812EF94: .4byte 0x0819832C
_0812EF98: .4byte 0x08198220
_0812EF9C: .4byte 0x03000FF4
_0812EFA0:
	ldr r0, _0812EFF0 @ =0x03000FF4
	ldr r2, [r0, #0x00]
	lsrs r1, r3, #0x19
	lsls r0, r1, #0x04
	subs r0, r0, r1
	lsls r0, r0, #0x02
	adds r2, r2, r0
	ldrh r3, [r2, #0x28]
_0812EFB0:
	ldr r0, _0812EFF4 @ =0x083C06A6
	add r0, r10
	ldrb r0, [r0, #0x00]
	cmp r3, r0
	bhi _0812F05C
	ldr r0, [sp, #0x004]
	cmp r0, #0x00
	beq _0812F018
	ldr r1, [sp, #0x000]
	cmp r1, #0x00
	beq _0812F008
	ldr r6, _0812EFF8 @ =0x03001038
	ldr r5, _0812EFFC @ =0x0819832C
	ldr r0, _0812F000 @ =0x08198220
	subs r5, r5, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	adds r0, r1, #0x0
	movs r1, #0x04
	bl _call_via_r2
	adds r4, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	ldr r0, _0812F004 @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	muls r0, r4
	lsls r0, r0, #0x01
	movs r1, #0x64
	b _0812F170
	.byte 0x00, 0x00
_0812EFF0: .4byte 0x03000FF4
_0812EFF4: .4byte 0x083C06A6
_0812EFF8: .4byte 0x03001038
_0812EFFC: .4byte 0x0819832C
_0812F000: .4byte 0x08198220
_0812F004: .4byte 0x083C06AC
_0812F008:
	ldr r0, _0812F014 @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x01
	b _0812F1C6
	.byte 0x00, 0x00
_0812F014: .4byte 0x083C06AC
_0812F018:
	ldr r2, [sp, #0x000]
	cmp r2, #0x00
	beq _0812F050
	ldr r2, _0812F040 @ =0x03001038
	ldr r0, _0812F044 @ =0x0819832C
	ldr r1, _0812F048 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r0, _0812F04C @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	ldr r4, [sp, #0x000]
	muls r0, r4
	movs r1, #0x64
	bl _call_via_r2
	subs r0, r4, r0
	b _0812F1C2
	.byte 0x00, 0x00
_0812F040: .4byte 0x03001038
_0812F044: .4byte 0x0819832C
_0812F048: .4byte 0x08198220
_0812F04C: .4byte 0x083C06AC
_0812F050:
	ldr r0, _0812F058 @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	b _0812F1C6
_0812F058: .4byte 0x083C06AC
_0812F05C:
	subs r0, r3, r0
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	ldr r0, _0812F094 @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x08
	mov r8, r0
	movs r0, #0x00
	str r0, [sp, #0x008]
	mov r1, r10
	lsls r0, r1, #0x02
	ldr r1, _0812F098 @ =0x083C072C
	add r0, r10
	lsls r7, r0, #0x02
	subs r1, #0x04
	adds r1, r1, r7
	mov r9, r1
	ldr r0, _0812F09C @ =0x0819832C
	ldr r2, _0812F0A0 @ =0x08198220
	subs r0, r0, r2
	str r0, [sp, #0x00C]
_0812F088:
	ldr r4, [sp, #0x008]
	cmp r4, #0x00
	beq _0812F0A4
	mov r0, r9
	ldr r1, [r0, #0x00]
	b _0812F0AC
_0812F094: .4byte 0x083C06AC
_0812F098: .4byte 0x083C072C
_0812F09C: .4byte 0x0819832C
_0812F0A0: .4byte 0x08198220
_0812F0A4:
	ldr r0, _0812F0FC @ =0x083C06AC
	add r0, r10
	ldrb r0, [r0, #0x00]
	lsls r1, r0, #0x08
_0812F0AC:
	ldr r0, _0812F100 @ =0x083C072C
	ldr r4, _0812F104 @ =0x03001038
	ldr r2, [r4, #0x00]
	ldr r4, [sp, #0x00C]
	adds r2, r2, r4
	adds r4, r7, r0
	ldr r0, [r4, #0x00]
	subs r0, r0, r1
	ldr r1, _0812F108 @ =0x083C06B4
	adds r6, r7, r1
	ldr r1, [r6, #0x00]
	str r3, [sp, #0x010]
	bl _call_via_r2
	adds r5, r0, #0x0
	ldr r0, _0812F10C @ =0x08198350
	ldr r1, _0812F110 @ =0x08198220
	subs r0, r0, r1
	ldr r1, _0812F104 @ =0x03001038
	ldr r2, [r1, #0x00]
	adds r2, r2, r0
	ldr r0, [r4, #0x00]
	ldr r1, [r6, #0x00]
	bl _call_via_r2
	ldr r3, [sp, #0x010]
	cmp r0, #0x00
	beq _0812F0E6
	adds r5, #0x01
_0812F0E6:
	cmp r5, r3
	bcc _0812F114
	ldr r0, [r6, #0x00]
	muls r0, r3
	add r8, r0
	movs r0, #0xC8
	lsls r0, r0, #0x06
	cmp r8, r0
	bls _0812F138
_0812F0F8:
	mov r8, r0
	b _0812F138
_0812F0FC: .4byte 0x083C06AC
_0812F100: .4byte 0x083C072C
_0812F104: .4byte 0x03001038
_0812F108: .4byte 0x083C06B4
_0812F10C: .4byte 0x08198350
_0812F110: .4byte 0x08198220
_0812F114:
	ldr r0, [r6, #0x00]
	muls r0, r5
	add r8, r0
	subs r0, r3, r5
	lsls r0, r0, #0x10
	lsrs r3, r0, #0x10
	movs r0, #0xC8
	lsls r0, r0, #0x06
	cmp r8, r0
	bhi _0812F0F8
	adds r7, #0x04
	movs r2, #0x04
	add r9, r2
	ldr r4, [sp, #0x008]
	adds r4, #0x01
	str r4, [sp, #0x008]
	cmp r4, #0x04
	ble _0812F088
_0812F138:
	ldr r0, _0812F180 @ =0xFFFFFF00
	mov r1, r8
	ands r1, r0
	mov r8, r1
	ldr r2, [sp, #0x004]
	cmp r2, #0x00
	beq _0812F198
	ldr r4, [sp, #0x000]
	cmp r4, #0x00
	beq _0812F190
	ldr r6, _0812F184 @ =0x03001038
	ldr r5, _0812F188 @ =0x0819832C
	ldr r0, _0812F18C @ =0x08198220
	subs r5, r5, r0
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	adds r0, r4, #0x0
	movs r1, #0x04
	bl _call_via_r2
	adds r4, r0, #0x0
	ldr r2, [r6, #0x00]
	adds r2, r2, r5
	mov r0, r8
	muls r0, r4
	lsls r0, r0, #0x01
	movs r1, #0xC8
	lsls r1, r1, #0x07
_0812F170:
	bl _call_via_r2
	adds r4, r4, r0
	lsls r4, r4, #0x10
	lsrs r4, r4, #0x10
	adds r0, r4, #0x0
	b _0812F1C6
	.byte 0x00, 0x00
_0812F180: .4byte 0xFFFFFF00
_0812F184: .4byte 0x03001038
_0812F188: .4byte 0x0819832C
_0812F18C: .4byte 0x08198220
_0812F190:
	mov r1, r8
	lsrs r0, r1, #0x08
	lsls r0, r0, #0x11
	b _0812F1C4
_0812F198:
	ldr r2, [sp, #0x000]
	cmp r2, #0x00
	bne _0812F1A4
	mov r4, r8
	lsls r0, r4, #0x08
	b _0812F1C4
_0812F1A4:
	ldr r2, _0812F1D8 @ =0x03001038
	ldr r0, _0812F1DC @ =0x0819832C
	ldr r1, _0812F1E0 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	ldr r1, [sp, #0x000]
	mov r0, r8
	muls r0, r1
	movs r1, #0xC8
	lsls r1, r1, #0x07
	bl _call_via_r2
	ldr r2, [sp, #0x000]
	subs r0, r2, r0
_0812F1C2:
	lsls r0, r0, #0x10
_0812F1C4:
	lsrs r0, r0, #0x10
_0812F1C6:
	add sp, #0x014
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_0812F1D8: .4byte 0x03001038
_0812F1DC: .4byte 0x0819832C
_0812F1E0: .4byte 0x08198220
	thumb_func_start sub_812F1E4__4Shop
sub_812F1E4__4Shop:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r6, r4, #0x0
	adds r6, #0xC4
	ldrb r0, [r6, #0x00]
	movs r7, #0x7F
	adds r2, r7, #0x0
	ands r2, r0
	adds r3, r4, #0x0
	adds r3, #0xAA
	adds r1, r2, #0x0
	ldrh r0, [r3, #0x00]
	cmp r1, r0
	bcs _0812F22C
	adds r3, #0x0C
	movs r0, #0x03
	strh r0, [r3, #0x00]
	ldr r2, _0812F228 @ =0x083BBDD0
	ldrb r0, [r6, #0x00]
	adds r1, r7, #0x0
	ands r1, r0
	ldr r0, [r4, #0x40]
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x04
	adds r0, r0, r2
	ldrb r0, [r0, #0x03]
	adds r1, r4, #0x0
	adds r1, #0xB4
	strh r0, [r1, #0x00]
	adds r5, r3, #0x0
	adds r3, r1, #0x0
	b _0812F2D4
_0812F228: .4byte 0x083BBDD0
_0812F22C:
	adds r5, r4, #0x0
	adds r5, #0xAE
	cmp r0, r1
	bhi _0812F280
	ldrh r0, [r3, #0x00]
	ldrh r1, [r5, #0x00]
	adds r0, r0, r1
	cmp r2, r0
	bge _0812F280
	cmp r1, #0x00
	beq _0812F280
	ldr r3, _0812F27C @ =0x083BE67C
	ldr r0, [r4, #0x40]
	adds r0, r0, r2
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r3
	ldrb r0, [r0, #0x11]
	adds r2, r4, #0x0
	adds r2, #0xB6
	strh r0, [r2, #0x00]
	ldrb r0, [r6, #0x00]
	adds r1, r7, #0x0
	ands r1, r0
	ldr r0, [r4, #0x40]
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r3
	ldrb r0, [r0, #0x0E]
	adds r1, r4, #0x0
	adds r1, #0xB4
	strh r0, [r1, #0x00]
	adds r5, r2, #0x0
	adds r3, r1, #0x0
	b _0812F2D4
_0812F27C: .4byte 0x083BE67C
_0812F280:
	adds r0, r4, #0x0
	adds r0, #0xAA
	ldrh r0, [r0, #0x00]
	ldrh r1, [r5, #0x00]
	adds r0, r0, r1
	adds r6, r4, #0x0
	adds r6, #0xC4
	ldrb r1, [r6, #0x00]
	movs r7, #0x7F
	adds r2, r7, #0x0
	ands r2, r1
	adds r5, r4, #0x0
	adds r5, #0xB6
	adds r3, r4, #0x0
	adds r3, #0xB4
	cmp r0, r2
	bgt _0812F2D4
	adds r0, r4, #0x0
	adds r0, #0xA8
	ldrh r0, [r0, #0x00]
	cmp r2, r0
	bcs _0812F2D4
	adds r0, r4, #0x0
	adds r0, #0xAC
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0812F2D4
	movs r0, #0x03
	strh r0, [r5, #0x00]
	ldr r2, _0812F2F4 @ =0x083BD844
	ldrb r0, [r6, #0x00]
	adds r1, r7, #0x0
	ands r1, r0
	ldr r0, [r4, #0x40]
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	adds r0, r0, r2
	ldrb r0, [r0, #0x0E]
	strh r0, [r3, #0x00]
_0812F2D4:
	ldrb r2, [r3, #0x00]
	ldrb r3, [r5, #0x00]
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r1, #0x00
	bl sub_812EF44__4ShopUsUcUcUc
	adds r1, r4, #0x0
	adds r1, #0xB0
	strh r0, [r1, #0x00]
	add sp, #0x004
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0812F2F4: .4byte 0x083BD844
	thumb_func_start sub_812F2F8__4Shop
sub_812F2F8__4Shop:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r6, r0, #0x0
	movs r4, #0x01
	negs r4, r4
	str r4, [sp, #0x004]
	ldr r1, [r6, #0x40]
	ldr r2, _0812F3C8 @ =0x05000040
	add r0, sp, #0x004
	bl CpuSet
	str r4, [sp, #0x004]
	ldr r1, [r6, #0x54]
	ldr r5, _0812F3CC @ =0x05000080
	add r0, sp, #0x004
	adds r2, r5, #0x0
	bl CpuSet
	str r4, [sp, #0x004]
	ldr r1, [r6, #0x58]
	add r0, sp, #0x004
	adds r2, r5, #0x0
	bl CpuSet
	ldr r0, [r6, #0x40]
	movs r1, #0x03
	movs r2, #0x00
	bl sub_8116B48
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	adds r7, r6, #0x0
	adds r7, #0xAA
	strh r0, [r7, #0x00]
	ldrh r0, [r7, #0x00]
	ldr r1, [r6, #0x40]
	adds r1, r1, r0
	str r1, [r6, #0x48]
	movs r0, #0x00
	movs r2, #0x01
	bl sub_811795C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	adds r4, r6, #0x0
	adds r4, #0xAE
	strh r0, [r4, #0x00]
	ldrh r0, [r4, #0x00]
	ldr r1, [r6, #0x48]
	adds r1, r1, r0
	str r1, [r6, #0x44]
	movs r0, #0x01
	movs r2, #0x01
	bl sub_811795C
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	adds r1, r6, #0x0
	adds r1, #0xAC
	strh r0, [r1, #0x00]
	ldrh r1, [r4, #0x00]
	ldrh r2, [r7, #0x00]
	adds r1, r1, r2
	adds r0, r0, r1
	adds r1, r6, #0x0
	adds r1, #0xA8
	strh r0, [r1, #0x00]
	movs r5, #0x00
	cmp r5, r0
	blt _0812F38E
	b _0812F490
_0812F38E:
	mov r8, r7
	movs r7, #0x00
	ldr r0, _0812F3D0 @ =0x083BBDD0
	mov r10, r0
	ldr r1, _0812F3D4 @ =0x083BD844
	mov r9, r1
_0812F39A:
	mov r2, r8
	ldrh r0, [r2, #0x00]
	cmp r5, r0
	bge _0812F3D8
	ldr r2, [r6, #0x54]
	adds r2, r7, r2
	ldr r1, [r6, #0x40]
	adds r1, r1, r5
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	add r0, r10
	ldrh r0, [r0, #0x0A]
	strh r0, [r2, #0x00]
	ldrb r0, [r1, #0x00]
	lsls r0, r0, #0x04
	add r0, r10
	ldrh r1, [r0, #0x0A]
	ldrb r2, [r0, #0x03]
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	movs r3, #0x03
	b _0812F41C
_0812F3C8: .4byte 0x05000040
_0812F3CC: .4byte 0x05000080
_0812F3D0: .4byte 0x083BBDD0
_0812F3D4: .4byte 0x083BD844
_0812F3D8:
	adds r2, r6, #0x0
	adds r2, #0xAE
	cmp r0, r5
	bgt _0812F430
	ldrh r1, [r2, #0x00]
	adds r0, r0, r1
	cmp r5, r0
	bge _0812F430
	cmp r1, #0x00
	beq _0812F430
	ldr r3, [r6, #0x54]
	adds r3, r7, r3
	ldr r2, [r6, #0x40]
	adds r2, r2, r5
	ldrb r1, [r2, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	ldr r1, _0812F42C @ =0x083BE67C
	adds r0, r0, r1
	ldrh r0, [r0, #0x04]
	strh r0, [r3, #0x00]
	ldrb r1, [r2, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	ldr r2, _0812F42C @ =0x083BE67C
	adds r0, r0, r2
	ldrh r1, [r0, #0x04]
	ldrb r2, [r0, #0x0E]
	ldrb r3, [r0, #0x11]
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
_0812F41C:
	bl sub_812EF44__4ShopUsUcUcUc
	ldr r1, [r6, #0x58]
	adds r1, r7, r1
	strh r0, [r1, #0x00]
	adds r4, r6, #0x0
	adds r4, #0xA8
	b _0812F486
_0812F42C: .4byte 0x083BE67C
_0812F430:
	mov r0, r8
	ldrh r1, [r0, #0x00]
	ldrh r0, [r2, #0x00]
	adds r1, r1, r0
	adds r4, r6, #0x0
	adds r4, #0xA8
	cmp r1, r5
	bgt _0812F486
	ldrh r1, [r4, #0x00]
	cmp r5, r1
	bge _0812F486
	adds r0, r6, #0x0
	adds r0, #0xAC
	ldrh r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0812F486
	ldr r3, [r6, #0x54]
	adds r3, r7, r3
	ldr r2, [r6, #0x40]
	adds r2, r2, r5
	ldrb r1, [r2, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	add r0, r9
	ldrh r0, [r0, #0x04]
	strh r0, [r3, #0x00]
	ldrb r1, [r2, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x02
	add r0, r9
	ldrh r1, [r0, #0x04]
	ldrb r2, [r0, #0x0E]
	movs r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r6, #0x0
	movs r3, #0x03
	bl sub_812EF44__4ShopUsUcUcUc
	ldr r1, [r6, #0x58]
	adds r1, r7, r1
	strh r0, [r1, #0x00]
_0812F486:
	adds r7, #0x02
	adds r5, #0x01
	ldrh r4, [r4, #0x00]
	cmp r5, r4
	blt _0812F39A
_0812F490:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_812F4A0
sub_812F4A0:
	push {r4, r5, r6, r7, lr}
	ldr r6, [r0, #0x14]
	ldr r0, _0812F4FC @ =0x0300034C
	movs r1, #0x88
	lsls r1, r1, #0x04
	adds r7, r0, r1
	ldr r5, [r7, #0x00]
	ldrb r0, [r6, #0x00]
	cmp r0, #0x03
	bls _0812F4F6
	adds r0, r6, #0x0
	adds r0, #0xB8
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	beq _0812F4C4
	adds r0, r6, #0x0
	bl sub_812E0D0__4Shop
_0812F4C4:
	bl sprites_update__Fv
	bl sprites_draw__Fv
	ldr r2, _0812F500 @ =0x03000D48
	ldr r4, _0812F504 @ =0x0203FFB8
	ldr r0, [r4, #0x3C]
	ldr r3, _0812F508 @ =0x00000A14
	adds r1, r0, r3
	ldr r2, [r2, #0x00]
	bl _call_via_r2
	ldr r1, _0812F50C @ =0x03000D4C
	ldr r0, [r4, #0x3C]
	ldr r2, [r1, #0x00]
	adds r1, r5, #0x0
	bl _call_via_r2
	adds r5, r0, #0x0
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	bl sub_812CF54__4ShopPUs
	adds r5, r0, #0x0
	str r5, [r7, #0x00]
_0812F4F6:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0812F4FC: .4byte 0x0300034C
_0812F500: .4byte 0x03000D48
_0812F504: .4byte 0x0203FFB8
_0812F508: .4byte 0x00000A14
_0812F50C: .4byte 0x03000D4C
	thumb_func_start sub_812F510__4Shop
sub_812F510__4Shop:
	push {lr}
	ldr r0, [r0, #0x20]
	bl sub_8116620
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _0812F522
	movs r0, #0x01
	b _0812F524
_0812F522:
	movs r0, #0x00
_0812F524:
	pop {r1}
	bx r1
	thumb_func_start sub_812F528__4Shop
sub_812F528__4Shop:
	push {lr}
	add sp, #-0x010
	ldr r0, [r0, #0x20]
	ldr r1, _0812F54C @ =0x0000FFFF
	str r1, [sp, #0x000]
	str r1, [sp, #0x004]
	movs r1, #0x00
	str r1, [sp, #0x008]
	str r1, [sp, #0x00C]
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x08
	bl sub_81151E4
	add sp, #0x010
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0812F54C: .4byte 0x0000FFFF
	thumb_func_start sub_812F550__4Shop
sub_812F550__4Shop:
	push {lr}
	add sp, #-0x010
	ldr r1, _0812F57C @ =0x0300034C
	ldr r2, _0812F580 @ =0x00000884
	adds r1, r1, r2
	movs r2, #0x01
	negs r2, r2
	str r2, [r1, #0x00]
	ldr r0, [r0, #0x20]
	ldr r1, _0812F584 @ =0x0000FFFF
	str r1, [sp, #0x000]
	str r1, [sp, #0x004]
	movs r1, #0x00
	str r1, [sp, #0x008]
	str r1, [sp, #0x00C]
	movs r2, #0x00
	movs r3, #0x08
	bl sub_81151E4
	add sp, #0x010
	pop {r0}
	bx r0
_0812F57C: .4byte 0x0300034C
_0812F580: .4byte 0x00000884
_0812F584: .4byte 0x0000FFFF
	.byte 0x10, 0xB5, 0x04, 0x1C, 0x09, 0x06, 0x09, 0x0E, 0xEA, 0xF6, 0x0A, 0xFA, 0x02, 0x48, 0xA0, 0x61
	.byte 0x20, 0x1C, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x08, 0xC4, 0xCD, 0x08

	.section .gnu.linkonce.d.asm_shop, "aw"
	.align 2, 0

	.global _vt.4Shop
_vt.4Shop:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x61, 0xAB, 0x12, 0x08
	.global _vt.12ShopRenderer
_vt.12ShopRenderer:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xA1, 0xF4, 0x12, 0x08
