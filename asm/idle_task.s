	.include "asm/macros.inc"

	.syntax unified
	.text

@ void runIdleTask()
@
@ Starts the idle task (gIdleTask), or resumes it if it was suspended, and returns when it is done or when
@ VBlank starts. Does nothing without an idle task, or in the last lines before VBlank (151-159).
@ AgbMain calls it every frame after the game logic.
	arm_func_start runIdleTask
runIdleTask: @ 0x08000708
	ldr r12, _0800081C @ =REG_VCOUNT
	ldrh r12, [r12]
	mov r0, #150
	cmp r12, r0
	ble _08000728
	mov r0, #159
	cmp r12, r0
	ble _080007B8
_08000728:
	ldr r12, _08000820 @ =gIdleTask
	ldr r12, [r12]
	cmp r12, #0
	beq _080007B8
	push {r4, r5, r6, r7, r8, r9, r10, r11}
	stmfd sp!, {lr}
@ Switch to the stack of the idle task, with the interrupts disabled
	ldr r2, _08000824 @ =REG_IME
	mov r3, #0
	strh r3, [r2]
	ldr r0, _08000828 @ =gIdleTaskRunning
	mov r3, #1
	strb r3, [r0]
	ldr r2, _0800082C @ =gIdleTaskStackPointer
	ldr r1, _08000830 @ =gMainStackPointer
	mov r0, sp
	ldr r3, [r2]
	str r0, [r1]
	mov sp, r3
	ldr r1, _08000834 @ =gIdleTaskSuspended
	mov r3, #0
	ldrb r0, [r1]
	strb r3, [r1]
	ldr r2, _08000824 @ =REG_IME
	mov r3, #1
	strh r3, [r2]
	cmp r0, #0
	beq _080007BC
@ Resume the suspended idle task
	ldr r0, _08000838 @ =gIdleTaskResumeAddress
	ldr lr, _0800083C @ =gIdleTaskRegisters
	ldr r0, [r0]
	add lr, lr, #0x34
	stmfd sp!, {r0}
	ldmda lr!, {r0}
	msr cpsr_fc, r0
	ldmda lr!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12}
	ldmfd sp!, {lr}
_080007B8:
	bx lr
_080007BC: @ Start the idle task
	mov lr, pc
	bx r12
@ The idle task is done: switch back to the stack of the main program and return
	ldr r1, _08000824 @ =REG_IME
	mov r12, #0
	strh r12, [r1]
	ldr r3, _08000840 @ =gIdleTaskRunning
	strb r12, [r3]
	ldr r0, _08000844 @ =gIdleTaskStackPointer
	str sp, [r0]
	ldr r0, _08000848 @ =gMainStackPointer
	ldr r0, [r0]
	mov sp, r0
	mov r12, #1
	strh r12, [r1]
	ldmfd sp!, {r0}
	pop {r4, r5, r6, r7, r8, r9, r10, r11}
	bx r0

@ IntrMain returns here instead of to the idle task when VBlank interrupts it, after switching back to the
@ stack of the main program. Saves the registers of the idle task and returns from runIdleTask.
	.global suspendIdleTask
suspendIdleTask:
	ldr lr, _0800084C @ =gIdleTaskRegisters
	stmia lr!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12}
	mrs r1, cpsr
	stmia lr, {r1}
	ldmfd sp!, {r0}
	pop {r4, r5, r6, r7, r8, r9, r10, r11}
	bx r0
	.align 2, 0
_0800081C: .4byte 0x04000006 @ REG_VCOUNT
_08000820: .4byte gIdleTask
_08000824: .4byte 0x04000208 @ REG_IME
_08000828: .4byte gIdleTaskRunning
_0800082C: .4byte gIdleTaskStackPointer
_08000830: .4byte gMainStackPointer
_08000834: .4byte gIdleTaskSuspended
_08000838: .4byte gIdleTaskResumeAddress
_0800083C: .4byte gIdleTaskRegisters
_08000840: .4byte gIdleTaskRunning
_08000844: .4byte gIdleTaskStackPointer
_08000848: .4byte gMainStackPointer
_0800084C: .4byte gIdleTaskRegisters
	arm_func_end runIdleTask
