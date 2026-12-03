	.include "asm/macros.inc"

	.syntax unified
	.text

@ void decompress(void* src, void* dest)
@
@ Decompresses src to dest. initDecompressJobs copies this routine to RAM (gDecompress), so it has to be
@ position independent.
@
@ src starts with the decompressed size, which is skipped here (see getDecompressedSize). Then commands
@ follow, each starting with a byte:
@   0LLLLLDD DDDDDDDD  copy LLLLL + 2 bytes from dest - 0x400 + DDDDDDDDDD (0x7F 0xFF: end of the data)
@   100NNNNN           copy the next NNNNN + 1 bytes
@   101NNNNN           NNNNN + 1 times: a 0, then the next byte
@   110NNNNN VVVVVVVV  NNNNN + 2 times the byte VVVVVVVV
@   111NNNNN           NNNNN + 1 zeros (NNNNN < 31)
@   11111111 NNNNNNNN  NNNNNNNN + 32 zeros
@
@ r0 = src, r1 = dest, r2 = command, r4 = 2, r5 = bytes left, r8 = -0x400, r9 = 0, r10 = 1
	arm_func_start decompress
decompress: @ 0x08000534
	push {r4, r5, r6, r7, r8, r9, r10, r11}
	stmfd sp!, {lr}
	b _08000548
@ Second entry point, 12 bytes after the first, for runDecompressJobs: the return address is in r2, because
@ lr is lost when VBlank suspends the idle task (asm/idle_task.s)
_08000540:
	push {r4, r5, r6, r7, r8, r9, r10, r11}
	stmfd sp!, {r2}
_08000548:
	mov r9, #0
	mov r10, #1
	mov r4, #2
	ldrb r2, [r0], r10
	lsr r2, r2, #6
	add r0, r0, r2
	mvn r8, r9
	lsl r8, r8, #10
_08000568: @ Next command
	ldrb r2, [r0], r10
	lsrs r12, r2, #7
	beq _080005FC
	and r5, r2, #0x1F
	add r5, r5, r10
	and r12, r2, #0x60
	teq r12, #0
	beq _080005B8
	teq r12, #0x20
	beq _080005CC
	teq r12, #0x40
	beq _080005E4
	teq r2, #0xFF
	bne _080005A8
	ldrb r3, [r0], r10
	add r5, r3, #32
_080005A8: @ Zeros
	strb r9, [r1], r10
	subs r5, r5, r10
	bne _080005A8
	b _08000568
_080005B8: @ Uncompressed bytes
	ldrb r12, [r0], r10
	strb r12, [r1], r10
	subs r5, r5, r10
	bne _080005B8
	b _08000568
_080005CC: @ Uncompressed bytes with a 0 before each of them
	strb r9, [r1], r10
	ldrb r12, [r0], r10
	strb r12, [r1], r10
	subs r5, r5, r10
	bne _080005CC
	b _08000568
_080005E4: @ Repeated byte
	ldrb r3, [r0], r10
	add r5, r5, r10
_080005EC:
	strb r3, [r1], r10
	subs r5, r5, r10
	bne _080005EC
	b _08000568
_080005FC: @ Copy of earlier output
	ldrb r3, [r0], r10
	teq r2, #0x7F
	teqeq r3, #0xFF
	beq _08000630
	and r12, r2, #3
	orr r3, r3, r12, lsl #8
	orr r3, r3, r8
	add r5, r4, r2, lsr #2
_0800061C:
	ldrb r12, [r1, r3]
	strb r12, [r1], r10
	subs r5, r5, r10
	bne _0800061C
	b _08000568
_08000630: @ End of the data
	ldmfd sp!, {r0}
	pop {r4, r5, r6, r7, r8, r9, r10, r11}
	bx r0
	arm_func_end decompress

	.global decompressEnd
decompressEnd:

@ void runDecompressJobs()
@
@ Idle task (gIdleTask) that runs the decompression jobs in the queue (gDecompressJobs) until there are
@ none left. VBlank can suspend it at any point.
	arm_func_start runDecompressJobs
runDecompressJobs: @ 0x0800063C
	push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
	ldr r7, _080006F0 @ =gDecompressJobs
	ldr r6, _080006F4 @ =gDecompressJobIndex
	ldr r5, _080006F8 @ =gDecompressJobCount
	ldrb r0, [r5]
_08000650:
	cmp r0, #0
	beq _080006E4
	ldrb r0, [r6]
	lsl r0, r0, #2
	add r4, r0, r7
	ldr r3, [r4]
	ldr r0, [r3, #4] @ src
	ldr r1, [r3, #8] @ dest
	mov r2, pc
	add r2, r2, #16 @ Return address: _08000688
	ldr r3, _080006FC @ =gDecompress
	ldr r3, [r3]
	add r3, r3, #12 @ _08000540 in the copy in RAM
	bx r3
_08000688:
	ldr r3, [r4]
	ldr r12, [r3, #12] @ onFinished
	cmp r12, #0
	beq _080006B4
@ //! \bug r4 pointed to the queue entry and now points to REG_IME, so the code below doesn't remove the
@ job from the queue, but disables the interrupts. The function may also have changed r3 (the job).
	ldr r4, _08000700 @ =REG_IME
	mov r0, #0
	strh r0, [r4]
	mov lr, pc
	bx r12
	mov r0, #1
	strh r0, [r4]
_080006B4:
	mov r0, #0
	str r0, [r3] @ status = DECOMPRESS_JOB_DONE
	str r0, [r4]
	ldrb r0, [r6]
	add r0, r0, #1
	mov r1, #31
	and r0, r0, r1
	strb r0, [r6]
	ldrb r0, [r5]
	sub r0, r0, #1
	strb r0, [r5]
	b _08000650
_080006E4:
	pop {r4, r5, r6, r7, r8, r9, r10, r11}
	ldmfd sp!, {r0}
	bx r0
	.align 2, 0
_080006F0: .4byte gDecompressJobs
_080006F4: .4byte gDecompressJobIndex
_080006F8: .4byte gDecompressJobCount
_080006FC: .4byte gDecompress
_08000700: .4byte 0x04000208 @ REG_IME
	arm_func_end runDecompressJobs

	@ Meaningless, differs per build (end of the original object file)
	.byte 0x1A, 0x92, 0x24, 0x4A
