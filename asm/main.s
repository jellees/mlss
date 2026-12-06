	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start AgbMain
AgbMain: @ 08017A00
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	ldr r5, _08017D24 @ =0x04000204
	ldr r0, _08017D28 @ =0x00004014
	adds r4, r0, #0x0
	strh r4, [r5, #0x00]
	ldr r7, _08017D2C @ =0x0203FFF8
	ldrb r1, [r7, #0x07]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x01
	bne _08017A22
	bl sub_81DD76C
_08017A22:
	ldr r1, _08017D30 @ =0x04000080
	movs r0, #0x00
	strh r0, [r1, #0x00]
	ldr r2, _08017D34 @ =0x04000082
	ldrh r1, [r2, #0x00]
	ldr r0, _08017D38 @ =0x0000CCFF
	ands r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0xFC
	bl RegisterRamReset
	strh r4, [r5, #0x00]
	movs r1, #0x00
	mov r9, r1
	str r1, [sp, #0x000]
	movs r1, #0xC0
	lsls r1, r1, #0x12
	ldr r0, _08017D3C @ =0x080000F4
	ldr r2, [r0, #0x00]
	ldr r3, _08017D40 @ =0xFCFFFE00
	adds r2, r2, r3
	lsls r2, r2, #0x09
	lsrs r2, r2, #0x0B
	movs r0, #0xA0
	lsls r0, r0, #0x13
	orrs r2, r0
	mov r0, sp
	bl CpuSet
	mov r5, r9
	str r5, [sp, #0x000]
	movs r4, #0x80
	lsls r4, r4, #0x12
	ldr r2, _08017D44 @ =0x0500FFFE
	mov r0, sp
	adds r1, r4, #0x0
	bl CpuSet
	ldr r6, _08017D48 @ =0x0300034C
	ldrb r1, [r7, #0x07]
	lsrs r1, r1, #0x07
	ldr r0, _08017D4C @ =0x00000888
	adds r3, r6, r0
	movs r0, #0x03
	ands r1, r0
	lsls r1, r1, #0x01
	ldrb r2, [r3, #0x00]
	movs r0, #0x07
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r3, #0x00]
	ldr r1, _08017D50 @ =0x0000088A
	adds r2, r6, r1
	ldrb r1, [r2, #0x00]
	movs r0, #0x21
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r2, _08017D54 @ =0x04000208
	strh r5, [r2, #0x00]
	ldr r1, _08017D58 @ =0x04000200
	movs r3, #0x80
	lsls r3, r3, #0x06
	adds r0, r3, #0x0
	strh r0, [r1, #0x00]
	movs r0, #0x01
	strh r0, [r2, #0x00]
	movs r1, #0x80
	lsls r1, r1, #0x13
	movs r0, #0x80
	strh r0, [r1, #0x00]
	strh r0, [r4, #0x00]
	ldr r5, _08017D5C @ =0x08018B75
	mov r8, r5
	str r5, [sp, #0x000]
	ldr r5, _08017D60 @ =0x03000014
	ldr r2, _08017D64 @ =0x0500000E
	mov r0, sp
	adds r1, r5, #0x0
	bl CpuSet
	ldr r0, _08017D68 @ =0x0800010C
	ldr r4, _08017D6C @ =0x0300004C
	movs r2, #0xC0
	lsls r2, r2, #0x01
	adds r1, r4, #0x0
	bl CpuSet
	ldr r0, _08017D70 @ =0x08018081
	str r0, [r5, #0x08]
	ldr r1, _08017D74 @ =0x000008C4
	adds r0, r6, r1
	mov r2, r8
	str r2, [r0, #0x00]
	ldr r0, _08017D78 @ =0x03007FFC
	str r4, [r0, #0x00]
	bl heap_init__Fv
	movs r0, #0x80
	lsls r0, r0, #0x04
	ldr r2, _08017D7C @ =0x081DD790
	movs r1, #0x01
	movs r3, #0x00
	bl __vn__FUliPcUc
	adds r1, r0, #0x0
	str r1, [r6, #0x04]
	mov r3, r9
	str r3, [sp, #0x000]
	ldr r2, _08017D80 @ =0x05000200
	mov r0, sp
	bl CpuSet
	adds r6, #0x80
	movs r7, #0x80
	lsls r7, r7, #0x01
	ldr r0, _08017D84 @ =0x00000200
	ldr r1, _08017D88 @ =0x00000000
_08017B10:
	str r0, [r6, #0x00]
	str r1, [r6, #0x04]
	str r0, [r6, #0x08]
	str r1, [r6, #0x0C]
	str r0, [r6, #0x10]
	str r1, [r6, #0x14]
	str r0, [r6, #0x18]
	str r1, [r6, #0x1C]
	str r0, [r6, #0x20]
	str r1, [r6, #0x24]
	str r0, [r6, #0x28]
	str r1, [r6, #0x2C]
	str r0, [r6, #0x30]
	str r1, [r6, #0x34]
	str r0, [r6, #0x38]
	str r1, [r6, #0x3C]
	str r0, [r6, #0x40]
	str r1, [r6, #0x44]
	str r0, [r6, #0x48]
	str r1, [r6, #0x4C]
	str r0, [r6, #0x50]
	str r1, [r6, #0x54]
	str r0, [r6, #0x58]
	str r1, [r6, #0x5C]
	str r0, [r6, #0x60]
	str r1, [r6, #0x64]
	str r0, [r6, #0x68]
	str r1, [r6, #0x6C]
	str r0, [r6, #0x70]
	str r1, [r6, #0x74]
	str r0, [r6, #0x78]
	str r1, [r6, #0x7C]
	adds r6, #0x80
	subs r7, #0x10
	cmp r7, #0x00
	bne _08017B10
	ldr r4, _08017D48 @ =0x0300034C
	ldr r5, _08017D4C @ =0x00000888
	adds r3, r4, r5
	ldrb r1, [r3, #0x00]
	movs r0, #0x09
	negs r0, r0
	ands r0, r1
	strb r0, [r3, #0x00]
	movs r0, #0x88
	lsls r0, r0, #0x04
	adds r1, r4, r0
	adds r0, r4, #0x0
	adds r0, #0x80
	str r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x78
	ldrh r0, [r2, #0x00]
	ldr r5, _08017D8C @ =0x000003FF
	adds r1, r5, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	movs r0, #0x0A
	movs r1, #0x02
	subs r2, #0x48
	strb r0, [r2, #0x00]
	strb r1, [r2, #0x01]
	adds r2, #0x14
	movs r7, #0x02
	strb r0, [r2, #0x00]
	strb r7, [r2, #0x01]
	adds r2, #0x14
	strb r0, [r2, #0x00]
	strb r1, [r2, #0x01]
	adds r2, #0x14
	strb r0, [r2, #0x00]
	strb r1, [r2, #0x01]
	movs r7, #0x04
	adds r6, r4, #0x0
	ldr r0, [r3, #0x00]
	ldr r1, _08017D90 @ =0xFFFE1FFF
	ands r0, r1
	movs r1, #0x80
	lsls r1, r1, #0x06
	orrs r0, r1
	str r0, [r3, #0x00]
	ldr r0, _08017D94 @ =0x00000889
	adds r2, r6, r0
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x00]
	ldr r1, _08017D98 @ =0x000008C8
	adds r5, r6, r1
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08017BDC
	ldr r0, _08017D9C @ =0x08198504
	ldr r1, _08017DA0 @ =0x08198220
	subs r0, r0, r1
	ldr r2, _08017DA4 @ =0x081DD798
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r5, #0x00]
_08017BDC:
	ldr r0, [r5, #0x00]
	bl sub_8199498
	ldr r2, _08017DA8 @ =0x000008CC
	adds r5, r6, r2
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08017BFE
	ldr r0, _08017DAC @ =0x08198220
	ldr r1, _08017DB0 @ =0x081980D8
	subs r0, r0, r1
	ldr r2, _08017DB4 @ =0x081DD7A0
	movs r1, #0x00
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r5, #0x00]
_08017BFE:
	ldr r0, [r5, #0x00]
	bl copy_callarm_fill_memory
	movs r3, #0x8D
	lsls r3, r3, #0x04
	adds r5, r6, r3
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _08017C1E
	ldr r0, _08017DB8 @ =0x000009C8
	ldr r2, _08017DBC @ =0x081DD7A8
	movs r1, #0x01
	movs r3, #0x00
	bl __vn__FUliPcUc
	str r0, [r5, #0x00]
_08017C1E:
	ldr r0, [r5, #0x00]
	ldr r1, _08017DC0 @ =0x49895963
	bl sub_819A138
	bl sub_81233B4
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	ldr r5, _08017D50 @ =0x0000088A
	adds r3, r4, r5
	movs r1, #0x01
	ands r0, r1
	lsls r0, r0, #0x02
	ldrb r2, [r3, #0x00]
	movs r1, #0x05
	negs r1, r1
	ands r1, r2
	orrs r1, r0
	strb r1, [r3, #0x00]
	ldr r4, _08017D2C @ =0x0203FFF8
	ldrb r2, [r4, #0x06]
	movs r5, #0x7F
	adds r0, r5, #0x0
	ands r0, r2
	strb r0, [r4, #0x06]
	ands r1, r7
	cmp r1, #0x00
	beq _08017C70
	ldrb r1, [r4, #0x07]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x02
	bne _08017C70
	bl sub_8057568
	lsls r0, r0, #0x07
	ldrb r2, [r4, #0x06]
	adds r1, r5, #0x0
	ands r1, r2
	orrs r1, r0
	strb r1, [r4, #0x06]
_08017C70:
	bl sub_8018E24
	bl initBackgroundTask__Fv
	bl initDecompressJobs__Fv
	ldr r3, _08017D54 @ =0x04000208
	movs r0, #0x00
	strh r0, [r3, #0x00]
	ldr r2, _08017DC4 @ =0x02000004
	ldrh r0, [r2, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strh r0, [r2, #0x00]
	ldr r2, _08017D58 @ =0x04000200
	ldrh r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strh r0, [r2, #0x00]
	adds r2, #0x02
	ldrh r0, [r2, #0x00]
	orrs r0, r1
	strh r0, [r2, #0x00]
	strh r1, [r3, #0x00]
	ldr r1, _08017DC8 @ =0x02000080
	ldr r2, _08017DCC @ =0x00007FFF
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
	ldr r4, _08017D48 @ =0x0300034C
	ldr r3, _08017DD0 @ =0x00000884
	adds r1, r4, r3
	movs r0, #0x01
	negs r0, r0
	str r0, [r1, #0x00]
	ldr r0, _08017DD4 @ =0x0000FFFF
	strh r0, [r4, #0x00]
	movs r0, #0x01
	negs r0, r0
	strh r0, [r4, #0x02]
	bl sub_8018170
	bl sub_80187A8
	bl sub_8017E34
	ldr r5, _08017D50 @ =0x0000088A
	adds r4, r4, r5
	ldrb r0, [r4, #0x00]
	movs r1, #0x08
	orrs r0, r1
	strb r0, [r4, #0x00]
	ldr r4, _08017D2C @ =0x0203FFF8
	ldrb r1, [r4, #0x07]
	movs r0, #0x03
	ands r0, r1
	cmp r0, #0x02
	beq _08017CE4
	b _08017E04
_08017CE4:
	ldr r0, _08017DD8 @ =0x04000130
	ldrh r0, [r0, #0x00]
	mvns r0, r0
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x00
	bl sub_8018920
	ldrb r1, [r4, #0x07]
	movs r0, #0x04
	negs r0, r0
	ands r0, r1
	strb r0, [r4, #0x07]
	ldrb r1, [r4, #0x06]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _08017DE4
	movs r0, #0x7F
	ands r0, r1
	strb r0, [r4, #0x06]
	ldr r2, _08017DDC @ =0x081DD7B0
	movs r0, #0x40
	movs r1, #0x00
	movs r3, #0x00
	bl __nw__FUliPcUc
	ldr r2, _08017DE0 @ =0x081DD7B8
	movs r1, #0x08
	bl __18MarioBrosSaveErrorUcPc
	b _08017E1C
_08017D24: .4byte 0x04000204
_08017D28: .4byte 0x00004014
_08017D2C: .4byte 0x0203FFF8
_08017D30: .4byte 0x04000080
_08017D34: .4byte 0x04000082
_08017D38: .4byte 0x0000CCFF
_08017D3C: .4byte 0x080000F4
_08017D40: .4byte 0xFCFFFE00
_08017D44: .4byte 0x0500FFFE
_08017D48: .4byte 0x0300034C
_08017D4C: .4byte 0x00000888
_08017D50: .4byte 0x0000088A
_08017D54: .4byte 0x04000208
_08017D58: .4byte 0x04000200
_08017D5C: .4byte nullsub_16
_08017D60: .4byte 0x03000014
_08017D64: .4byte 0x0500000E
_08017D68: .4byte 0x0800010C
_08017D6C: .4byte 0x0300004C
_08017D70: .4byte sub_8018080
_08017D74: .4byte 0x000008C4
_08017D78: .4byte 0x03007FFC
_08017D7C: .4byte 0x081DD790
_08017D80: .4byte 0x05000200
_08017D84: .4byte 0x00000200
_08017D88: .4byte 0x00000000
_08017D8C: .4byte 0x000003FF
_08017D90: .4byte 0xFFFE1FFF
_08017D94: .4byte 0x00000889
_08017D98: .4byte 0x000008C8
_08017D9C: .4byte 0x08198504
_08017DA0: .4byte 0x08198220
_08017DA4: .4byte 0x081DD798
_08017DA8: .4byte 0x000008CC
_08017DAC: .4byte 0x08198220
_08017DB0: .4byte 0x081980D8
_08017DB4: .4byte 0x081DD7A0
_08017DB8: .4byte 0x000009C8
_08017DBC: .4byte 0x081DD7A8
_08017DC0: .4byte 0x49895963
_08017DC4: .4byte 0x02000004
_08017DC8: .4byte 0x02000080
_08017DCC: .4byte 0x00007FFF
_08017DD0: .4byte 0x00000884
_08017DD4: .4byte 0x0000FFFF
_08017DD8: .4byte 0x04000130
_08017DDC: .4byte 0x081DD7B0
_08017DE0: .4byte 0x081DD7B8
_08017DE4:
	ldr r4, _08017E00 @ =0x081DD7B8
	movs r0, #0xE4
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	movs r1, #0x08
	adds r2, r4, #0x0
	movs r3, #0x02
	bl __11TitleScreenUcPci
	b _08017E1C
	.byte 0x00, 0x00
_08017E00: .4byte 0x081DD7B8
_08017E04:
	ldr r4, _08017E2C @ =0x081DD7C0
	movs r0, #0x30
	movs r1, #0x00
	adds r2, r4, #0x0
	movs r3, #0x00
	bl __nw__FUliPcUc
	ldr r3, _08017E30 @ =0x0801B035
	movs r1, #0x01
	adds r2, r4, #0x0
	bl __17GameBoyPlayerLogoUcPcPFv_v
_08017E1C:
	bl executeAll__7Process
	bl runBackgroundTaskFromThumb
	bl sub_8017E34
	b _08017E1C
	.byte 0x00, 0x00
_08017E2C: .4byte 0x081DD7C0
_08017E30: .4byte sub_801B034__8GameMode
	thumb_func_start sub_8017E34
sub_8017E34:
	push {r4, r5, r6, r7, lr}
	bl updateRumble__Fv
	bl sub_8018FC4
	ldr r2, _08017E90 @ =0x0300034C
	ldr r1, _08017E94 @ =0x0000088A
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08017E64
	ldrh r0, [r2, #0x28]
	movs r1, #0x0F
	ands r1, r0
	cmp r1, #0x0F
	bne _08017E64
	ldrh r0, [r2, #0x2A]
	ands r1, r0
	cmp r1, #0x00
	beq _08017E64
	bl reset_game_80189C4
_08017E64:
	ldr r1, _08017E90 @ =0x0300034C
	ldr r2, _08017E94 @ =0x0000088A
	adds r4, r1, r2
	ldrb r3, [r4, #0x00]
	movs r0, #0x30
	ands r0, r3
	cmp r0, #0x30
	bne _08017EEA
	movs r0, #0x80
	ands r0, r3
	cmp r0, #0x00
	beq _08017E98
	ldrh r1, [r1, #0x28]
	movs r0, #0xC1
	lsls r0, r0, #0x02
	ands r0, r1
	cmp r0, #0x00
	bne _08017EEA
	movs r0, #0x7F
	ands r0, r3
	b _08017EE8
	.byte 0x00, 0x00
_08017E90: .4byte 0x0300034C
_08017E94: .4byte 0x0000088A
_08017E98:
	movs r0, #0x40
	ands r0, r3
	cmp r0, #0x00
	beq _08017ED6
	ldrh r1, [r1, #0x28]
	ldr r0, _08017EB4 @ =0xFFFFFCFB
	ands r0, r1
	cmp r0, #0x00
	beq _08017EB8
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	b _08017EE8
	.byte 0x00, 0x00
_08017EB4: .4byte 0xFFFFFCFB
_08017EB8:
	movs r0, #0xC1
	lsls r0, r0, #0x02
	ands r1, r0
	cmp r1, #0x00
	bne _08017EEA
	movs r0, #0x41
	negs r0, r0
	ands r0, r3
	strb r0, [r4, #0x00]
	bl sub_8018A68
	ldrb r0, [r4, #0x00]
	movs r1, #0x80
	orrs r0, r1
	b _08017EE8
_08017ED6:
	ldrh r2, [r1, #0x28]
	movs r1, #0xC1
	lsls r1, r1, #0x02
	adds r0, r1, #0x0
	ands r0, r2
	cmp r0, r1
	bne _08017EEA
	movs r0, #0x40
	orrs r0, r3
_08017EE8:
	strb r0, [r4, #0x00]
_08017EEA:
	ldr r0, _08017F08 @ =0x0300034C
	ldr r1, _08017F0C @ =0x00000888
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x80
	ands r0, r1
	cmp r0, #0x00
	bne _08017F14
	ldr r0, _08017F10 @ =gBackgroundTaskSuspended
	ldrb r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08017F1C
	bl VBlankIntrWait
	b _08017F1C
_08017F08: .4byte 0x0300034C
_08017F0C: .4byte 0x00000888
_08017F10: .4byte gBackgroundTaskSuspended
_08017F14:
	movs r0, #0x01
	movs r1, #0x80
	bl IntrWait
_08017F1C:
	ldr r5, _08018068 @ =0x0300034C
	ldr r2, _0801806C @ =0x000008C1
	adds r1, r5, r2
	movs r0, #0x00
	strb r0, [r1, #0x00]
	bl sub_8019F24
	ldr r0, [r5, #0x1C]
	adds r0, #0x01
	str r0, [r5, #0x1C]
	ldr r1, [r5, #0x24]
	movs r0, #0x02
	negs r0, r0
	cmp r1, r0
	bhi _08017F48
	ldr r2, _08018070 @ =0x00000889
	adds r0, r5, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1F
	lsrs r0, r0, #0x1F
	adds r0, r1, r0
	str r0, [r5, #0x24]
_08017F48:
	ldr r0, _08018070 @ =0x00000889
	adds r4, r5, r0
	ldrb r3, [r4, #0x00]
	lsls r2, r3, #0x1B
	lsrs r2, r2, #0x1C
	adds r2, #0x01
	movs r0, #0x0F
	adds r1, r2, #0x0
	ands r1, r0
	lsls r1, r1, #0x01
	movs r7, #0x1F
	negs r7, r7
	adds r0, r7, #0x0
	ands r0, r3
	orrs r0, r1
	strb r0, [r4, #0x00]
	movs r0, #0x0F
	ands r2, r0
	ldr r1, _08018074 @ =0x00000888
	adds r6, r5, r1
	ldr r0, [r6, #0x00]
	lsls r0, r0, #0x0F
	lsrs r0, r0, #0x1C
	cmp r2, r0
	bcc _08017F92
	ldr r0, _08018078 @ =0x04000130
	ldrh r0, [r0, #0x00]
	mvns r0, r0
	lsls r0, r0, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x00
	bl sub_8018920
	ldrb r1, [r4, #0x00]
	adds r0, r7, #0x0
	ands r0, r1
	strb r0, [r4, #0x00]
_08017F92:
	ldrb r2, [r6, #0x00]
	movs r0, #0x10
	ands r0, r2
	ldr r7, _0801807C @ =0x03000D0C
	cmp r0, #0x00
	bne _08018048
	lsls r1, r2, #0x1C
	lsrs r1, r1, #0x1F
	lsls r0, r2, #0x1A
	lsrs r0, r0, #0x1F
	eors r1, r0
	lsls r1, r1, #0x03
	movs r0, #0x09
	negs r0, r0
	ands r0, r2
	orrs r0, r1
	strb r0, [r6, #0x00]
	movs r2, #0x88
	lsls r2, r2, #0x04
	adds r4, r5, r2
	lsls r2, r0, #0x1C
	lsrs r2, r2, #0x1F
	lsls r1, r2, #0x0A
	adds r3, r5, #0x0
	adds r3, #0x80
	adds r1, r1, r3
	str r1, [r4, #0x00]
	mov r12, r1
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1F
	eors r2, r0
	lsls r2, r2, #0x0A
	adds r2, r2, r3
	movs r5, #0x80
	movs r4, #0x80
	lsls r4, r4, #0x02
	movs r3, #0x00
_08017FDC:
	mov r0, r12
	str r4, [r0, #0x00]
	strh r3, [r0, #0x04]
	ldrh r0, [r2, #0x06]
	mov r1, r12
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x08]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x0E]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x10]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x16]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x18]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x1E]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x20]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x26]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x28]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x2E]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x30]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x36]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	mov r0, r12
	str r4, [r0, #0x38]
	strh r3, [r1, #0x04]
	ldrh r0, [r2, #0x3E]
	strh r0, [r1, #0x06]
	subs r5, #0x08
	movs r1, #0x40
	add r12, r1
	adds r2, #0x40
	cmp r5, #0x00
	bne _08017FDC
_08018048:
	ldr r0, [r7, #0x00]
	cmp r0, #0x00
	bne _08018060
	ldr r0, _08018068 @ =0x0300034C
	adds r0, #0x79
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08018060
	bl sub_8018818
_08018060:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08018068: .4byte 0x0300034C
_0801806C: .4byte 0x000008C1
_08018070: .4byte 0x00000889
_08018074: .4byte 0x00000888
_08018078: .4byte 0x04000130
_0801807C: .4byte 0x03000D0C
	thumb_func_start sub_8018080
sub_8018080:
	push {r4, r5, lr}
	bl sub_801A2A0
	ldr r5, _080180D0 @ =0x0300034C
	ldr r1, _080180D4 @ =0x0000088C
	adds r0, r5, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x06
	ands r0, r1
	cmp r0, #0x00
	bne _0801809A
	bl sub_80196BC
_0801809A:
	bl sub_80187A8
	ldr r1, _080180D8 @ =0x00000888
	adds r0, r5, r1
	ldrb r4, [r0, #0x00]
	movs r0, #0x40
	ands r0, r4
	cmp r0, #0x00
	bne _080180E4
	ldr r2, _080180DC @ =0x040000D4
	lsls r1, r4, #0x1C
	lsrs r1, r1, #0x1F
	lsls r0, r4, #0x1A
	lsrs r0, r0, #0x1F
	eors r1, r0
	lsls r1, r1, #0x0A
	adds r0, r5, #0x0
	adds r0, #0x80
	adds r1, r1, r0
	str r1, [r2, #0x00]
	movs r0, #0xE0
	lsls r0, r0, #0x13
	str r0, [r2, #0x04]
	ldr r0, _080180E0 @ =0x84000100
	str r0, [r2, #0x08]
	ldr r0, [r2, #0x08]
	b _0801810E
_080180D0: .4byte 0x0300034C
_080180D4: .4byte 0x0000088C
_080180D8: .4byte 0x00000888
_080180DC: .4byte 0x040000D4
_080180E0: .4byte 0x84000100
_080180E4:
	ldr r2, _08018150 @ =0x03001034
	ldr r0, _08018154 @ =0x08198154
	ldr r1, _08018158 @ =0x081980D8
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	lsls r0, r4, #0x1C
	lsrs r0, r0, #0x1F
	lsls r1, r4, #0x1A
	lsrs r1, r1, #0x1F
	eors r0, r1
	lsls r0, r0, #0x0A
	adds r1, r5, #0x0
	adds r1, #0x80
	adds r0, r0, r1
	movs r1, #0xE0
	lsls r1, r1, #0x13
	movs r2, #0x80
	lsls r2, r2, #0x03
	bl _call_via_r3
_0801810E:
	bl sub_8018170
	bl sub_801859C
	ldr r4, _0801815C @ =0x0300034C
	ldr r1, _08018160 @ =0x000008C4
	adds r0, r4, r1
	ldr r0, [r0, #0x00]
	bl _call_via_r0
	bl sub_8019694
	ldr r0, _08018164 @ =0x000008C1
	adds r1, r4, r0
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	movs r2, #0x00
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x20]
	adds r0, #0x01
	str r0, [r4, #0x20]
	ldr r3, _08018168 @ =0x04000208
	strh r2, [r3, #0x00]
	ldr r2, _0801816C @ =0x03007FF8
	ldrh r0, [r2, #0x00]
	movs r1, #0x01
	orrs r0, r1
	strh r0, [r2, #0x00]
	strh r1, [r3, #0x00]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08018150: .4byte 0x03001034
_08018154: .4byte 0x08198154
_08018158: .4byte 0x081980D8
_0801815C: .4byte 0x0300034C
_08018160: .4byte 0x000008C4
_08018164: .4byte 0x000008C1
_08018168: .4byte 0x04000208
_0801816C: .4byte 0x03007FF8
	thumb_func_start sub_8018170
sub_8018170:
	push {r4, r5, r6, lr}
	ldr r1, _080181C4 @ =0x0300034C
	ldr r2, _080181C8 @ =0x00000884
	adds r0, r1, r2
	ldr r2, [r0, #0x00]
	cmp r2, #0x00
	beq _0801820A
	ldrh r0, [r1, #0x00]
	lsls r4, r0, #0x10
	ldrh r0, [r1, #0x02]
	orrs r4, r0
	ands r4, r2
	ldr r2, _080181CC @ =0x00000888
	adds r0, r1, r2
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _080181DC
	ldr r6, _080181D0 @ =0x02000080
	movs r5, #0xA0
	lsls r5, r5, #0x13
	cmp r4, #0x00
	beq _08018202
	movs r3, #0x01
	ldr r1, _080181D4 @ =0x040000D4
	ldr r2, _080181D8 @ =0x84000008
_080181A6:
	adds r0, r4, #0x0
	ands r0, r3
	cmp r0, #0x00
	beq _080181B6
	str r6, [r1, #0x00]
	str r5, [r1, #0x04]
	str r2, [r1, #0x08]
	ldr r0, [r1, #0x08]
_080181B6:
	adds r6, #0x20
	adds r5, #0x20
	lsrs r4, r4, #0x01
	cmp r4, #0x00
	bne _080181A6
	b _08018202
	.byte 0x00, 0x00
_080181C4: .4byte 0x0300034C
_080181C8: .4byte 0x00000884
_080181CC: .4byte 0x00000888
_080181D0: .4byte 0x02000080
_080181D4: .4byte 0x040000D4
_080181D8: .4byte 0x84000008
_080181DC:
	ldr r6, _08018210 @ =0x02000080
	movs r5, #0xA0
	lsls r5, r5, #0x13
	cmp r4, #0x00
	beq _08018202
_080181E6:
	movs r0, #0x01
	ands r0, r4
	cmp r0, #0x00
	beq _080181F8
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0x08
	bl CpuFastSet
_080181F8:
	adds r6, #0x20
	adds r5, #0x20
	lsrs r4, r4, #0x01
	cmp r4, #0x00
	bne _080181E6
_08018202:
	ldr r1, _08018214 @ =0x0300034C
	movs r0, #0x00
	strh r0, [r1, #0x02]
	strh r0, [r1, #0x00]
_0801820A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08018210: .4byte 0x02000080
_08018214: .4byte 0x0300034C
	thumb_func_start sub_8018218
sub_8018218:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	mov r12, r0
	adds r5, r1, #0x0
	adds r4, r2, #0x0
	adds r7, r3, #0x0
	ldr r2, [sp, #0x024]
	cmp r2, #0x02
	bne _080182CC
	cmp r7, #0x20
	bne _08018288
	ldr r0, _08018260 @ =0x0300034C
	ldr r1, _08018264 @ =0x00000888
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08018274
	ldr r2, _08018268 @ =0x03001034
	ldr r0, _0801826C @ =0x08198154
	ldr r1, _08018270 @ =0x081980D8
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	mov r0, r12
	adds r1, r5, #0x0
	adds r2, r4, #0x0
	bl _call_via_r3
	b _08018390
	.byte 0x00, 0x00
_08018260: .4byte 0x0300034C
_08018264: .4byte 0x00000888
_08018268: .4byte 0x03001034
_0801826C: .4byte 0x08198154
_08018270: .4byte 0x081980D8
_08018274:
	ldr r2, _08018284 @ =0x040000D4
	mov r0, r12
	str r0, [r2, #0x00]
	str r5, [r2, #0x04]
	lsrs r0, r4, #0x02
	movs r1, #0x84
	lsls r1, r1, #0x18
	b _080182BE
_08018284: .4byte 0x040000D4
_08018288:
	ldr r0, _080182A8 @ =0x0300034C
	ldr r1, _080182AC @ =0x00000888
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _080182B0
	lsls r2, r4, #0x0A
	lsrs r2, r2, #0x0B
	mov r0, r12
	adds r1, r5, #0x0
	bl CpuSet
	b _08018390
	.byte 0x00, 0x00
_080182A8: .4byte 0x0300034C
_080182AC: .4byte 0x00000888
_080182B0:
	ldr r2, _080182C8 @ =0x040000D4
	mov r0, r12
	str r0, [r2, #0x00]
	str r5, [r2, #0x04]
	lsrs r0, r4, #0x01
	movs r1, #0x80
	lsls r1, r1, #0x18
_080182BE:
	orrs r0, r1
	str r0, [r2, #0x08]
	ldr r0, [r2, #0x08]
	b _08018390
	.byte 0x00, 0x00
_080182C8: .4byte 0x040000D4
_080182CC:
	ldr r0, _08018300 @ =0x04000208
	movs r1, #0x00
	strh r1, [r0, #0x00]
	ldr r0, _08018304 @ =0x0300034C
	ldr r3, [r0, #0x04]
	movs r1, #0x80
	adds r6, r0, #0x0
	ldr r0, _08018308 @ =0x0007FFFF
	mov r8, r0
	ands r0, r4
	mov r8, r0
	movs r0, #0x01
	mov r9, r0
	mov r0, r9
	ands r2, r0
	lsls r2, r2, #0x05
	mov r10, r2
	lsrs r2, r4, #0x02
	str r2, [sp, #0x000]
	lsrs r4, r4, #0x01
_080182F4:
	ldr r0, [r3, #0x04]
	cmp r0, #0x00
	beq _0801830C
	cmp r0, r5
	bne _08018378
	b _08018312
_08018300: .4byte 0x04000208
_08018304: .4byte 0x0300034C
_08018308: .4byte 0x0007FFFF
_0801830C:
	ldrb r0, [r6, #0x08]
	adds r0, #0x01
	strb r0, [r6, #0x08]
_08018312:
	mov r0, r12
	str r0, [r3, #0x00]
	str r5, [r3, #0x04]
	ldr r0, [r3, #0x08]
	ldr r1, _08018360 @ =0xFFF80000
	ands r0, r1
	mov r1, r8
	orrs r0, r1
	str r0, [r3, #0x08]
	ldrb r0, [r3, #0x0A]
	movs r2, #0x09
	negs r2, r2
	ands r2, r0
	strb r2, [r3, #0x0A]
	movs r1, #0x00
	cmp r7, #0x20
	bne _08018336
	movs r1, #0x01
_08018336:
	mov r0, r9
	ands r1, r0
	lsls r1, r1, #0x04
	adds r0, r2, #0x0
	movs r2, #0x11
	negs r2, r2
	ands r0, r2
	orrs r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	mov r2, r10
	orrs r0, r2
	strb r0, [r3, #0x0A]
	cmp r7, #0x20
	bne _08018364
	movs r0, #0x84
	lsls r0, r0, #0x18
	ldr r1, [sp, #0x000]
	orrs r0, r1
	b _0801836A
_08018360: .4byte 0xFFF80000
_08018364:
	movs r0, #0x80
	lsls r0, r0, #0x18
	orrs r0, r4
_0801836A:
	str r0, [r3, #0x0C]
	ldr r1, _08018374 @ =0x04000208
	movs r0, #0x01
	strh r0, [r1, #0x00]
	b _08018390
_08018374: .4byte 0x04000208
_08018378:
	subs r1, #0x01
	adds r3, #0x10
	cmp r1, #0x00
	bne _080182F4
	ldr r1, _0801838C @ =0x04000208
	movs r0, #0x01
	strh r0, [r1, #0x00]
	movs r0, #0x00
	b _08018392
	.byte 0x00, 0x00
_0801838C: .4byte 0x04000208
_08018390:
	movs r0, #0x01
_08018392:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80183A4
sub_80183A4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	adds r7, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	mov r12, r3
	ldr r3, [sp, #0x024]
	cmp r3, #0x02
	bne _08018420
	mov r0, r12
	cmp r0, #0x20
	bne _080183D4
	ldr r0, _080183D0 @ =0x03001034
	ldr r3, [r0, #0x00]
	adds r0, r7, #0x0
	bl _call_via_r3
	b _080184E0
_080183D0: .4byte 0x03001034
_080183D4:
	ldr r0, _080183FC @ =0x0300034C
	ldr r1, _08018400 @ =0x00000888
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	beq _08018404
	mov r0, sp
	strh r7, [r0, #0x00]
	lsls r2, r5, #0x0A
	lsrs r2, r2, #0x0B
	movs r0, #0x80
	lsls r0, r0, #0x11
	orrs r2, r0
	mov r0, sp
	adds r1, r4, #0x0
	bl CpuSet
	b _080184E0
_080183FC: .4byte 0x0300034C
_08018400: .4byte 0x00000888
_08018404:
	mov r0, sp
	strh r7, [r0, #0x00]
	ldr r2, _0801841C @ =0x040000D4
	str r0, [r2, #0x00]
	str r4, [r2, #0x04]
	lsrs r0, r5, #0x01
	movs r1, #0x81
	lsls r1, r1, #0x18
	orrs r0, r1
	str r0, [r2, #0x08]
	ldr r0, [r2, #0x08]
	b _080184E0
_0801841C: .4byte 0x040000D4
_08018420:
	ldr r0, _08018454 @ =0x04000208
	movs r1, #0x00
	strh r1, [r0, #0x00]
	ldr r0, _08018458 @ =0x0300034C
	ldr r2, [r0, #0x04]
	movs r1, #0x80
	adds r6, r0, #0x0
	ldr r0, _0801845C @ =0x0007FFFF
	mov r8, r0
	ands r0, r5
	mov r8, r0
	movs r0, #0x01
	mov r9, r0
	mov r0, r9
	ands r3, r0
	lsls r3, r3, #0x05
	lsrs r0, r5, #0x02
	mov r10, r0
	lsrs r5, r5, #0x01
_08018446:
	ldr r0, [r2, #0x04]
	cmp r0, #0x00
	beq _08018460
	cmp r0, r4
	bne _080184C8
	b _08018466
	.byte 0x00, 0x00
_08018454: .4byte 0x04000208
_08018458: .4byte 0x0300034C
_0801845C: .4byte 0x0007FFFF
_08018460:
	ldrb r0, [r6, #0x08]
	adds r0, #0x01
	strb r0, [r6, #0x08]
_08018466:
	str r7, [r2, #0x00]
	str r4, [r2, #0x04]
	ldr r0, [r2, #0x08]
	ldr r1, _080184B0 @ =0xFFF80000
	ands r0, r1
	mov r1, r8
	orrs r0, r1
	str r0, [r2, #0x08]
	ldrb r1, [r2, #0x0A]
	movs r0, #0x08
	orrs r1, r0
	strb r1, [r2, #0x0A]
	movs r0, #0x00
	mov r4, r12
	cmp r4, #0x20
	bne _08018488
	movs r0, #0x01
_08018488:
	mov r4, r9
	ands r0, r4
	lsls r0, r0, #0x04
	movs r4, #0x11
	negs r4, r4
	ands r1, r4
	orrs r1, r0
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	orrs r1, r3
	strb r1, [r2, #0x0A]
	mov r1, r12
	cmp r1, #0x20
	bne _080184B4
	movs r0, #0x85
	lsls r0, r0, #0x18
	mov r4, r10
	orrs r0, r4
	b _080184BA
_080184B0: .4byte 0xFFF80000
_080184B4:
	movs r0, #0x81
	lsls r0, r0, #0x18
	orrs r0, r5
_080184BA:
	str r0, [r2, #0x0C]
	ldr r1, _080184C4 @ =0x04000208
	movs r0, #0x01
	strh r0, [r1, #0x00]
	b _080184E0
_080184C4: .4byte 0x04000208
_080184C8:
	subs r1, #0x01
	adds r2, #0x10
	cmp r1, #0x00
	bne _08018446
	ldr r1, _080184DC @ =0x04000208
	movs r0, #0x01
	strh r0, [r1, #0x00]
	movs r0, #0x00
	b _080184E2
	.byte 0x00, 0x00
_080184DC: .4byte 0x04000208
_080184E0:
	movs r0, #0x01
_080184E2:
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_80184F4
sub_80184F4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	adds r2, r0, #0x0
	movs r3, #0x00
	ldr r0, _08018578 @ =0x0300034C
	adds r1, r0, #0x0
	ldrb r0, [r1, #0x08]
	cmp r3, r0
	bge _0801858A
	mov r8, r1
	ldr r5, _0801857C @ =0x04000208
	mov r12, r5
	mov r10, r3
	movs r4, #0x00
_08018516:
	mov r6, r8
	ldr r0, [r6, #0x04]
	adds r0, r4, r0
	ldr r0, [r0, #0x04]
	cmp r0, r2
	bne _08018580
	movs r0, #0x00
	mov r7, r12
	strh r0, [r7, #0x00]
	ldrb r0, [r1, #0x08]
	subs r0, #0x01
	cmp r3, r0
	bge _0801855A
	ldr r0, _08018578 @ =0x0300034C
	mov r9, r0
	lsls r0, r3, #0x04
	adds r2, r0, #0x0
	adds r2, #0x10
_0801853A:
	mov r1, r9
	ldr r0, [r1, #0x04]
	adds r1, r4, r0
	adds r0, r2, r0
	ldm r0!, {r5, r6, r7}
	stm r1!, {r5, r6, r7}
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r4, #0x10
	adds r2, #0x10
	adds r3, #0x01
	mov r1, r9
	ldrb r0, [r1, #0x08]
	subs r0, #0x01
	cmp r3, r0
	blt _0801853A
_0801855A:
	mov r2, r8
	ldr r0, [r2, #0x04]
	adds r0, r4, r0
	mov r5, r10
	str r5, [r0, #0x00]
	str r5, [r0, #0x04]
	ldrb r0, [r2, #0x08]
	subs r0, #0x01
	strb r0, [r2, #0x08]
	movs r0, #0x01
	mov r6, r12
	strh r0, [r6, #0x00]
	movs r0, #0x01
	b _0801858C
	.byte 0x00, 0x00
_08018578: .4byte 0x0300034C
_0801857C: .4byte 0x04000208
_08018580:
	adds r4, #0x10
	adds r3, #0x01
	ldrb r7, [r1, #0x08]
	cmp r3, r7
	blt _08018516
_0801858A:
	movs r0, #0x00
_0801858C:
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
	thumb_func_start sub_801859C
sub_801859C:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x004
	ldr r2, _080185E8 @ =0x0300034C
	ldr r1, _080185EC @ =0x00000888
	adds r0, r2, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x40
	ands r0, r1
	cmp r0, #0x00
	bne _08018654
	ldr r4, [r2, #0x04]
	ldrb r6, [r2, #0x08]
	cmp r6, #0x00
	bne _080185C2
	b _08018712
_080185C2:
	ldr r0, _080185F0 @ =0x04000004
	ldrh r0, [r0, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _080185D2
	b _08018712
_080185D2:
	ldr r5, _080185F4 @ =0x040000D4
	ldr r7, _080185F8 @ =0x03001034
_080185D6:
	ldrb r1, [r4, #0x0A]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _080185FC
	ldr r0, [r4, #0x00]
	str r0, [r5, #0x00]
	b _0801861E
	.byte 0x00, 0x00
_080185E8: .4byte 0x0300034C
_080185EC: .4byte 0x00000888
_080185F0: .4byte 0x04000004
_080185F4: .4byte 0x040000D4
_080185F8: .4byte 0x03001034
_080185FC:
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _08018616
	ldr r0, [r4, #0x00]
	ldr r1, [r4, #0x04]
	ldr r2, [r4, #0x08]
	lsls r2, r2, #0x0D
	lsrs r2, r2, #0x0D
	ldr r3, [r7, #0x00]
	bl _call_via_r3
	b _08018628
_08018616:
	mov r1, sp
	ldr r0, [r4, #0x00]
	strh r0, [r1, #0x00]
	str r1, [r5, #0x00]
_0801861E:
	ldr r0, [r4, #0x04]
	str r0, [r5, #0x04]
	ldr r0, [r4, #0x0C]
	str r0, [r5, #0x08]
	ldr r0, [r5, #0x08]
_08018628:
	ldrb r1, [r4, #0x0A]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x00
	bne _08018638
	str r0, [r4, #0x04]
_08018638:
	subs r6, #0x01
	adds r4, #0x10
	cmp r6, #0x00
	beq _08018712
	ldr r0, _08018650 @ =0x04000004
	ldrh r0, [r0, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _080185D6
	b _08018712
_08018650: .4byte 0x04000004
_08018654:
	ldr r4, [r2, #0x04]
	ldrb r5, [r2, #0x08]
	cmp r5, #0x00
	beq _08018712
	ldr r0, _08018698 @ =0x04000004
	ldrh r0, [r0, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	bne _08018712
	ldr r6, _0801869C @ =0x03001034
	ldr r7, _080186A0 @ =0x08198154
_0801866E:
	ldrb r1, [r4, #0x0A]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _080186B8
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080186A8
	ldr r0, _080186A4 @ =0x081980D8
	subs r0, r7, r0
	ldr r3, [r6, #0x00]
	adds r3, r3, r0
	ldr r0, [r4, #0x00]
	ldr r1, [r4, #0x04]
	ldr r2, [r4, #0x08]
	lsls r2, r2, #0x0D
	lsrs r2, r2, #0x0D
	bl _call_via_r3
	b _080186EC
_08018698: .4byte 0x04000004
_0801869C: .4byte 0x03001034
_080186A0: .4byte 0x08198154
_080186A4: .4byte 0x081980D8
_080186A8:
	ldr r0, [r4, #0x00]
	ldr r1, [r4, #0x04]
	ldr r2, [r4, #0x08]
	lsls r2, r2, #0x0D
	lsrs r2, r2, #0x0E
	bl CpuSet
	b _080186EC
_080186B8:
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080186D2
	ldr r0, [r4, #0x00]
	ldr r1, [r4, #0x04]
	ldr r2, [r4, #0x08]
	lsls r2, r2, #0x0D
	lsrs r2, r2, #0x0D
	ldr r3, [r6, #0x00]
	bl _call_via_r3
	b _080186EC
_080186D2:
	mov r1, sp
	ldr r0, [r4, #0x00]
	strh r0, [r1, #0x00]
	ldr r1, [r4, #0x04]
	ldr r2, [r4, #0x08]
	lsls r2, r2, #0x0D
	lsrs r2, r2, #0x0E
	movs r0, #0x80
	lsls r0, r0, #0x11
	orrs r2, r0
	mov r0, sp
	bl CpuSet
_080186EC:
	ldrb r1, [r4, #0x0A]
	movs r0, #0x20
	ands r0, r1
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x00
	bne _080186FC
	str r0, [r4, #0x04]
_080186FC:
	subs r5, #0x01
	adds r4, #0x10
	cmp r5, #0x00
	beq _08018712
	ldr r0, _08018780 @ =0x04000004
	ldrh r0, [r0, #0x00]
	movs r1, #0x01
	eors r0, r1
	ands r0, r1
	cmp r0, #0x00
	beq _0801866E
_08018712:
	movs r5, #0x00
	mov r9, r5
	ldr r6, _08018784 @ =0x0300034C
	mov r8, r6
	ldr r4, [r6, #0x04]
	ldrb r0, [r6, #0x08]
	subs r0, #0x01
	mov r12, r8
	cmp r9, r0
	bge _08018776
_08018726:
	ldr r0, [r4, #0x04]
	cmp r0, #0x00
	bne _08018766
	mov r3, r9
	adds r2, r4, #0x0
	ldr r7, _08018784 @ =0x0300034C
	ldrb r7, [r7, #0x08]
	cmp r9, r7
	bge _0801875E
	ldr r1, _08018784 @ =0x0300034C
	movs r0, #0x00
	mov r10, r0
_0801873E:
	adds r3, #0x01
	adds r2, #0x10
	ldrb r5, [r1, #0x08]
	cmp r3, r5
	bge _0801875E
	ldr r0, [r2, #0x04]
	cmp r0, #0x00
	beq _0801873E
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	ldm r1!, {r5, r6, r7}
	stm r0!, {r5, r6, r7}
	ldr r1, [r1, #0x00]
	str r1, [r0, #0x00]
	mov r6, r10
	str r6, [r2, #0x04]
_0801875E:
	ldr r7, _08018784 @ =0x0300034C
	ldrb r7, [r7, #0x08]
	cmp r3, r7
	beq _08018776
_08018766:
	movs r0, #0x01
	add r9, r0
	adds r4, #0x10
	mov r1, r8
	ldrb r0, [r1, #0x08]
	subs r0, #0x01
	cmp r9, r0
	blt _08018726
_08018776:
	movs r2, #0x00
	mov r5, r12
	ldr r1, [r5, #0x04]
	b _0801878C
	.byte 0x00, 0x00
_08018780: .4byte 0x04000004
_08018784: .4byte 0x0300034C
_08018788:
	adds r1, #0x10
	adds r2, #0x01
_0801878C:
	ldr r0, [r1, #0x04]
	cmp r0, #0x00
	bne _08018788
	mov r6, r12
	strb r2, [r6, #0x08]
	add sp, #0x004
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_80187A8
sub_80187A8:
	movs r0, #0x80
	lsls r0, r0, #0x12
	movs r1, #0x80
	lsls r1, r1, #0x13
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x04
	adds r1, #0x04
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x04
	adds r1, #0x04
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldm r0!, {r2}
	stm r1!, {r2}
	ldrh r2, [r0, #0x00]
	strh r2, [r1, #0x00]
	adds r0, #0x04
	adds r1, #0x04
	ldm r0!, {r2}
	stm r1!, {r2}
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_8018818
sub_8018818:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	ldr r4, _08018918 @ =0x0300034C
	adds r0, r4, #0x0
	adds r0, #0x78
	ldrh r1, [r0, #0x00]
	lsls r1, r1, #0x16
	ldrh r0, [r4, #0x28]
	lsrs r1, r1, #0x16
	ands r1, r0
	lsls r1, r1, #0x10
	lsrs r7, r1, #0x10
	mov r3, sp
	lsrs r0, r1, #0x16
	movs r2, #0x01
	ands r0, r2
	strb r0, [r3, #0x00]
	lsrs r0, r1, #0x14
	ands r0, r2
	strb r0, [r3, #0x01]
	lsrs r0, r1, #0x17
	ands r0, r2
	strb r0, [r3, #0x02]
	mov r0, sp
	lsrs r1, r1, #0x15
	ands r1, r2
	strb r1, [r0, #0x03]
	movs r6, #0x00
	adds r0, r4, #0x0
	adds r0, #0x79
	ldrb r0, [r0, #0x00]
	lsls r3, r0, #0x1C
	lsrs r0, r3, #0x1E
	mov r8, r4
	cmp r6, r0
	bge _0801888A
	mov r2, sp
	mov r12, r3
	ldrb r5, [r2, #0x02]
	ldrb r0, [r2, #0x01]
	mov r9, r0
_08018870:
	ldrb r3, [r2, #0x00]
	strb r1, [r2, #0x00]
	adds r1, r5, #0x0
	mov r5, r9
	mov r9, r3
	adds r6, #0x01
	mov r4, r12
	lsrs r0, r4, #0x1E
	cmp r6, r0
	blt _08018870
	strb r3, [r2, #0x01]
	strb r5, [r2, #0x02]
	strb r1, [r2, #0x03]
_0801888A:
	mov r3, r8
	adds r3, #0x79
	ldrb r1, [r3, #0x00]
	movs r0, #0x10
	ands r0, r1
	cmp r0, #0x00
	beq _080188A6
	mov r0, sp
	ldrb r2, [r0, #0x00]
	mov r1, sp
	ldrb r0, [r0, #0x02]
	strb r0, [r1, #0x00]
	mov r0, sp
	strb r2, [r0, #0x02]
_080188A6:
	ldrb r1, [r3, #0x00]
	movs r0, #0x20
	ands r0, r1
	cmp r0, #0x00
	beq _080188BE
	mov r0, sp
	ldrb r2, [r0, #0x01]
	mov r1, sp
	ldrb r0, [r0, #0x03]
	strb r0, [r1, #0x01]
	mov r0, sp
	strb r2, [r0, #0x03]
_080188BE:
	ldr r0, _0801891C @ =0x0000FF0F
	ands r7, r0
	mov r0, sp
	ldrb r1, [r0, #0x00]
	lsls r1, r1, #0x06
	ldrb r0, [r0, #0x01]
	lsls r0, r0, #0x04
	orrs r1, r0
	mov r0, sp
	ldrb r0, [r0, #0x02]
	lsls r0, r0, #0x07
	orrs r1, r0
	mov r0, sp
	ldrb r0, [r0, #0x03]
	lsls r0, r0, #0x05
	orrs r1, r0
	orrs r7, r1
	mov r4, r8
	adds r4, #0x7C
	ldrh r1, [r4, #0x00]
	mov r2, r8
	ldrh r0, [r2, #0x3C]
	bics r0, r1
	movs r5, #0x00
	strh r0, [r2, #0x3C]
	mov r0, r8
	adds r0, #0x7A
	ldrh r0, [r0, #0x00]
	orrs r7, r0
	ldrh r0, [r4, #0x00]
	orrs r7, r0
	lsls r0, r7, #0x10
	lsrs r0, r0, #0x10
	movs r1, #0x01
	bl sub_8018920
	strh r5, [r4, #0x00]
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08018918: .4byte 0x0300034C
_0801891C: .4byte 0x0000FF0F
	thumb_func_start sub_8018920
sub_8018920:
	push {r4, r5, r6, r7, lr}
	lsls r2, r1, #0x02
	adds r2, r2, r1
	lsls r2, r2, #0x02
	ldr r1, _08018960 @ =0x03000374
	adds r2, r2, r1
	lsls r0, r0, #0x16
	lsrs r5, r0, #0x16
	ldrh r1, [r2, #0x00]
	adds r0, r5, #0x0
	bics r0, r1
	strh r0, [r2, #0x02]
	bics r1, r5
	strh r1, [r2, #0x04]
	movs r4, #0x00
	ldrh r7, [r2, #0x00]
	mov r12, r4
	adds r3, r2, #0x0
	adds r3, #0x0A
	ldr r6, _08018964 @ =0x0839EC6C
_08018948:
	ldrh r1, [r6, #0x00]
	ands r1, r5
	cmp r1, #0x00
	beq _0801897C
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08018968
	orrs r4, r1
	ldrb r0, [r2, #0x08]
	strb r0, [r3, #0x00]
	b _0801897E
_08018960: .4byte 0x03000374
_08018964: .4byte 0x0839EC6C
_08018968:
	ldrb r0, [r3, #0x00]
	subs r0, #0x01
	strb r0, [r3, #0x00]
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0801897E
	orrs r4, r1
	ldrb r0, [r2, #0x09]
	strb r0, [r3, #0x00]
	b _0801897E
_0801897C:
	strb r1, [r3, #0x00]
_0801897E:
	ldrh r1, [r6, #0x02]
	ands r1, r5
	cmp r1, #0x00
	beq _080189AA
	adds r0, r7, #0x0
	ands r0, r1
	cmp r0, #0x00
	bne _08018996
	orrs r4, r1
	ldrb r0, [r2, #0x08]
	strb r0, [r3, #0x01]
	b _080189AC
_08018996:
	ldrb r0, [r3, #0x01]
	subs r0, #0x01
	strb r0, [r3, #0x01]
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _080189AC
	orrs r4, r1
	ldrb r0, [r2, #0x09]
	strb r0, [r3, #0x01]
	b _080189AC
_080189AA:
	strb r1, [r3, #0x01]
_080189AC:
	adds r3, #0x02
	adds r6, #0x04
	movs r0, #0x02
	add r12, r0
	mov r0, r12
	cmp r0, #0x07
	bls _08018948
	strh r4, [r2, #0x06]
	strh r5, [r2, #0x00]
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start reset_game_80189C4
reset_game_80189C4: @ 080189C4
	push {r4, lr}
	ldr r1, _08018A30 @ =0x0300034C
	ldr r0, _08018A34 @ =0x00000888
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x01
	orrs r0, r2
	strb r0, [r1, #0x00]
	ldr r1, _08018A38 @ =0x040000B0
	ldrh r2, [r1, #0x0A]
	ldr r4, _08018A3C @ =0x0000C5FF
	adds r0, r4, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r2, [r1, #0x0A]
	ldr r3, _08018A40 @ =0x00007FFF
	adds r0, r3, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r0, [r1, #0x0A]
	adds r1, #0x0C
	ldrh r2, [r1, #0x0A]
	adds r0, r4, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r2, [r1, #0x0A]
	adds r0, r3, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r0, [r1, #0x0A]
	adds r1, #0x0C
	ldrh r2, [r1, #0x0A]
	adds r0, r4, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r2, [r1, #0x0A]
	adds r0, r3, #0x0
	ands r0, r2
	strh r0, [r1, #0x0A]
	ldrh r0, [r1, #0x0A]
	ldr r0, _08018A44 @ =0x040000D4
	ldrh r1, [r0, #0x0A]
	ands r4, r1
	strh r4, [r0, #0x0A]
	ldrh r1, [r0, #0x0A]
	ands r3, r1
	strh r3, [r0, #0x0A]
	ldrh r0, [r0, #0x0A]
	movs r0, #0xFC
	bl SoftResetRom
	pop {r4}
	pop {r0}
	bx r0
_08018A30: .4byte 0x0300034C
_08018A34: .4byte 0x00000888
_08018A38: .4byte 0x040000B0
_08018A3C: .4byte 0x0000C5FF
_08018A40: .4byte 0x00007FFF
_08018A44: .4byte 0x040000D4
	thumb_func_start nullsub_17
nullsub_17: @ 08018A48
	bx lr
	.byte 0x00, 0x00
	thumb_func_start sub_8018A4C
sub_8018A4C:
	ldr r1, _08018A60 @ =0x0300034C
	str r0, [r1, #0x24]
	ldr r0, _08018A64 @ =0x00000889
	adds r1, r1, r0
	ldrb r0, [r1, #0x00]
	movs r2, #0x01
	orrs r0, r2
	strb r0, [r1, #0x00]
	bx lr
	.byte 0x00, 0x00
_08018A60: .4byte 0x0300034C
_08018A64: .4byte 0x00000889
	thumb_func_start sub_8018A68
sub_8018A68:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	movs r7, #0x80
	lsls r7, r7, #0x12
	ldrh r0, [r7, #0x00]
	mov r10, r0
	movs r1, #0x80
	lsls r1, r1, #0x13
	movs r0, #0x80
	strh r0, [r1, #0x00]
	ldrh r0, [r1, #0x00]
	strh r0, [r7, #0x00]
	ldr r1, _08018AD8 @ =0x04000132
	ldr r2, _08018ADC @ =0x00008304
	adds r0, r2, #0x0
	strh r0, [r1, #0x00]
	ldr r6, _08018AE0 @ =0x04000208
	movs r0, #0x00
	mov r8, r0
	strh r0, [r6, #0x00]
	ldr r5, _08018AE4 @ =0x04000200
	ldrh r4, [r5, #0x00]
	movs r1, #0xC0
	lsls r1, r1, #0x06
	adds r0, r1, #0x0
	strh r0, [r5, #0x00]
	ldr r0, _08018AE8 @ =0x04000202
	mov r2, r8
	strh r2, [r0, #0x00]
	movs r0, #0x01
	mov r9, r0
	strh r0, [r6, #0x00]
	bl SoundBiasReset
	swi #3
	bl SoundBiasSet
	mov r1, r8
	strh r1, [r6, #0x00]
	strh r4, [r5, #0x00]
	mov r2, r9
	strh r2, [r6, #0x00]
	mov r0, r10
	strh r0, [r7, #0x00]
	bl VBlankIntrWait
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08018AD8: .4byte 0x04000132
_08018ADC: .4byte 0x00008304
_08018AE0: .4byte 0x04000208
_08018AE4: .4byte 0x04000200
_08018AE8: .4byte 0x04000202
	thumb_func_start sub_8018AEC
sub_8018AEC:
	push {r4, lr}
	ldr r1, _08018B6C @ =0x0300034C
	ldr r2, _08018B70 @ =0x00000888
	adds r0, r1, r2
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x1C
	lsrs r0, r0, #0x1F
	lsls r0, r0, #0x0A
	adds r1, #0x80
	adds r1, r0, r1
	movs r4, #0x20
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r3, r0, #0x0
	movs r2, #0x00
_08018B0A:
	strh r3, [r1, #0x06]
	strh r2, [r1, #0x0E]
	strh r2, [r1, #0x16]
	strh r3, [r1, #0x1E]
	adds r0, r1, #0x0
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	adds r0, #0x20
	strh r3, [r0, #0x06]
	strh r2, [r0, #0x0E]
	strh r2, [r0, #0x16]
	strh r3, [r0, #0x1E]
	subs r4, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r1, r1, r0
	cmp r4, #0x00
	bne _08018B0A
	pop {r4}
	pop {r0}
	bx r0
_08018B6C: .4byte 0x0300034C
_08018B70: .4byte 0x00000888
	thumb_func_start nullsub_16
nullsub_16: @ 08018B74
	bx lr
	.byte 0x00, 0x00
	thumb_func_start runtime_install_interrupt_callback
runtime_install_interrupt_callback:
	push {lr}
	adds r3, r0, #0x0
	adds r2, r1, #0x0
	cmp r2, #0x00
	bne _08018B84
	ldr r2, _08018B94 @ =0x08018B75
_08018B84:
	ldr r1, _08018B98 @ =0x04000208
	movs r0, #0x00
	strh r0, [r1, #0x00]
	cmp r3, #0x02
	bne _08018BA4
	ldr r0, _08018B9C @ =0x0300034C
	ldr r1, _08018BA0 @ =0x000008C4
	b _08018BA8
_08018B94: .4byte nullsub_16
_08018B98: .4byte 0x04000208
_08018B9C: .4byte 0x0300034C
_08018BA0: .4byte 0x000008C4
_08018BA4:
	ldr r1, _08018BB8 @ =0x03000014
	lsls r0, r3, #0x02
_08018BA8:
	adds r0, r0, r1
	str r2, [r0, #0x00]
	ldr r1, _08018BBC @ =0x04000208
	movs r0, #0x01
	strh r0, [r1, #0x00]
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08018BB8: .4byte 0x03000014
_08018BBC: .4byte 0x04000208
