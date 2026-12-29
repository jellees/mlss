	.include "asm/macros.inc"

	.syntax unified
	.text

	thumb_func_start sub_80FADD4
sub_80FADD4:
	push {r4, r5, r6, lr}
	adds r6, r0, #0x0
	ldr r0, [r6, #0x24]
	ldr r2, _080FAE28 @ =0x000009A2
	adds r1, r0, r2
	ldrb r1, [r1, #0x00]
	lsrs r5, r1, #0x01
	ldr r1, _080FAE2C @ =0x00000888
	adds r4, r0, r1
	cmp r5, #0x00
	beq _080FAE06
_080FADEA:
	ldr r0, [r4, #0x00]
	cmp r0, #0x00
	beq _080FADF8
	bl sprite_destroy__FP6Sprite
	movs r0, #0x00
	str r0, [r4, #0x00]
_080FADF8:
	lsls r0, r5, #0x10
	ldr r2, _080FAE30 @ =0xFFFF0000
	adds r0, r0, r2
	adds r4, #0x04
	lsrs r5, r0, #0x10
	cmp r0, #0x00
	bgt _080FADEA
_080FAE06:
	ldr r1, [r6, #0x24]
	ldr r3, _080FAE28 @ =0x000009A2
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x01
	ands r0, r2
	strb r0, [r1, #0x00]
	ldr r1, [r6, #0x24]
	adds r1, r1, r3
	ldrb r2, [r1, #0x00]
	movs r0, #0x02
	negs r0, r0
	ands r0, r2
	strb r0, [r1, #0x00]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
_080FAE28: .4byte 0x000009A2
_080FAE2C: .4byte 0x00000888
_080FAE30: .4byte 0xFFFF0000
	thumb_func_start sub_80FAE34
sub_80FAE34:
	push {r4, r5, lr}
	movs r5, #0x0D
	ldr r4, [r0, #0x24]
_080FAE3A:
	ldr r0, _080FAE5C @ =0x03001034
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r1, r4, #0x0
	movs r2, #0xA8
	bl _call_via_r3
	adds r4, #0xA8
	lsls r0, r5, #0x10
	ldr r1, _080FAE60 @ =0xFFFF0000
	adds r0, r0, r1
	lsrs r5, r0, #0x10
	cmp r0, #0x00
	bgt _080FAE3A
	pop {r4, r5}
	pop {r0}
	bx r0
_080FAE5C: .4byte 0x03001034
_080FAE60: .4byte 0xFFFF0000
	thumb_func_start sub_80FAE64__4TmevP11EventThreadUc
sub_80FAE64__4TmevP11EventThreadUc:
	push {r4, r5, lr}
	adds r4, r1, #0x0
	lsls r2, r2, #0x18
	ldr r0, [r0, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r0, [r0, #0x00]
	lsrs r2, r2, #0x12
	adds r2, r2, r0
	ldr r3, [r2, #0x00]
	ldrb r1, [r3, #0x12]
	movs r5, #0x07
	negs r5, r5
	adds r0, r5, #0x0
	ands r0, r1
	movs r1, #0x02
	orrs r0, r1
	strb r0, [r3, #0x12]
	movs r1, #0x08
	ands r0, r1
	cmp r0, #0x00
	beq _080FAEBC
	adds r1, r4, #0x0
	adds r1, #0x9C
	ldr r0, [r1, #0x00]
	subs r0, #0x01
	str r0, [r1, #0x00]
	cmp r0, #0x00
	bne _080FAEB4
	ldrb r0, [r3, #0x12]
	movs r1, #0x10
	orrs r0, r1
	strb r0, [r3, #0x12]
	adds r2, r4, #0x0
	adds r2, #0xA0
	ldrh r0, [r2, #0x00]
	movs r1, #0x20
	eors r0, r1
	strh r0, [r2, #0x00]
_080FAEB4:
	ldrb r1, [r3, #0x12]
	adds r0, r5, #0x0
	ands r0, r1
	strb r0, [r3, #0x12]
_080FAEBC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
	thumb_func_start sub_80FAEC4__4TmevP11EventThreadUc
sub_80FAEC4__4TmevP11EventThreadUc:
	push {r4, lr}
	adds r4, r1, #0x0
	lsls r1, r2, #0x18
	lsrs r1, r1, #0x18
	ldr r0, [r0, #0x14]
	bl sub_8120E90__4MenuUc
	lsls r0, r0, #0x18
	lsrs r0, r0, #0x18
	cmp r0, #0x01
	bne _080FAEE6
	adds r0, r4, #0x0
	adds r0, #0xA0
	ldrh r1, [r0, #0x00]
	movs r2, #0x02
	eors r1, r2
	strh r1, [r0, #0x00]
_080FAEE6:
	pop {r4}
	pop {r0}
	bx r0
	thumb_func_start sub_80FAEEC
sub_80FAEEC:
	ldr r0, [r0, #0x24]
	ldr r1, _080FAEF8 @ =0x000009A1
	adds r0, r0, r1
	ldrb r0, [r0, #0x00]
	bx lr
	.byte 0x00, 0x00
_080FAEF8: .4byte 0x000009A1
	thumb_func_start sub_80FAEFC
sub_80FAEFC:
	push {r4, lr}
	adds r4, r0, #0x0
	bl sub_80F94A8__4Tmev
	adds r0, r4, #0x0
	bl sub_80FADD4
	ldr r0, _080FAF24 @ =0x03000FC0
	ldr r1, [r0, #0x00]
	movs r0, #0x80
	lsls r0, r0, #0x01
	adds r1, r1, r0
	ldr r0, [r1, #0x00]
	movs r2, #0x02
	negs r2, r2
	ands r0, r2
	str r0, [r1, #0x00]
	pop {r4}
	pop {r0}
	bx r0
_080FAF24: .4byte 0x03000FC0
	thumb_func_start sub_80FAF28
sub_80FAF28:
	push {r4, lr}
	adds r3, r0, #0x0
	ldr r0, [r3, #0x24]
	ldr r1, _080FAF70 @ =0x000009A3
	adds r0, r0, r1
	ldrb r1, [r0, #0x00]
	movs r0, #0x01
	ands r0, r1
	cmp r0, #0x00
	beq _080FAF62
	movs r2, #0x0C
	ldr r0, [r3, #0x14]
	movs r1, #0xAC
	lsls r1, r1, #0x01
	adds r0, r0, r1
	ldr r1, [r0, #0x00]
	movs r4, #0x00
_080FAF4A:
	ldr r0, [r1, #0x00]
	cmp r0, #0x00
	beq _080FAF54
	adds r0, #0x20
	strb r4, [r0, #0x00]
_080FAF54:
	adds r1, #0x40
	lsls r0, r2, #0x10
	ldr r2, _080FAF74 @ =0xFFFF0000
	adds r0, r0, r2
	lsrs r2, r0, #0x10
	cmp r0, #0x00
	bgt _080FAF4A
_080FAF62:
	adds r0, r3, #0x0
	bl sub_80FAE34
	pop {r4}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FAF70: .4byte 0x000009A3
_080FAF74: .4byte 0xFFFF0000
	.byte 0x10, 0xB5, 0x04, 0x1C, 0xFF, 0xF7, 0x5A, 0xFF, 0x20, 0x1C, 0xFE, 0xF7, 0x91, 0xFA, 0x10, 0xBC
	.byte 0x01, 0xBC, 0x00, 0x47
	thumb_func_start sub_80FAF8C
sub_80FAF8C:
	push {r4, lr}
	add sp, #-0x008
	adds r4, r0, #0x0
	adds r2, r1, #0x0
	adds r0, #0x1C
	ldr r1, [r4, #0x24]
	movs r3, #0x01
	str r3, [sp, #0x000]
	movs r3, #0xFF
	str r3, [sp, #0x004]
	movs r3, #0x00
	bl startScript__9EventBaseP11EventThreadPUcT2UsUc
	ldr r0, [r4, #0x24]
	ldr r1, _080FAFB8 @ =0x000009A1
	adds r0, r0, r1
	movs r1, #0x02
	strb r1, [r0, #0x00]
	add sp, #0x008
	pop {r4}
	pop {r0}
	bx r0
_080FAFB8: .4byte 0x000009A1
	.byte 0x10, 0xB5, 0x04, 0x1C, 0xA0, 0x6A, 0x04, 0x21, 0xEB, 0xF7, 0xF8, 0xFF, 0xA0, 0x6A, 0x10, 0x21
	.byte 0xEC, 0xF7, 0xA4, 0xF8, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00
	thumb_func_start sub_80FAFD8
sub_80FAFD8:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	adds r5, r1, #0x0
	ldr r0, _080FB058 @ =0x08CDC328
	str r0, [r4, #0x18]
	adds r0, r4, #0x0
	bl sub_80FAEFC
	ldr r0, [r4, #0x20]
	cmp r0, #0x00
	beq _080FAFF8
	movs r1, #0x03
	bl _._13struc_3000FC8
	movs r0, #0x00
	str r0, [r4, #0x20]
_080FAFF8:
	ldr r0, [r4, #0x28]
	cmp r0, #0x00
	beq _080FB008
	movs r1, #0x03
	bl _._13struc_3000FCC
	movs r0, #0x00
	str r0, [r4, #0x28]
_080FB008:
	ldr r0, [r4, #0x24]
	bl heap_free__FPv
	ldr r0, _080FB05C @ =0x03000FC0
	ldr r1, [r0, #0x00]
	ldr r0, _080FB060 @ =0x0000055C
	adds r2, r1, r0
	ldr r0, _080FB064 @ =0x083B9704
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB068 @ =0x083B98C4
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	ldr r0, _080FB06C @ =0x00000564
	adds r2, r1, r0
	ldr r0, _080FB070 @ =0x083B9D00
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	movs r0, #0xAD
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB074 @ =0x083BA13C
	ldr r0, [r0, #0x00]
	str r0, [r2, #0x00]
	ldr r0, _080FB078 @ =0x0000056C
	adds r1, r1, r0
	ldr r0, _080FB07C @ =0x083BA4A8
	ldr r0, [r0, #0x00]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	adds r1, r5, #0x0
	bl _._7Process
	pop {r4, r5}
	pop {r0}
	bx r0
	.byte 0x00, 0x00
_080FB058: .4byte 0x08CDC328
_080FB05C: .4byte 0x03000FC0
_080FB060: .4byte 0x0000055C
_080FB064: .4byte 0x083B9704
_080FB068: .4byte 0x083B98C4
_080FB06C: .4byte 0x00000564
_080FB070: .4byte 0x083B9D00
_080FB074: .4byte 0x083BA13C
_080FB078: .4byte 0x0000056C
_080FB07C: .4byte 0x083BA4A8
	thumb_func_start sub_80FB080
sub_80FB080:
	push {r4, r5, lr}
	adds r4, r0, #0x0
	lsls r1, r1, #0x18
	lsrs r1, r1, #0x18
	bl __7ProcessUcPc
	ldr r0, _080FB0F4 @ =0x08CDC328
	str r0, [r4, #0x18]
	movs r0, #0x00
	str r0, [r4, #0x28]
	str r0, [r4, #0x20]
	ldr r5, _080FB0F8 @ =0x000009A8
	ldr r2, _080FB0FC @ =0x082001E0
	movs r0, #0x01
	adds r1, r5, #0x0
	bl heap_alloc__FiUiPc
	adds r1, r0, #0x0
	str r1, [r4, #0x24]
	ldr r0, _080FB100 @ =0x03001034
	ldr r3, [r0, #0x00]
	movs r0, #0x00
	adds r2, r5, #0x0
	bl _call_via_r3
	ldr r0, _080FB104 @ =0x03000FC0
	ldr r1, [r0, #0x00]
	ldr r0, _080FB108 @ =0x0000055C
	adds r2, r1, r0
	ldr r0, _080FB10C @ =0x083B9704
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	movs r0, #0xAC
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB110 @ =0x083B98C4
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, _080FB114 @ =0x00000564
	adds r2, r1, r0
	ldr r0, _080FB118 @ =0x083B9D00
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	movs r0, #0xAD
	lsls r0, r0, #0x03
	adds r2, r1, r0
	ldr r0, _080FB11C @ =0x083BA13C
	ldr r0, [r0, #0x08]
	str r0, [r2, #0x00]
	ldr r0, _080FB120 @ =0x0000056C
	adds r1, r1, r0
	ldr r0, _080FB124 @ =0x083BA4A8
	ldr r0, [r0, #0x08]
	str r0, [r1, #0x00]
	adds r0, r4, #0x0
	pop {r4, r5}
	pop {r1}
	bx r1
_080FB0F4: .4byte 0x08CDC328
_080FB0F8: .4byte 0x000009A8
_080FB0FC: .4byte 0x082001E0
_080FB100: .4byte 0x03001034
_080FB104: .4byte 0x03000FC0
_080FB108: .4byte 0x0000055C
_080FB10C: .4byte 0x083B9704
_080FB110: .4byte 0x083B98C4
_080FB114: .4byte 0x00000564
_080FB118: .4byte 0x083B9D00
_080FB11C: .4byte 0x083BA13C
_080FB120: .4byte 0x0000056C
_080FB124: .4byte 0x083BA4A8

	.section .rodata
	.align 2, 0

	.byte 0x41, 0x4D, 0x45, 0x57, 0x00, 0x00, 0x00, 0x00

	.section .gnu.linkonce.d.asm_menu_event_script, "aw"
	.align 2, 0

	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x79, 0x8F, 0x0F, 0x08
