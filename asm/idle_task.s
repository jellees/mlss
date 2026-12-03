	.include "asm/macros.inc"
	.include "constants/constants.inc"

	.syntax unified
	.text

@ void runIdleTask()
@
@ Starts the idle task (gIdleTask), or resumes it if it was suspended, and returns when it is done or when
@ VBlank starts. Does nothing without an idle task, or in the last lines before VBlank (151-159).
@ AgbMain calls it every frame after the game logic.
	arm_func_start runIdleTask
runIdleTask: @ 0x08000708
	ldr r12, =REG_VCOUNT
	ldrh r12, [r12]
	mov r0, #150
	cmp r12, r0
	ble check_idle_task
	mov r0, #159
	cmp r12, r0
	ble return

check_idle_task:
	ldr r12, =gIdleTask
	ldr r12, [r12]
	cmp r12, #0
	beq return
	push {r4-r11}
	stmfd sp!, {lr}

	@ Disable interrupts while switching stacks
	ldr r2, =REG_IME
	mov r3, #0
	strh r3, [r2]

	ldr r0, =gIdleTaskRunning
	mov r3, #1
	strb r3, [r0]

	@ Switch to the stack of the idle task
	ldr r2, =gIdleTaskStackPointer
	ldr r1, =gMainStackPointer
	mov r0, sp
	ldr r3, [r2]
	str r0, [r1]
	mov sp, r3

	@ r0 = whether the idle task was suspended
	ldr r1, =gIdleTaskSuspended
	mov r3, #0
	ldrb r0, [r1]
	strb r3, [r1]

	ldr r2, =REG_IME
	mov r3, #1
	strh r3, [r2]

	cmp r0, #0
	beq start_idle_task

	@ Resume the idle task: restore CPSR and r0-r12 (from the last to the first), then jump
	ldr r0, =gIdleTaskResumeAddress
	ldr lr, =gIdleTaskRegisters
	ldr r0, [r0]
	add lr, lr, #13 * 4
	stmfd sp!, {r0}
	ldmda lr!, {r0}
	msr cpsr_fc, r0
	ldmda lr!, {r0-r12}
	ldmfd sp!, {lr}
return:
	bx lr

start_idle_task:
	mov lr, pc
	bx r12

	@ The idle task is done: switch back to the stack of the main program and return
	ldr r1, =REG_IME
	mov r12, #0
	strh r12, [r1]

	ldr r3, idle_task_running
	strb r12, [r3]

	ldr r0, idle_task_stack_pointer
	str sp, [r0]
	ldr r0, main_stack_pointer
	ldr r0, [r0]
	mov sp, r0

	mov r12, #1
	strh r12, [r1]

	ldmfd sp!, {r0}
	pop {r4-r11}
	bx r0

@ IntrMain returns here instead of to the idle task when VBlank interrupts it, after switching back to the
@ stack of the main program. Saves the registers of the idle task and returns from runIdleTask.
	.global suspendIdleTask
suspendIdleTask:
	ldr lr, idle_task_registers
	stmia lr!, {r0-r12}
	mrs r1, cpsr
	stmia lr, {r1}

	ldmfd sp!, {r0}
	pop {r4-r11}
	bx r0

	.pool

idle_task_running:       .4byte gIdleTaskRunning
idle_task_stack_pointer: .4byte gIdleTaskStackPointer
main_stack_pointer:      .4byte gMainStackPointer
idle_task_registers:     .4byte gIdleTaskRegisters
	arm_func_end runIdleTask
