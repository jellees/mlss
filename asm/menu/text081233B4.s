	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_812525C
sub_812525C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	movs r4, #0x00
	movs r0, #0x00
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _08125272
	movs r4, #0x01
_08125272:
	ldr r6, _081252B0 @ =0x0300034C
	ldr r1, _081252B4 @ =0x00000898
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
	bne _08125294
	movs r0, #0x02
	orrs r4, r0
_08125294:
	ldr r1, _081252B8 @ =0x0000089A
	adds r0, r6, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r5, #0x01]
	movs r0, #0x01
	bl MusicPlayerStopBgm
	bl MusicPlayerDisableAudio
	adds r0, r4, #0x0
	pop {r4, r5, r6}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_081252B0: .4byte 0x0300034C
_081252B4: .4byte 0x00000898
_081252B8: .4byte 0x0000089A
	thumb_func_start sub_81252BC
sub_81252BC:
	push {r4, r5, r6, r7, lr}
	adds r6, r0, #0x0
	adds r4, r1, #0x0
	movs r5, #0x00
	movs r0, #0x00
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _081252D4
	movs r5, #0x01
_081252D4:
	ldr r7, _08125318 @ =0x0300034C
	ldr r1, _0812531C @ =0x00000898
	adds r0, r7, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r6, #0x00]
	lsls r0, r4, #0x18
	lsrs r4, r0, #0x18
	movs r0, #0x00
	movs r1, #0x00
	adds r2, r4, #0x0
	bl MusicPlayerSetBgmVolume
	movs r0, #0x01
	bl MusicPlayerBgmPlaying
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _081252FE
	movs r0, #0x02
	orrs r5, r0
_081252FE:
	ldr r1, _08125320 @ =0x0000089A
	adds r0, r7, r1
	ldrh r0, [r0, #0x00]
	strb r0, [r6, #0x01]
	movs r0, #0x01
	movs r1, #0x00
	adds r2, r4, #0x0
	bl MusicPlayerSetBgmVolume
	adds r0, r5, #0x0
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08125318: .4byte 0x0300034C
_0812531C: .4byte 0x00000898
_08125320: .4byte 0x0000089A
	thumb_func_start sub_8125324
sub_8125324:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r5, r1, #0x10
	movs r4, #0x00
	movs r2, #0x00
	cmp r4, r5
	bge _08125384
	movs r0, #0x03
	ands r0, r5
	cmp r5, #0x00
	ble _08125354
	cmp r0, #0x00
	beq _08125360
	cmp r0, #0x01
	ble _08125354
	cmp r0, #0x02
	ble _0812534C
	ldrb r4, [r3, #0x00]
	movs r2, #0x01
_0812534C:
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	adds r4, r4, r0
	adds r2, #0x01
_08125354:
	adds r0, r3, r2
	ldrb r0, [r0, #0x00]
	adds r4, r4, r0
	adds r2, #0x01
	cmp r2, r5
	bge _08125384
_08125360:
	adds r0, r3, r2
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x1
	adds r0, r3, r0
	adds r1, r4, r1
	ldrb r0, [r0, #0x00]
	adds r4, r1, r0
	adds r0, r2, #0x2
	adds r0, r3, r0
	ldrb r1, [r0, #0x00]
	adds r0, r2, #0x3
	adds r0, r3, r0
	adds r1, r4, r1
	ldrb r0, [r0, #0x00]
	adds r4, r1, r0
	adds r2, #0x04
	cmp r2, r5
	blt _08125360
_08125384:
	adds r0, r4, #0x0
	pop {r4, r5}
	pop {r1}
	bx r1

