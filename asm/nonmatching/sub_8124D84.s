	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_8124D84__13Class_81233B4iiUs
sub_8124D84__13Class_81233B4iiUs:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	lsls r2, r2, #0x10
	lsrs r5, r2, #0x10
	mov r1, sp
	ldr r2, _08124E7C @ =0x04000200
	ldrh r0, [r2, #0x00]
	strh r0, [r1, #0x00]
	ldr r1, _08124E80 @ =0x04000208
	movs r0, #0x00
	strh r0, [r1, #0x00]
	strh r0, [r2, #0x00]
	cmp r5, #0x00
	bne _08124DF8
	ldr r6, _08124E84 @ =0x0300034C
	ldr r0, _08124E88 @ =0x00000888
	adds r2, r6, r0
	ldrb r0, [r2, #0x00]
	movs r1, #0x40
	orrs r0, r1
	strb r0, [r2, #0x00]
	ldr r7, _08124E8C @ =0x03001006
	movs r4, #0x00
	movs r0, #0x00
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08124DC2
	movs r4, #0x01
_08124DC2:
	ldr r1, _08124E90 @ =0x00000898
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r7, #0x00]
	movs r0, #0x00
	bl MusicPlayerStopBgm
	movs r0, #0x01
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08124DE2
	movs r0, #0x02
	orrs r4, r0
_08124DE2:
	ldr r1, _08124E94 @ =0x0000089A
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r7, #0x01]
	movs r0, #0x01
	bl MusicPlayerStopBgm
	bl MusicPlayerDisableAudio
	ldr r0, _08124E98 @ =0x03001004
	strb r4, [r0, #0x00]
_08124DF8:
	add r1, sp, #0x004
	adds r3, r1, #0x0
	adds r6, r5, #0x1
	movs r0, #0x00
	movs r2, #0x06
_08124E02:
	strh r0, [r1, #0x00]
	strh r0, [r1, #0x02]
	strh r0, [r1, #0x04]
	strh r0, [r1, #0x06]
	adds r1, #0x08
	subs r2, #0x08
	cmp r2, #0x00
	bge _08124E02
	adds r1, r3, #0x0
	adds r0, r5, #0x0
	bl EEPROMWrite1
	add r1, sp, #0x004
	adds r0, r5, #0x0
	bl EEPROMCompare
	movs r0, #0x80
	lsls r0, r0, #0x03
	cmp r6, r0
	bne _08124E68
	ldr r1, _08124E84 @ =0x0300034C
	ldr r0, _08124E88 @ =0x00000888
	adds r1, r1, r0
	ldrb r2, [r1, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r0, _08124E98 @ =0x03001004
	ldrb r1, [r0, #0x00]
	adds r4, r1, #0x0
	cmp r1, #0x00
	beq _08124E68
	movs r0, #0x01
	ands r1, r0
	cmp r1, #0x00
	beq _08124E56
	movs r0, #0x00
	movs r1, #0xFF
	movs r2, #0x1E
	bl MusicPlayerResumeBgm
_08124E56:
	movs r0, #0x02
	ands r4, r0
	cmp r4, #0x00
	beq _08124E68
	movs r0, #0x01
	movs r1, #0xFF
	movs r2, #0x1E
	bl MusicPlayerResumeBgm
_08124E68:
	ldr r1, _08124E7C @ =0x04000200
	mov r0, sp
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	lsls r0, r6, #0x10
	lsrs r0, r0, #0x10
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08124E7C: .4byte 0x04000200
_08124E80: .4byte 0x04000208
_08124E84: .4byte 0x0300034C
_08124E88: .4byte 0x00000888
_08124E8C: .4byte 0x03001006
_08124E90: .4byte 0x00000898
_08124E94: .4byte 0x0000089A
_08124E98: .4byte 0x03001004
