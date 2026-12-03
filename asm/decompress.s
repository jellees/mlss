	.include "asm/macros.inc"
	.include "constants/constants.inc"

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
	push {r4-r11}
	stmfd sp!, {lr}
	b skip_size

@ Second entry point for runDecompressJobs: the return address is in r2, because lr is lost when VBlank
@ suspends the background task (asm/background_task.s)
decompress_from_job:
	push {r4-r11}
	stmfd sp!, {r2}

skip_size:
	mov r9, #0
	mov r10, #1
	mov r4, #2
	ldrb r2, [r0], r10
	lsr r2, r2, #6
	add r0, r0, r2
	mvn r8, r9
	lsl r8, r8, #10

next_command:
	ldrb r2, [r0], r10
	lsrs r12, r2, #7
	beq copy_output

	and r5, r2, #0x1F
	add r5, r5, r10
	and r12, r2, #0x60
	teq r12, #0x00
	beq copy_bytes
	teq r12, #0x20
	beq copy_bytes_with_zeros
	teq r12, #0x40
	beq repeat_byte

	@ Zeros
	teq r2, #0xFF
	bne write_zeros
	ldrb r3, [r0], r10
	add r5, r3, #32
write_zeros:
	strb r9, [r1], r10
	subs r5, r5, r10
	bne write_zeros
	b next_command

copy_bytes:
	ldrb r12, [r0], r10
	strb r12, [r1], r10
	subs r5, r5, r10
	bne copy_bytes
	b next_command

copy_bytes_with_zeros:
	strb r9, [r1], r10
	ldrb r12, [r0], r10
	strb r12, [r1], r10
	subs r5, r5, r10
	bne copy_bytes_with_zeros
	b next_command

repeat_byte:
	ldrb r3, [r0], r10
	add r5, r5, r10
repeat_byte_loop:
	strb r3, [r1], r10
	subs r5, r5, r10
	bne repeat_byte_loop
	b next_command

@ Copies bytes that were decompressed before
copy_output:
	ldrb r3, [r0], r10
	teq r2, #0x7F
	teqeq r3, #0xFF
	beq end_of_data

	@ r3 = offset from dest (negative)
	and r12, r2, #3
	orr r3, r3, r12, lsl #8
	orr r3, r3, r8
	add r5, r4, r2, lsr #2
copy_output_loop:
	ldrb r12, [r1, r3]
	strb r12, [r1], r10
	subs r5, r5, r10
	bne copy_output_loop
	b next_command

end_of_data:
	ldmfd sp!, {r0}
	pop {r4-r11}
	bx r0
	arm_func_end decompress

	.global decompressEnd
decompressEnd:

@ void runDecompressJobs()
@
@ Background task (gBackgroundTask) that runs the decompression jobs in the queue (gDecompressJobs)
@ until there are none left. VBlank can suspend it at any point.
	arm_func_start runDecompressJobs
runDecompressJobs: @ 0x0800063C
	push {r4-r11, lr}
	ldr r7, =gDecompressJobs
	ldr r6, =gDecompressJobIndex
	ldr r5, =gDecompressJobCount
	ldrb r0, [r5]

next_job:
	cmp r0, #0
	beq no_jobs_left

	@ r4 = queue entry, r3 = job
	ldrb r0, [r6]
	lsl r0, r0, #2
	add r4, r0, r7
	ldr r3, [r4]

	@ Call decompress_from_job in the copy in RAM, with the return address in r2
	ldr r0, [r3, #4] @ src
	ldr r1, [r3, #8] @ dest
	mov r2, pc
	add r2, r2, #job_decompressed - . - 4
	ldr r3, =gDecompress
	ldr r3, [r3]
	add r3, r3, #decompress_from_job - decompress
	bx r3

job_decompressed:
	ldr r3, [r4]
	ldr r12, [r3, #12] @ onFinished
	cmp r12, #0
	beq remove_job

	@ Call onFinished with the interrupts disabled.
	@ Bug: r4 pointed to the queue entry and now points to REG_IME, so the code below doesn't remove the
	@ job from the queue, but disables the interrupts. onFinished may also have changed r3 (the job).
	ldr r4, =REG_IME
	mov r0, #0
	strh r0, [r4]
	mov lr, pc
	bx r12
	mov r0, #1
	strh r0, [r4]

remove_job:
	mov r0, #0
	str r0, [r3] @ status = DECOMPRESS_JOB_DONE
	str r0, [r4]

	@ gDecompressJobIndex = (gDecompressJobIndex + 1) % DECOMPRESS_QUEUE_SIZE
	ldrb r0, [r6]
	add r0, r0, #1
	mov r1, #31
	and r0, r0, r1
	strb r0, [r6]

	ldrb r0, [r5]
	sub r0, r0, #1
	strb r0, [r5]
	b next_job

no_jobs_left:
	pop {r4-r11}
	ldmfd sp!, {r0}
	bx r0

	.pool
	arm_func_end runDecompressJobs

	@ Meaningless, differs per build (end of the original object file)
	.byte 0x1A, 0x92, 0x24, 0x4A
