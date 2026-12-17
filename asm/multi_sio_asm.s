	.include "asm/macros.inc"
	.include "constants/constants.inc"

	.syntax unified
	.text

	.global MultiSioRecvBufChange_start
MultiSioRecvBufChange_start:

	arm_func_start MultiSioRecvBufChange
MultiSioRecvBufChange: @ 0x080003A4
	push {r8, r9, r10, r11}
	mov r12, #REG_BASE
	ldr r11, =gMultiSioArea
	ldr r11, [r11]
	add r10, r11, #0x28
	mov r9, #1

	@ *(vu8 *)REG_ADDR_IME = 0
	mov r8, #0
	strb r8, [r12, #OFFSET_REG_IME]

	@ gMultiSioArea->recvCheckBufp <-> gMultiSioArea->lastRecvBufp
	ldm r10, {r0, r1}
	stm r10!, {r1}
	stm r10!, {r0}

	@ r0 = gMultiSioArea->syncRecvFlag
	ldrb r0, [r11, #5]

	@ gMultiSioArea->syncRecvFlag = FALSE;
	strb r8, [r11, #5]

	@ *(vu8 *)REG_ADDR_IME = 1
	strb r9, [r12, #OFFSET_REG_IME]

	@ return r0 (old gMultiSioArea->syncRecvFlag)
	pop {r8, r9, r10, r11}
	bx lr
	.align 2, 0
	.pool

	.global MultiSioRecvBufChange_end
MultiSioRecvBufChange_end:

	.global MultiSioIntr_start
MultiSioIntr_start:

	arm_func_start MultiSioIntr
MultiSioIntr: @ 0x080003E8
	@ u64 recv = *(u64 *)REG_ADDR_SIOMLT_RECV
	mov r12, #REG_BASE
	add r12, r12, #OFFSET_REG_SIOMLT_RECV
	ldm r12, {r0, r1}
	push {r7, r8, r9, r10, r11}
	ldr r11, =gMultiSioArea
	ldr r11, [r11]
	mov r8, #0xfe
	add r8, r8, #0xfe00
	push {r0, r1}

	@ gMultiSioArea->error = SIO_MULTI_CNT->error
	mov r0, #1
	ldrh r1, [r12, #OFFSET_REG_SIOCNT - OFFSET_REG_SIOMLT_RECV]
	and r1, r0, r1, lsr #6
	strb r1, [r11, #7]

	@ sendBufCounter = gMultiSioArea->sendBufCounter
	ldr r9, [r11, #0x14]
	@ recvBufCounter = gMultiSioArea->recvBufCounter
	ldr r10, [r11, #0x18]

	@ if ((u16*)recv)[0] == 0xFEFE && recvBufCounter > 18:
	ldrh r2, [sp, #0]
	cmp r2, r8
	bne _0800048C
	cmp r10, #0x12
	ble _0800048C
	@   recvBufCounter = -2
	mvn r10, #1
	@   gMultiSioArea->currentRecvBufp <-> gMultiSioArea->lastRecvBufp
	ldr r0, [r11, #0x28]
	ldr r1, [r11, #0x24]
	str r0, [r11, #0x24]
	str r1, [r11, #0x28]

	@   BUG: missing `cmp` after `ldrb r0`. The beq is never taken, due to the previous ble.
	@   Intended psuedocode is supposed to be
	@   `if gMultiSioArea->sendReadyFlag != 0:`
	mov r2, #0
	ldrb r0, [r11, #4]
	beq _08000470
	@   gMultiSioArea->currentSendBufp <-> gMultiSioArea->nextSendBufp
	ldr r0, [r11, #0x1c]
	ldr r1, [r11, #0x20]
	str r0, [r11, #0x20]
	str r1, [r11, #0x1c]
	@   gMultiSioArea->sendReadyFlag = 0
	strb r2, [r11, #4]
	@   sendBufCounter = 0
	mov r9, #0

_08000470:
	@   REG_IME = 0
	strh r2, [r12, #OFFSET_REG_IME - OFFSET_REG_SIOMLT_RECV]
	@   INTR_CHECK |= INTR_FLAG_SERIAL
	ldr r1, =INTR_CHECK
	ldrh r0, [r1]
	orr r0, r0, #INTR_FLAG_SERIAL
	strh r0, [r1]
	@   REG_IME = 1
	mov r3, #1
	strh r3, [r12, #OFFSET_REG_IME - OFFSET_REG_SIOMLT_RECV]

_0800048C:
	@ if sendBufCounter <= 18:
	cmp r9, #0x12
	@   SIO_MULTI_CNT->data = gMultiSioArea->currentSendBufp[sendBufCounter / sizeof(u16)]
	ldrle r0, [r11, #0x20]
	ldrhle r1, [r0, r9]
	strhle r1, [r12, #OFFSET_REG_SIOMLT_SEND - OFFSET_REG_SIOMLT_RECV]

	@ if sendBufCounter < 22:
	cmp r9, #0x16
	@   sendBufCounter += 2
	addlt r9, r9, #2

	@ if recvBufCounter >= 0:
	cmp r10, #0
	addlt sp, sp, #8
	blt _080004D8
	@   r7 = (u16*)(&gMultiSioArea->currentRecvBufp[recvBufCounter / sizeof(u16)])
	@   for (r8 = 0; r8 < 4; r8++):
	mov r8, #3
	ldr r7, [r11, #0x24]
	add r7, r7, r10
_080004BC:
	@     r7[(r8 * sizeof(struct MultiSioPacket)) / sizeof(u16)] = ((u16*)recv)[r8]
	ldrh r0, [sp], #2
	strh r0, [r7], #0x18
	subs r8, r8, #1
	bge _080004BC
	@   if recvBufCounter == 18:
	cmp r10, #0x12
	@     gMultiSioArea->syncRecvFlag = TRUE
	moveq r0, #1
	strbeq r0, [r11, #5]

_080004D8:
	@ if recvBufCounter < 22:
	cmp r10, #0x16
	@   recvBufCounter += 2
	addlt r10, r10, #2

	ldrb r0, [r11, #0]
	@ if recvBufCounter (before increment) != 22:
	movne r2, #0
	@   REG_TM3CNT_H = 0
	strhne r2, [r12, #OFFSET_REG_TM3CNT_H - OFFSET_REG_SIOMLT_RECV]

	@ if sendBufCounter < 22 && gMultiSioArea->type != MULTI_SIO_CHILD:
	cmp r9, #0x16
	bge _08000510
	cmp r0, #0
	beq _08000510
	@   REG_SIOCNT |= SIO_ENABLE
	ldrh r1, [r12, #OFFSET_REG_SIOCNT - OFFSET_REG_SIOMLT_RECV]
	orr r1, r1, #SIO_ENABLE
	strh r1, [r12, #OFFSET_REG_SIOCNT - OFFSET_REG_SIOMLT_RECV]
	@   REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_1CLK
	mov r2, #0xc0
	strh r2, [r12, #OFFSET_REG_TM3CNT_H - OFFSET_REG_SIOMLT_RECV]

_08000510:
	@ gMultiSioArea->sendBufCounter = sendBufCounter
	str r9, [r11, #0x14]
	@ gMultiSioArea->recvBufCounter = recvBufCounter
	str r10, [r11, #0x18]
	@ gMultiSioArea->serialIntrFinished = TRUE
	mov r0, #1
	strb r0, [r11, #9]
	pop {r7, r8, r9, r10, r11}
	bx lr
	.align 2, 0
	.pool

	.global MultiSioIntr_end
MultiSioIntr_end:

	@ Meaningless, differs per build (end of the original object file)
_08000530:
	.byte 0x42, 0xA5, 0x54, 0xF1
