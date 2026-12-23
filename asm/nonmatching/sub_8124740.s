	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_8124740__13Class_81233B4P13struc_203FFF8Uc
sub_8124740__13Class_81233B4P13struc_203FFF8Uc:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x010
	adds r7, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	mov r10, r1
	cmp r1, #0x00
	bne _081247A2
	add r5, sp, #0x004
	movs r4, #0x00
	movs r0, #0x00
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0812476C
	movs r4, #0x01
_0812476C:
	ldr r6, _08124854 @ =0x0300034C
	ldr r1, _08124858 @ =0x00000898
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r5, #0x00]
	movs r0, #0x00
	bl MusicPlayerStopBgm
	movs r0, #0x01
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _0812478E
	movs r0, #0x02
	orrs r4, r0
_0812478E:
	ldr r2, _0812485C @ =0x0000089A
	adds r0, r6, r2
	ldrh r0, [r0, #0x00]
	strb r0, [r5, #0x01]
	movs r0, #0x01
	bl MusicPlayerStopBgm
	bl MusicPlayerDisableAudio
	mov r9, r4
_081247A2:
	mov r1, sp
	ldr r2, _08124860 @ =0x04000200
	ldrh r0, [r2, #0x00]
	strh r0, [r1, #0x00]
	mov r4, sp
	adds r4, #0x02
	ldr r3, _08124864 @ =0x04000004
	ldrh r0, [r3, #0x00]
	strh r0, [r4, #0x00]
	ldr r0, _08124868 @ =0x04000208
	movs r1, #0x00
	strh r1, [r0, #0x00]
	strh r1, [r2, #0x00]
	strh r1, [r2, #0x00]
	adds r2, #0x02
	mov r0, sp
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x00]
	strh r1, [r3, #0x00]
	adds r3, #0xB6
	ldrh r2, [r3, #0x00]
	ldr r1, _0812486C @ =0x00003FFF
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x0C
	ldrh r2, [r3, #0x00]
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x0C
	ldrh r2, [r3, #0x00]
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	ldr r2, _08124870 @ =0x040000DE
	ldrh r0, [r2, #0x00]
	ands r1, r0
	strh r1, [r2, #0x00]
	adds r3, #0x30
	ldrh r2, [r3, #0x00]
	ldr r1, _08124874 @ =0x0000FFBF
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x04
	ldrh r2, [r3, #0x00]
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x04
	ldrh r2, [r3, #0x00]
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x04
	ldrh r2, [r3, #0x00]
	adds r0, r1, #0x0
	ands r0, r2
	strh r0, [r3, #0x00]
	adds r3, #0x24
	ldrh r2, [r3, #0x00]
	ldr r0, _08124878 @ =0x0000BFFF
	ands r0, r2
	strh r0, [r3, #0x00]
	ldr r2, _0812487C @ =0x04000140
	ldrh r0, [r2, #0x00]
	ands r1, r0
	strh r1, [r2, #0x00]
	ldrb r0, [r7, #0x00]
	ldrb r1, [r7, #0x01]
	adds r0, r0, r1
	ldrb r2, [r7, #0x02]
	adds r1, r0, r2
	ldrb r0, [r7, #0x03]
	adds r0, r1, r0
	ldrb r2, [r7, #0x04]
	adds r1, r0, r2
	ldrb r0, [r7, #0x05]
	adds r0, r1, r0
	ldrb r2, [r7, #0x06]
	adds r1, r0, r2
	strb r1, [r7, #0x07]
	ldr r0, _08124880 @ =0x000003FF
	mov r8, r0
	adds r4, r7, #0x0
	movs r2, #0x00
	lsls r3, r0, #0x10
	b _08124892
_08124854: .4byte 0x0300034C
_08124858: .4byte 0x00000898
_0812485C: .4byte 0x0000089A
_08124860: .4byte 0x04000200
_08124864: .4byte 0x04000004
_08124868: .4byte 0x04000208
_0812486C: .4byte 0x00003FFF
_08124870: .4byte 0x040000DE
_08124874: .4byte 0x0000FFBF
_08124878: .4byte 0x0000BFFF
_0812487C: .4byte 0x04000140
_08124880: .4byte 0x000003FF
_08124884:
	adds r4, #0x08
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r3, r3, r1
	adds r2, #0x01
	cmp r2, #0x00
	bgt _081248B8
_08124892:
	movs r6, #0x00
	adds r5, r3, #0x0
	b _0812489A
_08124898:
	adds r6, #0x01
_0812489A:
	cmp r6, #0x04
	bgt _081248B4
	lsrs r0, r5, #0x10
	adds r1, r4, #0x0
	str r2, [sp, #0x008]
	str r3, [sp, #0x00C]
	bl EEPROMWrite1
	lsls r0, r0, #0x10
	ldr r2, [sp, #0x008]
	ldr r3, [sp, #0x00C]
	cmp r0, #0x00
	bne _08124898
_081248B4:
	cmp r6, #0x05
	bne _08124884
_081248B8:
	cmp r6, #0x05
	bne _081248F6
	adds r4, r7, #0x0
	movs r2, #0x00
	mov r0, r8
	lsls r7, r0, #0x10
	b _081248D4
_081248C6:
	adds r4, #0x08
	movs r1, #0x80
	lsls r1, r1, #0x09
	adds r7, r7, r1
	adds r2, #0x01
	cmp r2, #0x00
	bgt _081248F6
_081248D4:
	movs r6, #0x00
	adds r5, r7, #0x0
	b _081248DC
_081248DA:
	adds r6, #0x01
_081248DC:
	cmp r6, #0x04
	bgt _081248F2
	lsrs r0, r5, #0x10
	adds r1, r4, #0x0
	str r2, [sp, #0x008]
	bl EEPROMCompare
	lsls r0, r0, #0x10
	ldr r2, [sp, #0x008]
	cmp r0, #0x00
	bne _081248DA
_081248F2:
	cmp r6, #0x05
	bne _081248C6
_081248F6:
	ldr r1, _08124958 @ =0x04000004
	mov r2, sp
	ldrh r0, [r2, #0x02]
	strh r0, [r1, #0x00]
	ldr r2, _0812495C @ =0x04000208
	movs r0, #0x00
	strh r0, [r2, #0x00]
	ldr r1, _08124960 @ =0x04000200
	mov r0, sp
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	adds r1, #0x02
	mov r0, sp
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	movs r0, #0x01
	strh r0, [r2, #0x00]
	mov r0, r10
	cmp r0, #0x00
	bne _0812494E
	bl sub_819A43C
	mov r1, r9
	cmp r1, #0x00
	beq _0812494E
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _0812493A
	movs r0, #0x00
	movs r1, #0xFF
	movs r2, #0x1E
	bl MusicPlayerResumeBgm
_0812493A:
	movs r0, #0x02
	mov r2, r9
	ands r0, r2
	cmp r0, #0x00
	beq _0812494E
	movs r0, #0x01
	movs r1, #0xFF
	movs r2, #0x1E
	bl MusicPlayerResumeBgm
_0812494E:
	cmp r6, #0x05
	beq _08124964
	movs r0, #0x01
	b _08124966
	.byte 0x00, 0x00
_08124958: .4byte 0x04000004
_0812495C: .4byte 0x04000208
_08124960: .4byte 0x04000200
_08124964:
	movs r0, #0x00
_08124966:
	add sp, #0x010
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
