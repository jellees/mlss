	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_813251C
sub_813251C:
	ldr r1, _08132524 @ =0x08132529
	str r1, [r0, #0x4C]
	movs r0, #0x01
	bx lr
_08132524: .4byte sub_8132528
	thumb_func_start sub_8132528
sub_8132528:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r2, [r4, #0x2C]
	ldr r0, [r2, #0x38]
	cmp r0, #0x00
	bge _08132538
	adds r0, #0xFF
_08132538:
	asrs r0, r0, #0x08
	adds r1, r0, #0x0
	adds r1, #0x28
	ldr r2, [r2, #0x3C]
	cmp r2, #0x00
	bge _08132546
	adds r2, #0xFF
_08132546:
	asrs r2, r2, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	movs r3, #0x00
	bl sub_808843C
	movs r1, #0xA0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	ldr r0, _0813256C @ =0x08132571
	str r0, [r4, #0x4C]
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0813256C: .4byte sub_8132570
	thumb_func_start sub_8132570
sub_8132570:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _0813258A
	adds r0, r4, #0x0
	movs r1, #0x0A
	bl sub_80883A0
	ldr r0, _08132590 @ =0x08132595
	str r0, [r4, #0x4C]
_0813258A:
	pop {r4}
	pop {r0}
	bx r0
_08132590: .4byte sub_8132594
	thumb_func_start sub_8132594
sub_8132594:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_80883F0
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _081325DC
	ldr r2, [r4, #0x2C]
	ldr r1, [r2, #0x38]
	cmp r1, #0x00
	bge _081325AE
	adds r1, #0xFF
_081325AE:
	asrs r1, r1, #0x08
	ldr r2, [r2, #0x3C]
	cmp r2, #0x00
	bge _081325B8
	adds r2, #0xFF
_081325B8:
	asrs r2, r2, #0x08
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
	bl sub_807F4FC
	ldr r0, _081325E4 @ =0x081325E9
	str r0, [r4, #0x4C]
_081325DC:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_081325E4: .4byte sub_81325E8
	thumb_func_start sub_81325E8
sub_81325E8:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	cmp r0, #0x00
	bne _08132644
	ldr r3, [r4, #0x28]
	adds r0, r3, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08132606
	adds r0, #0xFF
_08132606:
	asrs r1, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xDC
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08132614
	adds r0, #0xFF
_08132614:
	asrs r2, r0, #0x08
	adds r0, r3, #0x0
	adds r0, #0xE0
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bge _08132622
	adds r0, #0xFF
_08132622:
	asrs r3, r0, #0x08
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x000]
	adds r0, r4, #0x0
	bl sub_808843C
	movs r1, #0xE0
	lsls r1, r1, #0x02
	adds r0, r4, #0x0
	bl sub_80880C4
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r0, _0813264C @ =0x08132651
	str r0, [r4, #0x4C]
_08132644:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_0813264C: .4byte sub_8132650
	thumb_func_start sub_8132650
sub_8132650:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	bl sub_8087CE4
	lsls r0, r0, #0x18
	lsrs r5, r0, #0x18
	cmp r5, #0x00
	bne _08132670
	movs r2, #0x01
	negs r2, r2
	adds r0, r4, #0x0
	adds r1, r2, #0x0
	movs r3, #0x00
	bl sub_8082E1C
	str r5, [r4, #0x4C]
_08132670:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8132678
sub_8132678:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _0813268C
	b _081327FA
_0813268C:
	adds r0, r6, #0x0
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x85
	bl MusicPlayerPlaySfx
	ldr r1, [r6, #0x38]
	cmp r1, #0x00
	bge _081326AA
	adds r1, #0xFF
_081326AA:
	asrs r1, r1, #0x08
	ldr r0, [r6, #0x3C]
	cmp r0, #0x00
	bge _081326B4
	adds r0, #0xFF
_081326B4:
	asrs r0, r0, #0x08
	adds r2, r0, #0x2
	ldr r3, [r6, #0x40]
	cmp r3, #0x00
	bge _081326C0
	adds r3, #0xFF
_081326C0:
	asrs r3, r3, #0x08
	str r6, [sp, #0x000]
	ldr r0, _08132804 @ =0x00002177
	bl sub_80DF024
	ldr r1, [r6, #0x28]
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _081326D4
	adds r0, #0xFF
_081326D4:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x11
	ldr r0, [r6, #0x3C]
	cmp r0, #0x00
	bge _081326E2
	adds r0, #0xFF
_081326E2:
	asrs r0, r0, #0x08
	adds r3, r0, #0x5
	ldr r0, [r6, #0x40]
	cmp r0, #0x00
	bge _081326EE
	adds r0, #0xFF
_081326EE:
	asrs r0, r0, #0x08
	adds r0, #0x17
	str r0, [sp, #0x000]
	ldr r0, [r6, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r4, #0x01
	str r4, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _08132808 @ =0x00004103
	bl sub_807BF34
	adds r5, r0, #0x0
	str r5, [r6, #0x30]
	adds r2, r5, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x77
	adds r0, r0, r6
	mov r12, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	adds r3, r5, #0x0
	adds r3, #0x77
	adds r2, r4, #0x0
	ands r2, r0
	lsls r2, r2, #0x06
	ldrb r0, [r3, #0x00]
	movs r1, #0x41
	negs r1, r1
	ands r1, r0
	orrs r1, r2
	strb r1, [r3, #0x00]
	mov r2, r12
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1F
	ands r4, r0
	lsls r4, r4, #0x05
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	orrs r1, r4
	strb r1, [r3, #0x00]
	ldr r0, _0813280C @ =0x08087541
	str r0, [r5, #0x68]
	ldr r0, [r6, #0x6C]
	str r0, [r5, #0x6C]
	ldr r1, [r6, #0x2C]
	str r1, [r5, #0x2C]
	adds r1, #0x76
	ldrb r2, [r1, #0x00]
	movs r0, #0x7F
	ands r0, r2
	strb r0, [r1, #0x00]
	adds r0, r5, #0x0
	bl sub_807F4FC
	movs r0, #0x00
	str r0, [r5, #0x5C]
	str r0, [r5, #0x60]
	str r0, [r5, #0x64]
	adds r1, r5, #0x0
	adds r1, #0x74
	movs r0, #0x03
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _0813278A
	adds r0, #0xFF
_0813278A:
	asrs r0, r0, #0x08
	adds r1, r5, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x3C]
	cmp r0, #0x00
	bge _0813279A
	adds r0, #0xFF
_0813279A:
	asrs r0, r0, #0x08
	movs r7, #0xB0
	adds r7, r7, r5
	mov r12, r7
	strh r0, [r7, #0x00]
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _081327AC
	adds r0, #0xFF
_081327AC:
	asrs r0, r0, #0x08
	adds r4, r5, #0x0
	adds r4, #0xB2
	strh r0, [r4, #0x00]
	adds r3, r5, #0x0
	adds r3, #0x84
	ldr r0, [r6, #0x2C]
	ldr r2, [r0, #0x28]
	adds r0, r2, #0x0
	adds r0, #0xD8
	movs r7, #0x00
	ldsh r1, [r1, r7]
	subs r1, #0x04
	lsls r1, r1, #0x08
	ldr r0, [r0, #0x00]
	subs r0, r0, r1
	str r0, [r3, #0x00]
	adds r3, #0x04
	adds r2, #0xDC
	mov r0, r12
	movs r7, #0x00
	ldsh r1, [r0, r7]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x00]
	subs r0, r0, r1
	str r0, [r3, #0x00]
	adds r2, r5, #0x0
	adds r2, #0x8C
	movs r0, #0x00
	ldsh r1, [r4, r0]
	lsls r1, r1, #0x08
	movs r0, #0xC0
	lsls r0, r0, #0x03
	subs r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, _08132810 @ =0x081329AD
	str r0, [r5, #0x4C]
	ldr r0, _08132814 @ =0x08132DA1
	str r0, [r6, #0x4C]
_081327FA:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132804: .4byte 0x00002177
_08132808: .4byte 0x00004103
_0813280C: .4byte sub_8087540
_08132810: .4byte sub_81329AC
_08132814: .4byte sub_8132DA0
	thumb_func_start sub_8132818
sub_8132818:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _0813282C
	b _0813298E
_0813282C:
	adds r0, r6, #0x0
	movs r1, #0x0B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x62
	bl MusicPlayerPlaySfx
	ldr r1, [r6, #0x38]
	cmp r1, #0x00
	bge _0813284A
	adds r1, #0xFF
_0813284A:
	asrs r1, r1, #0x08
	ldr r0, [r6, #0x3C]
	cmp r0, #0x00
	bge _08132854
	adds r0, #0xFF
_08132854:
	asrs r0, r0, #0x08
	adds r2, r0, #0x2
	ldr r3, [r6, #0x40]
	cmp r3, #0x00
	bge _08132860
	adds r3, #0xFF
_08132860:
	asrs r3, r3, #0x08
	str r6, [sp, #0x000]
	ldr r0, _08132998 @ =0x0000217F
	bl sub_80DF024
	ldr r1, [r6, #0x28]
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _08132874
	adds r0, #0xFF
_08132874:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x18
	ldr r0, [r6, #0x3C]
	cmp r0, #0x00
	bge _08132882
	adds r0, #0xFF
_08132882:
	asrs r0, r0, #0x08
	adds r3, r0, #0x5
	ldr r0, [r6, #0x40]
	cmp r0, #0x00
	bge _0813288E
	adds r0, #0xFF
_0813288E:
	asrs r0, r0, #0x08
	adds r0, #0x1D
	str r0, [sp, #0x000]
	ldr r0, [r6, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r4, #0x01
	str r4, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _0813299C @ =0x00004104
	bl sub_807BF34
	adds r5, r0, #0x0
	str r5, [r6, #0x30]
	adds r2, r5, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x77
	adds r0, r0, r6
	mov r12, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	adds r3, r5, #0x0
	adds r3, #0x77
	adds r2, r4, #0x0
	ands r2, r0
	lsls r2, r2, #0x06
	ldrb r0, [r3, #0x00]
	movs r1, #0x41
	negs r1, r1
	ands r1, r0
	orrs r1, r2
	strb r1, [r3, #0x00]
	mov r2, r12
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1F
	ands r4, r0
	lsls r4, r4, #0x05
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	orrs r1, r4
	strb r1, [r3, #0x00]
	ldr r0, _081329A0 @ =0x08087541
	str r0, [r5, #0x68]
	ldr r0, [r6, #0x6C]
	str r0, [r5, #0x6C]
	ldr r0, [r6, #0x2C]
	str r0, [r5, #0x2C]
	adds r0, r5, #0x0
	bl sub_807F4FC
	movs r0, #0x00
	str r0, [r5, #0x5C]
	str r0, [r5, #0x60]
	str r0, [r5, #0x64]
	adds r1, r5, #0x0
	adds r1, #0x74
	movs r0, #0x03
	strb r0, [r1, #0x00]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _08132920
	adds r0, #0xFF
_08132920:
	asrs r0, r0, #0x08
	adds r1, r5, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	ldr r0, [r5, #0x3C]
	cmp r0, #0x00
	bge _08132930
	adds r0, #0xFF
_08132930:
	asrs r0, r0, #0x08
	movs r7, #0xB0
	adds r7, r7, r5
	mov r12, r7
	strh r0, [r7, #0x00]
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _08132942
	adds r0, #0xFF
_08132942:
	asrs r0, r0, #0x08
	adds r4, r5, #0x0
	adds r4, #0xB2
	strh r0, [r4, #0x00]
	adds r3, r5, #0x0
	adds r3, #0x84
	ldr r0, [r6, #0x2C]
	ldr r2, [r0, #0x28]
	adds r0, r2, #0x0
	adds r0, #0xD8
	movs r7, #0x00
	ldsh r1, [r1, r7]
	lsls r1, r1, #0x08
	ldr r0, [r0, #0x00]
	subs r0, r0, r1
	str r0, [r3, #0x00]
	adds r3, #0x04
	adds r2, #0xDC
	mov r0, r12
	movs r7, #0x00
	ldsh r1, [r0, r7]
	lsls r1, r1, #0x08
	ldr r0, [r2, #0x00]
	subs r0, r0, r1
	str r0, [r3, #0x00]
	adds r2, r5, #0x0
	adds r2, #0x8C
	movs r0, #0x00
	ldsh r1, [r4, r0]
	lsls r1, r1, #0x08
	movs r0, #0xC0
	lsls r0, r0, #0x03
	subs r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, _081329A4 @ =0x08132AA5
	str r0, [r5, #0x4C]
	ldr r0, _081329A8 @ =0x08132D79
	str r0, [r6, #0x4C]
_0813298E:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132998: .4byte 0x0000217F
_0813299C: .4byte 0x00004104
_081329A0: .4byte sub_8087540
_081329A4: .4byte sub_8132AA4
_081329A8: .4byte sub_8132D78
	thumb_func_start sub_81329AC
sub_81329AC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r5, r0, #0x0
	ldr r1, [r5, #0x08]
	movs r2, #0x90
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	ldrh r3, [r1, #0x0C]
	adds r0, r0, r3
	strh r0, [r1, #0x0C]
	ldr r4, [r5, #0x10]
	ldr r0, _08132A98 @ =0xFFFFFC00
	adds r4, r4, r0
	str r4, [r5, #0x10]
	adds r7, r5, #0x0
	adds r7, #0xAE
	movs r1, #0x00
	ldsh r0, [r7, r1]
	lsls r0, r0, #0x08
	subs r0, r4, r0
	movs r2, #0x88
	adds r2, r2, r5
	mov r9, r2
	ldr r1, [r2, #0x00]
	muls r0, r1
	adds r6, r5, #0x0
	adds r6, #0x84
	ldr r1, [r6, #0x00]
	bl __divsi3
	movs r3, #0xB0
	adds r3, r3, r5
	mov r10, r3
	movs r2, #0x00
	ldsh r1, [r3, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x14]
	movs r3, #0x00
	ldsh r0, [r7, r3]
	lsls r0, r0, #0x08
	subs r0, r4, r0
	adds r1, r5, #0x0
	adds r1, #0x8C
	ldr r1, [r1, #0x00]
	muls r0, r1
	ldr r1, [r6, #0x00]
	bl __divsi3
	movs r1, #0xB2
	adds r1, r1, r5
	mov r8, r1
	movs r2, #0x00
	ldsh r1, [r1, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x18]
	movs r3, #0x00
	ldsh r0, [r7, r3]
	lsls r0, r0, #0x08
	ldr r1, [r6, #0x00]
	adds r0, r0, r1
	cmp r4, r0
	bge _08132A86
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xAD
	bl MusicPlayerPlaySfx
	ldr r4, _08132A9C @ =0xFFFF3800
	mov r0, r9
	ldr r1, [r0, #0x00]
	lsls r0, r1, #0x01
	adds r0, r0, r1
	lsls r0, r0, #0x03
	adds r0, r0, r1
	lsls r0, r0, #0x0B
	negs r0, r0
	ldr r1, [r6, #0x00]
	bl __divsi3
	str r0, [sp, #0x000]
	movs r1, #0x00
	str r1, [sp, #0x004]
	movs r0, #0xC0
	lsls r0, r0, #0x06
	str r0, [sp, #0x008]
	movs r0, #0x80
	lsls r0, r0, #0x03
	str r0, [sp, #0x00C]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x010]
	str r1, [sp, #0x014]
	adds r0, r7, #0x0
	mov r1, r10
	mov r2, r8
	adds r3, r4, #0x0
	bl sub_808552C
	adds r1, r5, #0x0
	adds r1, #0x94
	str r0, [r1, #0x00]
	ldr r0, _08132AA0 @ =0x08132CE9
	str r0, [r5, #0x4C]
_08132A86:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132A98: .4byte 0xFFFFFC00
_08132A9C: .4byte 0xFFFF3800
_08132AA0: .4byte sub_8132CE8
	thumb_func_start sub_8132AA4
sub_8132AA4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x018
	adds r5, r0, #0x0
	ldr r1, [r5, #0x08]
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	ldrh r3, [r1, #0x0C]
	adds r0, r0, r3
	strh r0, [r1, #0x0C]
	ldr r4, [r5, #0x10]
	ldr r0, _08132B7C @ =0xFFFFFD80
	adds r4, r4, r0
	str r4, [r5, #0x10]
	adds r7, r5, #0x0
	adds r7, #0xAE
	movs r1, #0x00
	ldsh r0, [r7, r1]
	lsls r0, r0, #0x08
	subs r0, r4, r0
	movs r2, #0x88
	adds r2, r2, r5
	mov r9, r2
	ldr r1, [r2, #0x00]
	muls r0, r1
	adds r6, r5, #0x0
	adds r6, #0x84
	ldr r1, [r6, #0x00]
	bl __divsi3
	movs r3, #0xB0
	adds r3, r3, r5
	mov r10, r3
	movs r2, #0x00
	ldsh r1, [r3, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x14]
	movs r3, #0x00
	ldsh r0, [r7, r3]
	lsls r0, r0, #0x08
	subs r4, r4, r0
	adds r0, r5, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	muls r0, r4
	ldr r1, [r6, #0x00]
	bl __divsi3
	movs r1, #0xB2
	adds r1, r1, r5
	mov r8, r1
	movs r2, #0x00
	ldsh r1, [r1, r2]
	lsls r1, r1, #0x08
	adds r0, r0, r1
	str r0, [r5, #0x18]
	ldr r1, _08132B80 @ =0x000005FF
	cmp r0, r1
	bgt _08132B6A
	ldr r4, _08132B84 @ =0xFFFF6000
	mov r3, r9
	ldr r1, [r3, #0x00]
	lsls r0, r1, #0x02
	adds r0, r0, r1
	lsls r0, r0, #0x0D
	negs r0, r0
	ldr r1, [r6, #0x00]
	bl __divsi3
	str r0, [sp, #0x000]
	movs r0, #0x00
	str r0, [sp, #0x004]
	movs r0, #0xE0
	lsls r0, r0, #0x06
	str r0, [sp, #0x008]
	movs r0, #0xA0
	lsls r0, r0, #0x02
	str r0, [sp, #0x00C]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x010]
	movs r1, #0x00
	str r1, [sp, #0x014]
	adds r0, r7, #0x0
	mov r1, r10
	mov r2, r8
	adds r3, r4, #0x0
	bl sub_808552C
	adds r1, r5, #0x0
	adds r1, #0x94
	str r0, [r1, #0x00]
	ldr r0, _08132B88 @ =0x08132B8D
	str r0, [r5, #0x4C]
_08132B6A:
	add sp, #0x018
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132B7C: .4byte 0xFFFFFD80
_08132B80: .4byte 0x000005FF
_08132B84: .4byte 0xFFFF6000
_08132B88: .4byte sub_8132B8C
	thumb_func_start sub_8132B8C
sub_8132B8C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	add sp, #-0x018
	adds r4, r0, #0x0
	ldr r1, [r4, #0x08]
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	ldrh r2, [r1, #0x0C]
	adds r0, r0, r2
	strh r0, [r1, #0x0C]
	adds r5, r4, #0x0
	adds r5, #0xB2
	movs r0, #0x94
	adds r0, r0, r4
	mov r8, r0
	ldr r1, [r0, #0x00]
	ldrh r0, [r5, #0x00]
	adds r0, r0, r1
	strh r0, [r5, #0x00]
	adds r7, r4, #0x0
	adds r7, #0xAE
	movs r1, #0x00
	ldsh r0, [r7, r1]
	ldr r2, [r4, #0x10]
	adds r2, r2, r0
	str r2, [r4, #0x10]
	adds r6, r4, #0x0
	adds r6, #0xB0
	movs r0, #0x00
	ldsh r1, [r6, r0]
	ldr r0, [r4, #0x14]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	movs r0, #0x00
	ldsh r1, [r5, r0]
	ldr r0, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	ldr r0, _08132C48 @ =0xFFFFF000
	cmp r2, r0
	bge _08132C3C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x62
	bl MusicPlayerPlaySfx
	movs r0, #0x80
	lsls r0, r0, #0x09
	str r0, [r4, #0x10]
	ldr r1, [r4, #0x28]
	ldr r0, [r1, #0x44]
	str r0, [r4, #0x14]
	ldr r0, [r1, #0x48]
	str r0, [r4, #0x18]
	ldr r3, [r1, #0x40]
	ldr r1, _08132C4C @ =0xFFFF1700
	adds r3, r3, r1
	movs r0, #0xA0
	lsls r0, r0, #0x03
	str r0, [sp, #0x000]
	movs r0, #0x8C
	lsls r0, r0, #0x06
	str r0, [sp, #0x004]
	movs r0, #0x80
	lsls r0, r0, #0x07
	str r0, [sp, #0x008]
	movs r0, #0xA0
	lsls r0, r0, #0x02
	str r0, [sp, #0x00C]
	movs r0, #0x80
	lsls r0, r0, #0x01
	str r0, [sp, #0x010]
	movs r0, #0x00
	str r0, [sp, #0x014]
	adds r0, r7, #0x0
	adds r1, r6, #0x0
	adds r2, r5, #0x0
	bl sub_808552C
	mov r2, r8
	str r0, [r2, #0x00]
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r0, _08132C50 @ =0x08132C55
	str r0, [r4, #0x4C]
_08132C3C:
	add sp, #0x018
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_08132C48: .4byte 0xFFFFF000
_08132C4C: .4byte 0xFFFF1700
_08132C50: .4byte sub_8132C54
	thumb_func_start sub_8132C54
sub_8132C54:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	ldr r1, [r4, #0x08]
	movs r2, #0x80
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	ldrh r5, [r1, #0x0C]
	adds r0, r0, r5
	strh r0, [r1, #0x0C]
	adds r3, r4, #0x0
	adds r3, #0xB2
	adds r0, r4, #0x0
	adds r0, #0x94
	ldr r1, [r0, #0x00]
	ldrh r0, [r3, #0x00]
	adds r0, r0, r1
	strh r0, [r3, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xAE
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ldr r2, [r4, #0x10]
	adds r2, r2, r0
	str r2, [r4, #0x10]
	adds r0, r4, #0x0
	adds r0, #0xB0
	movs r5, #0x00
	ldsh r1, [r0, r5]
	ldr r0, [r4, #0x14]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	movs r0, #0x00
	ldsh r1, [r3, r0]
	ldr r0, [r4, #0x18]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	ldr r0, [r4, #0x28]
	ldr r0, [r0, #0x40]
	movs r1, #0xB8
	lsls r1, r1, #0x05
	adds r0, r0, r1
	cmp r2, r0
	bgt _08132CDC
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xAE
	bl MusicPlayerPlaySfx
	ldr r0, [r4, #0x28]
	adds r0, #0x08
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, [r4, #0x28]
	ldr r2, [r0, #0x10]
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	strb r0, [r2, #0x11]
	ldr r1, [r4, #0x28]
	ldr r0, _08132CE4 @ =0x08132D4D
	str r0, [r1, #0x54]
	adds r0, r4, #0x0
	bl sub_807C298
_08132CDC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132CE4: .4byte sub_8132D4C
	thumb_func_start sub_8132CE8
sub_8132CE8:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r1, [r3, #0x08]
	movs r2, #0x90
	lsls r2, r2, #0x05
	adds r0, r2, #0x0
	ldrh r4, [r1, #0x0C]
	adds r0, r0, r4
	strh r0, [r1, #0x0C]
	movs r0, #0xB2
	adds r0, r0, r3
	mov r12, r0
	adds r0, r3, #0x0
	adds r0, #0x94
	ldr r1, [r0, #0x00]
	mov r2, r12
	ldrh r0, [r2, #0x00]
	adds r0, r0, r1
	strh r0, [r2, #0x00]
	adds r0, r3, #0x0
	adds r0, #0xAE
	movs r4, #0x00
	ldsh r0, [r0, r4]
	ldr r2, [r3, #0x10]
	adds r2, r2, r0
	str r2, [r3, #0x10]
	adds r0, r3, #0x0
	adds r0, #0xB0
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r3, #0x14]
	adds r0, r0, r1
	str r0, [r3, #0x14]
	mov r0, r12
	movs r4, #0x00
	ldsh r1, [r0, r4]
	ldr r0, [r3, #0x18]
	adds r0, r0, r1
	str r0, [r3, #0x18]
	ldr r0, _08132D48 @ =0xFFFFF000
	cmp r2, r0
	bge _08132D42
	adds r0, r3, #0x0
	bl sub_807C298
_08132D42:
	pop {r4}
	pop {r0}
	bx r0
_08132D48: .4byte 0xFFFFF000
	thumb_func_start sub_8132D4C
sub_8132D4C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132D6C
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08132D74 @ =0x0808750D
	str r0, [r4, #0x4C]
_08132D6C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132D74: .4byte sub_808750C
	thumb_func_start sub_8132D78
sub_8132D78:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132D98
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x00
	str r0, [r4, #0x4C]
_08132D98:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8132DA0
sub_8132DA0:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132DC0
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08132DC8 @ =0x0808750D
	str r0, [r4, #0x4C]
_08132DC0:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132DC8: .4byte sub_808750C
	.byte 0x01, 0x49, 0xC1, 0x64, 0x01, 0x20, 0x70, 0x47, 0xE5, 0x2D, 0x13, 0x08, 0x01, 0x49, 0xC1, 0x64
	.byte 0x01, 0x20, 0x70, 0x47, 0x0D, 0x2E, 0x13, 0x08
	thumb_func_start sub_8132DE4
sub_8132DE4:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	cmp r0, #0x00
	bne _08132E00
	adds r0, r4, #0x0
	movs r1, #0x08
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08132E08 @ =0x08132E35
	str r0, [r4, #0x4C]
_08132E00:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132E08: .4byte sub_8132E34
	thumb_func_start sub_8132E0C
sub_8132E0C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	cmp r0, #0x00
	bne _08132E28
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08132E30 @ =0x08132E69
	str r0, [r4, #0x4C]
_08132E28:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132E30: .4byte sub_8132E68
	thumb_func_start sub_8132E34
sub_8132E34:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132E5C
	adds r0, r4, #0x0
	movs r1, #0x09
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0xAC
	movs r1, #0x3C
	strh r1, [r0, #0x00]
	ldr r0, _08132E64 @ =0x08132EA9
	str r0, [r4, #0x4C]
_08132E5C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132E64: .4byte sub_8132EA8
	thumb_func_start sub_8132E68
sub_8132E68:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132E9C
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r1, [r0, #0x00]
	adds r0, #0x10
	strh r1, [r0, #0x00]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xA0
	bl MusicPlayerPlaySfx
	ldr r0, _08132EA4 @ =0x08132EE1
	str r0, [r4, #0x4C]
_08132E9C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132EA4: .4byte sub_8132EE0
	thumb_func_start sub_8132EA8
sub_8132EA8:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _08132ED6
	adds r0, r4, #0x0
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x9F
	bl MusicPlayerPlaySfx
	ldr r0, _08132EDC @ =0x08132819
	str r0, [r4, #0x4C]
_08132ED6:
	pop {r4}
	pop {r0}
	bx r0
_08132EDC: .4byte sub_8132818
	thumb_func_start sub_8132EE0
sub_8132EE0:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _08132F04
	adds r0, r4, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08132F0C @ =0x08132679
	str r0, [r4, #0x4C]
_08132F04:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08132F0C: .4byte sub_8132678
	thumb_func_start sub_8132F10
sub_8132F10:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08132F92
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	ble _08132F4E
	ldr r1, [r4, #0x08]
	adds r1, #0x20
	ldrb r0, [r1, #0x00]
	adds r0, #0x01
	strb r0, [r1, #0x00]
	ldr r0, [r4, #0x08]
	adds r1, r0, #0x0
	adds r1, #0x20
	movs r0, #0x00
	ldsb r0, [r1, r0]
	cmp r0, #0x20
	ble _08132F92
	movs r0, #0x20
	strb r0, [r1, #0x00]
	b _08132F92
_08132F4E:
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, _08132F74 @ =0x00000117
	bl MusicPlayerStopSfx
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08132F78
	adds r0, r4, #0x0
	movs r1, #0x05
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _08132F84
_08132F74: .4byte 0x00000117
_08132F78:
	adds r0, r4, #0x0
	movs r1, #0x08
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08132F84:
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8C
	bl MusicPlayerPlaySfx
	ldr r0, _08132F98 @ =0x08132F9D
	str r0, [r4, #0x4C]
_08132F92:
	pop {r4}
	pop {r0}
	bx r0
_08132F98: .4byte sub_8132F9C
	thumb_func_start sub_8132F9C
sub_8132F9C:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	ldr r0, [r6, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08132FB0
	b _081330DE
_08132FB0:
	adds r0, r6, #0x0
	adds r0, #0x9C
	ldr r1, [r0, #0x00]
	adds r7, r0, #0x0
	cmp r1, #0x00
	bne _08132FCA
	adds r0, r6, #0x0
	movs r1, #0x06
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _08132FD6
_08132FCA:
	adds r0, r6, #0x0
	movs r1, #0x09
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08132FD6:
	ldr r1, [r6, #0x28]
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _08132FE0
	adds r0, #0xFF
_08132FE0:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x20
	ldr r0, [r6, #0x3C]
	cmp r0, #0x00
	bge _08132FEE
	adds r0, #0xFF
_08132FEE:
	asrs r0, r0, #0x08
	adds r3, r0, #0x5
	ldr r0, [r6, #0x40]
	cmp r0, #0x00
	bge _08132FFA
	adds r0, #0xFF
_08132FFA:
	asrs r0, r0, #0x08
	adds r0, #0x14
	str r0, [sp, #0x000]
	ldr r0, [r6, #0x08]
	ldrb r0, [r0, #0x11]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	str r0, [sp, #0x004]
	movs r4, #0x01
	str r4, [sp, #0x008]
	adds r0, r1, #0x0
	ldr r1, _081330E8 @ =0x00004135
	bl sub_807BF34
	adds r5, r0, #0x0
	str r5, [r6, #0x30]
	adds r2, r5, #0x0
	adds r2, #0x78
	ldrb r1, [r2, #0x00]
	movs r0, #0x1F
	ands r0, r1
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	movs r0, #0x77
	adds r0, r0, r6
	mov r12, r0
	ldrb r0, [r0, #0x00]
	lsls r0, r0, #0x19
	lsrs r0, r0, #0x1F
	adds r3, r5, #0x0
	adds r3, #0x77
	adds r2, r4, #0x0
	ands r2, r0
	lsls r2, r2, #0x06
	ldrb r0, [r3, #0x00]
	movs r1, #0x41
	negs r1, r1
	ands r1, r0
	orrs r1, r2
	strb r1, [r3, #0x00]
	mov r2, r12
	ldrb r0, [r2, #0x00]
	lsls r0, r0, #0x1A
	lsrs r0, r0, #0x1F
	ands r4, r0
	lsls r4, r4, #0x05
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	orrs r1, r4
	strb r1, [r3, #0x00]
	ldr r0, _081330EC @ =0x08087541
	str r0, [r5, #0x68]
	ldr r0, [r6, #0x6C]
	str r0, [r5, #0x6C]
	ldr r0, [r6, #0x2C]
	str r0, [r5, #0x2C]
	adds r0, r5, #0x0
	bl sub_807F4FC
	ldr r0, _081330F0 @ =0x081331AD
	str r0, [r5, #0x5C]
	str r0, [r5, #0x60]
	adds r0, r6, #0x0
	adds r0, #0x74
	ldrb r1, [r0, #0x00]
	adds r0, r5, #0x0
	adds r0, #0x74
	movs r2, #0x00
	strb r1, [r0, #0x00]
	adds r0, #0x38
	strh r2, [r0, #0x00]
	adds r1, r5, #0x0
	adds r1, #0x9C
	ldr r0, [r7, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	adds r0, r6, #0x0
	adds r0, #0xA0
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r6, #0x38]
	ldr r2, _081330F4 @ =0xFFFFE000
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r6, #0x3C]
	movs r2, #0xA0
	lsls r2, r2, #0x03
	adds r0, r0, r2
	str r0, [r1, #0x00]
	adds r2, r5, #0x0
	adds r2, #0x84
	ldr r0, [r6, #0x2C]
	ldr r1, [r0, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	adds r2, #0x04
	adds r1, #0xDC
	ldr r0, [r1, #0x00]
	str r0, [r2, #0x00]
	ldr r0, _081330F8 @ =0x08133101
	str r0, [r5, #0x4C]
	adds r1, r5, #0x0
	adds r1, #0xAE
	movs r0, #0xA0
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	ldr r0, _081330FC @ =0x081332E9
	str r0, [r6, #0x4C]
_081330DE:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081330E8: .4byte 0x00004135
_081330EC: .4byte sub_8087540
_081330F0: .4byte sub_81331AC
_081330F4: .4byte 0xFFFFE000
_081330F8: .4byte sub_8133100
_081330FC: .4byte sub_81332E8
	thumb_func_start sub_8133100
sub_8133100:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r6, r0, #0x0
	adds r3, r6, #0x0
	adds r3, #0xA4
	adds r0, #0x84
	ldr r1, [r3, #0x00]
	ldr r0, [r0, #0x00]
	subs r1, r1, r0
	adds r5, r6, #0x0
	adds r5, #0xA8
	adds r0, r6, #0x0
	adds r0, #0x88
	ldr r2, [r5, #0x00]
	ldr r0, [r0, #0x00]
	subs r2, r2, r0
	adds r4, r6, #0x0
	adds r4, #0xAE
	movs r7, #0x00
	ldsh r0, [r4, r7]
	ldr r4, [r6, #0x10]
	subs r4, r4, r0
	str r4, [r6, #0x10]
	ldr r0, [r3, #0x00]
	subs r0, r4, r0
	muls r0, r2
	bl __divsi3
	ldr r1, [r5, #0x00]
	adds r1, r0, r1
	str r1, [r6, #0x14]
	cmp r4, #0x00
	bge _08133144
	adds r4, #0xFF
_08133144:
	asrs r0, r4, #0x08
	str r0, [sp, #0x000]
	adds r0, r1, #0x0
	cmp r0, #0x00
	bge _08133150
	adds r0, #0xFF
_08133150:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	ldr r0, [r6, #0x18]
	cmp r0, #0x00
	bge _0813315C
	adds r0, #0xFF
_0813315C:
	asrs r0, r0, #0x08
	str r0, [sp, #0x008]
	add r1, sp, #0x004
	add r2, sp, #0x008
	mov r0, sp
	movs r3, #0x00
	bl sub_807FC08
	ldr r1, [sp, #0x000]
	movs r0, #0x20
	negs r0, r0
	cmp r1, r0
	bge _0813319A
	movs r0, #0xF6
	lsls r0, r0, #0x08
	str r0, [r6, #0x10]
	ldr r1, [r6, #0x28]
	ldr r0, [r1, #0x44]
	ldr r2, _081331A4 @ =0xFFFFFA00
	adds r0, r0, r2
	str r0, [r6, #0x14]
	ldr r0, [r1, #0x48]
	movs r7, #0xA8
	lsls r7, r7, #0x06
	adds r0, r0, r7
	str r0, [r6, #0x18]
	adds r0, r6, #0x0
	bl sub_807F47C
	ldr r0, _081331A8 @ =0x0813321D
	str r0, [r6, #0x4C]
_0813319A:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081331A4: .4byte 0xFFFFFA00
_081331A8: .4byte sub_813321C
	thumb_func_start sub_81331AC
sub_81331AC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_80871A8
	adds r2, r0, #0x0
	cmp r2, #0x00
	bne _08133214
	adds r3, r4, #0x0
	adds r3, #0xAE
	movs r1, #0x00
	ldsh r0, [r3, r1]
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	strh r0, [r3, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xB0
	strh r2, [r0, #0x00]
	adds r0, #0x02
	strh r2, [r0, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x01
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133208 @ =0x0000011F
	movs r1, #0x01
	negs r1, r1
	bl MusicPlayerPlaySfx
	ldr r0, [r4, #0x28]
	adds r0, #0x08
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r1, [r4, #0x28]
	ldr r0, _0813320C @ =0x0813326D
	str r0, [r1, #0x54]
	ldr r0, _08133210 @ =0x08133359
	str r0, [r4, #0x4C]
	movs r0, #0x00
	b _08133216
	.byte 0x00, 0x00
_08133208: .4byte 0x0000011F
_0813320C: .4byte sub_813326C
_08133210: .4byte sub_8133358
_08133214:
	adds r0, r2, #0x0
_08133216:
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_813321C
sub_813321C:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r0, #0xAE
	movs r1, #0x00
	ldsh r0, [r0, r1]
	ldr r1, [r4, #0x10]
	subs r1, r1, r0
	str r1, [r4, #0x10]
	ldr r2, [r4, #0x28]
	ldr r0, [r2, #0x40]
	ldr r3, _08133264 @ =0xFFFFF600
	adds r0, r0, r3
	cmp r1, r0
	bgt _0813325C
	adds r0, r2, #0x0
	adds r0, #0x08
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x2E
	bl MusicPlayerPlaySfx
	ldr r1, [r4, #0x28]
	ldr r0, _08133268 @ =0x081332BD
	str r0, [r1, #0x54]
	adds r0, r4, #0x0
	bl sub_807C298
_0813325C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133264: .4byte 0xFFFFF600
_08133268: .4byte sub_81332BC
	thumb_func_start sub_813326C
sub_813326C:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, [r4, #0x08]
	ldrb r1, [r2, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	bne _08133298
	movs r1, #0x2C
	ldsh r0, [r2, r1]
	cmp r0, #0x00
	bge _08133286
	adds r0, #0x0F
_08133286:
	asrs r0, r0, #0x04
	cmp r0, #0x28
	bne _081332B0
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x7E
	bl MusicPlayerPlaySfx
	b _081332B0
_08133298:
	ldr r0, [r4, #0x28]
	ldr r2, _081332B8 @ =0x00000113
	adds r1, r0, r2
	movs r3, #0x00
	movs r0, #0x01
	strb r0, [r1, #0x00]
	ldr r2, [r4, #0x08]
	ldrb r0, [r2, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r2, #0x12]
	str r3, [r4, #0x4C]
_081332B0:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081332B8: .4byte 0x00000113
	thumb_func_start sub_81332BC
sub_81332BC:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _081332DC
	adds r0, r4, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081332E4 @ =0x0808750D
	str r0, [r4, #0x4C]
_081332DC:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081332E4: .4byte sub_808750C
	thumb_func_start sub_81332E8
sub_81332E8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08133308
	adds r0, r4, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133310 @ =0x081333D9
	str r0, [r4, #0x4C]
_08133308:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133310: .4byte sub_81333D8
	.byte 0x10, 0xB5, 0x02, 0x1C, 0x90, 0x6A, 0x08, 0x49, 0x40, 0x18, 0x00, 0x23, 0x03, 0x70, 0xD0, 0x6A
	.byte 0x80, 0x6A, 0xEC, 0x30, 0x00, 0x24, 0x01, 0x5F, 0x01, 0x20, 0x40, 0x42, 0x81, 0x42, 0x05, 0xD1
	.byte 0x10, 0x1C, 0x9C, 0x30, 0x03, 0x60, 0x05, 0xE0, 0x13, 0x01, 0x00, 0x00, 0x11, 0x1C, 0x9C, 0x31
	.byte 0x01, 0x20, 0x08, 0x60, 0x02, 0x48, 0xD0, 0x64, 0x01, 0x20, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47
	.byte 0xFD, 0x33, 0x13, 0x08
	thumb_func_start sub_8133358
sub_8133358:
	push {r4, lr}
	add sp, #-0x00C
	adds r4, r0, #0x0
	adds r0, #0xAE
	movs r2, #0x00
	ldsh r1, [r0, r2]
	ldr r0, [r4, #0x38]
	subs r0, r0, r1
	str r0, [r4, #0x10]
	adds r2, r4, #0x0
	adds r2, #0xB2
	movs r0, #0x00
	ldsh r1, [r2, r0]
	ldr r0, [r4, #0x40]
	subs r0, r0, r1
	str r0, [r4, #0x18]
	ldrh r0, [r2, #0x00]
	adds r0, #0x20
	strh r0, [r2, #0x00]
	ldr r0, [r4, #0x10]
	cmp r0, #0x00
	bge _08133386
	adds r0, #0xFF
_08133386:
	asrs r0, r0, #0x08
	str r0, [sp, #0x000]
	ldr r0, [r4, #0x14]
	cmp r0, #0x00
	bge _08133392
	adds r0, #0xFF
_08133392:
	asrs r0, r0, #0x08
	str r0, [sp, #0x004]
	ldr r0, [r4, #0x18]
	cmp r0, #0x00
	bge _0813339E
	adds r0, #0xFF
_0813339E:
	asrs r0, r0, #0x08
	str r0, [sp, #0x008]
	add r1, sp, #0x004
	add r2, sp, #0x008
	mov r0, sp
	movs r3, #0x00
	bl sub_807FC08
	ldr r1, [sp, #0x004]
	movs r0, #0x88
	lsls r0, r0, #0x01
	cmp r1, r0
	ble _081333C0
	adds r0, r4, #0x0
	bl sub_807C298
	b _081333D0
_081333C0:
	ldr r1, [sp, #0x000]
	movs r0, #0x10
	negs r0, r0
	cmp r1, r0
	bge _081333D0
	adds r0, r4, #0x0
	bl sub_807C298
_081333D0:
	add sp, #0x00C
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_81333D8
sub_81333D8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	bne _081333F2
	adds r0, r4, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081333F8 @ =0x0808750D
	str r0, [r4, #0x4C]
_081333F2:
	pop {r4}
	pop {r0}
	bx r0
_081333F8: .4byte sub_808750C
	thumb_func_start sub_81333FC
sub_81333FC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	cmp r0, #0x00
	bne _08133418
	adds r0, r4, #0x0
	movs r1, #0x02
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133420 @ =0x08133425
	str r0, [r4, #0x4C]
_08133418:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133420: .4byte sub_8133424
	thumb_func_start sub_8133424
sub_8133424:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _0813348A
	adds r1, r4, #0x0
	adds r1, #0x84
	movs r0, #0x88
	lsls r0, r0, #0x08
	str r0, [r1, #0x00]
	adds r1, #0x04
	movs r0, #0xD0
	lsls r0, r0, #0x07
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x40]
	str r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x7C
	movs r2, #0x00
	movs r0, #0xC0
	lsls r0, r0, #0x01
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7A
	strh r2, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8085B38
	adds r0, r4, #0x0
	movs r1, #0x03
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x6C
	bl MusicPlayerPlaySfx
	ldr r0, _08133490 @ =0x08133495
	str r0, [r4, #0x4C]
_0813348A:
	pop {r4}
	pop {r0}
	bx r0
_08133490: .4byte sub_8133494
	thumb_func_start sub_8133494
sub_8133494:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _081334E6
	movs r0, #0x6C
	bl MusicPlayerStopSfx
	adds r0, r4, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _081334BE
	adds r0, r4, #0x0
	movs r1, #0x04
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	b _081334CA
_081334BE:
	adds r0, r4, #0x0
	movs r1, #0x07
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_081334CA:
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x0A
	strh r0, [r1, #0x00]
	ldr r0, [r4, #0x08]
	adds r0, #0x20
	movs r1, #0x10
	strb r1, [r0, #0x00]
	ldr r0, _081334EC @ =0x00000117
	subs r1, #0x11
	bl MusicPlayerPlaySfx
	ldr r0, _081334F0 @ =0x08132F11
	str r0, [r4, #0x4C]
_081334E6:
	pop {r4}
	pop {r0}
	bx r0
_081334EC: .4byte 0x00000117
_081334F0: .4byte sub_8132F10
	thumb_func_start sub_81334F4
sub_81334F4:
	push {r4, r5, r6, r7, lr}
	add sp, #-0x00C
	adds r5, r0, #0x0
	adds r2, r5, #0x0
	adds r2, #0x8C
	ldr r0, [r5, #0x18]
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r5, #0x18]
	adds r1, r5, #0x0
	adds r1, #0x94
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	str r0, [r2, #0x00]
	ldr r0, [r5, #0x18]
	cmp r0, #0x00
	ble _0813351A
	b _08133644
_0813351A:
	ldr r1, [r5, #0x38]
	cmp r1, #0x00
	bge _08133522
	adds r1, #0xFF
_08133522:
	asrs r1, r1, #0x08
	ldr r0, [r5, #0x3C]
	cmp r0, #0x00
	bge _0813352C
	adds r0, #0xFF
_0813352C:
	asrs r0, r0, #0x08
	adds r2, r0, #0x2
	ldr r3, [r5, #0x40]
	cmp r3, #0x00
	bge _08133538
	adds r3, #0xFF
_08133538:
	asrs r3, r3, #0x08
	str r5, [sp, #0x000]
	ldr r0, _0813364C @ =0x0000273D
	bl sub_80DF024
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8B
	bl MusicPlayerPlaySfx
	ldr r1, [r5, #0x28]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _08133556
	adds r0, #0xFF
_08133556:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x14
	ldr r0, [r5, #0x3C]
	cmp r0, #0x00
	bge _08133564
	adds r0, #0xFF
_08133564:
	asrs r0, r0, #0x08
	adds r3, r0, #0x0
	subs r3, #0x08
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _08133572
	adds r0, #0xFF
_08133572:
	asrs r0, r0, #0x08
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	adds r0, r1, #0x0
	movs r1, #0x00
	bl sub_807BF34
	adds r4, r0, #0x0
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x30]
	str r4, [r5, #0x30]
	adds r0, r4, #0x0
	adds r0, #0xA4
	movs r2, #0x00
	str r2, [r0, #0x00]
	ldr r0, [r5, #0x6C]
	str r0, [r4, #0x6C]
	ldr r0, [r5, #0x2C]
	str r0, [r4, #0x2C]
	adds r1, r4, #0x0
	adds r1, #0x84
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xAE
	strh r2, [r0, #0x00]
	adds r7, r5, #0x0
	adds r7, #0xAC
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	movs r6, #0x0F
_081335E6:
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	subs r6, #0x04
	cmp r6, #0x00
	bge _081335E6
	ldr r0, _08133650 @ =0x081338CD
	str r0, [r4, #0x4C]
	adds r0, r5, #0x0
	movs r1, #0x0F
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r0, #0x01
	strh r0, [r7, #0x00]
	ldr r0, _08133654 @ =0x08133AE9
	str r0, [r5, #0x4C]
_08133644:
	add sp, #0x00C
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
_0813364C: .4byte 0x0000273D
_08133650: .4byte sub_81338CC
_08133654: .4byte sub_8133AE8
	thumb_func_start sub_8133658
sub_8133658:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r6, r0, #0x0
	ldr r4, [r6, #0x08]
	ldr r0, [r4, #0x30]
	cmp r0, #0x00
	beq _081336B2
	movs r6, #0x80
	lsls r6, r6, #0x02
	bl sub_80E3C3C
	ldr r5, [r4, #0x30]
	cmp r5, #0x00
	beq _0813375C
_08133674:
	adds r4, r5, #0x0
	adds r4, #0x0C
	cmp r4, #0x00
	beq _081336AA
_0813367C:
	ldr r0, [r4, #0x04]
	cmp r0, #0x00
	bge _08133684
	adds r0, #0xFF
_08133684:
	asrs r0, r0, #0x08
	ldr r1, [r4, #0x08]
	cmp r1, #0x00
	bge _0813368E
	adds r1, #0xFF
_0813368E:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x0C]
	cmp r2, #0x00
	bge _08133698
	adds r2, #0xFF
_08133698:
	asrs r2, r2, #0x08
	str r6, [sp, #0x000]
	movs r3, #0x01
	bl sub_80E38E8
	adds r6, #0x02
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _0813367C
_081336AA:
	ldr r5, [r5, #0x30]
	cmp r5, #0x00
	bne _08133674
	b _0813375C
_081336B2:
	ldr r2, _08133764 @ =0x03001034
	ldr r0, _08133768 @ =0x08198154
	ldr r1, _0813376C @ =0x081980D8
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	ldr r0, _08133770 @ =0x03000FDC
	ldr r0, [r0, #0x00]
	ldr r1, _08133774 @ =0x00003CD0
	adds r0, r0, r1
	ldr r1, _08133778 @ =0x02000460
	movs r2, #0x20
	bl _call_via_r3
	ldr r2, _0813377C @ =0x0300034C
	ldrh r1, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x08
	adds r0, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x00]
	ldr r2, _08133780 @ =0x03000D74
	ldr r0, [r2, #0x00]
	ldrh r1, [r0, #0x28]
	strh r1, [r0, #0x2A]
	ldrh r1, [r0, #0x26]
	strh r1, [r0, #0x28]
	movs r3, #0x00
	ldr r5, _08133784 @ =0x00001FFF
	ldr r0, _08133788 @ =0x0000FFFF
	adds r4, r0, #0x0
_081336F0:
	ldr r0, [r2, #0x00]
	lsls r1, r3, #0x01
	adds r0, #0x0C
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, r5
	bne _08133702
	orrs r0, r4
	strh r0, [r1, #0x00]
_08133702:
	adds r1, r3, #0x1
	ldr r0, [r2, #0x00]
	lsls r1, r1, #0x01
	adds r0, #0x0C
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, r5
	bne _08133716
	orrs r0, r4
	strh r0, [r1, #0x00]
_08133716:
	adds r1, r3, #0x2
	ldr r0, [r2, #0x00]
	lsls r1, r1, #0x01
	adds r0, #0x0C
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, r5
	bne _0813372A
	orrs r0, r4
	strh r0, [r1, #0x00]
_0813372A:
	adds r1, r3, #0x3
	ldr r0, [r2, #0x00]
	lsls r1, r1, #0x01
	adds r0, #0x0C
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, r5
	bne _0813373E
	orrs r0, r4
	strh r0, [r1, #0x00]
_0813373E:
	adds r1, r3, #0x4
	ldr r0, [r2, #0x00]
	lsls r1, r1, #0x01
	adds r0, #0x0C
	adds r1, r0, r1
	ldrh r0, [r1, #0x00]
	cmp r0, r5
	bne _08133752
	orrs r0, r4
	strh r0, [r1, #0x00]
_08133752:
	adds r3, #0x05
	cmp r3, #0x0E
	ble _081336F0
	movs r0, #0x00
	str r0, [r6, #0x04]
_0813375C:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08133764: .4byte 0x03001034
_08133768: .4byte 0x08198154
_0813376C: .4byte 0x081980D8
_08133770: .4byte 0x03000FDC
_08133774: .4byte 0x00003CD0
_08133778: .4byte 0x02000460
_0813377C: .4byte 0x0300034C
_08133780: .4byte 0x03000D74
_08133784: .4byte 0x00001FFF
_08133788: .4byte 0x0000FFFF
	thumb_func_start sub_813378C
sub_813378C:
	push {r4, r5, r6, lr}
	add sp, #-0x00C
	adds r5, r0, #0x0
	adds r2, r5, #0x0
	adds r2, #0xA8
	ldr r0, [r2, #0x00]
	adds r0, #0x01
	str r0, [r2, #0x00]
	adds r1, r5, #0x0
	adds r1, #0xA0
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bge _081337A8
	b _081338C0
_081337A8:
	movs r6, #0x00
	str r6, [r2, #0x00]
	adds r1, r5, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	movs r0, #0x00
	ldsh r1, [r1, r0]
	adds r0, r5, #0x0
	adds r0, #0x9C
	ldr r0, [r0, #0x00]
	cmp r1, r0
	bgt _081338B0
	ldr r1, [r5, #0x28]
	ldr r0, [r5, #0x38]
	cmp r0, #0x00
	bge _081337CE
	adds r0, #0xFF
_081337CE:
	asrs r0, r0, #0x08
	adds r2, r0, #0x0
	subs r2, #0x14
	ldr r0, [r5, #0x3C]
	cmp r0, #0x00
	bge _081337DC
	adds r0, #0xFF
_081337DC:
	asrs r0, r0, #0x08
	adds r3, r0, #0x0
	subs r3, #0x08
	ldr r0, [r5, #0x40]
	cmp r0, #0x00
	bge _081337EA
	adds r0, #0xFF
_081337EA:
	asrs r0, r0, #0x08
	str r0, [sp, #0x000]
	movs r0, #0x01
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	adds r0, r1, #0x0
	movs r1, #0x00
	bl sub_807BF34
	adds r4, r0, #0x0
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x30]
	str r4, [r5, #0x30]
	adds r0, r4, #0x0
	adds r0, #0x9C
	str r6, [r0, #0x00]
	adds r0, #0x04
	str r6, [r0, #0x00]
	adds r0, #0x04
	str r6, [r0, #0x00]
	ldr r0, [r5, #0x6C]
	str r0, [r4, #0x6C]
	ldr r0, [r5, #0x2C]
	str r0, [r4, #0x2C]
	adds r1, r4, #0x0
	adds r1, #0x84
	ldr r0, [r4, #0x10]
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x14]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0xAE
	strh r6, [r0, #0x00]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	movs r5, #0x0F
_08133860:
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3C]
	ldr r2, [r4, #0x40]
	bl sub_807FABC
	ldr r1, [r4, #0x0C]
	str r1, [r0, #0x00]
	str r0, [r4, #0x0C]
	subs r5, #0x04
	cmp r5, #0x00
	bge _08133860
	ldr r0, _081338AC @ =0x081338CD
	str r0, [r4, #0x4C]
	b _081338C0
_081338AC: .4byte sub_81338CC
_081338B0:
	adds r0, r5, #0x0
	movs r1, #0x10
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _081338C8 @ =0x0808750D
	str r0, [r5, #0x4C]
_081338C0:
	add sp, #0x00C
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081338C8: .4byte sub_808750C
	thumb_func_start sub_81338CC
sub_81338CC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x008
	adds r6, r0, #0x0
	adds r1, r6, #0x0
	adds r1, #0xAE
	ldrh r0, [r1, #0x00]
	adds r0, #0x14
	strh r0, [r1, #0x00]
	adds r2, r6, #0x0
	adds r2, #0x9C
	movs r0, #0x00
	ldsh r1, [r1, r0]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	cmp r0, #0x00
	bge _081338F8
	adds r0, #0xFF
_081338F8:
	asrs r7, r0, #0x08
	adds r4, r6, #0x0
	adds r4, #0x0C
	adds r5, r4, #0x0
	cmp r7, #0x0A
	bne _0813390E
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x8C
	bl MusicPlayerPlaySfx
_0813390E:
	movs r1, #0x84
	adds r1, r1, r6
	mov r10, r1
	movs r2, #0x88
	adds r2, r2, r6
	mov r9, r2
	cmp r4, #0x00
	beq _081339C0
	ldr r1, _081339A0 @ =0x0819832C
	mov r0, r10
	str r0, [sp, #0x004]
	movs r2, #0x00
	mov r8, r2
	ldr r0, _081339A4 @ =0x08198220
	subs r1, r1, r0
	str r1, [sp, #0x000]
_0813392E:
	ldr r0, _081339A8 @ =0x03001038
	ldr r2, [r0, #0x00]
	ldr r0, [sp, #0x000]
	adds r2, r2, r0
	mov r0, r8
	movs r1, #0x14
	bl _call_via_r2
	adds r0, #0x50
	ldr r2, _081339AC @ =0x08198584
	movs r1, #0xFF
	ands r0, r1
	lsls r3, r0, #0x01
	adds r2, r3, r2
	movs r1, #0x00
	ldsh r0, [r2, r1]
	cmp r0, #0x00
	bge _08133954
	adds r0, #0x3F
_08133954:
	asrs r0, r0, #0x06
	adds r1, r7, #0x0
	muls r1, r0
	ldr r2, [sp, #0x004]
	ldr r0, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x04]
	ldr r0, _081339B0 @ =0x08198504
	adds r0, r3, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08133970
	adds r0, #0x3F
_08133970:
	asrs r0, r0, #0x06
	muls r0, r7
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	mov r2, r9
	ldr r1, [r2, #0x00]
	adds r1, r1, r0
	str r1, [r4, #0x08]
	movs r0, #0x80
	lsls r0, r0, #0x07
	cmp r1, r0
	bgt _081339B4
	movs r0, #0x00
	str r0, [r5, #0x00]
	cmp r4, #0x00
	beq _081339C0
_08133992:
	adds r0, r4, #0x0
	bl sub_807FA94
	adds r4, r0, #0x0
	cmp r4, #0x00
	bne _08133992
	b _081339C0
_081339A0: .4byte 0x0819832C
_081339A4: .4byte 0x08198220
_081339A8: .4byte 0x03001038
_081339AC: .4byte 0x08198584
_081339B0: .4byte 0x08198504
_081339B4:
	movs r0, #0x60
	add r8, r0
	adds r5, r4, #0x0
	ldr r4, [r4, #0x00]
	cmp r4, #0x00
	bne _0813392E
_081339C0:
	ldr r5, [r6, #0x2C]
	ldr r1, [r5, #0x38]
	mov r2, r10
	ldr r0, [r2, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _081339D0
	adds r0, #0xFF
_081339D0:
	asrs r4, r0, #0x08
	ldr r1, [r5, #0x3C]
	mov r2, r9
	ldr r0, [r2, #0x00]
	subs r1, r1, r0
	cmp r1, #0x00
	bge _081339E0
	adds r1, #0xFF
_081339E0:
	asrs r3, r1, #0x08
	ldr r2, _08133AB4 @ =0x03001038
	adds r0, r4, #0x0
	muls r0, r4
	lsls r1, r3, #0x02
	muls r1, r3
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	subs r0, #0x08
	cmp r0, r7
	bge _08133A26
	adds r0, #0x10
	cmp r7, r0
	bge _08133A26
	ldr r1, [r5, #0x40]
	cmp r1, #0x00
	blt _08133A26
	ldr r0, _08133AB8 @ =0x000007FF
	cmp r1, r0
	bgt _08133A26
	adds r4, r6, #0x0
	adds r4, #0xA0
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _08133A26
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	movs r0, #0x01
	str r0, [r4, #0x00]
_08133A26:
	ldr r0, [r5, #0x28]
	bl sub_8087650
	cmp r0, #0x00
	beq _08133A98
	adds r5, r0, #0x0
	adds r5, #0x08
	ldr r1, [r5, #0x38]
	mov r2, r10
	ldr r0, [r2, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _08133A42
	adds r0, #0xFF
_08133A42:
	asrs r4, r0, #0x08
	ldr r1, [r5, #0x3C]
	mov r2, r9
	ldr r0, [r2, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _08133A52
	adds r0, #0xFF
_08133A52:
	asrs r3, r0, #0x08
	ldr r2, _08133AB4 @ =0x03001038
	adds r0, r4, #0x0
	muls r0, r4
	lsls r1, r3, #0x02
	muls r1, r3
	adds r0, r0, r1
	ldr r1, [r2, #0x00]
	bl _call_via_r1
	adds r1, r0, #0x0
	subs r0, #0x08
	cmp r0, r7
	bge _08133A98
	adds r0, #0x10
	cmp r7, r0
	bge _08133A98
	ldr r1, [r5, #0x40]
	cmp r1, #0x00
	blt _08133A98
	ldr r0, _08133AB8 @ =0x000007FF
	cmp r1, r0
	bgt _08133A98
	adds r4, r6, #0x0
	adds r4, #0xA4
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _08133A98
	adds r0, r6, #0x0
	adds r1, r5, #0x0
	movs r2, #0xFF
	bl sub_810DD7C
	movs r0, #0x01
	str r0, [r4, #0x00]
_08133A98:
	cmp r7, #0xC7
	ble _08133AA2
	adds r0, r6, #0x0
	bl sub_807C298
_08133AA2:
	add sp, #0x008
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133AB4: .4byte 0x03001038
_08133AB8: .4byte 0x000007FF
	.byte 0x10, 0xB5, 0x04, 0x1C, 0xA0, 0x68, 0x81, 0x7C, 0x08, 0x20, 0x08, 0x40, 0x00, 0x28, 0x07, 0xD0
	.byte 0x20, 0x1C, 0x10, 0x21, 0x00, 0x22, 0x00, 0x23, 0x4F, 0xF7, 0xA2, 0xF9, 0x02, 0x48, 0xE0, 0x64
	.byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x0D, 0x75, 0x08, 0x08
	thumb_func_start sub_8133AE8
sub_8133AE8:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r2, _08133B2C @ =0x03001034
	ldr r0, _08133B30 @ =0x08198154
	ldr r1, _08133B34 @ =0x081980D8
	subs r0, r0, r1
	ldr r3, [r2, #0x00]
	adds r3, r3, r0
	ldr r0, _08133B38 @ =0x02000460
	ldr r1, _08133B3C @ =0x03000FDC
	ldr r1, [r1, #0x00]
	ldr r2, _08133B40 @ =0x00003CD0
	adds r1, r1, r2
	movs r2, #0x20
	bl _call_via_r3
	ldr r0, _08133B44 @ =0x03000D74
	ldr r2, [r0, #0x00]
	ldrh r0, [r2, #0x2A]
	strh r0, [r2, #0x28]
	ldr r3, _08133B48 @ =0x0000FFFF
	adds r1, r3, #0x0
	orrs r0, r1
	strh r0, [r2, #0x2A]
	ldr r0, _08133B4C @ =0x08133659
	adds r1, r4, #0x0
	bl sub_807FF70
	ldr r0, _08133B50 @ =0x0813378D
	str r0, [r4, #0x4C]
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133B2C: .4byte 0x03001034
_08133B30: .4byte 0x08198154
_08133B34: .4byte 0x081980D8
_08133B38: .4byte 0x02000460
_08133B3C: .4byte 0x03000FDC
_08133B40: .4byte 0x00003CD0
_08133B44: .4byte 0x03000D74
_08133B48: .4byte 0x0000FFFF
_08133B4C: .4byte sub_8133658
_08133B50: .4byte sub_813378C
	thumb_func_start sub_8133B54
sub_8133B54:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08133BB4
	adds r2, r4, #0x0
	adds r2, #0xAC
	movs r1, #0x00
	ldsh r0, [r2, r1]
	adds r1, r4, #0x0
	adds r1, #0x9C
	ldr r1, [r1, #0x00]
	cmp r0, r1
	bge _08133BA0
	ldr r0, [r4, #0x18]
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xD5
	bl MusicPlayerPlaySfx
	ldr r0, _08133B9C @ =0x08133BC1
	b _08133BB2
	.byte 0x00, 0x00
_08133B9C: .4byte sub_8133BC0
_08133BA0:
	movs r0, #0x00
	strh r0, [r2, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x0E
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133BBC @ =0x081334F5
_08133BB2:
	str r0, [r4, #0x4C]
_08133BB4:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133BBC: .4byte sub_81334F4
	thumb_func_start sub_8133BC0
sub_8133BC0:
	push {r4, lr}
	adds r2, r0, #0x0
	ldr r1, [r2, #0x08]
	movs r3, #0xA0
	lsls r3, r3, #0x05
	adds r0, r3, #0x0
	ldrh r3, [r1, #0x0C]
	adds r0, r0, r3
	movs r4, #0x00
	strh r0, [r1, #0x0C]
	adds r3, r2, #0x0
	adds r3, #0xA8
	ldr r0, [r3, #0x00]
	adds r0, #0x01
	str r0, [r3, #0x00]
	adds r1, r2, #0x0
	adds r1, #0xA4
	ldr r1, [r1, #0x00]
	cmp r0, r1
	blt _08133C10
	adds r1, r2, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	adds r0, #0x01
	strh r0, [r1, #0x00]
	ldr r0, [r2, #0x08]
	strh r4, [r0, #0x0C]
	str r4, [r3, #0x00]
	ldr r0, [r2, #0x18]
	ldr r1, _08133C18 @ =0xFFFFF000
	adds r0, r0, r1
	str r0, [r2, #0x18]
	ldr r0, _08133C1C @ =0x08133B55
	str r0, [r2, #0x4C]
	adds r0, r2, #0x0
	movs r1, #0x0D
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
_08133C10:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133C18: .4byte 0xFFFFF000
_08133C1C: .4byte sub_8133B54
	thumb_func_start sub_8133C20
sub_8133C20:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r2, r4, #0x0
	adds r2, #0x8C
	ldr r0, [r4, #0x18]
	ldr r1, [r2, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x18]
	adds r1, r4, #0x0
	adds r1, #0x94
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	subs r0, r0, r1
	str r0, [r2, #0x00]
	cmp r0, #0x00
	bgt _08133C72
	ldr r0, [r4, #0x18]
	movs r1, #0x80
	lsls r1, r1, #0x05
	adds r0, r0, r1
	str r0, [r4, #0x18]
	adds r1, r4, #0x0
	adds r1, #0xA4
	movs r0, #0x0C
	str r0, [r1, #0x00]
	adds r1, #0x04
	movs r0, #0x00
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x0C
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xD5
	bl MusicPlayerPlaySfx
	ldr r0, _08133C78 @ =0x08133BC1
	str r0, [r4, #0x4C]
_08133C72:
	pop {r4}
	pop {r0}
	bx r0
_08133C78: .4byte sub_8133BC0
	thumb_func_start sub_8133C7C
sub_8133C7C:
	push {r4, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	ldrb r1, [r0, #0x12]
	movs r0, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _08133CE0
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08133C96
	adds r1, #0xFF
_08133C96:
	asrs r1, r1, #0x08
	ldr r0, [r4, #0x3C]
	cmp r0, #0x00
	bge _08133CA0
	adds r0, #0xFF
_08133CA0:
	asrs r0, r0, #0x08
	adds r2, r0, #0x2
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08133CAC
	adds r3, #0xFF
_08133CAC:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08133CE8 @ =0x00002734
	bl sub_80DF024
	adds r1, r4, #0x0
	adds r1, #0x8C
	movs r0, #0x80
	lsls r0, r0, #0x04
	str r0, [r1, #0x00]
	adds r1, #0x08
	movs r0, #0x80
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	movs r1, #0x0B
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	movs r1, #0x01
	negs r1, r1
	movs r0, #0x69
	bl MusicPlayerPlaySfx
	ldr r0, _08133CEC @ =0x08133C21
	str r0, [r4, #0x4C]
_08133CE0:
	add sp, #0x004
	pop {r4}
	pop {r0}
	bx r0
_08133CE8: .4byte 0x00002734
_08133CEC: .4byte sub_8133C20
	thumb_func_start sub_8133CF0
sub_8133CF0:
	push {r4, lr}
	adds r4, r0, #0x0
	adds r0, #0x80
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	bne _08133D0C
	adds r0, r4, #0x0
	movs r1, #0x0A
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133D14 @ =0x08133C7D
	str r0, [r4, #0x4C]
_08133D0C:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133D14: .4byte sub_8133C7C
	thumb_func_start sub_8133D18
sub_8133D18:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8082B00
	adds r3, r0, #0x0
	cmp r3, #0x00
	bne _08133D74
	adds r1, r4, #0x0
	adds r1, #0x84
	adds r0, r4, #0x0
	adds r0, #0xA4
	ldr r0, [r0, #0x00]
	lsls r0, r0, #0x08
	str r0, [r1, #0x00]
	adds r1, #0x04
	movs r0, #0xD4
	lsls r0, r0, #0x07
	str r0, [r1, #0x00]
	adds r1, #0x04
	ldr r0, [r4, #0x40]
	str r0, [r1, #0x00]
	adds r2, r4, #0x0
	adds r2, #0x79
	ldrb r0, [r2, #0x00]
	movs r1, #0x20
	orrs r0, r1
	strb r0, [r2, #0x00]
	adds r1, r4, #0x0
	adds r1, #0x7C
	movs r0, #0xA0
	lsls r0, r0, #0x02
	strh r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r0, #0x7A
	strh r3, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8085B38
	adds r0, r4, #0x0
	movs r1, #0x09
	movs r2, #0x00
	movs r3, #0x00
	bl sub_8082E1C
	ldr r0, _08133D7C @ =0x08133CF1
	str r0, [r4, #0x4C]
_08133D74:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08133D7C: .4byte sub_8133CF0
	.byte 0x30, 0xB5, 0x04, 0x1C, 0x25, 0x1C, 0x9C, 0x35, 0x28, 0x68, 0x00, 0x28, 0x0C, 0xD1, 0x66, 0xF0
	.byte 0xCF, 0xF8, 0x03, 0x21, 0x01, 0x40, 0x01, 0x31, 0x29, 0x60, 0x21, 0x1C, 0xA0, 0x31, 0x28, 0x20
	.byte 0x08, 0x60, 0x04, 0x31, 0x8C, 0x20, 0x08, 0x60, 0x20, 0x1C, 0xAC, 0x30, 0x00, 0x21, 0x01, 0x80
	.byte 0x02, 0x48, 0xE0, 0x64, 0x01, 0x20, 0x30, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x19, 0x3D, 0x13, 0x08
	thumb_func_start sub_8133DC0
sub_8133DC0:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r6, r0, #0x0
	adds r4, r6, #0x0
	adds r4, #0x9C
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	bne _08133DF4
	movs r0, #0x80
	lsls r0, r0, #0x02
	str r0, [r4, #0x00]
	bl genrand_int32__Fv
	adds r2, r6, #0x0
	adds r2, #0xA0
	movs r1, #0x03
	ands r1, r0
	str r1, [r2, #0x00]
	bl genrand_int32__Fv
	adds r2, r6, #0x0
	adds r2, #0xA4
	movs r1, #0x01
	ands r1, r0
	str r1, [r2, #0x00]
_08133DF4:
	adds r7, r6, #0x0
	adds r7, #0xAC
	movs r0, #0x00
	mov r8, r0
	mov r1, r8
	strh r1, [r7, #0x00]
	adds r5, r6, #0x0
	adds r5, #0xA4
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	beq _08133E10
	ldr r0, [r4, #0x00]
	negs r0, r0
	str r0, [r4, #0x00]
_08133E10:
	adds r0, r6, #0x0
	adds r0, #0xA0
	ldr r2, [r0, #0x00]
	cmp r2, #0x02
	beq _08133E94
	cmp r2, #0x02
	ble _08133E24
	cmp r2, #0x03
	beq _08133F14
	b _08133F5A
_08133E24:
	cmp r2, #0x00
	bge _08133E2A
	b _08133F5A
_08133E2A:
	ldr r0, _08133E8C @ =0x03000FD8
	ldr r1, [r0, #0x00]
	adds r0, r2, #0x6
	lsls r0, r0, #0x02
	adds r1, #0x58
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	adds r0, #0x08
	str r0, [r6, #0x2C]
	adds r2, r6, #0x0
	adds r2, #0x77
	ldrb r1, [r2, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	bl sub_807F4FC
	movs r0, #0x08
	strh r0, [r7, #0x00]
	ldr r0, [r6, #0x38]
	str r0, [r5, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xA8
	ldr r0, [r6, #0x3C]
	str r0, [r1, #0x00]
	adds r2, r6, #0x0
	adds r2, #0x84
	ldr r0, [r6, #0x2C]
	ldr r1, [r0, #0x28]
	adds r0, r1, #0x0
	adds r0, #0xD8
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	adds r2, #0x04
	adds r1, #0xDC
	ldr r0, [r1, #0x00]
	str r0, [r2, #0x00]
	ldr r0, [r4, #0x00]
	adds r1, r6, #0x0
	adds r1, #0xAE
	strh r0, [r1, #0x00]
	ldr r0, _08133E90 @ =0x08133F6D
	b _08133EFC
	.byte 0x00, 0x00
_08133E8C: .4byte 0x03000FD8
_08133E90: .4byte sub_8133F6C
_08133E94:
	adds r2, r6, #0x0
	adds r2, #0x77
	ldrb r1, [r2, #0x00]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	movs r1, #0x21
	negs r1, r1
	ands r0, r1
	strb r0, [r2, #0x00]
	adds r0, r6, #0x0
	bl sub_807F4FC
	adds r5, r6, #0x0
	adds r5, #0x84
	ldr r0, _08133F0C @ =0x03000FD8
	ldr r0, [r0, #0x00]
	ldr r2, [r0, #0x70]
	ldr r3, [r0, #0x74]
	ldr r0, [r2, #0x40]
	ldr r1, [r3, #0x40]
	adds r0, r0, r1
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	str r0, [r5, #0x00]
	adds r4, r6, #0x0
	adds r4, #0x88
	ldr r0, [r2, #0x44]
	ldr r1, [r3, #0x44]
	adds r0, r0, r1
	lsrs r1, r0, #0x1F
	adds r0, r0, r1
	asrs r0, r0, #0x01
	str r0, [r4, #0x00]
	adds r2, r6, #0x0
	adds r2, #0x8C
	ldr r1, [r6, #0x38]
	ldr r0, [r5, #0x00]
	subs r0, r1, r0
	cmp r0, #0x00
	bge _08133EEA
	adds r0, #0xFF
_08133EEA:
	asrs r0, r0, #0x08
	str r0, [r2, #0x00]
	movs r0, #0x08
	strh r0, [r7, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x98
	mov r1, r8
	str r1, [r0, #0x00]
	ldr r0, _08133F10 @ =0x08134085
_08133EFC:
	str r0, [r6, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xDB
	bl MusicPlayerPlaySfx
	b _08133F5A
	.byte 0x00, 0x00
_08133F0C: .4byte 0x03000FD8
_08133F10: .4byte sub_8134084
_08133F14:
	adds r2, r6, #0x0
	adds r2, #0x77
	ldrb r0, [r2, #0x00]
	movs r1, #0x41
	negs r1, r1
	ands r1, r0
	movs r0, #0x21
	negs r0, r0
	ands r1, r0
	strb r1, [r2, #0x00]
	adds r0, r6, #0x0
	bl sub_807F4FC
	adds r1, r6, #0x0
	adds r1, #0x84
	ldr r0, [r6, #0x38]
	cmp r0, #0x00
	bge _08133F3A
	adds r0, #0xFF
_08133F3A:
	asrs r0, r0, #0x08
	subs r0, #0x54
	str r0, [r1, #0x00]
	movs r0, #0x08
	strh r0, [r7, #0x00]
	adds r0, r6, #0x0
	adds r0, #0x98
	mov r1, r8
	str r1, [r0, #0x00]
	ldr r0, _08133F68 @ =0x08134191
	str r0, [r6, #0x4C]
	movs r1, #0x01
	negs r1, r1
	movs r0, #0xDB
	bl MusicPlayerPlaySfx
_08133F5A:
	movs r0, #0x01
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08133F68: .4byte sub_8134190
	thumb_func_start sub_8133F6C
sub_8133F6C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r0, #0xA4
	adds r1, r4, #0x0
	adds r1, #0x84
	ldr r2, [r0, #0x00]
	ldr r0, [r1, #0x00]
	subs r2, r2, r0
	mov r9, r2
	adds r0, r4, #0x0
	adds r0, #0xA8
	adds r1, #0x04
	ldr r2, [r0, #0x00]
	ldr r0, [r1, #0x00]
	subs r2, r2, r0
	mov r8, r2
	adds r1, #0x24
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	cmp r0, #0x00
	bgt _0813400A
	adds r0, r4, #0x0
	adds r0, #0x98
	ldr r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x08
	cmp r1, r0
	ble _08133FDC
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08133FB8
	adds r1, #0xFF
_08133FB8:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08133FC2
	adds r2, #0xFF
_08133FC2:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08133FCC
	adds r3, #0xFF
_08133FCC:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08133FD8 @ =0x000027A9
	bl sub_80DF024
	b _08134002
_08133FD8: .4byte 0x000027A9
_08133FDC:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _08133FE4
	adds r1, #0xFF
_08133FE4:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08133FEE
	adds r2, #0xFF
_08133FEE:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08133FF8
	adds r3, #0xFF
_08133FF8:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _0813405C @ =0x000027B2
	bl sub_80DF024
_08134002:
	adds r1, r4, #0x0
	adds r1, #0xAC
	movs r0, #0x08
	strh r0, [r1, #0x00]
_0813400A:
	adds r6, r4, #0x0
	adds r6, #0x9C
	ldr r1, [r4, #0x10]
	ldr r0, [r6, #0x00]
	subs r5, r1, r0
	str r5, [r4, #0x10]
	adds r7, r4, #0x0
	adds r7, #0xA4
	ldr r0, [r7, #0x00]
	subs r0, r5, r0
	mov r1, r8
	muls r1, r0
	adds r0, r1, #0x0
	mov r1, r9
	bl __divsi3
	adds r1, r4, #0x0
	adds r1, #0xA8
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	adds r1, r5, #0x0
	cmp r5, #0x00
	bge _0813403C
	adds r1, #0xFF
_0813403C:
	asrs r1, r1, #0x08
	movs r0, #0x20
	negs r0, r0
	cmp r1, r0
	bge _08134060
	adds r0, r4, #0x0
	bl sub_807F47C
	ldr r0, [r6, #0x00]
	negs r0, r0
	str r0, [r6, #0x00]
	adds r0, r4, #0x0
	bl sub_807F4FC
	b _08134076
	.byte 0x00, 0x00
_0813405C: .4byte 0x000027B2
_08134060:
	ldr r0, [r7, #0x00]
	cmp r5, r0
	ble _08134076
	adds r0, r4, #0x0
	bl sub_807F47C
	movs r0, #0x00
	str r0, [r4, #0x4C]
	movs r0, #0xDB
	bl MusicPlayerStopSfx
_08134076:
	add sp, #0x004
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	thumb_func_start sub_8134084
sub_8134084:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r2, r4, #0x0
	adds r2, #0x98
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _08134096
	adds r0, #0xFF
_08134096:
	asrs r5, r0, #0x08
	movs r0, #0xFF
	ands r5, r0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	adds r6, r1, #0x0
	cmp r0, #0x00
	bgt _0813410E
	ldr r1, [r2, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x08
	cmp r1, r0
	ble _081340E4
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081340C0
	adds r1, #0xFF
_081340C0:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081340CA
	adds r2, #0xFF
_081340CA:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081340D4
	adds r3, #0xFF
_081340D4:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _081340E0 @ =0x000027A9
	bl sub_80DF024
	b _0813410A
_081340E0: .4byte 0x000027A9
_081340E4:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081340EC
	adds r1, #0xFF
_081340EC:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081340F6
	adds r2, #0xFF
_081340F6:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _08134100
	adds r3, #0xFF
_08134100:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _08134184 @ =0x000027B2
	bl sub_80DF024
_0813410A:
	movs r0, #0x08
	strh r0, [r6, #0x00]
_0813410E:
	ldr r0, _08134188 @ =0x08198584
	lsls r2, r5, #0x01
	adds r0, r2, r0
	movs r3, #0x00
	ldsh r1, [r0, r3]
	cmp r1, #0x00
	bge _0813411E
	adds r1, #0x3F
_0813411E:
	asrs r1, r1, #0x06
	adds r0, r4, #0x0
	adds r0, #0x8C
	ldr r0, [r0, #0x00]
	muls r0, r1
	adds r1, r4, #0x0
	adds r1, #0x84
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldr r0, _0813418C @ =0x08198504
	adds r0, r2, r0
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08134140
	adds r0, #0x3F
_08134140:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x04
	adds r1, r4, #0x0
	adds r1, #0x88
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r4, #0x14]
	adds r2, r4, #0x0
	adds r2, #0x98
	adds r1, r4, #0x0
	adds r1, #0x9C
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x09
	adds r0, r0, r3
	movs r1, #0x80
	lsls r1, r1, #0x0A
	cmp r0, r1
	bls _0813417C
	adds r0, r4, #0x0
	bl sub_807F47C
	movs r0, #0x00
	str r0, [r4, #0x4C]
	movs r0, #0xDB
	bl MusicPlayerStopSfx
_0813417C:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_08134184: .4byte 0x000027B2
_08134188: .4byte 0x08198584
_0813418C: .4byte 0x08198504
	thumb_func_start sub_8134190
sub_8134190:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	adds r2, r4, #0x0
	adds r2, #0x98
	ldr r0, [r2, #0x00]
	cmp r0, #0x00
	bge _081341A2
	adds r0, #0xFF
_081341A2:
	asrs r5, r0, #0x08
	movs r0, #0xFF
	ands r5, r0
	adds r1, r4, #0x0
	adds r1, #0xAC
	ldrh r0, [r1, #0x00]
	subs r0, #0x01
	strh r0, [r1, #0x00]
	lsls r0, r0, #0x10
	adds r6, r1, #0x0
	cmp r0, #0x00
	bgt _0813421A
	ldr r1, [r2, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x08
	cmp r1, r0
	ble _081341F0
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081341CC
	adds r1, #0xFF
_081341CC:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _081341D6
	adds r2, #0xFF
_081341D6:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _081341E0
	adds r3, #0xFF
_081341E0:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _081341EC @ =0x000027A9
	bl sub_80DF024
	b _08134216
_081341EC: .4byte 0x000027A9
_081341F0:
	ldr r1, [r4, #0x38]
	cmp r1, #0x00
	bge _081341F8
	adds r1, #0xFF
_081341F8:
	asrs r1, r1, #0x08
	ldr r2, [r4, #0x3C]
	cmp r2, #0x00
	bge _08134202
	adds r2, #0xFF
_08134202:
	asrs r2, r2, #0x08
	ldr r3, [r4, #0x40]
	cmp r3, #0x00
	bge _0813420C
	adds r3, #0xFF
_0813420C:
	asrs r3, r3, #0x08
	str r4, [sp, #0x000]
	ldr r0, _0813428C @ =0x000027B2
	bl sub_80DF024
_08134216:
	movs r0, #0x08
	strh r0, [r6, #0x00]
_0813421A:
	ldr r0, _08134290 @ =0x08198584
	lsls r2, r5, #0x01
	adds r0, r2, r0
	movs r3, #0x00
	ldsh r1, [r0, r3]
	cmp r1, #0x00
	bge _0813422A
	adds r1, #0x3F
_0813422A:
	asrs r1, r1, #0x06
	adds r0, r4, #0x0
	adds r0, #0x84
	ldr r0, [r0, #0x00]
	muls r0, r1
	movs r1, #0xA8
	lsls r1, r1, #0x07
	adds r0, r0, r1
	str r0, [r4, #0x10]
	ldr r0, _08134294 @ =0x08198504
	adds r0, r2, r0
	movs r3, #0x00
	ldsh r0, [r0, r3]
	cmp r0, #0x00
	bge _0813424A
	adds r0, #0x3F
_0813424A:
	asrs r0, r0, #0x06
	lsls r0, r0, #0x05
	movs r1, #0xD8
	lsls r1, r1, #0x07
	adds r0, r0, r1
	str r0, [r4, #0x14]
	adds r2, r4, #0x0
	adds r2, #0x98
	adds r1, r4, #0x0
	adds r1, #0x9C
	ldr r0, [r2, #0x00]
	ldr r1, [r1, #0x00]
	adds r0, r0, r1
	str r0, [r2, #0x00]
	movs r3, #0x80
	lsls r3, r3, #0x09
	adds r0, r0, r3
	movs r1, #0x80
	lsls r1, r1, #0x0A
	cmp r0, r1
	bls _08134284
	adds r0, r4, #0x0
	bl sub_807F47C
	movs r0, #0x00
	str r0, [r4, #0x4C]
	movs r0, #0xDB
	bl MusicPlayerStopSfx
_08134284:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0813428C: .4byte 0x000027B2
_08134290: .4byte 0x08198584
_08134294: .4byte 0x08198504
	.byte 0xF0, 0xB5, 0x4F, 0x46, 0x46, 0x46, 0xC0, 0xB4, 0x04, 0x1C, 0x27, 0x1C, 0x80, 0x37, 0x3E, 0x68
	.byte 0x84, 0x30, 0x01, 0x68, 0x20, 0x69, 0x0B, 0x1A, 0x20, 0x1C, 0x88, 0x30, 0x01, 0x68, 0x60, 0x69
	.byte 0x09, 0x1A, 0x88, 0x46, 0x20, 0x1C, 0x8C, 0x30, 0x01, 0x68, 0xA0, 0x69, 0x09, 0x1A, 0x89, 0x46
	.byte 0x20, 0x1C, 0x7E, 0x30, 0x00, 0x21, 0x45, 0x5E, 0xAE, 0x42, 0x00, 0xDA, 0x35, 0x1C, 0x00, 0x2B
	.byte 0x0D, 0xD0, 0x1B, 0x4A, 0x1B, 0x48, 0x1C, 0x49, 0x40, 0x1A, 0x12, 0x68, 0x12, 0x18, 0x18, 0x1C
	.byte 0x68, 0x43, 0x31, 0x1C, 0xA6, 0xF0, 0xC0, 0xFB, 0x21, 0x69, 0x09, 0x18, 0x21, 0x61, 0x40, 0x46
	.byte 0x00, 0x28, 0x0D, 0xD0, 0x12, 0x4A, 0x13, 0x48, 0x13, 0x49, 0x40, 0x1A, 0x12, 0x68, 0x12, 0x18
	.byte 0x40, 0x46, 0x68, 0x43, 0x31, 0x1C, 0xA6, 0xF0, 0xAF, 0xFB, 0x61, 0x69, 0x09, 0x18, 0x61, 0x61
	.byte 0x49, 0x46, 0x00, 0x29, 0x0D, 0xD0, 0x0A, 0x4A, 0x0A, 0x48, 0x0B, 0x49, 0x40, 0x1A, 0x12, 0x68
	.byte 0x12, 0x18, 0x48, 0x46, 0x68, 0x43, 0x31, 0x1C, 0xA6, 0xF0, 0x9E, 0xFB, 0xA1, 0x69, 0x09, 0x18
	.byte 0xA1, 0x61, 0x38, 0x68, 0x40, 0x1B, 0x38, 0x60, 0x00, 0x2E, 0x07, 0xD1, 0x01, 0x20, 0x06, 0xE0
	.byte 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08, 0x20, 0x82, 0x19, 0x08, 0x00, 0x20, 0x18, 0xBC
	.byte 0x98, 0x46, 0xA1, 0x46, 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0xF0, 0xB5, 0x47, 0x46
	.byte 0x80, 0xB4, 0x05, 0x1C, 0x7A, 0x30, 0x00, 0x21, 0x40, 0x5E, 0x04, 0x02, 0x84, 0x23, 0x5B, 0x19
	.byte 0x98, 0x46, 0x1E, 0x68, 0x88, 0x20, 0x40, 0x19, 0x84, 0x46, 0x02, 0x68, 0x2F, 0x1C, 0x8C, 0x37
	.byte 0x3B, 0x68, 0x28, 0x1C, 0x79, 0x30, 0x01, 0x78, 0x20, 0x20, 0x08, 0x40, 0x00, 0x28, 0x05, 0xD1
	.byte 0x28, 0x69, 0x36, 0x18, 0x68, 0x69, 0x12, 0x18, 0xA8, 0x69, 0x1B, 0x18, 0x41, 0x46, 0x0E, 0x60
	.byte 0x60, 0x46, 0x02, 0x60, 0x3B, 0x60, 0x2F, 0x1C, 0x7C, 0x37, 0x00, 0x2C, 0x2C, 0xD1, 0x28, 0x69
	.byte 0x30, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x03, 0x30, 0x86, 0x10, 0x68, 0x69, 0x11, 0x1A, 0x00, 0x29
	.byte 0x00, 0xDA, 0x03, 0x31, 0x8A, 0x10, 0xA8, 0x69, 0x19, 0x1A, 0x00, 0x29, 0x00, 0xDA, 0x03, 0x31
	.byte 0x8B, 0x10, 0x19, 0x4C, 0x30, 0x1C, 0x70, 0x43, 0x11, 0x1C, 0x51, 0x43, 0x40, 0x18, 0x19, 0x1C
	.byte 0x59, 0x43, 0x40, 0x18, 0x21, 0x68, 0xA6, 0xF0, 0x3D, 0xFB, 0x14, 0x49, 0x14, 0x4A, 0x89, 0x1A
	.byte 0x22, 0x68, 0x52, 0x18, 0x80, 0x01, 0x00, 0x23, 0xF9, 0x5E, 0x00, 0x29, 0x00, 0xDA, 0x0F, 0x31
	.byte 0x09, 0x11, 0xA6, 0xF0, 0x31, 0xFB, 0x04, 0x1C, 0x28, 0x1C, 0x80, 0x30, 0x04, 0x60, 0x2A, 0x1C
	.byte 0x79, 0x32, 0x11, 0x78, 0x21, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x70, 0x00, 0x20, 0x38, 0x80
	.byte 0x29, 0x1C, 0x7A, 0x31, 0x08, 0x80, 0x04, 0x31, 0x80, 0x20, 0x40, 0x00, 0x08, 0x80, 0x08, 0xBC
	.byte 0x98, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x38, 0x10, 0x00, 0x03, 0x2C, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0x10, 0xB5, 0x03, 0x1C, 0x1A, 0x1C, 0x92, 0x32, 0x1C, 0x1C, 0x94, 0x34
	.byte 0x21, 0x68, 0x10, 0x88, 0x40, 0x18, 0x10, 0x80, 0x00, 0x20, 0x11, 0x5E, 0x18, 0x6C, 0x40, 0x18
	.byte 0x98, 0x61, 0x19, 0x1C, 0x98, 0x31, 0x09, 0x68, 0x81, 0x42, 0x04, 0xDB, 0x99, 0x61, 0x00, 0x20
	.byte 0x20, 0x60, 0x01, 0x20, 0x00, 0xE0, 0x00, 0x20, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0x00, 0xB5, 0x82, 0x6A, 0x10, 0x1C, 0xEC, 0x30, 0x00, 0x23, 0xC1, 0x5E, 0x01, 0x20, 0x40, 0x42
	.byte 0x81, 0x42, 0x0D, 0xD1, 0x05, 0x49, 0x50, 0x18, 0x00, 0x23, 0xC0, 0x5E, 0x00, 0x28, 0x11, 0xD0
	.byte 0xEE, 0x39, 0x50, 0x18, 0x51, 0xF7, 0xBA, 0xFF, 0x0C, 0xE0, 0x00, 0x00, 0x26, 0x02, 0x00, 0x00
	.byte 0x10, 0x1C, 0x3A, 0x38, 0x00, 0x23, 0xC0, 0x5E, 0x00, 0x28, 0x03, 0xD0, 0x02, 0x49, 0x50, 0x18
	.byte 0x51, 0xF7, 0xAC, 0xFF, 0x01, 0xBC, 0x00, 0x47, 0xD8, 0xFE, 0xFF, 0xFF
	thumb_func_start sub_81344D4
sub_81344D4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x00C
	adds r6, r0, #0x0
	mov r8, r1
	mov r9, r2
	mov r10, r3
	ldr r7, [sp, #0x02C]
	ldr r5, [sp, #0x030]
	bl sub_8134940
	strb r7, [r6, #0x1C]
	movs r4, #0x01
	negs r4, r4
	str r4, [sp, #0x000]
	str r4, [sp, #0x004]
	str r4, [sp, #0x008]
	mov r0, r8
	mov r1, r9
	mov r2, r10
	adds r3, r4, #0x0
	bl sprite_create__Fiiiiiii
	str r0, [r6, #0x08]
	movs r1, #0x00
	str r1, [sp, #0x000]
	adds r1, r7, #0x0
	adds r2, r4, #0x0
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r0, [r6, #0x08]
	bl sprite_show__FP6Sprite
	ldr r3, [r6, #0x08]
	lsls r2, r5, #0x06
	ldrb r1, [r3, #0x1F]
	movs r0, #0x3F
	ands r0, r1
	orrs r0, r2
	movs r1, #0x03
	ands r5, r1
	lsls r2, r5, #0x04
	movs r1, #0x31
	negs r1, r1
	ands r0, r1
	orrs r0, r2
	lsls r2, r5, #0x02
	adds r1, #0x24
	ands r0, r1
	orrs r0, r2
	adds r1, #0x09
	ands r0, r1
	orrs r0, r5
	strb r0, [r3, #0x1F]
	ldr r0, [r6, #0x08]
	movs r1, #0x00
	strh r1, [r0, #0x0E]
	add sp, #0x00C
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_8134560
sub_8134560:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r5, r0, #0x0
	ldr r6, [r5, #0x14]
	cmp r6, #0x00
	beq _081345E0
	ldr r3, [r5, #0x10]
	cmp r3, #0x00
	beq _081345E0
	movs r1, #0x1C
	ldsb r1, [r5, r1]
	movs r0, #0x1D
	ldsb r0, [r5, r0]
	cmp r1, r0
	bne _0813458A
	ldrh r1, [r5, #0x1E]
	ldrh r0, [r5, #0x20]
	lsrs r1, r1, #0x08
	lsrs r0, r0, #0x08
	cmp r1, r0
	beq _081345E0
_0813458A:
	movs r2, #0x1C
	ldsb r2, [r5, r2]
	cmp r2, #0x03
	bgt _081345D8
	cmp r2, #0x00
	blt _081345D8
	ldrh r0, [r5, #0x1E]
	lsrs r0, r0, #0x08
	adds r0, r3, r0
	ldrb r3, [r0, #0x00]
	movs r1, #0x7F
	lsrs r4, r3, #0x07
	ldr r0, [r5, #0x08]
	adds r2, r6, r2
	ands r1, r3
	ldrb r2, [r2, #0x00]
	adds r1, r1, r2
	ldr r3, [r5, #0x38]
	ldr r2, [r5, #0x3C]
	str r2, [sp, #0x000]
	movs r2, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
	ldr r2, [r5, #0x08]
	lsls r4, r4, #0x06
	ldrb r1, [r2, #0x11]
	movs r0, #0x41
	negs r0, r0
	ands r0, r1
	orrs r0, r4
	strb r0, [r2, #0x11]
	movs r0, #0x1C
	ldsb r0, [r5, r0]
	cmp r0, #0x00
	bne _081345D8
	adds r1, r5, #0x0
	adds r1, #0x23
	movs r0, #0x01
	strb r0, [r1, #0x00]
_081345D8:
	ldrb r0, [r5, #0x1C]
	strb r0, [r5, #0x1D]
	ldrh r0, [r5, #0x1E]
	strh r0, [r5, #0x20]
_081345E0:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_81345E8
sub_81345E8:
	push {r4, r5, lr}
	adds r3, r0, #0x0
	adds r4, r1, #0x0
	adds r5, r2, #0x0
	ldr r1, [r3, #0x08]
	ldr r0, [r3, #0x28]
	cmp r0, #0x00
	bge _081345FA
	adds r0, #0xFF
_081345FA:
	asrs r0, r0, #0x08
	subs r0, r0, r4
	strh r0, [r1, #0x00]
	ldr r1, [r3, #0x2C]
	ldr r0, [r3, #0x30]
	ldr r2, [r3, #0x08]
	adds r0, r1, r0
	cmp r0, #0x00
	bge _0813460E
	adds r0, #0xFF
_0813460E:
	asrs r0, r0, #0x08
	subs r0, r0, r5
	strh r0, [r2, #0x02]
	ldr r1, [r3, #0x0C]
	cmp r1, #0x00
	beq _08134628
	ldr r0, [r3, #0x08]
	ldrh r0, [r0, #0x00]
	strh r0, [r1, #0x00]
	ldr r1, [r3, #0x0C]
	ldr r0, [r3, #0x08]
	ldrh r0, [r0, #0x02]
	strh r0, [r1, #0x02]
_08134628:
	ldr r1, [r3, #0x08]
	ldr r0, [r3, #0x34]
	cmp r0, #0x00
	bge _08134632
	adds r0, #0xFF
_08134632:
	asrs r0, r0, #0x08
	ldrh r2, [r1, #0x02]
	adds r0, r0, r2
	strh r0, [r1, #0x02]
	ldr r2, [r3, #0x08]
	adds r0, r3, #0x0
	adds r0, #0x24
	ldrb r1, [r0, #0x00]
	ldr r0, [r3, #0x30]
	cmp r0, #0x00
	bge _0813464A
	adds r0, #0xFF
_0813464A:
	asrs r0, r0, #0x08
	ldr r3, _0813465C @ =0xFFFFFC00
	adds r0, r0, r3
	subs r0, r1, r0
	strh r0, [r2, #0x0E]
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813465C: .4byte 0xFFFFFC00
	.byte 0x10, 0xB5, 0x04, 0x68, 0x00, 0x2C, 0x09, 0xD0, 0x21, 0x6C, 0x10, 0x22, 0x88, 0x5E, 0x20, 0x18
	.byte 0x49, 0x69, 0xA6, 0xF0, 0xFB, 0xF9, 0x64, 0x68, 0x00, 0x2C, 0xF5, 0xD1, 0xED, 0xF6, 0x7E, 0xFC
	.byte 0xEC, 0xF6, 0xFA, 0xF9, 0x0A, 0x4A, 0x0B, 0x4C, 0xE0, 0x6B, 0x0B, 0x4B, 0xC1, 0x18, 0x12, 0x68
	.byte 0xA6, 0xF0, 0xEE, 0xF9, 0x09, 0x4A, 0xE0, 0x6B, 0x09, 0x4C, 0x88, 0x21, 0x09, 0x01, 0x64, 0x18
	.byte 0x21, 0x68, 0x12, 0x68, 0xA6, 0xF0, 0xE4, 0xF9, 0x20, 0x60, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47
	.byte 0x48, 0x0D, 0x00, 0x03, 0xB8, 0xFF, 0x03, 0x02, 0x14, 0x0A, 0x00, 0x00, 0x4C, 0x0D, 0x00, 0x03
	.byte 0x4C, 0x03, 0x00, 0x03, 0x80, 0x68, 0x70, 0x47, 0x40, 0x68, 0x70, 0x47, 0x00, 0x68, 0x70, 0x47
	thumb_func_start sub_81346D0
sub_81346D0:
	push {lr}
	ldr r0, [r0, #0x00]
	cmp r0, #0x00
	beq _081346E6
_081346D8:
	cmp r0, r1
	bne _081346E0
	movs r0, #0x01
	b _081346E8
_081346E0:
	ldr r0, [r0, #0x04]
	cmp r0, #0x00
	bne _081346D8
_081346E6:
	movs r0, #0x00
_081346E8:
	pop {r1}
	bx r1
	thumb_func_start sub_81346EC
sub_81346EC:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	b _08134734
_081346F2:
	ldr r4, [r5, #0x00]
	adds r0, r5, #0x0
	adds r1, r4, #0x0
	bl sub_81346D0
	cmp r0, #0x00
	beq _08134734
	ldr r1, [r4, #0x00]
	cmp r1, #0x00
	beq _0813471E
	ldr r0, [r4, #0x04]
	cmp r0, #0x00
	beq _08134716
	str r0, [r1, #0x04]
	ldr r1, [r4, #0x04]
	ldr r0, [r4, #0x00]
	str r0, [r1, #0x00]
	b _0813472E
_08134716:
	str r0, [r1, #0x04]
	ldr r0, [r4, #0x00]
	str r0, [r5, #0x04]
	b _0813472E
_0813471E:
	ldr r0, [r4, #0x04]
	cmp r0, #0x00
	beq _0813472A
	str r1, [r0, #0x00]
	ldr r0, [r4, #0x04]
	b _0813472C
_0813472A:
	str r0, [r5, #0x04]
_0813472C:
	str r0, [r5, #0x00]
_0813472E:
	ldr r0, [r5, #0x08]
	subs r0, #0x01
	str r0, [r5, #0x08]
_08134734:
	ldr r0, [r5, #0x00]
	cmp r0, #0x00
	bne _081346F2
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0xFF, 0xF7, 0xC3, 0xFF, 0x00, 0x28, 0x19, 0xD0, 0x21, 0x68
	.byte 0x00, 0x29, 0x0B, 0xD0, 0x60, 0x68, 0x00, 0x28, 0x04, 0xD0, 0x48, 0x60, 0x61, 0x68, 0x20, 0x68
	.byte 0x08, 0x60, 0x0B, 0xE0, 0x48, 0x60, 0x20, 0x68, 0x68, 0x60, 0x07, 0xE0, 0x60, 0x68, 0x00, 0x28
	.byte 0x02, 0xD0, 0x01, 0x60, 0x60, 0x68, 0x00, 0xE0, 0x68, 0x60, 0x28, 0x60, 0xA8, 0x68, 0x01, 0x38
	.byte 0xA8, 0x60, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0xFF, 0xF7
	.byte 0x9F, 0xFF, 0x01, 0x1C, 0x00, 0x29, 0x10, 0xD1, 0x28, 0x68, 0x00, 0x28, 0x04, 0xD1, 0x61, 0x60
	.byte 0x21, 0x60, 0x6C, 0x60, 0x2C, 0x60, 0x05, 0xE0, 0x68, 0x68, 0x44, 0x60, 0x68, 0x68, 0x20, 0x60
	.byte 0x61, 0x60, 0x6C, 0x60, 0xA8, 0x68, 0x01, 0x30, 0xA8, 0x60, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47
	thumb_func_start sub_81347C0
sub_81347C0:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	ldr r0, _081347E4 @ =0x08CDC438
	str r0, [r5, #0x0C]
	adds r0, r5, #0x0
	bl sub_81346EC
	movs r0, #0x01
	ands r0, r4
	cmp r0, #0x00
	beq _081347DE
	adds r0, r5, #0x0
	bl __builtin_delete
_081347DE:
	pop {r4, r5}
	pop {r0}
	bx r0
_081347E4: .4byte 0x08CDC438
	.byte 0x03, 0x49, 0xC1, 0x60, 0x00, 0x21, 0x41, 0x60, 0x01, 0x60, 0x81, 0x60, 0x70, 0x47, 0x00, 0x00
	.byte 0x38, 0xC4, 0xCD, 0x08, 0x00, 0xB5, 0x01, 0x1C, 0x88, 0x69, 0x00, 0x28, 0x06, 0xD0, 0x08, 0x1C
	.byte 0x22, 0x30, 0x00, 0x78, 0x00, 0x28, 0x01, 0xD0, 0x00, 0x20, 0x00, 0xE0, 0x01, 0x20, 0x02, 0xBC
	.byte 0x08, 0x47, 0x00, 0x00
	thumb_func_start sub_813481C
sub_813481C:
	push {r4, r5, r6, lr}
	add sp, #-0x004
	adds r4, r0, #0x0
	ldr r3, [r4, #0x0C]
	cmp r3, #0x00
	beq _08134894
	movs r6, #0x00
	ldr r1, _08134848 @ =0x08212548
	ldr r2, [r4, #0x34]
	movs r5, #0x00
	ldr r0, [r1, #0x00]
	cmp r2, r0
	bge _0813484C
	adds r0, r3, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x04]
	cmp r0, r1
	beq _08134880
	str r6, [sp, #0x000]
	b _08134874
	.byte 0x00, 0x00
_08134848: .4byte 0x08212548
_0813484C:
	movs r6, #0x01
	ldr r0, [r1, #0x08]
	cmp r2, r0
	bge _0813485E
	adds r0, r3, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x0C]
	b _0813486E
_0813485E:
	movs r6, #0x02
	ldr r0, [r1, #0x10]
	cmp r2, r0
	bge _08134888
	adds r0, r3, #0x0
	adds r0, #0x21
	ldrb r0, [r0, #0x00]
	ldr r1, [r1, #0x14]
_0813486E:
	cmp r0, r1
	beq _08134880
	str r5, [sp, #0x000]
_08134874:
	adds r0, r3, #0x0
	movs r2, #0x01
	negs r2, r2
	movs r3, #0x00
	bl sprite_set_animation__FP6SpriteiiPFP6Spritei_vi
_08134880:
	ldr r0, [r4, #0x0C]
	bl sprite_show__FP6Sprite
	b _0813488A
_08134888:
	movs r6, #0x03
_0813488A:
	cmp r6, #0x02
	ble _08134894
	ldr r0, [r4, #0x0C]
	bl sprite_hide__FP6Sprite
_08134894:
	add sp, #0x004
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	thumb_func_start sub_813489C
sub_813489C:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_8134560
	adds r0, r4, #0x0
	bl sub_813481C
	adds r0, r4, #0x0
	movs r1, #0x00
	movs r2, #0x00
	bl sub_81345E8
	movs r0, #0x00
	pop {r4}
	pop {r1}
	bx r1
	thumb_func_start sub_81348BC
sub_81348BC:
	push {lr}
	bl sub_813489C
	pop {r1}
	bx r1
	.byte 0x00, 0x00, 0x00, 0x7F, 0x70, 0x47, 0x81, 0x63, 0xC2, 0x63, 0x70, 0x47, 0x00, 0x00, 0x01, 0x77
	.byte 0x70, 0x47, 0x01, 0x1C, 0xC8, 0x6A, 0x09, 0x6B, 0x40, 0x18, 0x70, 0x47, 0x00, 0x00, 0x00, 0x6B
	.byte 0x70, 0x47, 0xC0, 0x6A, 0x70, 0x47, 0x80, 0x6A, 0x70, 0x47, 0x82, 0x6A, 0x0A, 0x60, 0xC2, 0x6A
	.byte 0x4A, 0x60, 0x00, 0x6B, 0x88, 0x60, 0x70, 0x47, 0x00, 0x00, 0x81, 0x62, 0xC2, 0x62, 0x03, 0x63
	.byte 0x70, 0x47, 0xC0, 0x8B, 0x70, 0x47, 0xC0, 0x8B, 0x00, 0x0A, 0x70, 0x47, 0x00, 0x00, 0xC1, 0x83
	.byte 0x70, 0x47, 0x09, 0x02, 0xC1, 0x83, 0x70, 0x47, 0x00, 0x00, 0x01, 0x61, 0x70, 0x47, 0x41, 0x61
	.byte 0x70, 0x47
	thumb_func_start sub_8134928
sub_8134928:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x0C]
	cmp r0, #0x00
	beq _0813493A
	bl sprite_destroy__FP6Sprite
	movs r0, #0x00
	str r0, [r4, #0x0C]
_0813493A:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_8134940
sub_8134940:
	push {r4, lr}
	adds r4, r0, #0x0
	ldr r0, [r4, #0x08]
	cmp r0, #0x00
	beq _08134952
	bl sprite_destroy__FP6Sprite
	movs r0, #0x00
	str r0, [r4, #0x08]
_08134952:
	pop {r4}
	pop {r0}
	bx r0
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x83, 0xB0, 0x05, 0x1C, 0x88, 0x46
	.byte 0x91, 0x46, 0x9A, 0x46, 0x0B, 0x9F, 0x0C, 0x9E, 0xFF, 0xF7, 0xDA, 0xFF, 0x01, 0x24, 0x64, 0x42
	.byte 0x00, 0x94, 0x01, 0x94, 0x02, 0x94, 0x40, 0x46, 0x49, 0x46, 0x52, 0x46, 0x23, 0x1C, 0xEC, 0xF6
	.byte 0x23, 0xFA, 0xE8, 0x60, 0x00, 0x21, 0x00, 0x91, 0x39, 0x1C, 0x22, 0x1C, 0x00, 0x23, 0xE9, 0xF6
	.byte 0xDB, 0xFB, 0xE8, 0x68, 0xEC, 0xF6, 0x8E, 0xF9, 0xEA, 0x68, 0x03, 0x20, 0x06, 0x40, 0xD1, 0x7F
	.byte 0x04, 0x20, 0x40, 0x42, 0x08, 0x40, 0x30, 0x43, 0xD0, 0x77, 0xE9, 0x68, 0x04, 0x48, 0xC8, 0x81
	.byte 0x03, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47
	.byte 0xFF, 0xFF, 0x00, 0x00
	thumb_func_start sub_81349CC
sub_81349CC:
	adds r3, r0, #0x0
	movs r1, #0x00
	str r1, [r3, #0x00]
	str r1, [r3, #0x04]
	str r1, [r3, #0x08]
	str r1, [r3, #0x0C]
	ldr r0, _08134A0C @ =0x0821253C
	str r0, [r3, #0x10]
	ldr r0, _08134A10 @ =0x08212544
	str r0, [r3, #0x14]
	str r1, [r3, #0x18]
	movs r2, #0x00
	strh r1, [r3, #0x20]
	strh r1, [r3, #0x1E]
	movs r0, #0xFF
	strb r0, [r3, #0x1D]
	movs r0, #0x01
	negs r0, r0
	strb r0, [r3, #0x1C]
	adds r0, r3, #0x0
	adds r0, #0x24
	strb r2, [r0, #0x00]
	str r1, [r3, #0x28]
	str r1, [r3, #0x2C]
	str r1, [r3, #0x30]
	str r1, [r3, #0x34]
	subs r0, #0x02
	strb r2, [r0, #0x00]
	adds r0, #0x01
	strb r2, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
_08134A0C: .4byte 0x0821253C
_08134A10: .4byte 0x08212544
	thumb_func_start sub_8134A14
sub_8134A14:
	push {r4, r5, lr}
	adds r5, r0, #0x0
	adds r4, r1, #0x0
	ldr r0, _08134A40 @ =0x08CDC448
	str r0, [r5, #0x40]
	adds r0, r5, #0x0
	bl sub_8134940
	adds r0, r5, #0x0
	bl sub_8134928
	movs r0, #0x01
	ands r0, r4
	cmp r0, #0x00
	beq _08134A38
	adds r0, r5, #0x0
	bl __builtin_delete
_08134A38:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08134A40: .4byte 0x08CDC448
	.byte 0x70, 0xB5, 0x56, 0x46, 0x4D, 0x46, 0x44, 0x46, 0x70, 0xB4, 0x82, 0xB0, 0x04, 0x1C, 0x88, 0x46
	.byte 0x91, 0x46, 0x9A, 0x46, 0x09, 0x9D, 0x0A, 0x9E, 0x0A, 0x48, 0x20, 0x64, 0x20, 0x1C, 0xFF, 0xF7
	.byte 0xB3, 0xFF, 0x00, 0x95, 0x01, 0x96, 0x20, 0x1C, 0x41, 0x46, 0x4A, 0x46, 0x53, 0x46, 0xFF, 0xF7
	.byte 0x2F, 0xFD, 0x20, 0x1C, 0x02, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0x70, 0xBC
	.byte 0x02, 0xBC, 0x08, 0x47, 0x48, 0xC4, 0xCD, 0x08, 0x10, 0xB5, 0x04, 0x1C, 0x04, 0x48, 0x20, 0x64
	.byte 0x20, 0x1C, 0xFF, 0xF7, 0x99, 0xFF, 0x20, 0x1C, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0x48, 0xC4, 0xCD, 0x08
	thumb_func_start sub_8134AA8
sub_8134AA8:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	movs r5, #0x10
	bl sub_8134B24
	lsls r0, r0, #0x18
	cmp r0, #0x00
	beq _08134ABC
	movs r0, #0x01
	b _08134B12
_08134ABC:
	ldrh r0, [r4, #0x02]
	adds r0, #0x01
	strh r0, [r4, #0x02]
	ldrh r0, [r4, #0x00]
	cmp r0, #0x01
	beq _08134AE6
	cmp r0, #0x01
	bgt _08134AD2
	cmp r0, #0x00
	beq _08134ADC
	b _08134AF6
_08134AD2:
	cmp r0, #0x02
	beq _08134ADC
	cmp r0, #0x03
	beq _08134AE6
	b _08134AF6
_08134ADC:
	ldrh r2, [r4, #0x04]
	ldrh r3, [r4, #0x02]
	movs r0, #0x10
	movs r1, #0x00
	b _08134AEE
_08134AE6:
	ldrh r2, [r4, #0x04]
	ldrh r3, [r4, #0x02]
	movs r0, #0x00
	movs r1, #0x10
_08134AEE:
	bl sub_8134BD0
	lsls r0, r0, #0x10
	lsrs r5, r0, #0x10
_08134AF6:
	ldr r2, _08134B18 @ =0x04000050
	ldr r1, _08134B1C @ =0x08212560
	ldrh r0, [r4, #0x00]
	lsls r0, r0, #0x01
	adds r0, r0, r1
	ldrh r0, [r0, #0x00]
	strh r0, [r2, #0x00]
	ldr r0, _08134B20 @ =0x04000054
	strh r5, [r0, #0x00]
	adds r0, r4, #0x0
	bl sub_8134B24
	lsls r0, r0, #0x18
	asrs r0, r0, #0x18
_08134B12:
	pop {r4, r5}
	pop {r1}
	bx r1
_08134B18: .4byte 0x04000050
_08134B1C: .4byte 0x08212560
_08134B20: .4byte 0x04000054
	thumb_func_start sub_8134B24
sub_8134B24:
	push {lr}
	ldrh r1, [r0, #0x02]
	ldrh r0, [r0, #0x04]
	cmp r1, r0
	bcs _08134B32
	movs r0, #0x00
	b _08134B34
_08134B32:
	movs r0, #0x01
_08134B34:
	pop {r1}
	bx r1
	thumb_func_start sub_8134B38
sub_8134B38:
	push {lr}
	adds r3, r0, #0x0
	lsls r1, r1, #0x10
	lsrs r1, r1, #0x10
	lsls r2, r2, #0x10
	lsrs r2, r2, #0x10
	cmp r1, #0x03
	bls _08134B4A
	movs r1, #0x03
_08134B4A:
	movs r0, #0x00
	strh r1, [r3, #0x00]
	strh r0, [r3, #0x02]
	strh r2, [r3, #0x04]
	cmp r2, #0x00
	bne _08134B60
	movs r0, #0x01
	strh r0, [r3, #0x04]
	adds r0, r3, #0x0
	bl sub_8134AA8
_08134B60:
	pop {r0}
	bx r0
	thumb_func_start sub_8134B64
sub_8134B64:
	movs r1, #0x00
	strh r1, [r0, #0x00]
	strh r1, [r0, #0x02]
	movs r1, #0x10
	strh r1, [r0, #0x04]
	bx lr
	thumb_func_start sub_8134B70
sub_8134B70:
	push {lr}
	adds r2, r0, #0x0
	ldr r0, _08134B8C @ =0x08CDC460
	str r0, [r2, #0x08]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _08134B86
	adds r0, r2, #0x0
	bl __builtin_delete
_08134B86:
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_08134B8C: .4byte 0x08CDC460
	.byte 0x10, 0xB5, 0x04, 0x1C, 0x09, 0x04, 0x09, 0x0C, 0x12, 0x04, 0x12, 0x0C, 0x04, 0x48, 0xA0, 0x60
	.byte 0x20, 0x1C, 0xFF, 0xF7, 0xC9, 0xFF, 0x20, 0x1C, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00
	.byte 0x60, 0xC4, 0xCD, 0x08, 0x10, 0xB5, 0x04, 0x1C, 0x04, 0x48, 0xA0, 0x60, 0x20, 0x1C, 0xFF, 0xF7
	.byte 0xD1, 0xFF, 0x20, 0x1C, 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0x60, 0xC4, 0xCD, 0x08
	thumb_func_start sub_8134BD0
sub_8134BD0:
	push {r4, r5, r6, lr}
	adds r5, r0, #0x0
	adds r6, r1, #0x0
	adds r4, r2, #0x0
	cmp r4, #0x00
	bgt _08134BDE
	movs r4, #0x01
_08134BDE:
	cmp r3, #0x00
	bge _08134BE4
	movs r3, #0x00
_08134BE4:
	cmp r3, r4
	blt _08134BEA
	adds r3, r4, #0x0
_08134BEA:
	ldr r2, _08134C08 @ =0x03001038
	ldr r0, _08134C0C @ =0x0819832C
	ldr r1, _08134C10 @ =0x08198220
	subs r0, r0, r1
	ldr r2, [r2, #0x00]
	adds r2, r2, r0
	subs r0, r6, r5
	muls r0, r3
	adds r1, r4, #0x0
	bl _call_via_r2
	adds r0, r5, r0
	pop {r4, r5, r6}
	pop {r1}
	bx r1
_08134C08: .4byte 0x03001038
_08134C0C: .4byte 0x0819832C
_08134C10: .4byte 0x08198220
	.byte 0xF0, 0xB5, 0x57, 0x46, 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0x82, 0x46, 0x89, 0x46, 0x16, 0x1C
	.byte 0x1F, 0x1C, 0x00, 0x2E, 0x00, 0xDC, 0x01, 0x26, 0x00, 0x2F, 0x00, 0xDA, 0x00, 0x27, 0xB7, 0x42
	.byte 0x00, 0xDB, 0x37, 0x1C, 0x19, 0x49, 0x1A, 0x48, 0x09, 0x1A, 0x88, 0x46, 0x19, 0x48, 0x04, 0x68
	.byte 0x44, 0x44, 0x52, 0x46, 0x51, 0x00, 0x51, 0x44, 0x4A, 0x46, 0x50, 0x00, 0x48, 0x44, 0x40, 0x1A
	.byte 0x78, 0x43, 0x31, 0x1C, 0xA5, 0xF0, 0x0E, 0xFF, 0x78, 0x43, 0x31, 0x1C, 0xA5, 0xF0, 0x0A, 0xFF
	.byte 0x05, 0x1C, 0x10, 0x48, 0x04, 0x68, 0x44, 0x44, 0x52, 0x46, 0x48, 0x46, 0x11, 0x1A, 0x78, 0x00
	.byte 0x48, 0x43, 0x31, 0x1C, 0xA5, 0xF0, 0xFE, 0xFE, 0x78, 0x43, 0x31, 0x1C, 0xA5, 0xF0, 0xFA, 0xFE
	.byte 0x78, 0x43, 0x31, 0x1C, 0xA5, 0xF0, 0xF6, 0xFE, 0x55, 0x44, 0x2D, 0x18, 0x28, 0x1C, 0x38, 0xBC
	.byte 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x2C, 0x83, 0x19, 0x08
	.byte 0x20, 0x82, 0x19, 0x08, 0x38, 0x10, 0x00, 0x03
	thumb_func_start sub_8134CAC
sub_8134CAC:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x164
	ldr r3, [r1, #0x00]
	mov r12, r3
	ldr r4, [r2, #0x00]
	str r4, [sp, #0x000]
	mov r5, r12
	muls r5, r4
	str r5, [sp, #0x004]
	ldr r3, [r1, #0x04]
	mov r10, r3
	ldr r4, [r2, #0x10]
	str r4, [sp, #0x008]
	mov r5, r10
	muls r5, r4
	str r5, [sp, #0x00C]
	ldr r3, [r1, #0x08]
	mov r9, r3
	ldr r4, [r2, #0x20]
	str r4, [sp, #0x010]
	mov r5, r9
	muls r5, r4
	str r5, [sp, #0x014]
	ldr r7, [r1, #0x0C]
	ldr r3, [r2, #0x30]
	str r3, [sp, #0x018]
	adds r4, r7, #0x0
	muls r4, r3
	str r4, [sp, #0x01C]
	ldr r5, [r2, #0x04]
	str r5, [sp, #0x020]
	mov r3, r12
	muls r3, r5
	str r3, [sp, #0x024]
	ldr r4, [r2, #0x14]
	str r4, [sp, #0x028]
	mov r5, r10
	muls r5, r4
	str r5, [sp, #0x02C]
	ldr r3, [r2, #0x24]
	str r3, [sp, #0x030]
	mov r4, r9
	muls r4, r3
	str r4, [sp, #0x034]
	ldr r5, [r2, #0x34]
	str r5, [sp, #0x038]
	adds r3, r7, #0x0
	muls r3, r5
	str r3, [sp, #0x03C]
	ldr r4, [r2, #0x08]
	str r4, [sp, #0x040]
	mov r5, r12
	muls r5, r4
	str r5, [sp, #0x044]
	ldr r3, [r2, #0x18]
	str r3, [sp, #0x048]
	mov r4, r10
	muls r4, r3
	str r4, [sp, #0x04C]
	ldr r5, [r2, #0x28]
	str r5, [sp, #0x050]
	mov r3, r9
	muls r3, r5
	str r3, [sp, #0x054]
	ldr r4, [r2, #0x38]
	str r4, [sp, #0x058]
	adds r5, r7, #0x0
	muls r5, r4
	str r5, [sp, #0x05C]
	ldr r3, [r2, #0x0C]
	str r3, [sp, #0x060]
	mov r4, r12
	muls r4, r3
	str r4, [sp, #0x064]
	ldr r5, [r2, #0x1C]
	str r5, [sp, #0x068]
	mov r3, r10
	muls r3, r5
	str r3, [sp, #0x06C]
	ldr r4, [r2, #0x2C]
	str r4, [sp, #0x070]
	mov r5, r9
	muls r5, r4
	str r5, [sp, #0x074]
	ldr r2, [r2, #0x3C]
	str r2, [sp, #0x078]
	adds r3, r7, #0x0
	muls r3, r2
	str r3, [sp, #0x07C]
	ldr r5, [r1, #0x10]
	ldr r2, [sp, #0x000]
	adds r4, r5, #0x0
	muls r4, r2
	str r4, [sp, #0x080]
	ldr r4, [r1, #0x14]
	ldr r5, [sp, #0x008]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x084]
	ldr r3, [r1, #0x18]
	ldr r4, [sp, #0x010]
	adds r2, r3, #0x0
	muls r2, r4
	str r2, [sp, #0x088]
	ldr r2, [r1, #0x1C]
	ldr r3, [sp, #0x018]
	adds r5, r2, #0x0
	muls r5, r3
	str r5, [sp, #0x08C]
	ldr r5, [r1, #0x10]
	ldr r3, [sp, #0x020]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x090]
	ldr r5, [r1, #0x14]
	ldr r3, [sp, #0x028]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x094]
	ldr r5, [r1, #0x18]
	ldr r3, [sp, #0x030]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x098]
	ldr r5, [sp, #0x038]
	adds r4, r2, #0x0
	muls r4, r5
	str r4, [sp, #0x09C]
	ldr r4, [r1, #0x10]
	ldr r5, [sp, #0x040]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0A0]
	ldr r4, [r1, #0x14]
	ldr r5, [sp, #0x048]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0A4]
	ldr r4, [r1, #0x18]
	ldr r5, [sp, #0x050]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0A8]
	ldr r4, [sp, #0x058]
	adds r3, r2, #0x0
	muls r3, r4
	str r3, [sp, #0x0AC]
	ldr r3, [r1, #0x10]
	ldr r4, [sp, #0x060]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0B0]
	ldr r3, [r1, #0x14]
	ldr r4, [sp, #0x068]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0B4]
	ldr r3, [r1, #0x18]
	ldr r4, [sp, #0x070]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0B8]
	ldr r3, [sp, #0x078]
	adds r5, r2, #0x0
	muls r5, r3
	str r5, [sp, #0x0BC]
	ldr r5, [r1, #0x20]
	ldr r2, [sp, #0x000]
	adds r4, r5, #0x0
	muls r4, r2
	str r4, [sp, #0x0C0]
	ldr r4, [r1, #0x24]
	ldr r5, [sp, #0x008]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x158]
	ldr r3, [r1, #0x28]
	ldr r4, [sp, #0x010]
	adds r2, r3, #0x0
	muls r2, r4
	str r2, [sp, #0x0C4]
	ldr r2, [r1, #0x2C]
	ldr r3, [sp, #0x018]
	adds r5, r2, #0x0
	muls r5, r3
	str r5, [sp, #0x0C8]
	ldr r5, [r1, #0x20]
	ldr r3, [sp, #0x020]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x0CC]
	ldr r5, [r1, #0x24]
	ldr r3, [sp, #0x028]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x0D0]
	ldr r5, [r1, #0x28]
	ldr r3, [sp, #0x030]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x0D4]
	ldr r5, [sp, #0x038]
	adds r4, r2, #0x0
	muls r4, r5
	str r4, [sp, #0x0D8]
	ldr r4, [r1, #0x20]
	ldr r5, [sp, #0x040]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0DC]
	ldr r4, [r1, #0x24]
	ldr r5, [sp, #0x048]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0E0]
	ldr r4, [r1, #0x28]
	ldr r5, [sp, #0x050]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x0E4]
	ldr r4, [sp, #0x058]
	adds r3, r2, #0x0
	muls r3, r4
	str r3, [sp, #0x0E8]
	ldr r3, [r1, #0x20]
	ldr r4, [sp, #0x060]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0EC]
	ldr r3, [r1, #0x24]
	ldr r4, [sp, #0x068]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0F0]
	ldr r3, [r1, #0x28]
	ldr r4, [sp, #0x070]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x0F4]
	ldr r3, [sp, #0x078]
	adds r5, r2, #0x0
	muls r5, r3
	str r5, [sp, #0x0F8]
	ldr r4, [r1, #0x30]
	str r4, [sp, #0x0FC]
	ldr r2, [sp, #0x000]
	adds r5, r4, #0x0
	muls r5, r2
	str r5, [sp, #0x100]
	ldr r3, [r1, #0x34]
	str r3, [sp, #0x104]
	ldr r5, [sp, #0x008]
	adds r4, r3, #0x0
	muls r4, r5
	str r4, [sp, #0x108]
	ldr r2, [r1, #0x38]
	ldr r4, [sp, #0x010]
	adds r3, r2, #0x0
	muls r3, r4
	str r3, [sp, #0x10C]
	ldr r1, [r1, #0x3C]
	ldr r3, [sp, #0x018]
	adds r5, r1, #0x0
	muls r5, r3
	str r5, [sp, #0x110]
	ldr r5, [sp, #0x0FC]
	ldr r3, [sp, #0x020]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x114]
	ldr r5, [sp, #0x104]
	ldr r3, [sp, #0x028]
	adds r4, r5, #0x0
	muls r4, r3
	str r4, [sp, #0x118]
	ldr r5, [sp, #0x030]
	adds r4, r2, #0x0
	muls r4, r5
	str r4, [sp, #0x11C]
	ldr r4, [sp, #0x038]
	adds r3, r1, #0x0
	muls r3, r4
	str r3, [sp, #0x120]
	ldr r3, [sp, #0x0FC]
	ldr r4, [sp, #0x040]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x124]
	ldr r3, [sp, #0x104]
	ldr r4, [sp, #0x048]
	adds r5, r3, #0x0
	muls r5, r4
	str r5, [sp, #0x128]
	ldr r3, [sp, #0x050]
	adds r5, r2, #0x0
	muls r5, r3
	str r5, [sp, #0x12C]
	ldr r5, [sp, #0x058]
	adds r4, r1, #0x0
	muls r4, r5
	str r4, [sp, #0x130]
	ldr r4, [sp, #0x0FC]
	ldr r5, [sp, #0x060]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x134]
	ldr r4, [sp, #0x104]
	ldr r5, [sp, #0x068]
	adds r3, r4, #0x0
	muls r3, r5
	str r3, [sp, #0x138]
	ldr r4, [sp, #0x070]
	adds r3, r2, #0x0
	muls r3, r4
	str r3, [sp, #0x15C]
	ldr r2, [sp, #0x078]
	adds r5, r1, #0x0
	muls r5, r2
	str r5, [sp, #0x160]
	ldr r3, [sp, #0x004]
	ldr r4, [sp, #0x00C]
	adds r3, r3, r4
	mov r8, r3
	ldr r5, [sp, #0x014]
	add r8, r5
	ldr r1, [sp, #0x01C]
	add r8, r1
	ldr r2, [sp, #0x024]
	ldr r3, [sp, #0x02C]
	adds r2, r2, r3
	mov r9, r2
	ldr r4, [sp, #0x034]
	add r9, r4
	ldr r5, [sp, #0x03C]
	add r9, r5
	ldr r1, [sp, #0x044]
	ldr r2, [sp, #0x04C]
	adds r1, r1, r2
	mov r10, r1
	ldr r3, [sp, #0x054]
	add r10, r3
	ldr r4, [sp, #0x05C]
	add r10, r4
	ldr r5, [sp, #0x064]
	ldr r1, [sp, #0x06C]
	adds r5, r5, r1
	mov r12, r5
	ldr r2, [sp, #0x074]
	add r12, r2
	ldr r3, [sp, #0x07C]
	add r12, r3
	ldr r4, [sp, #0x080]
	ldr r5, [sp, #0x084]
	adds r3, r4, r5
	ldr r1, [sp, #0x088]
	adds r3, r3, r1
	ldr r2, [sp, #0x08C]
	adds r3, r3, r2
	ldr r5, [sp, #0x090]
	ldr r1, [sp, #0x094]
	adds r4, r5, r1
	ldr r2, [sp, #0x098]
	adds r4, r4, r2
	ldr r5, [sp, #0x09C]
	adds r4, r4, r5
	ldr r1, [sp, #0x0A0]
	ldr r2, [sp, #0x0A4]
	adds r5, r1, r2
	ldr r1, [sp, #0x0A8]
	adds r5, r5, r1
	ldr r2, [sp, #0x0AC]
	adds r5, r5, r2
	ldr r1, [sp, #0x0B0]
	ldr r2, [sp, #0x0B4]
	adds r6, r1, r2
	ldr r1, [sp, #0x0B8]
	adds r6, r6, r1
	ldr r2, [sp, #0x0BC]
	adds r6, r6, r2
	ldr r1, [sp, #0x0C0]
	ldr r2, [sp, #0x158]
	adds r7, r1, r2
	ldr r1, [sp, #0x0C4]
	adds r7, r7, r1
	ldr r2, [sp, #0x0C8]
	adds r7, r7, r2
	ldr r1, [sp, #0x0CC]
	ldr r2, [sp, #0x0D0]
	adds r1, r1, r2
	str r1, [sp, #0x13C]
	ldr r2, [sp, #0x0D4]
	adds r1, r1, r2
	ldr r2, [sp, #0x0D8]
	adds r1, r1, r2
	str r1, [sp, #0x13C]
	ldr r1, [sp, #0x0DC]
	ldr r2, [sp, #0x0E0]
	adds r1, r1, r2
	str r1, [sp, #0x140]
	ldr r2, [sp, #0x0E4]
	adds r1, r1, r2
	ldr r2, [sp, #0x0E8]
	adds r1, r1, r2
	str r1, [sp, #0x140]
	ldr r1, [sp, #0x0EC]
	ldr r2, [sp, #0x0F0]
	adds r1, r1, r2
	str r1, [sp, #0x144]
	ldr r2, [sp, #0x0F4]
	adds r1, r1, r2
	ldr r2, [sp, #0x0F8]
	adds r1, r1, r2
	str r1, [sp, #0x144]
	ldr r1, [sp, #0x100]
	ldr r2, [sp, #0x108]
	adds r1, r1, r2
	str r1, [sp, #0x148]
	ldr r2, [sp, #0x10C]
	adds r1, r1, r2
	ldr r2, [sp, #0x110]
	adds r1, r1, r2
	str r1, [sp, #0x148]
	ldr r1, [sp, #0x114]
	ldr r2, [sp, #0x118]
	adds r1, r1, r2
	str r1, [sp, #0x14C]
	ldr r2, [sp, #0x11C]
	adds r1, r1, r2
	ldr r2, [sp, #0x120]
	adds r1, r1, r2
	str r1, [sp, #0x14C]
	ldr r1, [sp, #0x124]
	ldr r2, [sp, #0x128]
	adds r1, r1, r2
	str r1, [sp, #0x150]
	ldr r2, [sp, #0x12C]
	adds r1, r1, r2
	ldr r2, [sp, #0x130]
	adds r1, r1, r2
	str r1, [sp, #0x150]
	ldr r1, [sp, #0x134]
	ldr r2, [sp, #0x138]
	adds r1, r1, r2
	str r1, [sp, #0x154]
	ldr r2, [sp, #0x15C]
	adds r1, r1, r2
	ldr r2, [sp, #0x160]
	adds r1, r1, r2
	str r1, [sp, #0x154]
	ldr r1, _08135080 @ =0x08CDC470
	str r1, [r0, #0x40]
	mov r1, r8
	str r1, [r0, #0x00]
	mov r2, r9
	str r2, [r0, #0x04]
	mov r1, r10
	str r1, [r0, #0x08]
	mov r2, r12
	str r2, [r0, #0x0C]
	str r3, [r0, #0x10]
	str r4, [r0, #0x14]
	str r5, [r0, #0x18]
	str r6, [r0, #0x1C]
	str r7, [r0, #0x20]
	ldr r3, [sp, #0x13C]
	str r3, [r0, #0x24]
	ldr r4, [sp, #0x140]
	str r4, [r0, #0x28]
	ldr r5, [sp, #0x144]
	str r5, [r0, #0x2C]
	ldr r1, [sp, #0x148]
	str r1, [r0, #0x30]
	ldr r2, [sp, #0x14C]
	str r2, [r0, #0x34]
	ldr r3, [sp, #0x150]
	str r3, [r0, #0x38]
	ldr r4, [sp, #0x154]
	str r4, [r0, #0x3C]
	add sp, #0x164
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
_08135080: .4byte 0x08CDC470
	thumb_func_start sub_8135084
sub_8135084:
	push {r4, r5, r6, lr}
	add sp, #-0x088
	adds r4, r0, #0x0
	movs r0, #0x00
	movs r6, #0x80
	lsls r6, r6, #0x01
	ldr r5, _0813510C @ =0x08CDC470
	str r5, [sp, #0x040]
	str r1, [sp, #0x000]
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	str r0, [sp, #0x00C]
	str r0, [sp, #0x010]
	str r2, [sp, #0x014]
	str r0, [sp, #0x018]
	str r0, [sp, #0x01C]
	str r0, [sp, #0x020]
	str r0, [sp, #0x024]
	str r3, [sp, #0x028]
	str r0, [sp, #0x02C]
	str r0, [sp, #0x030]
	str r0, [sp, #0x034]
	str r0, [sp, #0x038]
	str r6, [sp, #0x03C]
	add r0, sp, #0x044
	adds r1, r4, #0x0
	mov r2, sp
	bl sub_8134CAC
	add r1, sp, #0x044
	ldr r0, [sp, #0x044]
	str r0, [r4, #0x00]
	ldr r0, [sp, #0x048]
	str r0, [r4, #0x04]
	ldr r0, [sp, #0x04C]
	str r0, [r4, #0x08]
	ldr r0, [sp, #0x050]
	str r0, [r4, #0x0C]
	ldr r0, [sp, #0x054]
	str r0, [r4, #0x10]
	ldr r0, [sp, #0x058]
	str r0, [r4, #0x14]
	ldr r0, [sp, #0x05C]
	str r0, [r4, #0x18]
	ldr r0, [sp, #0x060]
	str r0, [r4, #0x1C]
	ldr r0, [sp, #0x064]
	str r0, [r4, #0x20]
	ldr r0, [sp, #0x068]
	str r0, [r4, #0x24]
	ldr r0, [sp, #0x06C]
	str r0, [r4, #0x28]
	ldr r0, [sp, #0x070]
	str r0, [r4, #0x2C]
	ldr r0, [sp, #0x074]
	str r0, [r4, #0x30]
	ldr r0, [sp, #0x078]
	str r0, [r4, #0x34]
	ldr r0, [sp, #0x07C]
	str r0, [r4, #0x38]
	ldr r0, [r1, #0x3C]
	str r0, [r4, #0x3C]
	str r5, [r1, #0x40]
	str r5, [sp, #0x040]
	add sp, #0x088
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_0813510C: .4byte 0x08CDC470
	thumb_func_start sub_8135110
sub_8135110:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x198
	adds r7, r0, #0x0
	ldr r0, _081352A8 @ =0x08198504
	mov r8, r0
	movs r6, #0xFF
	ands r1, r6
	lsls r4, r1, #0x01
	adds r0, r4, r0
	movs r5, #0x00
	ldsh r1, [r0, r5]
	cmp r1, #0x00
	bge _08135134
	adds r1, #0x3F
_08135134:
	asrs r1, r1, #0x06
	mov r12, r1
	ldr r5, _081352AC @ =0x08198584
	adds r0, r4, r5
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08135146
	adds r0, #0x3F
_08135146:
	asrs r0, r0, #0x06
	mov r9, r0
	ands r2, r6
	lsls r2, r2, #0x01
	mov r4, r8
	adds r0, r2, r4
	movs r4, #0x00
	ldsh r1, [r0, r4]
	cmp r1, #0x00
	bge _0813515C
	adds r1, #0x3F
_0813515C:
	asrs r1, r1, #0x06
	mov r10, r1
	adds r0, r2, r5
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _0813516C
	adds r0, #0x3F
_0813516C:
	asrs r4, r0, #0x06
	ands r3, r6
	lsls r3, r3, #0x01
	mov r2, r8
	adds r0, r3, r2
	movs r2, #0x00
	ldsh r1, [r0, r2]
	cmp r1, #0x00
	bge _08135180
	adds r1, #0x3F
_08135180:
	asrs r1, r1, #0x06
	mov r8, r1
	adds r0, r3, r5
	movs r5, #0x00
	ldsh r0, [r0, r5]
	cmp r0, #0x00
	bge _08135190
	adds r0, #0x3F
_08135190:
	asrs r3, r0, #0x06
	mov r0, r12
	negs r1, r0
	movs r2, #0x80
	lsls r2, r2, #0x01
	movs r0, #0x00
	ldr r6, _081352B0 @ =0x08CDC470
	str r6, [sp, #0x040]
	str r2, [sp, #0x000]
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	str r0, [sp, #0x00C]
	str r0, [sp, #0x010]
	mov r5, r9
	str r5, [sp, #0x014]
	mov r5, r12
	str r5, [sp, #0x018]
	str r0, [sp, #0x01C]
	str r0, [sp, #0x020]
	str r1, [sp, #0x024]
	mov r1, r9
	str r1, [sp, #0x028]
	str r0, [sp, #0x02C]
	str r0, [sp, #0x030]
	str r0, [sp, #0x034]
	str r0, [sp, #0x038]
	str r2, [sp, #0x03C]
	mov r5, r10
	negs r1, r5
	add r5, sp, #0x044
	str r6, [r5, #0x40]
	str r4, [sp, #0x044]
	str r0, [r5, #0x04]
	str r1, [sp, #0x04C]
	str r0, [r5, #0x0C]
	str r0, [r5, #0x10]
	str r2, [r5, #0x14]
	str r0, [r5, #0x18]
	str r0, [r5, #0x1C]
	mov r1, r10
	str r1, [sp, #0x064]
	str r0, [r5, #0x24]
	str r4, [sp, #0x06C]
	str r0, [r5, #0x2C]
	str r0, [r5, #0x30]
	str r0, [r5, #0x34]
	str r0, [r5, #0x38]
	str r2, [r5, #0x3C]
	mov r4, r8
	negs r4, r4
	mov r9, r4
	add r4, sp, #0x088
	str r6, [r4, #0x40]
	str r3, [r4, #0x00]
	mov r1, r8
	str r1, [r4, #0x04]
	str r0, [r4, #0x08]
	str r0, [r4, #0x0C]
	mov r1, r9
	str r1, [r4, #0x10]
	str r3, [r4, #0x14]
	str r0, [r4, #0x18]
	str r0, [r4, #0x1C]
	str r0, [r4, #0x20]
	str r0, [r4, #0x24]
	str r2, [r4, #0x28]
	str r0, [r4, #0x2C]
	str r0, [r4, #0x30]
	str r0, [r4, #0x34]
	str r0, [r4, #0x38]
	str r2, [r4, #0x3C]
	adds r2, #0x10
	add r2, sp
	mov r9, r2
	mov r0, r9
	adds r1, r4, #0x0
	mov r2, sp
	bl sub_8134CAC
	add r0, sp, #0x0CC
	mov r8, r0
	mov r1, r9
	adds r2, r5, #0x0
	bl sub_8134CAC
	add r0, sp, #0x154
	adds r1, r7, #0x0
	mov r2, r8
	bl sub_8134CAC
	add r0, sp, #0x154
	ldr r1, [r0, #0x00]
	str r1, [r7, #0x00]
	ldr r1, [r0, #0x04]
	str r1, [r7, #0x04]
	ldr r1, [r0, #0x08]
	str r1, [r7, #0x08]
	ldr r1, [r0, #0x0C]
	str r1, [r7, #0x0C]
	ldr r1, [r0, #0x10]
	str r1, [r7, #0x10]
	ldr r1, [r0, #0x14]
	str r1, [r7, #0x14]
	ldr r1, [r0, #0x18]
	str r1, [r7, #0x18]
	ldr r1, [r0, #0x1C]
	str r1, [r7, #0x1C]
	ldr r1, [r0, #0x20]
	str r1, [r7, #0x20]
	ldr r1, [r0, #0x24]
	str r1, [r7, #0x24]
	ldr r1, [r0, #0x28]
	str r1, [r7, #0x28]
	ldr r1, [r0, #0x2C]
	str r1, [r7, #0x2C]
	ldr r1, [r0, #0x30]
	str r1, [r7, #0x30]
	ldr r1, [r0, #0x34]
	str r1, [r7, #0x34]
	ldr r1, [r0, #0x38]
	str r1, [r7, #0x38]
	ldr r1, [r0, #0x3C]
	str r1, [r7, #0x3C]
	str r6, [r0, #0x40]
	mov r1, r8
	str r6, [r1, #0x40]
	mov r2, r9
	str r6, [r2, #0x40]
	str r6, [r4, #0x40]
	str r6, [r5, #0x40]
	str r6, [sp, #0x040]
	add sp, #0x198
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_081352A8: .4byte 0x08198504
_081352AC: .4byte 0x08198584
_081352B0: .4byte 0x08CDC470
	thumb_func_start sub_81352B4
sub_81352B4:
	push {r4, r5, r6, r7, lr}
	mov r7, r10
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	add sp, #-0x198
	adds r7, r0, #0x0
	ldr r0, _0813544C @ =0x08198504
	mov r8, r0
	movs r6, #0xFF
	ands r1, r6
	lsls r4, r1, #0x01
	adds r0, r4, r0
	movs r5, #0x00
	ldsh r1, [r0, r5]
	cmp r1, #0x00
	bge _081352D8
	adds r1, #0x3F
_081352D8:
	asrs r1, r1, #0x06
	mov r12, r1
	ldr r5, _08135450 @ =0x08198584
	adds r0, r4, r5
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _081352EA
	adds r0, #0x3F
_081352EA:
	asrs r0, r0, #0x06
	mov r9, r0
	ands r2, r6
	lsls r2, r2, #0x01
	mov r4, r8
	adds r0, r2, r4
	movs r4, #0x00
	ldsh r1, [r0, r4]
	cmp r1, #0x00
	bge _08135300
	adds r1, #0x3F
_08135300:
	asrs r1, r1, #0x06
	mov r10, r1
	adds r0, r2, r5
	movs r1, #0x00
	ldsh r0, [r0, r1]
	cmp r0, #0x00
	bge _08135310
	adds r0, #0x3F
_08135310:
	asrs r4, r0, #0x06
	ands r3, r6
	lsls r3, r3, #0x01
	mov r2, r8
	adds r0, r3, r2
	movs r2, #0x00
	ldsh r1, [r0, r2]
	cmp r1, #0x00
	bge _08135324
	adds r1, #0x3F
_08135324:
	asrs r1, r1, #0x06
	mov r8, r1
	adds r0, r3, r5
	movs r5, #0x00
	ldsh r0, [r0, r5]
	cmp r0, #0x00
	bge _08135334
	adds r0, #0x3F
_08135334:
	asrs r3, r0, #0x06
	mov r0, r12
	negs r1, r0
	movs r2, #0x80
	lsls r2, r2, #0x01
	movs r0, #0x00
	ldr r6, _08135454 @ =0x08CDC470
	str r6, [sp, #0x040]
	str r2, [sp, #0x000]
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	str r0, [sp, #0x00C]
	str r0, [sp, #0x010]
	mov r5, r9
	str r5, [sp, #0x014]
	mov r5, r12
	str r5, [sp, #0x018]
	str r0, [sp, #0x01C]
	str r0, [sp, #0x020]
	str r1, [sp, #0x024]
	mov r1, r9
	str r1, [sp, #0x028]
	str r0, [sp, #0x02C]
	str r0, [sp, #0x030]
	str r0, [sp, #0x034]
	str r0, [sp, #0x038]
	str r2, [sp, #0x03C]
	mov r5, r10
	negs r1, r5
	add r5, sp, #0x044
	str r6, [r5, #0x40]
	str r4, [sp, #0x044]
	str r0, [r5, #0x04]
	str r1, [sp, #0x04C]
	str r0, [r5, #0x0C]
	str r0, [r5, #0x10]
	str r2, [r5, #0x14]
	str r0, [r5, #0x18]
	str r0, [r5, #0x1C]
	mov r1, r10
	str r1, [sp, #0x064]
	str r0, [r5, #0x24]
	str r4, [sp, #0x06C]
	str r0, [r5, #0x2C]
	str r0, [r5, #0x30]
	str r0, [r5, #0x34]
	str r0, [r5, #0x38]
	str r2, [r5, #0x3C]
	mov r4, r8
	negs r4, r4
	mov r9, r4
	add r4, sp, #0x088
	str r6, [r4, #0x40]
	str r3, [r4, #0x00]
	mov r1, r8
	str r1, [r4, #0x04]
	str r0, [r4, #0x08]
	str r0, [r4, #0x0C]
	mov r1, r9
	str r1, [r4, #0x10]
	str r3, [r4, #0x14]
	str r0, [r4, #0x18]
	str r0, [r4, #0x1C]
	str r0, [r4, #0x20]
	str r0, [r4, #0x24]
	str r2, [r4, #0x28]
	str r0, [r4, #0x2C]
	str r0, [r4, #0x30]
	str r0, [r4, #0x34]
	str r0, [r4, #0x38]
	str r2, [r4, #0x3C]
	adds r2, #0x10
	add r2, sp
	mov r9, r2
	mov r0, r9
	adds r1, r5, #0x0
	mov r2, sp
	bl sub_8134CAC
	add r0, sp, #0x0CC
	mov r8, r0
	mov r1, r9
	adds r2, r4, #0x0
	bl sub_8134CAC
	add r0, sp, #0x154
	adds r1, r7, #0x0
	mov r2, r8
	bl sub_8134CAC
	add r0, sp, #0x154
	ldr r1, [r0, #0x00]
	str r1, [r7, #0x00]
	ldr r1, [r0, #0x04]
	str r1, [r7, #0x04]
	ldr r1, [r0, #0x08]
	str r1, [r7, #0x08]
	ldr r1, [r0, #0x0C]
	str r1, [r7, #0x0C]
	ldr r1, [r0, #0x10]
	str r1, [r7, #0x10]
	ldr r1, [r0, #0x14]
	str r1, [r7, #0x14]
	ldr r1, [r0, #0x18]
	str r1, [r7, #0x18]
	ldr r1, [r0, #0x1C]
	str r1, [r7, #0x1C]
	ldr r1, [r0, #0x20]
	str r1, [r7, #0x20]
	ldr r1, [r0, #0x24]
	str r1, [r7, #0x24]
	ldr r1, [r0, #0x28]
	str r1, [r7, #0x28]
	ldr r1, [r0, #0x2C]
	str r1, [r7, #0x2C]
	ldr r1, [r0, #0x30]
	str r1, [r7, #0x30]
	ldr r1, [r0, #0x34]
	str r1, [r7, #0x34]
	ldr r1, [r0, #0x38]
	str r1, [r7, #0x38]
	ldr r1, [r0, #0x3C]
	str r1, [r7, #0x3C]
	str r6, [r0, #0x40]
	mov r1, r8
	str r6, [r1, #0x40]
	mov r2, r9
	str r6, [r2, #0x40]
	str r6, [r4, #0x40]
	str r6, [r5, #0x40]
	str r6, [sp, #0x040]
	add sp, #0x198
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov r10, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_0813544C: .4byte 0x08198504
_08135450: .4byte 0x08198584
_08135454: .4byte 0x08CDC470
	thumb_func_start sub_8135458
sub_8135458:
	push {r4, r5, r6, lr}
	add sp, #-0x088
	adds r4, r0, #0x0
	movs r5, #0x80
	lsls r5, r5, #0x01
	movs r0, #0x00
	ldr r6, _081354E0 @ =0x08CDC470
	str r6, [sp, #0x040]
	str r5, [sp, #0x000]
	str r0, [sp, #0x004]
	str r0, [sp, #0x008]
	str r0, [sp, #0x00C]
	str r0, [sp, #0x010]
	str r5, [sp, #0x014]
	str r0, [sp, #0x018]
	str r0, [sp, #0x01C]
	str r0, [sp, #0x020]
	str r0, [sp, #0x024]
	str r5, [sp, #0x028]
	str r0, [sp, #0x02C]
	str r1, [sp, #0x030]
	str r2, [sp, #0x034]
	str r3, [sp, #0x038]
	str r5, [sp, #0x03C]
	add r0, sp, #0x044
	adds r1, r4, #0x0
	mov r2, sp
	bl sub_8134CAC
	add r1, sp, #0x044
	ldr r0, [sp, #0x044]
	str r0, [r4, #0x00]
	ldr r0, [sp, #0x048]
	str r0, [r4, #0x04]
	ldr r0, [sp, #0x04C]
	str r0, [r4, #0x08]
	ldr r0, [sp, #0x050]
	str r0, [r4, #0x0C]
	ldr r0, [sp, #0x054]
	str r0, [r4, #0x10]
	ldr r0, [sp, #0x058]
	str r0, [r4, #0x14]
	ldr r0, [sp, #0x05C]
	str r0, [r4, #0x18]
	ldr r0, [sp, #0x060]
	str r0, [r4, #0x1C]
	ldr r0, [sp, #0x064]
	str r0, [r4, #0x20]
	ldr r0, [sp, #0x068]
	str r0, [r4, #0x24]
	ldr r0, [sp, #0x06C]
	str r0, [r4, #0x28]
	ldr r0, [sp, #0x070]
	str r0, [r4, #0x2C]
	ldr r0, [sp, #0x074]
	str r0, [r4, #0x30]
	ldr r0, [sp, #0x078]
	str r0, [r4, #0x34]
	ldr r0, [sp, #0x07C]
	str r0, [r4, #0x38]
	ldr r0, [r1, #0x3C]
	str r0, [r4, #0x3C]
	str r6, [r1, #0x40]
	str r6, [sp, #0x040]
	add sp, #0x088
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_081354E0: .4byte 0x08CDC470
	thumb_func_start __7Model3D
__7Model3D:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r7, r0, #0x0
	movs r0, #0x0C
	adds r0, r0, r7
	mov r8, r0
	ldr r4, _08135564 @ =0x08CDC480
	str r4, [r0, #0x10]
	bl reset__8Vector3D
	adds r6, r7, #0x0
	adds r6, #0x20
	str r4, [r6, #0x10]
	adds r0, r6, #0x0
	bl reset__8Vector3D
	adds r5, r7, #0x0
	adds r5, #0x34
	str r4, [r5, #0x10]
	adds r0, r5, #0x0
	bl reset__8Vector3D
	adds r0, r7, #0x0
	adds r0, #0x48
	ldr r4, _08135568 @ =0x08CDC470
	str r4, [r0, #0x40]
	bl sub_8135F40
	adds r0, r7, #0x0
	adds r0, #0x8C
	str r4, [r0, #0x40]
	bl sub_8135F40
	movs r0, #0x00
	str r0, [r7, #0x00]
	str r0, [r7, #0x04]
	str r0, [r7, #0x08]
	str r0, [r7, #0x0C]
	mov r1, r8
	str r0, [r1, #0x04]
	str r0, [r1, #0x08]
	str r0, [r7, #0x20]
	str r0, [r6, #0x04]
	str r0, [r6, #0x08]
	str r0, [r7, #0x34]
	str r0, [r5, #0x04]
	str r0, [r5, #0x08]
	adds r1, r7, #0x0
	adds r1, #0xD4
	str r0, [r1, #0x00]
	adds r1, #0x08
	str r0, [r1, #0x00]
	subs r1, #0x0C
	str r0, [r1, #0x00]
	adds r1, #0x08
	str r0, [r1, #0x00]
	adds r0, r7, #0x0
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.byte 0x00, 0x00
_08135564: .4byte 0x08CDC480
_08135568: .4byte 0x08CDC470
