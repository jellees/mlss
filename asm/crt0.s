	.include "asm/macros.inc"
	.include "constants/constants.inc"

	.syntax unified

	.text

	arm_func_start _start
_start: @ 0x08000000
	b Init

	.include "asm/rom_header.inc"

	arm_func_start Init
Init: @ 0x080000C0
	mov r0, #PSR_IRQ_MODE
	msr cpsr_fc, r0
	ldr sp, sp_irq
	mov r0, #PSR_SYS_MODE
	msr cpsr_fc, r0
	ldr sp, sp_sys
	ldr r1, =INTR_VECTOR
	adr r0, IntrMain
	str r0, [r1]
	ldr r1, =AgbMain__Fv
	mov lr, pc
	bx r1
	b Init

	.align 2, 0
@ The IWRAM heap ends below the stacks.
	.global gIwramHeapEnd
gIwramHeapEnd:
	.4byte IWRAM_END - 0x600
sp_sys:
	.4byte IWRAM_END - 0x300
sp_irq:
	.4byte IWRAM_END - 0x60
	.4byte 0xE2459EA3 @ unused
	.pool

	arm_func_start IntrMain
IntrMain: @ 0x0800010C
	ldr r3, IntrMain_pool_nested
	ldr r3, [r3]
	cmp r3, #0
	bne nested
	mov r3, #REG_BASE
	add r3, r3, #OFFSET_REG_IE
	ldr r2, [r3, #OFFSET_REG_IE - OFFSET_REG_IE]
	and r1, r2, r2, lsr #16
	mov r12, #0
	ands r0, r1, #INTR_FLAG_TIMER3
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_SERIAL
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_VBLANK
	bne vblank
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_VCOUNT
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_HBLANK
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA0
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA1
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA2
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA3
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_KEYPAD
	bne call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_GAMEPAK
	strbne r0, [r3, #REG_SOUNDCNT_X - REG_IE]
	bne . @ spin

call_handler:
	strh r0, [r3, #OFFSET_REG_IF - OFFSET_REG_IE]
	ldr r1, IntrMain_pool_table
	add r1, r1, r12
	ldr r0, [r1]
	bx r0

vblank:
	strh r0, [r3, #OFFSET_REG_IF - OFFSET_REG_IE]
	ldr r1, IntrMain_pool_table_vblank
	add r1, r1, r12
	ldr r0, [r1]

	@ Suspend the background task if it is running
	ldr r3, IntrMain_pool_running
	ldrb r12, [r3]
	cmp r12, #0
	beq call_vblank_handler
	mov r2, #0
	strb r2, [r3]
	ldr r3, IntrMain_pool_ime
	strh r2, [r3]

	@ Save the stack pointer of the background task and switch to the main stack (system mode)
	mrs r3, apsr
	bic r3, r3, #PSR_I_BIT | PSR_F_BIT | PSR_MODE_MASK
	orr r3, r3, #PSR_SYS_MODE
	msr cpsr_fc, r3
	ldr r3, IntrMain_pool_task_sp
	str sp, [r3]
	ldr r3, IntrMain_pool_main_sp
	ldr sp, [r3]
	mrs r3, apsr
	bic r3, r3, #PSR_I_BIT | PSR_F_BIT | PSR_MODE_MASK
	orr r3, r3, #PSR_I_BIT | PSR_IRQ_MODE
	msr cpsr_fc, r3
	ldr r3, IntrMain_pool_ime
	mov r2, #1
	strh r2, [r3]

	@ Make the IRQ return to suspendBackgroundTask, which resumes at the interrupted address later
	ldr r3, [sp, #0x14]
	sub r3, r3, #4
	ldr r12, IntrMain_pool_resume_address
	str r3, [r12]
	ldr r3, IntrMain_pool_suspend
	str r3, [sp, #0x14]
	ldr r3, IntrMain_pool_suspended
	mov r12, #1
	strb r12, [r3]
call_vblank_handler:
	bx r0

nested:
	mov r3, #REG_BASE
	add r3, r3, #OFFSET_REG_IE
	ldr r2, [r3, #OFFSET_REG_IE - OFFSET_REG_IE]
	ldrh r1, [r3, #OFFSET_REG_IME - OFFSET_REG_IE]
	mrs r0, spsr
	push {r0, r1, r2, r3, lr}
	mov r0, #1
	strh r0, [r3, #OFFSET_REG_IME - OFFSET_REG_IE]
	and r1, r2, r2, lsr #16
	mov r12, #0
	ands r0, r1, #INTR_FLAG_TIMER3
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_SERIAL
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_VBLANK
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_VCOUNT
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_HBLANK
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA0
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA1
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA2
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_DMA3
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_KEYPAD
	bne nested_call_handler
	add r12, r12, #4
	ands r0, r1, #INTR_FLAG_GAMEPAK
	strbne r0, [r3, #REG_SOUNDCNT_X - REG_IE]
	bne . @ spin

nested_call_handler:
	strh r0, [r3, #OFFSET_REG_IF - OFFSET_REG_IE]

	@ Only allow the interrupts that can interrupt the handler (except this one)
	ldr r1, IntrMain_pool_nested_mask
	bic r2, r2, r0
	and r1, r1, r2
	strh r1, [r3]

	@ Call the handler in system mode
	mrs r3, apsr
	bic r3, r3, #PSR_I_BIT | PSR_F_BIT | PSR_MODE_MASK
	orr r3, r3, #PSR_SYS_MODE
	msr cpsr_fc, r3
	ldr r1, IntrMain_pool_table_nested
	add r1, r1, r12
	ldr r0, [r1]
	stmdb sp!, {lr}
	adr lr, nested_return
	bx r0
nested_return:
	ldm sp!, {lr}

	@ Back to IRQ mode, restore IE, IME and SPSR
	mrs r3, apsr
	bic r3, r3, #PSR_I_BIT | PSR_F_BIT | PSR_MODE_MASK
	orr r3, r3, #PSR_I_BIT | PSR_IRQ_MODE
	msr cpsr_fc, r3
	pop {r0, r1, r2, r3, lr}
	strh r2, [r3, #OFFSET_REG_IE - OFFSET_REG_IE]
	strh r1, [r3, #OFFSET_REG_IME - OFFSET_REG_IE]
	msr spsr_fc, r0
	bx lr

	.align 2, 0
IntrMain_pool_nested:
	.4byte gUnk_03000D0C
IntrMain_pool_table:
	.4byte gIntrTable
IntrMain_pool_table_vblank:
	.4byte gIntrTable
IntrMain_pool_running:
	.4byte gBackgroundTaskRunning
IntrMain_pool_ime:
	.4byte REG_IME
IntrMain_pool_task_sp:
	.4byte gBackgroundTaskStackPointer
IntrMain_pool_main_sp:
	.4byte gMainStackPointer
IntrMain_pool_resume_address:
	.4byte gBackgroundTaskResumeAddress
IntrMain_pool_suspend:
	.4byte suspendBackgroundTask + 4
IntrMain_pool_suspended:
	.4byte gBackgroundTaskSuspended
IntrMain_pool_nested_mask:
	.4byte INTR_FLAG_GAMEPAK | INTR_FLAG_SERIAL | INTR_FLAG_TIMER3 | INTR_FLAG_TIMER2 | INTR_FLAG_TIMER1 | INTR_FLAG_TIMER0
IntrMain_pool_table_nested:
	.4byte gIntrTable

	.4byte 0x4A24921A @ unused
	.ascii "NEW "
