	.include "asm/macros.inc"

	.syntax unified
	.text

@ ARM routines copied to IWRAM

@ Fill
	arm_func_start loc_81980D8
loc_81980D8: @ 0x081980D8
	push {r4-r11, lr}
	mov r3, r0
	mov r4, r0
	mov r5, r0
	mov r6, r0
	mov r7, r0
	mov r8, r0
	mov r9, r0
	mov r10, r0
	mov r11, r0
	mov ip, r0
	mov lr, r0
_08198108:
	subs r2, r2, #48
	stmgt r1!, {r0, r3-ip, lr}
	bgt _08198108
	sub pc, pc, r2
	sub pc, pc, #8
	.rept 12
	str r0, [r1], #4
	.endr
	pop {r4-r11, lr}
	bx lr

@ Copy
	arm_func_start loc_8198154
loc_8198154: @ 0x08198154
	push {r4-r11, lr}
_08198158:
	subs r2, r2, #44
	ldmge r0!, {r3-ip, lr}
	stmge r1!, {r3-ip, lr}
	bgt _08198158
	sub pc, pc, r2, lsl #2
	sub pc, pc, #8
	pop {r4-r11, lr}
	bx lr
	sub pc, pc, #8
	sub pc, pc, #8
	ldm r0!, {r3-ip}
	stm r1!, {r3-ip}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r11}
	stm r1!, {r3-r11}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r10}
	stm r1!, {r3-r10}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r9}
	stm r1!, {r3-r9}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r8}
	stm r1!, {r3-r8}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r7}
	stm r1!, {r3-r7}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r6}
	stm r1!, {r3-r6}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3-r5}
	stm r1!, {r3-r5}
	pop {r4-r11, lr}
	bx lr
	ldm r0!, {r3, r4}
	stm r1!, {r3, r4}
	pop {r4-r11, lr}
	bx lr
	ldr r3, [r0]
	str r3, [r1]
	pop {r4-r11, lr}
	bx lr

	.global loc_8198220_2
loc_8198220_2:

@ Square root
	arm_func_start loc_8198220
loc_8198220: @ 0x08198220
	mov r1, r0
	mov r0, #0
	.irp bit, 0x8000, 0x4000, 0x2000, 0x1000, 0x800, 0x400, 0x200, 0x100, 0x80, 0x40, 0x20, 0x10, 8, 4, 2, 1
	add r2, r0, #\bit
	mul r3, r2, r2
	cmp r3, r1
	movls r0, r2
	.endr
	bx lr

@ Divide
	arm_func_start loc_819832C
loc_819832C: @ 0x0819832C
	eors ip, r0, r1
	adrpl r3, _0819833C
	adrmi r3, _08198344
	b _0819837C
_0819833C:
	addle r0, r0, #1
	bx lr
_08198344:
	addle r0, r0, #1
	rsb r0, r0, #0
	bx lr

@ Modulo
	arm_func_start loc_8198350
loc_8198350: @ 0x08198350
	movs r0, r0
	adrpl r3, _08198360
	adrmi r3, _0819836C
	b _0819837C
_08198360:
	suble r2, r2, r1
	mov r0, r2
	bx lr
_0819836C:
	suble r2, r2, r1
	mov r0, r2
	rsb r0, r0, #0
	bx lr

_0819837C:
	movs r2, r0
	rsbmi r2, r2, #0
	movs r1, r1
	mov r0, #0
	bxeq lr
	rsbmi r1, r1, #0
	.set shift, 30
	.rept 30
	subs ip, r1, r2, lsr #shift
	suble r2, r2, r1, lsl #shift
	addle r0, r0, #(1 << shift)
	.set shift, shift - 1
	.endr
	subs ip, r1, r2
	mov pc, r3

@ Sine table
	.global word_8198504
word_8198504: @ 0x08198504
	.2byte 0, 402, 804, 1205, 1606, 2006, 2404, 2801
	.2byte 3196, 3590, 3981, 4370, 4756, 5139, 5520, 5897
	.2byte 6270, 6639, 7005, 7366, 7723, 8076, 8423, 8765
	.2byte 9102, 9434, 9760, 10080, 10394, 10702, 11003, 11297
	.2byte 11585, 11866, 12140, 12406, 12665, 12916, 13160, 13395
	.2byte 13623, 13842, 14053, 14256, 14449, 14635, 14811, 14978
	.2byte 15137, 15286, 15426, 15557, 15679, 15791, 15893, 15986
	.2byte 16069, 16143, 16207, 16261, 16305, 16340, 16364, 16379

@ Cosine table
	.global word_8198584
