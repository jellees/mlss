	.include "asm/macros.inc"
	.include "constants/constants.inc"

	.syntax unified
	.text

@ void runBackgroundTask()
@
@ Starts the background task (gBackgroundTask), or resumes it if it was suspended, and returns when it
@ is done or when VBlank starts. Does nothing without a background task, or in the last lines before
@ VBlank (151-159).
@ AgbMain calls it every frame after the game logic.
	arm_func_start runBackgroundTask
runBackgroundTask: @ 0x08000708
	ldr r12, =REG_VCOUNT
	ldrh r12, [r12]
	mov r0, #150
	cmp r12, r0
	ble check_background_task
	mov r0, #159
	cmp r12, r0
	ble return

check_background_task:
	ldr r12, =gBackgroundTask
	ldr r12, [r12]
	cmp r12, #0
	beq return
	push {r4-r11}
	stmfd sp!, {lr}

	@ Disable interrupts while switching stacks
	ldr r2, =REG_IME
	mov r3, #0
	strh r3, [r2]

	ldr r0, =gBackgroundTaskRunning
	mov r3, #1
	strb r3, [r0]

	@ Switch to the stack of the background task
	ldr r2, =gBackgroundTaskStackPointer
	ldr r1, =gMainStackPointer
	mov r0, sp
	ldr r3, [r2]
	str r0, [r1]
	mov sp, r3

	@ r0 = whether the background task was suspended
	ldr r1, =gBackgroundTaskSuspended
	mov r3, #0
	ldrb r0, [r1]
	strb r3, [r1]

	ldr r2, =REG_IME
	mov r3, #1
	strh r3, [r2]

	cmp r0, #0
	beq start_background_task

	@ Resume the background task: restore CPSR and r0-r12 (from the last to the first), then jump
	ldr r0, =gBackgroundTaskResumeAddress
	ldr lr, =gBackgroundTaskRegisters
	ldr r0, [r0]
	add lr, lr, #13 * 4
	stmfd sp!, {r0}
	ldmda lr!, {r0}
	msr cpsr_fc, r0
	ldmda lr!, {r0-r12}
	ldmfd sp!, {lr}
return:
	bx lr

start_background_task:
	mov lr, pc
	bx r12

	@ The background task is done: switch back to the stack of the main program and return
	ldr r1, =REG_IME
	mov r12, #0
	strh r12, [r1]

	ldr r3, background_task_running
	strb r12, [r3]

	ldr r0, background_task_stack_pointer
	str sp, [r0]
	ldr r0, main_stack_pointer
	ldr r0, [r0]
	mov sp, r0

	mov r12, #1
	strh r12, [r1]

	ldmfd sp!, {r0}
	pop {r4-r11}
	bx r0

@ IntrMain returns here instead of to the background task when VBlank interrupts it, after switching
@ back to the stack of the main program. Saves the registers of the background task and returns from
@ runBackgroundTask.
	.global suspendBackgroundTask
suspendBackgroundTask:
	ldr lr, background_task_registers
	stmia lr!, {r0-r12}
	mrs r1, cpsr
	stmia lr, {r1}

	ldmfd sp!, {r0}
	pop {r4-r11}
	bx r0

	.pool

background_task_running:       .4byte gBackgroundTaskRunning
background_task_stack_pointer: .4byte gBackgroundTaskStackPointer
main_stack_pointer:      .4byte gMainStackPointer
background_task_registers:     .4byte gBackgroundTaskRegisters
	arm_func_end runBackgroundTask