word_8198584: @ 0x08198584
	.2byte 16384, 16379, 16364, 16340, 16305, 16261, 16207, 16143
	.2byte 16069, 15986, 15893, 15791, 15679, 15557, 15426, 15286
	.2byte 15137, 14978, 14811, 14635, 14449, 14256, 14053, 13842
	.2byte 13623, 13395, 13160, 12916, 12665, 12406, 12140, 11866
	.2byte 11585, 11297, 11003, 10702, 10394, 10080, 9760, 9434
	.2byte 9102, 8765, 8423, 8076, 7723, 7366, 7005, 6639
	.2byte 6270, 5897, 5520, 5139, 4756, 4370, 3981, 3590
	.2byte 3196, 2801, 2404, 2006, 1606, 1205, 804, 402
	.2byte 0, -402, -804, -1205, -1606, -2006, -2404, -2801
	.2byte -3196, -3590, -3981, -4370, -4756, -5139, -5520, -5897
	.2byte -6270, -6639, -7005, -7366, -7723, -8076, -8423, -8765
	.2byte -9102, -9434, -9760, -10080, -10394, -10702, -11003, -11297
	.2byte -11585, -11866, -12140, -12406, -12665, -12916, -13160, -13395
	.2byte -13623, -13842, -14053, -14256, -14449, -14635, -14811, -14978
	.2byte -15137, -15286, -15426, -15557, -15679, -15791, -15893, -15986
	.2byte -16069, -16143, -16207, -16261, -16305, -16340, -16364, -16379
	.2byte -16384, -16379, -16364, -16340, -16305, -16261, -16207, -16143
	.2byte -16069, -15986, -15893, -15791, -15679, -15557, -15426, -15286
	.2byte -15137, -14978, -14811, -14635, -14449, -14256, -14053, -13842
	.2byte -13623, -13395, -13160, -12916, -12665, -12406, -12140, -11866
	.2byte -11585, -11297, -11003, -10702, -10394, -10080, -9760, -9434
	.2byte -9102, -8765, -8423, -8076, -7723, -7366, -7005, -6639
	.2byte -6270, -5897, -5520, -5139, -4756, -4370, -3981, -3590
	.2byte -3196, -2801, -2404, -2006, -1606, -1205, -804, -402
	.2byte 0, 402, 804, 1205, 1606, 2006, 2404, 2801
	.2byte 3196, 3590, 3981, 4370, 4756, 5139, 5520, 5897
	.2byte 6270, 6639, 7005, 7366, 7723, 8076, 8423, 8765
	.2byte 9102, 9434, 9760, 10080, 10394, 10702, 11003, 11297
	.2byte 11585, 11866, 12140, 12406, 12665, 12916, 13160, 13395
	.2byte 13623, 13842, 14053, 14256, 14449, 14635, 14811, 14978
	.2byte 15137, 15286, 15426, 15557, 15679, 15791, 15893, 15986
	.2byte 16069, 16143, 16207, 16261, 16305, 16340, 16364, 16379

	arm_func_start sub_8198784
sub_8198784: @ 0x08198784
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	rsb r1, r1, #0
_0819879C:
	ands r8, r1, #3
	ldmeq r11!, {r9, r10}
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	bcc _0819879C
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_81987F4
sub_81987F4: @ 0x081987F4
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	add r10, r11, r1, lsl #1
	rsb r1, r1, #0
	and r8, r1, #3
_08198814:
	ldm r11, {r5, r6}
	ldr r9, [r10]
	and r5, r7, r5, lsr r8
	and lr, r7, r6, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and r9, r7, r9, lsr r8
	lsl r8, r9, #16
	lsr r8, r8, #16
	rsb r8, r8, r8, lsl #4
	and lr, r2, r8
	add r9, lr, r9, lsr #16
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	andscc r8, r1, #3
	addeq r10, r10, #4
	addeq r11, r11, #8
	bcc _08198814
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_81988A8
sub_81988A8: @ 0x081988A8
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	add r10, r11, r1, lsl #1
	rsb r1, r1, #0
	and r8, r1, #3
_081988C8:
	ldm r11, {r5, r6}
	and r5, r7, r5, lsr r8
	and lr, r7, r6, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldm r10, {r9, lr}
	and r9, r7, r9, lsr r8
	and lr, r7, lr, lsr r8
	rsb r8, r9, r9, lsl #4
	and r9, r2, r8
	add r9, r9, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	andscc r8, r1, #3
	addeq r10, r10, #8
	addeq r11, r11, #8
	bcc _081988C8
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_8198958
sub_8198958: @ 0x08198958
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	rsb r1, r1, #0
_08198970:
	ands r8, r1, #3
	ldmeq r11!, {r9, r10}
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	bcc _08198970
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_81989F4
sub_81989F4: @ 0x081989F4
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	add r10, r11, r1, lsl #1
	rsb r1, r1, #0
	and r8, r1, #3
_08198A14:
	ldm r11, {r5, r6}
	ldr r9, [r10]
	and r5, r7, r5, lsr r8
	and lr, r7, r6, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and r9, r7, r9, lsr r8
	lsl r8, r9, #16
	lsr r8, r8, #16
	rsb r8, r8, r8, lsl #4
	and lr, r2, r8
	add r9, lr, r9, lsr #16
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	andscc r8, r1, #3
	addeq r10, r10, #4
	addeq r11, r11, #8
	bcc _08198A14
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_8198AEC
sub_8198AEC: @ 0x08198AEC
	push {r4-r11, lr}
	rsb r4, r3, #32
	ldr r7, [sp, #44]
	ldr r11, [sp, #40]
	ldr ip, [sp, #36]
	add r10, r11, r1, lsl #1
	rsb r1, r1, #0
	and r8, r1, #3
_08198B0C:
	ldm r11, {r5, r6}
	and r5, r7, r5, lsr r8
	and lr, r7, r6, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldm r10, {r9, lr}
	and r9, r7, r9, lsr r8
	and lr, r7, lr, lsr r8
	rsb r8, r9, r9, lsl #4
	and r9, r2, r8
	add r9, r9, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r8, lsl r3
	orr lr, lr, r9, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r8, lsr r4
	orr lr, lr, r9, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	andscc r8, r1, #3
	addeq r10, r10, #8
	addeq r11, r11, #8
	bcc _08198B0C
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_8198BE0
sub_8198BE0: @ 0x08198BE0
	push {r4-r11, lr}
	rsb r4, r3, #32
	rsb r1, r1, #0
_08198BEC:
	ands r8, r1, #3
	bleq sub_81992A4
	ldr r7, [sp, #44]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #36]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08198BEC
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_8198C78
sub_8198C78: @ 0x08198C78
	push {r4-r11, lr}
	rsb r4, r3, #32
	rsb r1, r1, #0
_08198C84:
	ands r8, r1, #3
	bleq sub_81992A4
	ldr r7, [sp, #44]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #36]
	addeq r0, r0, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #36]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08198C84
	pop {r4-r11, lr}
	bx lr

	arm_func_start sub_8198D58
sub_8198D58: @ 0x08198D58
	rsb r1, r1, #0
	push {r0, r1, r4-r11, lr}
	rsb r4, r3, #32
_08198D64:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08198D64
	ldr r0, [sp]
	add r0, r0, #64
	ldr r1, [sp, #4]
	ldr r11, [sp, #52]
	ldr ip, [sp, #44]
_08198DFC:
	ands r8, r1, #3
	bleq sub_81993CC
	and r5, r11, r9, lsr r8
	and lr, r11, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	bcc _08198DFC
	pop {r0, r1, r4-r11, lr}
	bx lr

	arm_func_start sub_8198E54
sub_8198E54: @ 0x08198E54
	rsb r1, r1, #0
	push {r0, r1, r4-r11, lr}
	rsb r4, r3, #32
_08198E60:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08198E60
	ldr r0, [sp]
	add r0, r0, #64
	ldr r1, [sp, #4]
	ldr r11, [sp, #52]
	ldr ip, [sp, #44]
_08198F40:
	ands r8, r1, #3
	bleq sub_81993CC
	and r5, r11, r9, lsr r8
	and lr, r11, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	str lr, [r0, #32]
	add r0, r0, #4
	ands lr, r0, #31
	addeq r0, r0, ip
	adds r1, r1, #1
	bcc _08198F40
	pop {r0, r1, r4-r11, lr}
	bx lr

	arm_func_start sub_8198FC4
sub_8198FC4: @ 0x08198FC4
	rsb r1, r1, #0
	push {r0, r1, r4-r11, lr}
	rsb r4, r3, #32
_08198FD0:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08198FD0
	ldr r0, [sp]
	add r0, r0, #64
	ldr r1, [sp, #4]
_08199060:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _08199060
	pop {r0, r1, r4-r11, lr}
	bx lr

	arm_func_start sub_81990EC
sub_81990EC: @ 0x081990EC
	rsb r1, r1, #0
	push {r0, r1, r4-r11, lr}
	rsb r4, r3, #32
_081990F8:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _081990F8
	ldr r0, [sp]
	add r0, r0, #64
	ldr r1, [sp, #4]
_081991D0:
	ands r8, r1, #3
	bleq sub_8199338
	ldr r7, [sp, #52]
	and r5, r7, r9, lsr r8
	and lr, r7, r10, lsr r8
	rsb r5, r5, r5, lsl #4
	and r6, r2, r5
	add r6, r6, lr
	and lr, r7, ip, lsr r8
	and r7, r7, r11, lsr r8
	rsb r7, r7, r7, lsl #4
	and r8, r2, r7
	add r8, r8, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	ldr lr, [r0]
	bic lr, lr, r5, lsl r3
	orr lr, lr, r6, lsl r3
	str lr, [r0]
	ldr lr, [r0, #32]
	bic lr, lr, r5, lsr r4
	orr lr, lr, r6, lsr r4
	bic lr, lr, r7, lsl r3
	orr lr, lr, r8, lsl r3
	str lr, [r0, #32]
	ldr lr, [r0, #64]
	bic lr, lr, r7, lsr r4
	orr lr, lr, r8, lsr r4
	str lr, [r0, #64]
	add r0, r0, #4
	ands lr, r0, #31
	ldreq lr, [sp, #44]
	addeq r0, r0, lr
	adds r1, r1, #1
	bcc _081991D0
	pop {r0, r1, r4-r11, lr}
	bx lr

	arm_func_start sub_81992A4
sub_81992A4: @ 0x081992A4
	ldr r5, [sp, #40]
	ldr r6, [r5], #4
	and r7, r6, #15
	and r8, r6, #240
	orr r7, r7, r8, lsl #4
	and r8, r6, #3840
	orr r7, r7, r8, lsl #8
	and r8, r6, #61440
	orr r7, r7, r8, lsl #12
	orr r9, r7, r7, lsl #4
	and r7, r6, #-268435456
	and r8, r6, #251658240
	orr r7, r7, r8, lsr #4
	and r8, r6, #15728640
	orr r7, r7, r8, lsr #8
	and r8, r6, #983040
	orr r7, r7, r8, lsr #12
	orr r11, r7, r7, lsr #4
	ldr r6, [r5], #4
	and r7, r6, #15
	and r8, r6, #240
	orr r7, r7, r8, lsl #4
	and r8, r6, #3840
	orr r7, r7, r8, lsl #8
	and r8, r6, #61440
	orr r7, r7, r8, lsl #12
	orr r10, r7, r7, lsl #4
	and r7, r6, #-268435456
	and r8, r6, #251658240
	orr r7, r7, r8, lsr #4
	and r8, r6, #15728640
	orr r7, r7, r8, lsr #8
	and r8, r6, #983040
	orr r7, r7, r8, lsr #12
	orr ip, r7, r7, lsr #4
	str r5, [sp, #40]
	mov pc, lr

	arm_func_start sub_8199338
sub_8199338: @ 0x08199338
	ldr r5, [sp, #48]
	ldr r6, [r5], #4
	and r7, r6, #15
	and r8, r6, #240
	orr r7, r7, r8, lsl #4
	and r8, r6, #3840
	orr r7, r7, r8, lsl #8
	and r8, r6, #61440
	orr r7, r7, r8, lsl #12
	orr r9, r7, r7, lsl #4
	and r7, r6, #-268435456
	and r8, r6, #251658240
	orr r7, r7, r8, lsr #4
	and r8, r6, #15728640
	orr r7, r7, r8, lsr #8
	and r8, r6, #983040
	orr r7, r7, r8, lsr #12
	orr r11, r7, r7, lsr #4
	ldr r6, [r5], #4
	and r7, r6, #15
	and r8, r6, #240
	orr r7, r7, r8, lsl #4
	and r8, r6, #3840
	orr r7, r7, r8, lsl #8
	and r8, r6, #61440
	orr r7, r7, r8, lsl #12
	orr r10, r7, r7, lsl #4
	and r7, r6, #-268435456
	and r8, r6, #251658240
	orr r7, r7, r8, lsr #4
	and r8, r6, #15728640
	orr r7, r7, r8, lsr #8
	and r8, r6, #983040
	orr r7, r7, r8, lsr #12
	orr ip, r7, r7, lsr #4
	str r5, [sp, #48]
	mov pc, lr

	arm_func_start sub_81993CC
sub_81993CC: @ 0x081993CC
	ldr r5, [sp, #48]
	ldr r6, [r5], #4
	and r7, r6, #15
	and r8, r6, #240
	orr r7, r7, r8, lsl #4
	and r8, r6, #3840
	orr r7, r7, r8, lsl #8
	and r8, r6, #61440
	orr r7, r7, r8, lsl #12
	orr r9, r7, r7, lsl #4
	and r7, r6, #-268435456
	and r8, r6, #251658240
	orr r7, r7, r8, lsr #4
	and r8, r6, #15728640
	orr r7, r7, r8, lsr #8
	and r8, r6, #983040
	orr r7, r7, r8, lsr #12
	orr r10, r7, r7, lsr #4
	str r5, [sp, #48]
	mov pc, lr

	arm_func_start sub_819941C
sub_819941C: @ 0x0819941C
	umull r2, r0, r1, r0
	bx lr
