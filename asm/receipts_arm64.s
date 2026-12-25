; ARM64 Mach-O receipt summarizer for Apple Silicon.
; Build: clang -arch arm64 asm/receipts_arm64.s -o target/receipts-arm64
; Run:   target/receipts-arm64 [data-directory]
;
; Apple Clang generated this listing from a standalone reference implementation.
; The listing assembles and links by itself against macOS libc. JSON parsing,
; EAN lookup and aggregation are implemented in this listing.
;
; The catalog uses a sorted product array and a contiguous name buffer.
; Receipts are read one at a time. Sales are aggregated in an open-addressed
; table keyed by EAN and currency. Each item is joined to the catalog before
; aggregation, and the matching product is retained for output.

	.build_version macos, 27, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #1936
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	cmp	w0, #2
	b.lt	LBB0_2
; %bb.1:
	ldr	x19, [x1, #8]
	b	LBB0_3
LBB0_2:
Lloh3:
	adrp	x19, l_.str@PAGE
Lloh4:
	add	x19, x19, l_.str@PAGEOFF
LBB0_3:
	mov	x0, x19
	bl	_strlen
	mov	x20, x0
	add	x0, x0, #16
	bl	_malloc
	cbz	x0, LBB0_415
; %bb.4:
	mov	x22, x0
Lloh5:
	adrp	x8, l_.str.1@PAGE
Lloh6:
	add	x8, x8, l_.str.1@PAGEOFF
	stp	x19, x8, [sp]
Lloh7:
	adrp	x2, l_.str.4@PAGE
Lloh8:
	add	x2, x2, l_.str.4@PAGEOFF
	add	x1, x20, #16
	bl	_snprintf
	mov	x0, x19
	bl	_strlen
	mov	x21, x0
	add	x0, x0, #16
	bl	_malloc
	cbz	x0, LBB0_416
; %bb.5:
	mov	x20, x0
Lloh9:
	adrp	x8, l_.str.2@PAGE
Lloh10:
	add	x8, x8, l_.str.2@PAGEOFF
	stp	x19, x8, [sp]
Lloh11:
	adrp	x2, l_.str.4@PAGE
Lloh12:
	add	x2, x2, l_.str.4@PAGEOFF
	add	x1, x21, #16
	bl	_snprintf
Lloh13:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh14:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh15:
	ldr	x0, [x8]
	mov	x1, #0                          ; =0x0
	mov	w2, #0                          ; =0x0
	mov	w3, #131072                     ; =0x20000
	bl	_setvbuf
	cbnz	w0, LBB0_417
; %bb.6:
Lloh16:
	adrp	x8, __MergedGlobals@PAGE
Lloh17:
	add	x8, x8, __MergedGlobals@PAGEOFF
	stp	x22, xzr, [x8]
Lloh18:
	adrp	x1, l_.str.15@PAGE
Lloh19:
	add	x1, x1, l_.str.15@PAGEOFF
	mov	x0, x22
	bl	_fopen
	cbz	x0, LBB0_418
; %bb.7:
	mov	x19, x0
	mov	x1, #0                          ; =0x0
	mov	w2, #0                          ; =0x0
	mov	w3, #131072                     ; =0x20000
	bl	_setvbuf
	cbnz	w0, LBB0_419
; %bb.8:
	str	x22, [sp, #16]                  ; 8-byte Folded Spill
	stp	x22, x19, [sp, #240]
	add	x8, sp, #240
	stp	xzr, xzr, [sp, #264]
	str	xzr, [sp, #256]
	add	x0, x8, #16
	add	x1, x8, #24
	mov	x2, x19
	bl	_getline
	str	x20, [sp, #24]                  ; 8-byte Folded Spill
	tbnz	x0, #63, LBB0_310
; %bb.9:
	str	xzr, [sp, #96]                  ; 8-byte Folded Spill
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
	mov	x21, #0                         ; =0x0
	str	xzr, [sp, #160]                 ; 8-byte Folded Spill
	mov	x24, #0                         ; =0x0
	mov	x23, #0                         ; =0x0
	str	wzr, [sp, #152]                 ; 4-byte Folded Spill
	mov	w28, #1                         ; =0x1
	mov	x20, #9728                      ; =0x2600
	movk	x20, #1, lsl #32
	mov	x19, #-3689348814741910324      ; =0xcccccccccccccccc
	movk	x19, #52429
	mov	w27, #10                        ; =0xa
	b	LBB0_12
LBB0_10:                                ;   in Loop: Header=BB0_12 Depth=1
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
LBB0_11:                                ;   in Loop: Header=BB0_12 Depth=1
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	add	x0, x0, x24
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x26
	bl	_memcpy
	add	x9, x22, #1
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	mov	w10, #24                        ; =0x18
	madd	x8, x22, x10, x8
	stp	x21, x24, [x8]
	str	x26, [x8, #16]
	mov	x21, x9
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_free
	ldr	x2, [sp, #248]
	add	x8, sp, #240
	add	x0, x8, #16
	add	x1, x8, #24
	bl	_getline
	mov	x24, x25
	tbnz	x0, #63, LBB0_86
LBB0_12:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_13 Depth 2
                                        ;     Child Loop BB0_20 Depth 2
                                        ;     Child Loop BB0_26 Depth 2
                                        ;       Child Loop BB0_27 Depth 3
                                        ;       Child Loop BB0_38 Depth 3
                                        ;       Child Loop BB0_43 Depth 3
                                        ;       Child Loop BB0_51 Depth 3
                                        ;     Child Loop BB0_61 Depth 2
                                        ;     Child Loop BB0_68 Depth 2
                                        ;     Child Loop BB0_82 Depth 2
	mov	x22, x21
	ldr	x8, [sp, #272]
	ldr	x9, [sp, #256]
	add	x8, x8, #1
	str	x8, [sp, #272]
	adrp	x10, __MergedGlobals@PAGE+8
	str	x8, [x10, __MergedGlobals@PAGEOFF+8]
	add	x8, x9, x0
	stp	x9, x8, [x29, #-216]
	cbz	x0, LBB0_17
LBB0_13:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x28, x10
	and	x10, x10, x20
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_16
; %bb.14:                               ;   in Loop: Header=BB0_13 Depth=2
	add	x9, x9, #1
	subs	x0, x0, #1
	b.ne	LBB0_13
; %bb.15:                               ;   in Loop: Header=BB0_12 Depth=1
	mov	x9, x8
LBB0_16:                                ;   in Loop: Header=BB0_12 Depth=1
	stur	x9, [x29, #-216]
LBB0_17:                                ;   in Loop: Header=BB0_12 Depth=1
	cmp	x9, x8
	b.eq	LBB0_393
; %bb.18:                               ;   in Loop: Header=BB0_12 Depth=1
	ldrb	w10, [x9]
	cmp	w10, #123
	b.ne	LBB0_393
; %bb.19:                               ;   in Loop: Header=BB0_12 Depth=1
	add	x10, x9, #1
	stur	x10, [x29, #-216]
	cmp	x10, x8
	b.hs	LBB0_22
LBB0_20:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w9, [x10]
	cmp	w9, #32
	lsl	x9, x28, x9
	and	x9, x9, x20
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_22
; %bb.21:                               ;   in Loop: Header=BB0_20 Depth=2
	add	x10, x10, #1
	stur	x10, [x29, #-216]
	cmp	x10, x8
	b.ne	LBB0_20
	b	LBB0_25
LBB0_22:                                ;   in Loop: Header=BB0_12 Depth=1
	cmp	x10, x8
	b.eq	LBB0_25
; %bb.23:                               ;   in Loop: Header=BB0_12 Depth=1
	ldrb	w9, [x10], #1
	cmp	w9, #125
	b.ne	LBB0_25
; %bb.24:                               ;   in Loop: Header=BB0_12 Depth=1
	stp	xzr, xzr, [sp, #168]            ; 16-byte Folded Spill
	mov	w9, #0                          ; =0x0
	mov	x26, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	stur	x10, [x29, #-216]
	cmp	x10, x8
	b.lo	LBB0_68
	b	LBB0_72
LBB0_25:                                ;   in Loop: Header=BB0_12 Depth=1
	stp	xzr, xzr, [sp, #168]            ; 16-byte Folded Spill
	mov	w25, #0                         ; =0x0
	mov	x26, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
LBB0_26:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_27 Depth 3
                                        ;       Child Loop BB0_38 Depth 3
                                        ;       Child Loop BB0_43 Depth 3
                                        ;       Child Loop BB0_51 Depth 3
	sub	x0, x29, #192
	sub	x1, x29, #216
	mov	w2, #1                          ; =0x1
	bl	_json_string
	ldp	x9, x8, [x29, #-216]
	cmp	x9, x8
	b.hs	LBB0_31
LBB0_27:                                ;   Parent Loop BB0_12 Depth=1
                                        ;     Parent Loop BB0_26 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x28, x10
	and	x10, x10, x20
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_30
; %bb.28:                               ;   in Loop: Header=BB0_27 Depth=3
	add	x9, x9, #1
	cmp	x9, x8
	b.ne	LBB0_27
; %bb.29:                               ;   in Loop: Header=BB0_26 Depth=2
	mov	x9, x8
LBB0_30:                                ;   in Loop: Header=BB0_26 Depth=2
	stur	x9, [x29, #-216]
LBB0_31:                                ;   in Loop: Header=BB0_26 Depth=2
	cmp	x9, x8
	b.eq	LBB0_381
; %bb.32:                               ;   in Loop: Header=BB0_26 Depth=2
	ldrb	w10, [x9], #1
	cmp	w10, #58
	b.ne	LBB0_381
; %bb.33:                               ;   in Loop: Header=BB0_26 Depth=2
	stur	x9, [x29, #-216]
	ldur	x10, [x29, #-184]
	cmp	x10, #4
	b.eq	LBB0_48
; %bb.34:                               ;   in Loop: Header=BB0_26 Depth=2
	cmp	x10, #2
	b.ne	LBB0_49
; %bb.35:                               ;   in Loop: Header=BB0_26 Depth=2
	ldur	x10, [x29, #-192]
	ldrh	w10, [x10]
	mov	w11, #25705                     ; =0x6469
	cmp	w10, w11
	b.ne	LBB0_49
; %bb.36:                               ;   in Loop: Header=BB0_26 Depth=2
	tbnz	w25, #0, LBB0_398
; %bb.37:                               ;   in Loop: Header=BB0_26 Depth=2
	cmp	x9, x8
	mov	w14, #-48                       ; =0xffffffd0
	b.hs	LBB0_40
LBB0_38:                                ;   Parent Loop BB0_12 Depth=1
                                        ;     Parent Loop BB0_26 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x28, x10
	and	x10, x10, x20
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_40
; %bb.39:                               ;   in Loop: Header=BB0_38 Depth=3
	add	x9, x9, #1
	stur	x9, [x29, #-216]
	cmp	x9, x8
	b.ne	LBB0_38
LBB0_40:                                ;   in Loop: Header=BB0_26 Depth=2
	cmp	x9, x8
	b.eq	LBB0_391
; %bb.41:                               ;   in Loop: Header=BB0_26 Depth=2
	ldrb	w10, [x9]
	sub	w10, w10, #58
	cmn	w10, #10
	b.lo	LBB0_391
; %bb.42:                               ;   in Loop: Header=BB0_26 Depth=2
	mov	x11, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	orr	w25, w25, #0x1
LBB0_43:                                ;   Parent Loop BB0_12 Depth=1
                                        ;     Parent Loop BB0_26 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	mov	x10, x11
	add	x12, x9, x11
	add	x11, x12, #1
	stur	x11, [x29, #-216]
	ldrb	w12, [x12]
	add	w12, w12, w14
	mvn	x13, x12
	umulh	x13, x13, x19
	cmp	x21, x13, lsr #3
	b.hi	LBB0_380
; %bb.44:                               ;   in Loop: Header=BB0_43 Depth=3
	madd	x21, x21, x27, x12
	cmp	x11, x8
	b.hs	LBB0_46
; %bb.45:                               ;   in Loop: Header=BB0_43 Depth=3
	ldrb	w11, [x11]
	sub	w12, w11, #58
	add	x11, x10, #1
	cmn	w12, #11
	b.hi	LBB0_43
LBB0_46:                                ;   in Loop: Header=BB0_26 Depth=2
	ldrb	w8, [x9]
	cmp	w8, #48
	b.ne	LBB0_50
; %bb.47:                               ;   in Loop: Header=BB0_26 Depth=2
	add	x8, x10, #1
	cmp	x8, #2
	b.lt	LBB0_50
	b	LBB0_399
LBB0_48:                                ;   in Loop: Header=BB0_26 Depth=2
	ldur	x8, [x29, #-192]
	ldr	w8, [x8]
	mov	w9, #24942                      ; =0x616e
	movk	w9, #25965, lsl #16
	cmp	w8, w9
	b.eq	LBB0_58
LBB0_49:                                ;   in Loop: Header=BB0_26 Depth=2
	sub	x0, x29, #216
	mov	w1, #1                          ; =0x1
	bl	_skip_value
LBB0_50:                                ;   in Loop: Header=BB0_26 Depth=2
	ldur	x0, [x29, #-176]
	bl	_free
	ldp	x9, x8, [x29, #-216]
	cmp	x9, x8
	b.hs	LBB0_55
LBB0_51:                                ;   Parent Loop BB0_12 Depth=1
                                        ;     Parent Loop BB0_26 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x28, x10
	and	x10, x10, x20
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_54
; %bb.52:                               ;   in Loop: Header=BB0_51 Depth=3
	add	x9, x9, #1
	cmp	x9, x8
	b.ne	LBB0_51
; %bb.53:                               ;   in Loop: Header=BB0_26 Depth=2
	mov	x9, x8
LBB0_54:                                ;   in Loop: Header=BB0_26 Depth=2
	stur	x9, [x29, #-216]
LBB0_55:                                ;   in Loop: Header=BB0_26 Depth=2
	cmp	x9, x8
	b.eq	LBB0_60
; %bb.56:                               ;   in Loop: Header=BB0_26 Depth=2
	ldrb	w10, [x9]
	cmp	w10, #44
	b.ne	LBB0_60
; %bb.57:                               ;   in Loop: Header=BB0_26 Depth=2
	add	x8, x9, #1
	stur	x8, [x29, #-216]
	b	LBB0_26
LBB0_58:                                ;   in Loop: Header=BB0_26 Depth=2
	tbnz	w25, #1, LBB0_400
; %bb.59:                               ;   in Loop: Header=BB0_26 Depth=2
	orr	w25, w25, #0x2
	add	x0, sp, #200
	sub	x1, x29, #216
	mov	w2, #1                          ; =0x1
	bl	_json_string
	ldp	x9, x26, [sp, #200]
	ldr	x8, [sp, #216]
	stp	x9, x8, [sp, #168]              ; 16-byte Folded Spill
	ldur	x0, [x29, #-176]
	bl	_free
	ldp	x9, x8, [x29, #-216]
	cmp	x9, x8
	b.lo	LBB0_51
	b	LBB0_55
LBB0_60:                                ;   in Loop: Header=BB0_12 Depth=1
	cmp	x9, x8
	b.hs	LBB0_65
LBB0_61:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x28, x10
	and	x10, x10, x20
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_64
; %bb.62:                               ;   in Loop: Header=BB0_61 Depth=2
	add	x9, x9, #1
	cmp	x9, x8
	b.ne	LBB0_61
; %bb.63:                               ;   in Loop: Header=BB0_12 Depth=1
	mov	x9, x8
LBB0_64:                                ;   in Loop: Header=BB0_12 Depth=1
	stur	x9, [x29, #-216]
LBB0_65:                                ;   in Loop: Header=BB0_12 Depth=1
	cmp	x9, x8
	b.eq	LBB0_401
; %bb.66:                               ;   in Loop: Header=BB0_12 Depth=1
	ldrb	w10, [x9]
	cmp	w10, #125
	b.ne	LBB0_401
; %bb.67:                               ;   in Loop: Header=BB0_12 Depth=1
	add	x10, x9, #1
	stur	x10, [x29, #-216]
	cmp	w25, #3
	cset	w9, eq
	cmp	x10, x8
	b.hs	LBB0_72
LBB0_68:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w11, [x10]
	cmp	w11, #32
	lsl	x11, x28, x11
	and	x11, x11, x20
	ccmp	x11, #0, #4, ls
	b.eq	LBB0_71
; %bb.69:                               ;   in Loop: Header=BB0_68 Depth=2
	add	x10, x10, #1
	cmp	x10, x8
	b.ne	LBB0_68
; %bb.70:                               ;   in Loop: Header=BB0_12 Depth=1
	stur	x8, [x29, #-216]
	b	LBB0_73
LBB0_71:                                ;   in Loop: Header=BB0_12 Depth=1
	stur	x10, [x29, #-216]
LBB0_72:                                ;   in Loop: Header=BB0_12 Depth=1
	cmp	x10, x8
	b.ne	LBB0_404
LBB0_73:                                ;   in Loop: Header=BB0_12 Depth=1
	tbz	w9, #0, LBB0_402
; %bb.74:                               ;   in Loop: Header=BB0_12 Depth=1
	cbz	x22, LBB0_76
; %bb.75:                               ;   in Loop: Header=BB0_12 Depth=1
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	mov	w9, #24                         ; =0x18
	madd	x8, x22, x9, x8
	ldur	x8, [x8, #-24]
	cmp	x8, x21
	ldr	w8, [sp, #152]                  ; 4-byte Folded Reload
	csinc	w8, w8, wzr, lo
	str	w8, [sp, #152]                  ; 4-byte Folded Spill
LBB0_76:                                ;   in Loop: Header=BB0_12 Depth=1
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	cmp	x22, x8
	b.ne	LBB0_79
; %bb.77:                               ;   in Loop: Header=BB0_12 Depth=1
	lsl	x8, x22, #1
	cmp	x22, #0
	mov	w9, #4096                       ; =0x1000
	csel	x9, x9, x8, eq
	mov	x8, #-6148914691236517206       ; =0xaaaaaaaaaaaaaaaa
	movk	x8, #2730, lsl #48
	cmp	x9, x8
	b.hi	LBB0_406
; %bb.78:                               ;   in Loop: Header=BB0_12 Depth=1
	str	x9, [sp, #160]                  ; 8-byte Folded Spill
	add	x8, x9, x9, lsl #1
	lsl	x1, x8, #3
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_realloc
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	cbz	x0, LBB0_407
LBB0_79:                                ;   in Loop: Header=BB0_12 Depth=1
	mov	x8, #-2                         ; =0xfffffffffffffffe
	sub	x8, x8, x24
	cmp	x26, x8
	b.hi	LBB0_403
; %bb.80:                               ;   in Loop: Header=BB0_12 Depth=1
	add	x25, x26, x24
	add	x8, x25, #1
	cmp	x8, x23
	b.ls	LBB0_10
; %bb.81:                               ;   in Loop: Header=BB0_12 Depth=1
	cmp	x23, #0
	mov	w9, #65536                      ; =0x10000
	csel	x23, x9, x23, eq
	cmp	x23, x8
	b.hs	LBB0_84
LBB0_82:                                ;   Parent Loop BB0_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	tbnz	x23, #63, LBB0_385
; %bb.83:                               ;   in Loop: Header=BB0_82 Depth=2
	lsl	x23, x23, #1
	cmp	x23, x8
	b.lo	LBB0_82
LBB0_84:                                ;   in Loop: Header=BB0_12 Depth=1
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x23
	bl	_realloc
	cbnz	x0, LBB0_11
; %bb.85:
	bl	_main.cold.11
LBB0_86:
	ldr	x0, [sp, #248]
	bl	_ferror
	ldr	x20, [sp, #24]                  ; 8-byte Folded Reload
	cbnz	w0, LBB0_420
; %bb.87:
	ldr	w8, [sp, #152]                  ; 4-byte Folded Reload
	cbz	w8, LBB0_91
; %bb.88:
Lloh20:
	adrp	x3, _compare_product@PAGE
Lloh21:
	add	x3, x3, _compare_product@PAGEOFF
	ldr	x19, [sp, #96]                  ; 8-byte Folded Reload
	mov	x0, x19
	mov	x1, x21
	mov	w2, #24                         ; =0x18
	bl	_qsort
	cmp	x21, #2
	b.lo	LBB0_361
LBB0_89:                                ; =>This Inner Loop Header: Depth=1
	ldr	x9, [x19]
	ldr	x10, [x19, #24]!
	cmp	x9, x10
	b.eq	LBB0_411
; %bb.90:                               ;   in Loop: Header=BB0_89 Depth=1
	subs	x22, x22, #1
	b.ne	LBB0_89
LBB0_91:
	ldr	x27, [sp, #96]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #248]
	bl	_fclose
	cbnz	w0, LBB0_312
LBB0_92:
	ldr	x0, [sp, #256]
	bl	_free
	add	x8, sp, #240
	str	x8, [sp, #1776]
	mov	w8, #64                         ; =0x40
	str	x8, [sp, #1792]
Lloh22:
	adrp	x8, __MergedGlobals@PAGE
Lloh23:
	add	x8, x8, __MergedGlobals@PAGEOFF
	stp	x20, xzr, [x8]
Lloh24:
	adrp	x1, l_.str.15@PAGE
Lloh25:
	add	x1, x1, l_.str.15@PAGEOFF
	mov	x0, x20
	bl	_fopen
	cbz	x0, LBB0_421
; %bb.93:
	mov	x19, x0
	mov	x1, #0                          ; =0x0
	mov	w2, #0                          ; =0x0
	mov	w3, #131072                     ; =0x20000
	bl	_setvbuf
	cbnz	w0, LBB0_422
; %bb.94:
	stp	x20, x19, [sp, #200]
	add	x8, sp, #200
	stp	xzr, xzr, [sp, #224]
	str	xzr, [sp, #216]
	add	x0, x8, #16
	add	x1, x8, #24
	mov	x2, x19
	bl	_getline
	str	x27, [sp, #96]                  ; 8-byte Folded Spill
	mov	x11, #0                         ; =0x0
	tbnz	x0, #63, LBB0_313
; %bb.95:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	mov	x12, #0                         ; =0x0
	str	xzr, [sp, #64]                  ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
	str	xzr, [sp, #32]                  ; 8-byte Folded Spill
	str	xzr, [sp, #176]                 ; 8-byte Folded Spill
	lsr	x8, x21, #1
	mov	w19, #24                        ; =0x18
	madd	x9, x8, x19, x27
	stp	x21, x9, [sp, #120]             ; 16-byte Folded Spill
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
	add	x8, x8, #1
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
	mov	w24, #1                         ; =0x1
	mov	x26, #9728                      ; =0x2600
	movk	x26, #1, lsl #32
	mov	w23, #40                        ; =0x28
	b	LBB0_98
LBB0_96:                                ;   in Loop: Header=BB0_98 Depth=1
	mov	x22, x9
	str	x9, [sp, #176]                  ; 8-byte Folded Spill
	mov	w19, #24                        ; =0x18
LBB0_97:                                ;   in Loop: Header=BB0_98 Depth=1
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_free
	ldr	x2, [sp, #208]
	add	x8, sp, #200
	add	x0, x8, #16
	add	x1, x8, #24
	bl	_getline
	ldp	x12, x11, [sp, #72]             ; 16-byte Folded Reload
	tbnz	x0, #63, LBB0_314
LBB0_98:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_99 Depth 2
                                        ;     Child Loop BB0_106 Depth 2
                                        ;     Child Loop BB0_111 Depth 2
                                        ;       Child Loop BB0_112 Depth 3
                                        ;       Child Loop BB0_136 Depth 3
                                        ;       Child Loop BB0_141 Depth 3
                                        ;       Child Loop BB0_147 Depth 3
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_153 Depth 4
                                        ;         Child Loop BB0_158 Depth 4
                                        ;           Child Loop BB0_159 Depth 5
                                        ;           Child Loop BB0_171 Depth 5
                                        ;           Child Loop BB0_176 Depth 5
                                        ;           Child Loop BB0_184 Depth 5
                                        ;           Child Loop BB0_189 Depth 5
                                        ;           Child Loop BB0_207 Depth 5
                                        ;           Child Loop BB0_212 Depth 5
                                        ;           Child Loop BB0_198 Depth 5
                                        ;         Child Loop BB0_218 Depth 4
                                        ;         Child Loop BB0_235 Depth 4
                                        ;       Child Loop BB0_240 Depth 3
                                        ;       Child Loop BB0_127 Depth 3
                                        ;     Child Loop BB0_247 Depth 2
                                        ;     Child Loop BB0_253 Depth 2
                                        ;     Child Loop BB0_264 Depth 2
                                        ;     Child Loop BB0_275 Depth 2
                                        ;       Child Loop BB0_277 Depth 3
                                        ;       Child Loop BB0_289 Depth 3
                                        ;         Child Loop BB0_292 Depth 4
                                        ;       Child Loop BB0_298 Depth 3
	ldr	x8, [sp, #232]
	ldr	x9, [sp, #216]
	add	x8, x8, #1
	str	x8, [sp, #232]
	adrp	x10, __MergedGlobals@PAGE+8
	str	x8, [x10, __MergedGlobals@PAGEOFF+8]
	add	x8, x9, x0
	stp	x9, x8, [sp, #184]
	str	xzr, [sp, #1784]
	cbz	x0, LBB0_103
LBB0_99:                                ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x24, x10
	and	x10, x10, x26
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_102
; %bb.100:                              ;   in Loop: Header=BB0_99 Depth=2
	add	x9, x9, #1
	subs	x0, x0, #1
	b.ne	LBB0_99
; %bb.101:                              ;   in Loop: Header=BB0_98 Depth=1
	mov	x9, x8
LBB0_102:                               ;   in Loop: Header=BB0_98 Depth=1
	str	x9, [sp, #184]
LBB0_103:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x9, x8
	b.eq	LBB0_396
; %bb.104:                              ;   in Loop: Header=BB0_98 Depth=1
	ldrb	w10, [x9], #1
	cmp	w10, #123
	b.ne	LBB0_396
; %bb.105:                              ;   in Loop: Header=BB0_98 Depth=1
	str	x9, [sp, #184]
	cmp	x9, x8
	b.hs	LBB0_108
LBB0_106:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x24, x10
	and	x10, x10, x26
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_108
; %bb.107:                              ;   in Loop: Header=BB0_106 Depth=2
	add	x9, x9, #1
	str	x9, [sp, #184]
	cmp	x9, x8
	b.ne	LBB0_106
	b	LBB0_110
LBB0_108:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x9, x8
	b.eq	LBB0_110
; %bb.109:                              ;   in Loop: Header=BB0_98 Depth=1
	ldrb	w8, [x9]
	cmp	w8, #125
	b.eq	LBB0_409
LBB0_110:                               ;   in Loop: Header=BB0_98 Depth=1
	stp	x12, x11, [sp, #72]             ; 16-byte Folded Spill
	stp	x22, xzr, [sp, #136]            ; 16-byte Folded Spill
	str	xzr, [sp, #88]                  ; 8-byte Folded Spill
	str	xzr, [sp, #152]                 ; 8-byte Folded Spill
	str	wzr, [sp, #160]                 ; 4-byte Folded Spill
LBB0_111:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_112 Depth 3
                                        ;       Child Loop BB0_136 Depth 3
                                        ;       Child Loop BB0_141 Depth 3
                                        ;       Child Loop BB0_147 Depth 3
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_153 Depth 4
                                        ;         Child Loop BB0_158 Depth 4
                                        ;           Child Loop BB0_159 Depth 5
                                        ;           Child Loop BB0_171 Depth 5
                                        ;           Child Loop BB0_176 Depth 5
                                        ;           Child Loop BB0_184 Depth 5
                                        ;           Child Loop BB0_189 Depth 5
                                        ;           Child Loop BB0_207 Depth 5
                                        ;           Child Loop BB0_212 Depth 5
                                        ;           Child Loop BB0_198 Depth 5
                                        ;         Child Loop BB0_218 Depth 4
                                        ;         Child Loop BB0_235 Depth 4
                                        ;       Child Loop BB0_240 Depth 3
                                        ;       Child Loop BB0_127 Depth 3
	sub	x0, x29, #216
	add	x1, sp, #184
	mov	w2, #1                          ; =0x1
	bl	_json_string
	ldp	x8, x28, [sp, #184]
	cmp	x8, x28
	b.hs	LBB0_116
LBB0_112:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_115
; %bb.113:                              ;   in Loop: Header=BB0_112 Depth=3
	add	x8, x8, #1
	cmp	x8, x28
	b.ne	LBB0_112
; %bb.114:                              ;   in Loop: Header=BB0_111 Depth=2
	mov	x8, x28
LBB0_115:                               ;   in Loop: Header=BB0_111 Depth=2
	str	x8, [sp, #184]
LBB0_116:                               ;   in Loop: Header=BB0_111 Depth=2
	cmp	x8, x28
	b.eq	LBB0_378
; %bb.117:                              ;   in Loop: Header=BB0_111 Depth=2
	ldrb	w9, [x8], #1
	cmp	w9, #58
	b.ne	LBB0_378
; %bb.118:                              ;   in Loop: Header=BB0_111 Depth=2
	str	x8, [sp, #184]
	ldur	x9, [x29, #-208]
	cmp	x9, #5
	b.eq	LBB0_123
; %bb.119:                              ;   in Loop: Header=BB0_111 Depth=2
	cmp	x9, #8
	b.ne	LBB0_124
; %bb.120:                              ;   in Loop: Header=BB0_111 Depth=2
	ldur	x8, [x29, #-216]
	ldr	x8, [x8]
	mov	x9, #30051                      ; =0x7563
	movk	x9, #29298, lsl #16
	movk	x9, #28261, lsl #32
	movk	x9, #31075, lsl #48
	cmp	x8, x9
	b.ne	LBB0_124
; %bb.121:                              ;   in Loop: Header=BB0_111 Depth=2
	ldr	w8, [sp, #160]                  ; 4-byte Folded Reload
	tbnz	w8, #0, LBB0_395
; %bb.122:                              ;   in Loop: Header=BB0_111 Depth=2
	orr	w8, w8, #0x1
	str	w8, [sp, #160]                  ; 4-byte Folded Spill
	sub	x0, x29, #192
	add	x1, sp, #184
	mov	w2, #1                          ; =0x1
	bl	_json_string
	ldp	x9, x8, [x29, #-192]
	stp	x9, x8, [sp, #144]              ; 16-byte Folded Spill
	ldur	x8, [x29, #-176]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	b	LBB0_125
LBB0_123:                               ;   in Loop: Header=BB0_111 Depth=2
	ldur	x9, [x29, #-216]
	ldr	w10, [x9]
	ldrb	w9, [x9, #4]
	mov	w11, #29801                     ; =0x7469
	movk	w11, #28005, lsl #16
	cmp	w10, w11
	mov	w10, #115                       ; =0x73
	ccmp	w9, w10, #0, eq
	b.eq	LBB0_134
LBB0_124:                               ;   in Loop: Header=BB0_111 Depth=2
	add	x0, sp, #184
	mov	w1, #1                          ; =0x1
	bl	_skip_value
LBB0_125:                               ;   in Loop: Header=BB0_111 Depth=2
	ldur	x0, [x29, #-200]
	bl	_free
	ldp	x9, x8, [sp, #184]
	cmp	x9, x8
	b.hs	LBB0_131
; %bb.126:                              ;   in Loop: Header=BB0_111 Depth=2
	ldr	x11, [sp, #176]                 ; 8-byte Folded Reload
LBB0_127:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x24, x10
	and	x10, x10, x26
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_130
; %bb.128:                              ;   in Loop: Header=BB0_127 Depth=3
	add	x9, x9, #1
	cmp	x9, x8
	b.ne	LBB0_127
; %bb.129:                              ;   in Loop: Header=BB0_111 Depth=2
	mov	x9, x8
LBB0_130:                               ;   in Loop: Header=BB0_111 Depth=2
	str	x9, [sp, #184]
	cmp	x9, x8
	b.ne	LBB0_132
	b	LBB0_245
LBB0_131:                               ;   in Loop: Header=BB0_111 Depth=2
	ldr	x11, [sp, #176]                 ; 8-byte Folded Reload
	cmp	x9, x8
	b.eq	LBB0_245
LBB0_132:                               ;   in Loop: Header=BB0_111 Depth=2
	ldrb	w10, [x9]
	cmp	w10, #44
	b.ne	LBB0_245
; %bb.133:                              ;   in Loop: Header=BB0_111 Depth=2
	add	x8, x9, #1
	str	x8, [sp, #184]
	b	LBB0_111
LBB0_134:                               ;   in Loop: Header=BB0_111 Depth=2
	ldr	w9, [sp, #160]                  ; 4-byte Folded Reload
	tbnz	w9, #1, LBB0_394
; %bb.135:                              ;   in Loop: Header=BB0_111 Depth=2
	cmp	x8, x28
	b.hs	LBB0_138
LBB0_136:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_138
; %bb.137:                              ;   in Loop: Header=BB0_136 Depth=3
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_136
LBB0_138:                               ;   in Loop: Header=BB0_111 Depth=2
	cmp	x8, x28
	b.eq	LBB0_390
; %bb.139:                              ;   in Loop: Header=BB0_111 Depth=2
	ldrb	w9, [x8], #1
	cmp	w9, #91
	b.ne	LBB0_390
; %bb.140:                              ;   in Loop: Header=BB0_111 Depth=2
	str	x8, [sp, #184]
	cmp	x8, x28
	b.hs	LBB0_143
LBB0_141:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_143
; %bb.142:                              ;   in Loop: Header=BB0_141 Depth=3
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_141
LBB0_143:                               ;   in Loop: Header=BB0_111 Depth=2
	ldr	w9, [sp, #160]                  ; 4-byte Folded Reload
	orr	w9, w9, #0x2
	str	w9, [sp, #160]                  ; 4-byte Folded Spill
	cmp	x8, x28
	b.eq	LBB0_147
; %bb.144:                              ;   in Loop: Header=BB0_111 Depth=2
	ldrb	w9, [x8]
	cmp	w9, #93
	b.ne	LBB0_147
; %bb.145:                              ;   in Loop: Header=BB0_111 Depth=2
	add	x8, x8, #1
	str	x8, [sp, #184]
	b	LBB0_125
LBB0_146:                               ;   in Loop: Header=BB0_147 Depth=3
	add	x8, x22, #1
	str	x8, [sp, #184]
LBB0_147:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_153 Depth 4
                                        ;         Child Loop BB0_158 Depth 4
                                        ;           Child Loop BB0_159 Depth 5
                                        ;           Child Loop BB0_171 Depth 5
                                        ;           Child Loop BB0_176 Depth 5
                                        ;           Child Loop BB0_184 Depth 5
                                        ;           Child Loop BB0_189 Depth 5
                                        ;           Child Loop BB0_207 Depth 5
                                        ;           Child Loop BB0_212 Depth 5
                                        ;           Child Loop BB0_198 Depth 5
                                        ;         Child Loop BB0_218 Depth 4
                                        ;         Child Loop BB0_235 Depth 4
	cmp	x8, x28
	b.hs	LBB0_150
LBB0_148:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_150
; %bb.149:                              ;   in Loop: Header=BB0_148 Depth=4
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_148
LBB0_150:                               ;   in Loop: Header=BB0_147 Depth=3
	cmp	x8, x28
	b.eq	LBB0_369
; %bb.151:                              ;   in Loop: Header=BB0_147 Depth=3
	ldrb	w9, [x8], #1
	cmp	w9, #123
	b.ne	LBB0_369
; %bb.152:                              ;   in Loop: Header=BB0_147 Depth=3
	str	x8, [sp, #184]
	cmp	x8, x28
	b.hs	LBB0_155
LBB0_153:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_155
; %bb.154:                              ;   in Loop: Header=BB0_153 Depth=4
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_153
LBB0_155:                               ;   in Loop: Header=BB0_147 Depth=3
	cmp	x8, x28
	b.eq	LBB0_157
; %bb.156:                              ;   in Loop: Header=BB0_147 Depth=3
	ldrb	w8, [x8]
	cmp	w8, #125
	b.eq	LBB0_371
LBB0_157:                               ;   in Loop: Header=BB0_147 Depth=3
	mov	x27, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
LBB0_158:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_159 Depth 5
                                        ;           Child Loop BB0_171 Depth 5
                                        ;           Child Loop BB0_176 Depth 5
                                        ;           Child Loop BB0_184 Depth 5
                                        ;           Child Loop BB0_189 Depth 5
                                        ;           Child Loop BB0_207 Depth 5
                                        ;           Child Loop BB0_212 Depth 5
                                        ;           Child Loop BB0_198 Depth 5
	sub	x0, x29, #192
	add	x1, sp, #184
	mov	w2, #1                          ; =0x1
	bl	_json_string
	ldp	x8, x28, [sp, #184]
	cmp	x8, x28
	b.hs	LBB0_163
LBB0_159:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_162
; %bb.160:                              ;   in Loop: Header=BB0_159 Depth=5
	add	x8, x8, #1
	cmp	x8, x28
	b.ne	LBB0_159
; %bb.161:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	x8, x28
LBB0_162:                               ;   in Loop: Header=BB0_158 Depth=4
	str	x8, [sp, #184]
LBB0_163:                               ;   in Loop: Header=BB0_158 Depth=4
	cmp	x8, x28
	b.eq	LBB0_362
; %bb.164:                              ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w9, [x8], #1
	cmp	w9, #58
	b.ne	LBB0_362
; %bb.165:                              ;   in Loop: Header=BB0_158 Depth=4
	str	x8, [sp, #184]
	ldur	x9, [x29, #-184]
	cmp	x9, #8
	b.eq	LBB0_194
; %bb.166:                              ;   in Loop: Header=BB0_158 Depth=4
	cmp	x9, #16
	b.eq	LBB0_181
; %bb.167:                              ;   in Loop: Header=BB0_158 Depth=4
	cmp	x9, #10
	b.ne	LBB0_195
; %bb.168:                              ;   in Loop: Header=BB0_158 Depth=4
	ldur	x9, [x29, #-192]
	ldr	x10, [x9]
	ldrh	w9, [x9, #8]
	mov	x11, #29296                     ; =0x7270
	movk	x11, #25711, lsl #16
	movk	x11, #25461, lsl #32
	movk	x11, #24436, lsl #48
	cmp	x10, x11
	mov	w10, #25705                     ; =0x6469
	ccmp	w9, w10, #0, eq
	b.ne	LBB0_195
; %bb.169:                              ;   in Loop: Header=BB0_158 Depth=4
	tbnz	w19, #0, LBB0_376
; %bb.170:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	w13, #-48                       ; =0xffffffd0
	mov	x14, #-3689348814741910324      ; =0xcccccccccccccccc
	movk	x14, #52429
	mov	w15, #10                        ; =0xa
	cmp	x8, x28
	b.hs	LBB0_173
LBB0_171:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_173
; %bb.172:                              ;   in Loop: Header=BB0_171 Depth=5
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_171
LBB0_173:                               ;   in Loop: Header=BB0_158 Depth=4
	cmp	x8, x28
	b.eq	LBB0_367
; %bb.174:                              ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w9, [x8]
	sub	w9, w9, #58
	cmn	w9, #10
	b.lo	LBB0_367
; %bb.175:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	x10, #0                         ; =0x0
	mov	x27, #0                         ; =0x0
	orr	w19, w19, #0x1
LBB0_176:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	mov	x9, x10
	add	x11, x8, x10
	add	x10, x11, #1
	str	x10, [sp, #184]
	ldrb	w11, [x11]
	add	w11, w11, w13
	mvn	x12, x11
	umulh	x12, x12, x14
	cmp	x27, x12, lsr #3
	b.hi	LBB0_365
; %bb.177:                              ;   in Loop: Header=BB0_176 Depth=5
	madd	x27, x27, x15, x11
	cmp	x10, x28
	b.hs	LBB0_179
; %bb.178:                              ;   in Loop: Header=BB0_176 Depth=5
	ldrb	w10, [x10]
	sub	w11, w10, #58
	add	x10, x9, #1
	cmn	w11, #11
	b.hi	LBB0_176
LBB0_179:                               ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w10, [x8]
	add	x11, x8, x9
	add	x20, x11, #1
	add	x9, x9, #1
	add	x22, x9, x8
	cmp	w10, #48
	b.ne	LBB0_196
; %bb.180:                              ;   in Loop: Header=BB0_158 Depth=4
	cmp	x9, #2
	b.lt	LBB0_196
	b	LBB0_377
LBB0_181:                               ;   in Loop: Header=BB0_158 Depth=4
	ldur	x9, [x29, #-192]
	ldp	x10, x9, [x9]
	mov	x11, #26988                     ; =0x696c
	movk	x11, #25966, lsl #16
	movk	x11, #29791, lsl #32
	movk	x11, #29807, lsl #48
	cmp	x10, x11
	mov	x10, #27745                     ; =0x6c61
	movk	x10, #25439, lsl #16
	movk	x10, #28261, lsl #32
	movk	x10, #29556, lsl #48
	ccmp	x9, x10, #0, eq
	b.ne	LBB0_195
; %bb.182:                              ;   in Loop: Header=BB0_158 Depth=4
	tbnz	w19, #2, LBB0_374
; %bb.183:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	w13, #-48                       ; =0xffffffd0
	mov	x14, #-3689348814741910324      ; =0xcccccccccccccccc
	movk	x14, #52429
	mov	w15, #10                        ; =0xa
	cmp	x8, x28
	b.hs	LBB0_186
LBB0_184:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_186
; %bb.185:                              ;   in Loop: Header=BB0_184 Depth=5
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_184
LBB0_186:                               ;   in Loop: Header=BB0_158 Depth=4
	cmp	x8, x28
	b.eq	LBB0_368
; %bb.187:                              ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w9, [x8]
	sub	w9, w9, #58
	cmn	w9, #10
	b.lo	LBB0_368
; %bb.188:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	x10, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	orr	w19, w19, #0x4
LBB0_189:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	mov	x9, x10
	add	x11, x8, x10
	add	x10, x11, #1
	str	x10, [sp, #184]
	ldrb	w11, [x11]
	add	w11, w11, w13
	mvn	x12, x11
	umulh	x12, x12, x14
	cmp	x21, x12, lsr #3
	b.hi	LBB0_363
; %bb.190:                              ;   in Loop: Header=BB0_189 Depth=5
	madd	x21, x21, x15, x11
	cmp	x10, x28
	b.hs	LBB0_192
; %bb.191:                              ;   in Loop: Header=BB0_189 Depth=5
	ldrb	w10, [x10]
	sub	w11, w10, #58
	add	x10, x9, #1
	cmn	w11, #11
	b.hi	LBB0_189
LBB0_192:                               ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w10, [x8]
	add	x11, x8, x9
	add	x20, x11, #1
	add	x9, x9, #1
	add	x22, x9, x8
	cmp	w10, #48
	b.ne	LBB0_196
; %bb.193:                              ;   in Loop: Header=BB0_158 Depth=4
	cmp	x9, #2
	b.lt	LBB0_196
	b	LBB0_372
LBB0_194:                               ;   in Loop: Header=BB0_158 Depth=4
	ldur	x9, [x29, #-192]
	ldr	x9, [x9]
	mov	x10, #30065                     ; =0x7571
	movk	x10, #28257, lsl #16
	movk	x10, #26996, lsl #32
	movk	x10, #31092, lsl #48
	cmp	x9, x10
	b.eq	LBB0_205
LBB0_195:                               ;   in Loop: Header=BB0_158 Depth=4
	add	x0, sp, #184
	mov	w1, #3                          ; =0x3
	bl	_skip_value
	ldp	x20, x28, [sp, #184]
	mov	x22, x20
LBB0_196:                               ;   in Loop: Header=BB0_158 Depth=4
	ldur	x0, [x29, #-176]
	bl	_free
	cmp	x22, x28
	b.hs	LBB0_202
; %bb.197:                              ;   in Loop: Header=BB0_158 Depth=4
	sub	x8, x28, x20
	add	x8, x22, x8
LBB0_198:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldrb	w9, [x22]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_201
; %bb.199:                              ;   in Loop: Header=BB0_198 Depth=5
	add	x22, x22, #1
	cmp	x22, x28
	b.ne	LBB0_198
; %bb.200:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	x22, x8
LBB0_201:                               ;   in Loop: Header=BB0_158 Depth=4
	str	x22, [sp, #184]
LBB0_202:                               ;   in Loop: Header=BB0_158 Depth=4
	cmp	x22, x28
	b.eq	LBB0_217
; %bb.203:                              ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w8, [x22]
	cmp	w8, #44
	b.ne	LBB0_217
; %bb.204:                              ;   in Loop: Header=BB0_158 Depth=4
	add	x8, x22, #1
	str	x8, [sp, #184]
	b	LBB0_158
LBB0_205:                               ;   in Loop: Header=BB0_158 Depth=4
	tbnz	w19, #1, LBB0_373
; %bb.206:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	w13, #-48                       ; =0xffffffd0
	mov	x14, #-3689348814741910324      ; =0xcccccccccccccccc
	movk	x14, #52429
	mov	w15, #10                        ; =0xa
	cmp	x8, x28
	b.hs	LBB0_209
LBB0_207:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldrb	w9, [x8]
	cmp	w9, #32
	lsl	x9, x24, x9
	and	x9, x9, x26
	ccmp	x9, #0, #4, ls
	b.eq	LBB0_209
; %bb.208:                              ;   in Loop: Header=BB0_207 Depth=5
	add	x8, x8, #1
	str	x8, [sp, #184]
	cmp	x8, x28
	b.ne	LBB0_207
LBB0_209:                               ;   in Loop: Header=BB0_158 Depth=4
	cmp	x8, x28
	b.eq	LBB0_366
; %bb.210:                              ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w9, [x8]
	sub	w9, w9, #58
	cmn	w9, #10
	b.lo	LBB0_366
; %bb.211:                              ;   in Loop: Header=BB0_158 Depth=4
	mov	x10, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
	orr	w19, w19, #0x2
LBB0_212:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ;         Parent Loop BB0_158 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	mov	x9, x10
	add	x11, x8, x10
	add	x10, x11, #1
	str	x10, [sp, #184]
	ldrb	w11, [x11]
	add	w11, w11, w13
	mvn	x12, x11
	umulh	x12, x12, x14
	cmp	x25, x12, lsr #3
	b.hi	LBB0_364
; %bb.213:                              ;   in Loop: Header=BB0_212 Depth=5
	madd	x25, x25, x15, x11
	cmp	x10, x28
	b.hs	LBB0_215
; %bb.214:                              ;   in Loop: Header=BB0_212 Depth=5
	ldrb	w10, [x10]
	sub	w11, w10, #58
	add	x10, x9, #1
	cmn	w11, #11
	b.hi	LBB0_212
LBB0_215:                               ;   in Loop: Header=BB0_158 Depth=4
	ldrb	w10, [x8]
	add	x11, x8, x9
	add	x20, x11, #1
	add	x9, x9, #1
	add	x22, x9, x8
	cmp	w10, #48
	b.ne	LBB0_196
; %bb.216:                              ;   in Loop: Header=BB0_158 Depth=4
	cmp	x9, #2
	b.lt	LBB0_196
	b	LBB0_375
LBB0_217:                               ;   in Loop: Header=BB0_147 Depth=3
	cmp	x22, x28
	b.hs	LBB0_220
LBB0_218:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w8, [x22]
	cmp	w8, #32
	lsl	x8, x24, x8
	and	x8, x8, x26
	ccmp	x8, #0, #4, ls
	b.eq	LBB0_220
; %bb.219:                              ;   in Loop: Header=BB0_218 Depth=4
	add	x22, x22, #1
	str	x22, [sp, #184]
	cmp	x22, x28
	b.ne	LBB0_218
LBB0_220:                               ;   in Loop: Header=BB0_147 Depth=3
	cmp	x22, x28
	b.eq	LBB0_370
; %bb.221:                              ;   in Loop: Header=BB0_147 Depth=3
	ldrb	w8, [x22], #1
	cmp	w8, #125
	b.ne	LBB0_370
; %bb.222:                              ;   in Loop: Header=BB0_147 Depth=3
	str	x22, [sp, #184]
	cmp	w19, #7
	b.ne	LBB0_371
; %bb.223:                              ;   in Loop: Header=BB0_147 Depth=3
	ldr	x20, [sp, #1784]
	ldr	x8, [sp, #1792]
	cmp	x20, x8
	b.ne	LBB0_229
; %bb.224:                              ;   in Loop: Header=BB0_147 Depth=3
	tbnz	x20, #63, LBB0_382
; %bb.225:                              ;   in Loop: Header=BB0_147 Depth=3
	lsl	x9, x20, #1
	ldr	x0, [sp, #1776]
	add	x8, sp, #240
	cmp	x0, x8
	b.eq	LBB0_230
; %bb.226:                              ;   in Loop: Header=BB0_147 Depth=3
	mov	x8, #-6148914691236517206       ; =0xaaaaaaaaaaaaaaaa
	movk	x8, #2730, lsl #48
	cmp	x9, x8
	b.hi	LBB0_387
; %bb.227:                              ;   in Loop: Header=BB0_147 Depth=3
	mov	x19, x9
	add	x8, x20, x20, lsl #1
	lsl	x1, x8, #4
	bl	_realloc
	cbz	x0, LBB0_386
; %bb.228:                              ;   in Loop: Header=BB0_147 Depth=3
	str	x0, [sp, #1776]
	ldr	x20, [sp, #1784]
	b	LBB0_233
LBB0_229:                               ;   in Loop: Header=BB0_147 Depth=3
	ldr	x0, [sp, #1776]
	b	LBB0_234
LBB0_230:                               ;   in Loop: Header=BB0_147 Depth=3
	mov	x8, #-6148914691236517206       ; =0xaaaaaaaaaaaaaaaa
	movk	x8, #2730, lsl #48
	cmp	x9, x8
	b.hi	LBB0_388
; %bb.231:                              ;   in Loop: Header=BB0_147 Depth=3
	mov	x19, x9
	add	x8, x20, x20, lsl #1
	lsl	x0, x8, #4
	bl	_malloc
	cbz	x0, LBB0_389
; %bb.232:                              ;   in Loop: Header=BB0_147 Depth=3
	str	x0, [sp, #1776]
	add	x1, sp, #240
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	mov	w2, #1536                       ; =0x600
	bl	_memcpy
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
LBB0_233:                               ;   in Loop: Header=BB0_147 Depth=3
	str	x19, [sp, #1792]
LBB0_234:                               ;   in Loop: Header=BB0_147 Depth=3
	mov	w19, #24                        ; =0x18
	add	x8, x20, #1
	str	x8, [sp, #1784]
	madd	x8, x20, x19, x0
	stp	x27, x25, [x8]
	str	x21, [x8, #16]
	cmp	x22, x28
	b.hs	LBB0_237
LBB0_235:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w8, [x22]
	cmp	w8, #32
	lsl	x8, x24, x8
	and	x8, x8, x26
	ccmp	x8, #0, #4, ls
	b.eq	LBB0_237
; %bb.236:                              ;   in Loop: Header=BB0_235 Depth=4
	add	x22, x22, #1
	str	x22, [sp, #184]
	cmp	x22, x28
	b.ne	LBB0_235
LBB0_237:                               ;   in Loop: Header=BB0_147 Depth=3
	cmp	x22, x28
	b.eq	LBB0_239
; %bb.238:                              ;   in Loop: Header=BB0_147 Depth=3
	ldrb	w8, [x22]
	cmp	w8, #44
	b.eq	LBB0_146
LBB0_239:                               ;   in Loop: Header=BB0_111 Depth=2
	cmp	x22, x28
	b.hs	LBB0_242
LBB0_240:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_111 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w8, [x22]
	cmp	w8, #32
	lsl	x8, x24, x8
	and	x8, x8, x26
	ccmp	x8, #0, #4, ls
	b.eq	LBB0_242
; %bb.241:                              ;   in Loop: Header=BB0_240 Depth=3
	add	x22, x22, #1
	str	x22, [sp, #184]
	cmp	x22, x28
	b.ne	LBB0_240
LBB0_242:                               ;   in Loop: Header=BB0_111 Depth=2
	cmp	x22, x28
	b.eq	LBB0_392
; %bb.243:                              ;   in Loop: Header=BB0_111 Depth=2
	ldrb	w8, [x22]
	cmp	w8, #93
	b.ne	LBB0_392
; %bb.244:                              ;   in Loop: Header=BB0_111 Depth=2
	add	x8, x22, #1
	str	x8, [sp, #184]
	ldr	x27, [sp, #96]                  ; 8-byte Folded Reload
	b	LBB0_125
LBB0_245:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x9, x8
	b.hs	LBB0_249
; %bb.246:                              ;   in Loop: Header=BB0_98 Depth=1
	ldr	x22, [sp, #136]                 ; 8-byte Folded Reload
LBB0_247:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x24, x10
	and	x10, x10, x26
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_250
; %bb.248:                              ;   in Loop: Header=BB0_247 Depth=2
	add	x9, x9, #1
	str	x9, [sp, #184]
	cmp	x9, x8
	b.ne	LBB0_247
	b	LBB0_250
LBB0_249:                               ;   in Loop: Header=BB0_98 Depth=1
	ldr	x22, [sp, #136]                 ; 8-byte Folded Reload
LBB0_250:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x9, x8
	b.eq	LBB0_397
; %bb.251:                              ;   in Loop: Header=BB0_98 Depth=1
	ldrb	w10, [x9], #1
	cmp	w10, #125
	b.ne	LBB0_397
; %bb.252:                              ;   in Loop: Header=BB0_98 Depth=1
	str	x9, [sp, #184]
	cmp	x9, x8
	b.hs	LBB0_255
LBB0_253:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x9]
	cmp	w10, #32
	lsl	x10, x24, x10
	and	x10, x10, x26
	ccmp	x10, #0, #4, ls
	b.eq	LBB0_255
; %bb.254:                              ;   in Loop: Header=BB0_253 Depth=2
	add	x9, x9, #1
	str	x9, [sp, #184]
	cmp	x9, x8
	b.ne	LBB0_253
	b	LBB0_256
LBB0_255:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x9, x8
	b.ne	LBB0_405
LBB0_256:                               ;   in Loop: Header=BB0_98 Depth=1
	ldr	w8, [sp, #160]                  ; 4-byte Folded Reload
	cmp	w8, #3
	b.ne	LBB0_410
; %bb.257:                              ;   in Loop: Header=BB0_98 Depth=1
	ldr	x8, [sp, #1784]
	cbz	x8, LBB0_97
; %bb.258:                              ;   in Loop: Header=BB0_98 Depth=1
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	cbz	x11, LBB0_261
; %bb.259:                              ;   in Loop: Header=BB0_98 Depth=1
	mov	x20, x11
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	madd	x8, x11, x19, x8
	ldur	x9, [x8, #-16]
	cmp	x9, x2
	b.ne	LBB0_261
; %bb.260:                              ;   in Loop: Header=BB0_98 Depth=1
	ldur	x0, [x8, #-24]
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_memcmp
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	cbz	w0, LBB0_307
LBB0_261:                               ;   in Loop: Header=BB0_98 Depth=1
	mov	w21, #24                        ; =0x18
	cbz	x22, LBB0_267
; %bb.262:                              ;   in Loop: Header=BB0_98 Depth=1
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	add	x20, x8, #8
	mov	x19, #-1                        ; =0xffffffffffffffff
	b	LBB0_264
LBB0_263:                               ;   in Loop: Header=BB0_264 Depth=2
	sub	x19, x19, #1
	add	x8, x22, x19
	add	x20, x20, #24
	cmn	x8, #1
	b.eq	LBB0_267
LBB0_264:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [x20]
	cmp	x8, x2
	b.ne	LBB0_263
; %bb.265:                              ;   in Loop: Header=BB0_264 Depth=2
	ldur	x0, [x20, #-8]
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_memcmp
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	cbnz	w0, LBB0_263
; %bb.266:                              ;   in Loop: Header=BB0_98 Depth=1
	neg	x15, x19
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbnz	x8, LBB0_274
	b	LBB0_308
LBB0_267:                               ;   in Loop: Header=BB0_98 Depth=1
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	cmp	x22, x8
	b.ne	LBB0_271
; %bb.268:                              ;   in Loop: Header=BB0_98 Depth=1
	lsl	x8, x22, #1
	cmp	x22, #0
	mov	w9, #8                          ; =0x8
	csel	x9, x9, x8, eq
	mov	x8, #-6148914691236517206       ; =0xaaaaaaaaaaaaaaaa
	movk	x8, #2730, lsl #48
	cmp	x9, x8
	b.hi	LBB0_413
; %bb.269:                              ;   in Loop: Header=BB0_98 Depth=1
	str	x9, [sp, #32]                   ; 8-byte Folded Spill
	add	x8, x9, x9, lsl #1
	lsl	x1, x8, #3
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_realloc
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	cbz	x0, LBB0_412
; %bb.270:                              ;   in Loop: Header=BB0_98 Depth=1
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
LBB0_271:                               ;   in Loop: Header=BB0_98 Depth=1
	cmp	x2, #1
	csinc	x0, x2, xzr, hi
	mov	x20, x2
	bl	_malloc
	cbz	x0, LBB0_408
; %bb.272:                              ;   in Loop: Header=BB0_98 Depth=1
	mov	x19, x0
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_memcpy
	add	x9, x22, #1
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	madd	x8, x22, x21, x8
	stp	x19, x20, [x8]
	str	x19, [x8, #16]
	ldr	x8, [sp, #1784]
	mov	x15, x9
	cbz	x8, LBB0_96
; %bb.273:                              ;   in Loop: Header=BB0_98 Depth=1
	str	x9, [sp, #40]                   ; 8-byte Folded Spill
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB0_308
LBB0_274:                               ;   in Loop: Header=BB0_98 Depth=1
	mov	x16, #0                         ; =0x0
	mov	x8, #31765                      ; =0x7c15
	movk	x8, #32586, lsl #16
	movk	x8, #31161, lsl #32
	movk	x8, #40503, lsl #48
	mul	x8, x15, x8
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
	ldp	x14, x28, [sp, #72]             ; 16-byte Folded Reload
	ldr	x22, [sp, #48]                  ; 8-byte Folded Reload
	mov	x12, #58809                     ; =0xe5b9
	movk	x12, #7396, lsl #16
	movk	x12, #18285, lsl #32
	movk	x12, #48984, lsl #48
	mov	x13, #4587                      ; =0x11eb
	movk	x13, #4913, lsl #16
	movk	x13, #18875, lsl #32
	movk	x13, #38096, lsl #48
	mov	w19, #24                        ; =0x18
	str	x15, [sp, #176]                 ; 8-byte Folded Spill
LBB0_275:                               ;   Parent Loop BB0_98 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_277 Depth 3
                                        ;       Child Loop BB0_289 Depth 3
                                        ;         Child Loop BB0_292 Depth 4
                                        ;       Child Loop BB0_298 Depth 3
	ldr	x8, [sp, #1776]
	madd	x8, x16, x19, x8
	ldp	x21, x2, [x8]
	ldr	x17, [x8, #16]
	ldr	x25, [sp, #128]                 ; 8-byte Folded Reload
	ldr	x8, [x25]
	cmp	x8, x21
	b.eq	LBB0_279
; %bb.276:                              ;   in Loop: Header=BB0_275 Depth=2
	ldp	x8, x10, [sp, #104]             ; 16-byte Folded Reload
	csel	x8, x8, xzr, lo
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	csel	x9, x9, x10, lo
LBB0_277:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_275 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	subs	x10, x9, x8
	b.ls	LBB0_309
; %bb.278:                              ;   in Loop: Header=BB0_277 Depth=3
	add	x10, x8, x10, lsr #1
	madd	x25, x10, x19, x27
	ldr	x11, [x25]
	cmp	x11, x21
	csel	x9, x9, x10, lo
	csinc	x8, x8, x10, hs
	b.ne	LBB0_277
LBB0_279:                               ;   in Loop: Header=BB0_275 Depth=2
	cbz	x14, LBB0_282
; %bb.280:                              ;   in Loop: Header=BB0_275 Depth=2
	lsr	x8, x14, #1
	add	x8, x8, x14, lsr #2
	cmp	x22, x8
	b.hs	LBB0_282
; %bb.281:                              ;   in Loop: Header=BB0_275 Depth=2
	mov	x1, x14
	b	LBB0_296
LBB0_282:                               ;   in Loop: Header=BB0_275 Depth=2
	lsl	x20, x14, #1
	cmp	x14, #0
	mov	w8, #1024                       ; =0x400
	csel	x0, x8, x20, eq
	cmp	x0, x14
	b.ls	LBB0_384
; %bb.283:                              ;   in Loop: Header=BB0_275 Depth=2
	mov	x8, #7378697629483820646        ; =0x6666666666666666
	movk	x8, #1638, lsl #48
	cmp	x0, x8
	b.hi	LBB0_384
; %bb.284:                              ;   in Loop: Header=BB0_275 Depth=2
	stp	x2, x17, [sp, #152]             ; 16-byte Folded Spill
	str	x16, [sp, #168]                 ; 8-byte Folded Spill
	mov	x23, x27
	mov	x27, x14
	mov	x19, x22
	mov	x22, x28
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	mov	w1, #40                         ; =0x28
	bl	_calloc
	cbz	x0, LBB0_383
; %bb.285:                              ;   in Loop: Header=BB0_275 Depth=2
	mov	x28, x0
	mov	x0, x22
	mov	x22, x19
	sub	x16, x29, #192
	mov	x17, #58809                     ; =0xe5b9
	movk	x17, #7396, lsl #16
	movk	x17, #18285, lsl #32
	movk	x17, #48984, lsl #48
	mov	x1, #31765                      ; =0x7c15
	movk	x1, #32586, lsl #16
	movk	x1, #31161, lsl #32
	movk	x1, #40503, lsl #48
	mov	x2, #4587                       ; =0x11eb
	movk	x2, #4913, lsl #16
	movk	x2, #18875, lsl #32
	movk	x2, #38096, lsl #48
	mov	w19, #24                        ; =0x18
	mov	x3, x27
	mov	x27, x23
	mov	w23, #40                        ; =0x28
	cbz	x3, LBB0_295
; %bb.286:                              ;   in Loop: Header=BB0_275 Depth=2
	mov	x8, #0                          ; =0x0
	sub	x9, x20, #1
	b	LBB0_289
LBB0_287:                               ;   in Loop: Header=BB0_289 Depth=3
	ldr	x10, [x10, #32]
	str	x11, [x13]
	ldr	q0, [x16]
	stur	q0, [x13, #8]
	stp	x12, x10, [x13, #24]
LBB0_288:                               ;   in Loop: Header=BB0_289 Depth=3
	add	x8, x8, #1
	cmp	x8, x3
	b.hs	LBB0_295
LBB0_289:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_275 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_292 Depth 4
	madd	x10, x8, x23, x0
	ldr	x11, [x10]
	ldur	q0, [x10, #8]
	str	q0, [x16]
	ldr	x12, [x10, #24]
	cbz	x12, LBB0_288
; %bb.290:                              ;   in Loop: Header=BB0_289 Depth=3
	madd	x13, x12, x1, x11
	eor	x13, x13, x13, lsr #30
	mul	x13, x13, x17
	eor	x13, x13, x13, lsr #27
	mul	x13, x13, x2
	eor	x13, x13, x13, lsr #31
	b	LBB0_292
LBB0_291:                               ;   in Loop: Header=BB0_292 Depth=4
	add	x13, x14, #1
LBB0_292:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_275 Depth=2
                                        ;       Parent Loop BB0_289 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	and	x14, x13, x9
	madd	x13, x14, x23, x28
	ldr	x15, [x13, #24]
	cbz	x15, LBB0_287
; %bb.293:                              ;   in Loop: Header=BB0_292 Depth=4
	cmp	x15, x12
	b.ne	LBB0_291
; %bb.294:                              ;   in Loop: Header=BB0_292 Depth=4
	ldr	x15, [x13]
	cmp	x15, x11
	b.ne	LBB0_291
	b	LBB0_287
LBB0_295:                               ;   in Loop: Header=BB0_275 Depth=2
	bl	_free
	mov	x13, #4587                      ; =0x11eb
	movk	x13, #4913, lsl #16
	movk	x13, #18875, lsl #32
	movk	x13, #38096, lsl #48
	mov	x12, #58809                     ; =0xe5b9
	movk	x12, #7396, lsl #16
	movk	x12, #18285, lsl #32
	movk	x12, #48984, lsl #48
	ldp	x16, x15, [sp, #168]            ; 16-byte Folded Reload
	ldp	x2, x17, [sp, #152]             ; 16-byte Folded Reload
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
LBB0_296:                               ;   in Loop: Header=BB0_275 Depth=2
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	add	x8, x21, x8
	eor	x8, x8, x8, lsr #30
	mul	x8, x8, x12
	eor	x8, x8, x8, lsr #27
	mul	x8, x8, x13
	eor	x8, x8, x8, lsr #31
	sub	x9, x1, #1
	and	x10, x9, x8
	b	LBB0_298
LBB0_297:                               ;   in Loop: Header=BB0_298 Depth=3
	add	x8, x10, #1
	and	x10, x8, x9
LBB0_298:                               ;   Parent Loop BB0_98 Depth=1
                                        ;     Parent Loop BB0_275 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	madd	x8, x10, x23, x28
	ldr	x11, [x8, #24]
	cbz	x11, LBB0_302
; %bb.299:                              ;   in Loop: Header=BB0_298 Depth=3
	cmp	x11, x15
	b.ne	LBB0_297
; %bb.300:                              ;   in Loop: Header=BB0_298 Depth=3
	ldr	x11, [x8]
	cmp	x11, x21
	b.ne	LBB0_297
; %bb.301:                              ;   in Loop: Header=BB0_275 Depth=2
	ldr	x9, [x8, #8]
	b	LBB0_303
LBB0_302:                               ;   in Loop: Header=BB0_275 Depth=2
	mov	x9, #0                          ; =0x0
	stp	x21, xzr, [x8]
	stp	xzr, x15, [x8, #16]
	add	x22, x22, #1
	str	x25, [x8, #32]
LBB0_303:                               ;   in Loop: Header=BB0_275 Depth=2
	cmn	x9, x2
	b.hs	LBB0_379
; %bb.304:                              ;   in Loop: Header=BB0_275 Depth=2
	ldr	x10, [x8, #16]
	cmn	x10, x17
	b.hs	LBB0_379
; %bb.305:                              ;   in Loop: Header=BB0_275 Depth=2
	add	x9, x9, x2
	add	x10, x10, x17
	stp	x9, x10, [x8, #8]
	add	x16, x16, #1
	ldr	x8, [sp, #1784]
	mov	x14, x1
	cmp	x16, x8
	b.lo	LBB0_275
; %bb.306:                              ;   in Loop: Header=BB0_98 Depth=1
	str	x22, [sp, #48]                  ; 8-byte Folded Spill
	stp	x1, x28, [sp, #72]              ; 16-byte Folded Spill
	ldr	x22, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB0_97
LBB0_307:                               ;   in Loop: Header=BB0_98 Depth=1
	mov	x15, x20
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbnz	x8, LBB0_274
LBB0_308:
	ldr	x8, [sp, #1776]
	ldr	x21, [x8]
LBB0_309:
	str	x21, [sp]
Lloh26:
	adrp	x2, l_.str.40@PAGE
Lloh27:
	add	x2, x2, l_.str.40@PAGEOFF
	sub	x0, x29, #192
	mov	w1, #80                         ; =0x50
	bl	_snprintf
	sub	x0, x29, #192
	bl	_fail
LBB0_310:
	ldr	x0, [sp, #248]
	bl	_ferror
	cbnz	w0, LBB0_420
; %bb.311:
	mov	x27, #0                         ; =0x0
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
	mov	x21, #0                         ; =0x0
	ldr	x0, [sp, #248]
	bl	_fclose
	cbz	w0, LBB0_92
LBB0_312:
	bl	_main.cold.20
LBB0_313:
	str	xzr, [sp, #48]                  ; 8-byte Folded Spill
	mov	x12, #0                         ; =0x0
	str	xzr, [sp, #64]                  ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
LBB0_314:
	mov	x20, x12
	str	x11, [sp, #80]                  ; 8-byte Folded Spill
	ldr	x19, [sp, #208]
	mov	x0, x19
	bl	_ferror
	cbnz	w0, LBB0_423
; %bb.315:
	ldr	x0, [sp, #1776]
	add	x8, sp, #240
	cmp	x0, x8
	ldr	x24, [sp, #64]                  ; 8-byte Folded Reload
	b.eq	LBB0_317
; %bb.316:
	bl	_free
	ldr	x19, [sp, #208]
LBB0_317:
	mov	x0, x19
	bl	_fclose
	cbnz	w0, LBB0_424
; %bb.318:
	ldr	x0, [sp, #216]
	bl	_free
Lloh28:
	adrp	x8, __MergedGlobals@PAGE
Lloh29:
	add	x8, x8, __MergedGlobals@PAGEOFF
	stp	xzr, xzr, [x8]
Lloh30:
	adrp	x19, ___stdoutp@GOTPAGE
Lloh31:
	ldr	x19, [x19, ___stdoutp@GOTPAGEOFF]
	ldr	x9, [sp, #48]                   ; 8-byte Folded Reload
	cbz	x9, LBB0_324
; %bb.319:
	mov	x8, #7378697629483820646        ; =0x6666666666666666
	movk	x8, #1638, lsl #48
	cmp	x9, x8
	b.hi	LBB0_426
; %bb.320:
	add	x8, x9, x9, lsl #2
	lsl	x0, x8, #3
	bl	_malloc
	mov	x27, x0
	cbz	x0, LBB0_427
; %bb.321:
	ldr	x15, [sp, #80]                  ; 8-byte Folded Reload
	str	x22, [sp, #136]                 ; 8-byte Folded Spill
	cbz	x20, LBB0_325
LBB0_322:
	and	x8, x20, #0x7
	cmp	x20, #8
	b.hs	LBB0_326
; %bb.323:
	mov	x26, #0                         ; =0x0
	mov	x10, #0                         ; =0x0
	cbnz	x8, LBB0_345
	b	LBB0_349
LBB0_324:
	mov	x27, #0                         ; =0x0
	ldr	x15, [sp, #80]                  ; 8-byte Folded Reload
	str	x22, [sp, #136]                 ; 8-byte Folded Spill
	cbnz	x20, LBB0_322
LBB0_325:
	adrp	x8, __MergedGlobals@PAGE+16
	str	x24, [x8, __MergedGlobals@PAGEOFF+16]
	ldr	x1, [x19]
Lloh32:
	adrp	x0, l_.str.51@PAGE
Lloh33:
	add	x0, x0, l_.str.51@PAGEOFF
	bl	_fputs
	b	LBB0_354
LBB0_326:
	mov	x9, #0                          ; =0x0
	mov	x26, #0                         ; =0x0
	add	x10, x15, #160
	and	x11, x20, #0xfffffffffffffff8
	neg	x11, x11
	mov	w12, #40                        ; =0x28
	b	LBB0_328
LBB0_327:                               ;   in Loop: Header=BB0_328 Depth=1
	add	x10, x10, #320
	sub	x9, x9, #8
	cmp	x11, x9
	b.eq	LBB0_344
LBB0_328:                               ; =>This Inner Loop Header: Depth=1
	ldur	x13, [x10, #-136]
	cbz	x13, LBB0_330
; %bb.329:                              ;   in Loop: Header=BB0_328 Depth=1
	sub	x13, x10, #160
	madd	x14, x26, x12, x27
	add	x26, x26, #1
	ldp	q0, q1, [x13]
	ldr	x13, [x13, #32]
	str	x13, [x14, #32]
	stp	q0, q1, [x14]
LBB0_330:                               ;   in Loop: Header=BB0_328 Depth=1
	ldur	x13, [x10, #-96]
	cbz	x13, LBB0_332
; %bb.331:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldur	q0, [x10, #-120]
	ldur	q1, [x10, #-104]
	ldur	x14, [x10, #-88]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_332:                               ;   in Loop: Header=BB0_328 Depth=1
	ldur	x13, [x10, #-56]
	cbz	x13, LBB0_334
; %bb.333:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldp	q0, q1, [x10, #-80]
	ldur	x14, [x10, #-48]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_334:                               ;   in Loop: Header=BB0_328 Depth=1
	ldur	x13, [x10, #-16]
	cbz	x13, LBB0_336
; %bb.335:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldur	q0, [x10, #-40]
	ldur	q1, [x10, #-24]
	ldur	x14, [x10, #-8]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_336:                               ;   in Loop: Header=BB0_328 Depth=1
	ldr	x13, [x10, #24]
	cbz	x13, LBB0_338
; %bb.337:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldp	q0, q1, [x10]
	ldr	x14, [x10, #32]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_338:                               ;   in Loop: Header=BB0_328 Depth=1
	ldr	x13, [x10, #64]
	cbz	x13, LBB0_340
; %bb.339:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldur	q0, [x10, #40]
	ldur	q1, [x10, #56]
	ldr	x14, [x10, #72]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_340:                               ;   in Loop: Header=BB0_328 Depth=1
	ldr	x13, [x10, #104]
	cbz	x13, LBB0_342
; %bb.341:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldp	q0, q1, [x10, #80]
	ldr	x14, [x10, #112]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
LBB0_342:                               ;   in Loop: Header=BB0_328 Depth=1
	ldr	x13, [x10, #144]
	cbz	x13, LBB0_327
; %bb.343:                              ;   in Loop: Header=BB0_328 Depth=1
	madd	x13, x26, x12, x27
	add	x26, x26, #1
	ldur	q0, [x10, #120]
	ldur	q1, [x10, #136]
	ldr	x14, [x10, #152]
	str	x14, [x13, #32]
	stp	q0, q1, [x13]
	b	LBB0_327
LBB0_344:
	neg	x10, x9
	cbz	x8, LBB0_349
LBB0_345:
	mov	w9, #40                         ; =0x28
	madd	x10, x10, x9, x15
	b	LBB0_347
LBB0_346:                               ;   in Loop: Header=BB0_347 Depth=1
	add	x10, x10, #40
	subs	x8, x8, #1
	b.eq	LBB0_349
LBB0_347:                               ; =>This Inner Loop Header: Depth=1
	ldr	x11, [x10, #24]
	cbz	x11, LBB0_346
; %bb.348:                              ;   in Loop: Header=BB0_347 Depth=1
	madd	x11, x26, x9, x27
	add	x26, x26, #1
	ldp	q0, q1, [x10]
	ldr	x12, [x10, #32]
	str	x12, [x11, #32]
	stp	q0, q1, [x11]
	b	LBB0_346
LBB0_349:
	adrp	x8, __MergedGlobals@PAGE+16
	str	x24, [x8, __MergedGlobals@PAGEOFF+16]
	cmp	x26, #1
	b.ls	LBB0_351
; %bb.350:
Lloh34:
	adrp	x3, _compare_sale@PAGE
Lloh35:
	add	x3, x3, _compare_sale@PAGEOFF
	mov	x0, x27
	mov	x1, x26
	mov	w2, #40                         ; =0x28
	bl	_qsort
	ldr	x1, [x19]
Lloh36:
	adrp	x0, l_.str.51@PAGE
Lloh37:
	add	x0, x0, l_.str.51@PAGEOFF
	bl	_fputs
	ldr	x21, [sp, #56]                  ; 8-byte Folded Reload
	b	LBB0_352
LBB0_351:
	ldr	x1, [x19]
Lloh38:
	adrp	x0, l_.str.51@PAGE
Lloh39:
	add	x0, x0, l_.str.51@PAGEOFF
	bl	_fputs
	ldr	x21, [sp, #56]                  ; 8-byte Folded Reload
	cbz	x26, LBB0_354
LBB0_352:
	add	x22, x27, #32
LBB0_353:                               ; =>This Inner Loop Header: Depth=1
	ldp	x28, x23, [x22, #-24]
	ldp	x8, x25, [x22, #-8]
	mov	w9, #24                         ; =0x18
	madd	x8, x8, x9, x24
	ldp	x20, x24, [x8, #-24]
	ldr	x1, [x19]
Lloh40:
	adrp	x0, l_.str.52@PAGE
Lloh41:
	add	x0, x0, l_.str.52@PAGEOFF
	bl	_fputs
	ldp	x8, x2, [x25, #8]
	ldr	x3, [x19]
	add	x0, x21, x8
	mov	w1, #1                          ; =0x1
	bl	_fwrite
	ldr	x0, [x19]
	stp	x28, x23, [sp]
Lloh42:
	adrp	x1, l_.str.53@PAGE
Lloh43:
	add	x1, x1, l_.str.53@PAGEOFF
	bl	_fprintf
	ldr	x3, [x19]
	mov	x0, x20
	mov	w1, #1                          ; =0x1
	mov	x2, x24
	ldr	x24, [sp, #64]                  ; 8-byte Folded Reload
	bl	_fwrite
	ldr	x1, [x19]
Lloh44:
	adrp	x0, l_.str.54@PAGE
Lloh45:
	add	x0, x0, l_.str.54@PAGEOFF
	bl	_fputs
	add	x22, x22, #40
	subs	x26, x26, #1
	b.ne	LBB0_353
LBB0_354:
	ldr	x0, [x19]
	bl	_fflush
	cbnz	w0, LBB0_414
; %bb.355:
	ldr	x0, [x19]
	bl	_ferror
	cbnz	w0, LBB0_414
; %bb.356:
	mov	x0, x27
	bl	_free
	ldp	x20, x21, [sp, #16]             ; 16-byte Folded Reload
	ldr	x22, [sp, #96]                  ; 8-byte Folded Reload
	ldr	x23, [sp, #136]                 ; 8-byte Folded Reload
	cbz	x23, LBB0_359
; %bb.357:
	add	x19, x24, #16
LBB0_358:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #24
	bl	_free
	subs	x23, x23, #1
	b.ne	LBB0_358
LBB0_359:
	mov	x0, x24
	bl	_free
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_free
	mov	x0, x22
	bl	_free
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_free
	mov	x0, x20
	bl	_free
	mov	x0, x21
	bl	_free
	ldur	x8, [x29, #-104]
Lloh46:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh47:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh48:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_425
; %bb.360:
	mov	w0, #0                          ; =0x0
	add	sp, sp, #1936
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB0_361:
	mov	x27, x19
	ldr	x0, [sp, #248]
	bl	_fclose
	cbz	w0, LBB0_92
	b	LBB0_312
LBB0_362:
	bl	_main.cold.43
LBB0_363:
	bl	_main.cold.25
LBB0_364:
	bl	_main.cold.29
LBB0_365:
	bl	_main.cold.33
LBB0_366:
	bl	_main.cold.30
LBB0_367:
	bl	_main.cold.34
LBB0_368:
	bl	_main.cold.26
LBB0_369:
	bl	_main.cold.44
LBB0_370:
	bl	_main.cold.42
LBB0_371:
	bl	_main.cold.35
LBB0_372:
	bl	_main.cold.24
LBB0_373:
	bl	_main.cold.27
LBB0_374:
	bl	_main.cold.23
LBB0_375:
	bl	_main.cold.28
LBB0_376:
	bl	_main.cold.31
LBB0_377:
	bl	_main.cold.32
LBB0_378:
	bl	_main.cold.56
LBB0_379:
	bl	_main.cold.49
LBB0_380:
	bl	_main.cold.6
LBB0_381:
	bl	_main.cold.17
LBB0_382:
	bl	_main.cold.41
LBB0_383:
	bl	_main.cold.50
LBB0_384:
	bl	_main.cold.51
LBB0_385:
	bl	_main.cold.12
LBB0_386:
	bl	_main.cold.36
LBB0_387:
	bl	_main.cold.37
LBB0_388:
	bl	_main.cold.40
LBB0_389:
	bl	_main.cold.39
LBB0_390:
	bl	_main.cold.45
LBB0_391:
	bl	_main.cold.7
LBB0_392:
	bl	_main.cold.38
LBB0_393:
	bl	_main.cold.18
LBB0_394:
	bl	_main.cold.22
LBB0_395:
	bl	_main.cold.46
LBB0_396:
	bl	_main.cold.57
LBB0_397:
	bl	_main.cold.55
LBB0_398:
	bl	_main.cold.4
LBB0_399:
	bl	_main.cold.5
LBB0_400:
	bl	_main.cold.3
LBB0_401:
	bl	_main.cold.16
LBB0_402:
	bl	_main.cold.9
LBB0_403:
	bl	_main.cold.13
LBB0_404:
	bl	_main.cold.8
LBB0_405:
	bl	_main.cold.47
LBB0_406:
	bl	_main.cold.15
LBB0_407:
	bl	_main.cold.14
LBB0_408:
	bl	_main.cold.52
LBB0_409:
	add	x8, x9, #1
	str	x8, [sp, #184]
	add	x0, sp, #184
	bl	_finish
LBB0_410:
	bl	_main.cold.48
LBB0_411:
	bl	_main.cold.10
LBB0_412:
	bl	_main.cold.53
LBB0_413:
	bl	_main.cold.54
LBB0_414:
	bl	_main.cold.62
LBB0_415:
	bl	_main.cold.66
LBB0_416:
	bl	_main.cold.65
LBB0_417:
	bl	_main.cold.1
LBB0_418:
	bl	_main.cold.64
LBB0_419:
	bl	_main.cold.2
LBB0_420:
	bl	_main.cold.19
LBB0_421:
	bl	_main.cold.63
LBB0_422:
	bl	_main.cold.21
LBB0_423:
	bl	_main.cold.58
LBB0_424:
	bl	_main.cold.59
LBB0_425:
	bl	___stack_chk_fail
LBB0_426:
	bl	_main.cold.61
LBB0_427:
	bl	_main.cold.60
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh3, Lloh4
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpAdd	Lloh5, Lloh6
	.loh AdrpLdrGotLdr	Lloh13, Lloh14, Lloh15
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpLdrGot	Lloh30, Lloh31
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpLdrGotLdr	Lloh46, Lloh47, Lloh48
                                        ; -- End function
	.p2align	2                               ; -- Begin function fail
_fail:                                  ; @fail
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	mov	x8, x0
Lloh49:
	adrp	x10, __MergedGlobals@PAGE
Lloh50:
	add	x10, x10, __MergedGlobals@PAGEOFF
	ldr	x9, [x10]
Lloh51:
	adrp	x11, ___stderrp@GOTPAGE
Lloh52:
	ldr	x11, [x11, ___stderrp@GOTPAGEOFF]
Lloh53:
	ldr	x0, [x11]
	cbz	x9, LBB1_3
; %bb.1:
	ldr	x10, [x10, #8]
	cbz	x10, LBB1_3
; %bb.2:
	stp	x10, x8, [sp, #8]
	str	x9, [sp]
Lloh54:
	adrp	x1, l_.str.7@PAGE
Lloh55:
	add	x1, x1, l_.str.7@PAGEOFF
	b	LBB1_6
LBB1_3:
	cbz	x9, LBB1_5
; %bb.4:
	stp	x9, x8, [sp]
Lloh56:
	adrp	x1, l_.str.8@PAGE
Lloh57:
	add	x1, x1, l_.str.8@PAGEOFF
	b	LBB1_6
LBB1_5:
	str	x8, [sp]
Lloh58:
	adrp	x1, l_.str.9@PAGE
Lloh59:
	add	x1, x1, l_.str.9@PAGEOFF
LBB1_6:
	bl	_fprintf
	mov	w0, #1                          ; =0x1
	bl	_exit
	.loh AdrpLdrGotLdr	Lloh51, Lloh52, Lloh53
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpAdd	Lloh58, Lloh59
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string
_json_string:                           ; @json_string
; %bb.0:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	mov	x21, x2
	mov	x20, x1
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	ldp	x8, x27, [x1]
	cmp	x8, x27
	b.hs	LBB2_4
; %bb.1:
	mov	w9, #1                          ; =0x1
	mov	x10, #9728                      ; =0x2600
	movk	x10, #1, lsl #32
LBB2_2:                                 ; =>This Inner Loop Header: Depth=1
	ldrb	w11, [x8]
	cmp	w11, #32
	lsl	x11, x9, x11
	and	x11, x11, x10
	ccmp	x11, #0, #4, ls
	b.eq	LBB2_4
; %bb.3:                                ;   in Loop: Header=BB2_2 Depth=1
	add	x8, x8, #1
	str	x8, [x20]
	cmp	x8, x27
	b.ne	LBB2_2
LBB2_4:
	cmp	x8, x27
	b.eq	LBB2_69
; %bb.5:
	ldrb	w9, [x8]
	cmp	w9, #34
	b.ne	LBB2_69
; %bb.6:
	add	x22, x8, #1
	str	x22, [x20]
	cmp	x22, x27
	b.hs	LBB2_62
; %bb.7:
	mov	x23, #0                         ; =0x0
	mov	x24, #0                         ; =0x0
	mvn	x19, x22
	mov	x26, x22
	mov	x25, x22
	b	LBB2_10
LBB2_8:                                 ;   in Loop: Header=BB2_10 Depth=1
	add	x25, x26, x28
LBB2_9:                                 ;   in Loop: Header=BB2_10 Depth=1
	ldr	x27, [x20, #8]
	mov	x26, x25
	cmp	x25, x27
	b.hs	LBB2_62
LBB2_10:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w8, [x25], #1
	cmp	w8, #34
	b.eq	LBB2_61
; %bb.11:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #31
	b.ls	LBB2_63
; %bb.12:                               ;   in Loop: Header=BB2_10 Depth=1
	tbnz	w8, #7, LBB2_27
; %bb.13:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #92
	b.ne	LBB2_39
; %bb.14:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	x25, x27
	b.eq	LBB2_66
; %bb.15:                               ;   in Loop: Header=BB2_10 Depth=1
	cbz	w21, LBB2_19
; %bb.16:                               ;   in Loop: Header=BB2_10 Depth=1
	cbnz	x23, LBB2_19
; %bb.17:                               ;   in Loop: Header=BB2_10 Depth=1
	sub	x0, x27, x22
	bl	_malloc
	cbz	x0, LBB2_68
; %bb.18:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	x23, x0
	add	x24, x25, x19
	mov	x1, x22
	mov	x2, x24
	bl	_memcpy
	add	x24, x23, x24
LBB2_19:                                ;   in Loop: Header=BB2_10 Depth=1
	add	x25, x26, #2
	ldrb	w8, [x26, #1]
	cmp	w8, #101
	b.le	LBB2_37
; %bb.20:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #113
	b.le	LBB2_41
; %bb.21:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #114
	b.eq	LBB2_47
; %bb.22:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #116
	b.eq	LBB2_48
; %bb.23:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #117
	b.ne	LBB2_71
; %bb.24:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	x0, x25
	mov	x1, x27
	bl	_hex4
	mov	x27, x0
	add	x25, x26, #6
	and	w8, w0, #0xfffffc00
	mov	w9, #55296                      ; =0xd800
	cmp	w8, w9
	b.eq	LBB2_49
; %bb.25:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	w9, #56320                      ; =0xdc00
	cmp	w8, w9
	b.eq	LBB2_72
; %bb.26:                               ;   in Loop: Header=BB2_10 Depth=1
	cbnz	x24, LBB2_54
	b	LBB2_9
LBB2_27:                                ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #194
	b.lo	LBB2_64
; %bb.28:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #245
	mov	w9, #4                          ; =0x4
	csel	x9, x9, xzr, lo
	cmp	w8, #240
	mov	w10, #3                         ; =0x3
	csel	x9, x10, x9, lo
	cmp	w8, #224
	mov	w10, #2                         ; =0x2
	csel	x28, x10, x9, lo
	sub	x9, x28, #1
	sub	x10, x27, x26
	cmp	x9, x10
	b.hs	LBB2_64
; %bb.29:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #240
	mov	w9, #128                        ; =0x80
	mov	w10, #144                       ; =0x90
	csel	w9, w10, w9, eq
	cmp	w8, #224
	mov	w10, #160                       ; =0xa0
	csel	w10, w10, w9, eq
	cmp	w8, #244
	mov	w9, #191                        ; =0xbf
	mov	w11, #143                       ; =0x8f
	csel	w9, w11, w9, eq
	cmp	w8, #237
	mov	w8, #159                        ; =0x9f
	csel	w8, w8, w9, eq
	ldrb	w9, [x25]
	cmp	w10, w9
	b.hi	LBB2_65
; %bb.30:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, w9
	b.lo	LBB2_65
; %bb.31:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	x28, #2
	b.ls	LBB2_35
; %bb.32:                               ;   in Loop: Header=BB2_10 Depth=1
	ldrsb	w8, [x26, #2]
	cmn	w8, #64
	b.ge	LBB2_67
; %bb.33:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	x28, #3
	b.eq	LBB2_35
; %bb.34:                               ;   in Loop: Header=BB2_10 Depth=1
	ldrsb	w8, [x26, #3]
	cmn	w8, #64
	b.ge	LBB2_67
LBB2_35:                                ;   in Loop: Header=BB2_10 Depth=1
	cbz	x24, LBB2_8
; %bb.36:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	x0, x24
	mov	x1, x26
	mov	x2, x28
	bl	_memcpy
	add	x24, x24, x28
	b	LBB2_8
LBB2_37:                                ;   in Loop: Header=BB2_10 Depth=1
	sub	w9, w8, #34
	cmp	w9, #58
	b.hi	LBB2_44
; %bb.38:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	w10, #1                         ; =0x1
	lsl	x9, x10, x9
	mov	x10, #8193                      ; =0x2001
	movk	x10, #1024, lsl #48
	tst	x9, x10
	b.eq	LBB2_44
LBB2_39:                                ;   in Loop: Header=BB2_10 Depth=1
	cbz	x24, LBB2_9
LBB2_40:                                ;   in Loop: Header=BB2_10 Depth=1
	strb	w8, [x24], #1
	b	LBB2_9
LBB2_41:                                ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #102
	b.eq	LBB2_46
; %bb.42:                               ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #110
	b.ne	LBB2_71
; %bb.43:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	w8, #10                         ; =0xa
	cbnz	x24, LBB2_40
	b	LBB2_9
LBB2_44:                                ;   in Loop: Header=BB2_10 Depth=1
	cmp	w8, #98
	b.ne	LBB2_71
; %bb.45:                               ;   in Loop: Header=BB2_10 Depth=1
	mov	w8, #8                          ; =0x8
	cbnz	x24, LBB2_40
	b	LBB2_9
LBB2_46:                                ;   in Loop: Header=BB2_10 Depth=1
	mov	w8, #12                         ; =0xc
	cbnz	x24, LBB2_40
	b	LBB2_9
LBB2_47:                                ;   in Loop: Header=BB2_10 Depth=1
	mov	w8, #13                         ; =0xd
	cbnz	x24, LBB2_40
	b	LBB2_9
LBB2_48:                                ;   in Loop: Header=BB2_10 Depth=1
	mov	w8, #9                          ; =0x9
	cbnz	x24, LBB2_40
	b	LBB2_9
LBB2_49:                                ;   in Loop: Header=BB2_10 Depth=1
	ldr	x1, [x20, #8]
	sub	x8, x1, x25
	cmp	x8, #6
	b.lt	LBB2_70
; %bb.50:                               ;   in Loop: Header=BB2_10 Depth=1
	ldrb	w8, [x25]
	cmp	w8, #92
	b.ne	LBB2_70
; %bb.51:                               ;   in Loop: Header=BB2_10 Depth=1
	ldrb	w8, [x26, #7]
	cmp	w8, #117
	b.ne	LBB2_70
; %bb.52:                               ;   in Loop: Header=BB2_10 Depth=1
	add	x0, x26, #8
	bl	_hex4
	sub	w8, w0, #14, lsl #12            ; =57344
	cmn	w8, #1025
	b.ls	LBB2_73
; %bb.53:                               ;   in Loop: Header=BB2_10 Depth=1
	add	x25, x26, #12
	add	w8, w0, w27, lsl #10
	mov	w9, #9216                       ; =0x2400
	movk	w9, #64672, lsl #16
	add	w27, w8, w9
	cbz	x24, LBB2_9
LBB2_54:                                ;   in Loop: Header=BB2_10 Depth=1
	cmp	w27, #127
	b.hi	LBB2_56
; %bb.55:                               ;   in Loop: Header=BB2_10 Depth=1
	strb	w27, [x24], #1
	b	LBB2_9
LBB2_56:                                ;   in Loop: Header=BB2_10 Depth=1
	cmp	w27, #2047
	b.hi	LBB2_58
; %bb.57:                               ;   in Loop: Header=BB2_10 Depth=1
	lsr	w8, w27, #6
	orr	w8, w8, #0xc0
	strb	w8, [x24]
	mov	w8, #128                        ; =0x80
	bfxil	w8, w27, #0, #6
	strb	w8, [x24, #1]
	add	x24, x24, #2
	b	LBB2_9
LBB2_58:                                ;   in Loop: Header=BB2_10 Depth=1
	lsr	w10, w27, #16
	mov	w9, #128                        ; =0x80
	bfxil	w9, w27, #6, #6
	mov	w8, #128                        ; =0x80
	bfxil	w8, w27, #0, #6
	cbnz	w10, LBB2_60
; %bb.59:                               ;   in Loop: Header=BB2_10 Depth=1
	lsr	w10, w27, #12
	orr	w10, w10, #0xe0
	strb	w10, [x24]
	strb	w9, [x24, #1]
	strb	w8, [x24, #2]
	add	x24, x24, #3
	b	LBB2_9
LBB2_60:                                ;   in Loop: Header=BB2_10 Depth=1
	lsr	w10, w27, #18
	orr	w10, w10, #0xf0
	strb	w10, [x24]
	mov	w10, #128                       ; =0x80
	bfxil	w10, w27, #12, #6
	strb	w10, [x24, #1]
	strb	w9, [x24, #2]
	strb	w8, [x24, #3]
	add	x24, x24, #4
	b	LBB2_9
LBB2_61:
	str	x25, [x20]
	add	x8, x25, x19
	sub	x9, x24, x23
	cmp	x23, #0
	csel	x10, x22, x23, eq
	csel	x8, x8, x9, eq
	ldr	x9, [sp, #8]                    ; 8-byte Folded Reload
	stp	x10, x8, [x9]
	str	x23, [x9, #16]
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB2_62:
	bl	_json_string.cold.8
LBB2_63:
	bl	_json_string.cold.11
LBB2_64:
	bl	_json_string.cold.10
LBB2_65:
	bl	_json_string.cold.9
LBB2_66:
	bl	_json_string.cold.6
LBB2_67:
	bl	_json_string.cold.7
LBB2_68:
	bl	_json_string.cold.1
LBB2_69:
	bl	_json_string.cold.12
LBB2_70:
	bl	_json_string.cold.4
LBB2_71:
	bl	_json_string.cold.5
LBB2_72:
	bl	_json_string.cold.2
LBB2_73:
	bl	_json_string.cold.3
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value
_skip_value:                            ; @skip_value
; %bb.0:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	mov	x20, x1
	mov	x19, x0
	ldp	x9, x8, [x0]
	cmp	x9, x8
	b.hs	LBB3_4
; %bb.1:
	mov	w10, #1                         ; =0x1
	mov	x11, #9728                      ; =0x2600
	movk	x11, #1, lsl #32
LBB3_2:                                 ; =>This Inner Loop Header: Depth=1
	ldrb	w12, [x9]
	cmp	w12, #32
	lsl	x12, x10, x12
	and	x12, x12, x11
	ccmp	x12, #0, #4, ls
	b.eq	LBB3_4
; %bb.3:                                ;   in Loop: Header=BB3_2 Depth=1
	add	x9, x9, #1
	str	x9, [x19]
	cmp	x9, x8
	b.ne	LBB3_2
LBB3_4:
	cmp	x9, x8
	b.eq	LBB3_81
; %bb.5:
	ldrb	w10, [x9]
	cmp	w10, #101
	b.le	LBB3_12
; %bb.6:
	cmp	w10, #115
	b.gt	LBB3_16
; %bb.7:
	cmp	w10, #102
	b.eq	LBB3_47
; %bb.8:
	cmp	w10, #110
	b.ne	LBB3_15
; %bb.9:
	sub	x8, x8, x9
	cmp	x8, #4
	b.lo	LBB3_11
; %bb.10:
	ldr	w8, [x9]
	mov	w10, #30062                     ; =0x756e
	movk	w10, #27756, lsl #16
	cmp	w8, w10
	b.eq	LBB3_52
LBB3_11:
	bl	_skip_value.cold.4
LBB3_12:
	cmp	w10, #34
	b.eq	LBB3_46
; %bb.13:
	cmp	w10, #45
	b.eq	LBB3_54
; %bb.14:
	cmp	w10, #91
	b.eq	LBB3_18
LBB3_15:
	cmp	x9, x8
	b.lo	LBB3_55
	b	LBB3_57
LBB3_16:
	cmp	w10, #116
	b.eq	LBB3_50
; %bb.17:
	cmp	w10, #123
	b.ne	LBB3_15
LBB3_18:
	cmp	w20, #128
	b.hs	LBB3_83
; %bb.19:
	add	x10, x9, #1
	str	x10, [x19]
	ldrb	w22, [x9]
	mov	w9, #93                         ; =0x5d
	mov	w11, #125                       ; =0x7d
	cmp	w22, #123
	csel	w21, w11, w9, eq
	cmp	x10, x8
	b.hs	LBB3_23
; %bb.20:
	mov	w9, #1                          ; =0x1
	mov	x11, #9728                      ; =0x2600
	movk	x11, #1, lsl #32
LBB3_21:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w12, [x10]
	cmp	w12, #32
	lsl	x12, x9, x12
	and	x12, x12, x11
	ccmp	x12, #0, #4, ls
	b.eq	LBB3_23
; %bb.22:                               ;   in Loop: Header=BB3_21 Depth=1
	add	x10, x10, #1
	str	x10, [x19]
	cmp	x10, x8
	b.ne	LBB3_21
LBB3_23:
	cmp	x10, x8
	b.eq	LBB3_26
; %bb.24:
	ldrb	w8, [x10]
	cmp	w8, w21
	b.ne	LBB3_26
; %bb.25:
	add	x8, x10, #1
	str	x8, [x19]
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB3_26:
	mov	w23, #1                         ; =0x1
	mov	x24, #9728                      ; =0x2600
	movk	x24, #1, lsl #32
	cmp	w22, #123
	b.ne	LBB3_35
	b	LBB3_29
LBB3_27:                                ;   in Loop: Header=BB3_35 Depth=1
	ldrb	w10, [x8]
	cmp	w10, #44
	b.ne	LBB3_39
; %bb.28:                               ;   in Loop: Header=BB3_35 Depth=1
	add	x8, x8, #1
	str	x8, [x19]
	cmp	w22, #123
	b.ne	LBB3_35
LBB3_29:
	add	x0, sp, #8
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_json_string
	ldp	x8, x9, [x19]
	cmp	x8, x9
	b.hs	LBB3_32
LBB3_30:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w10, [x8]
	cmp	w10, #32
	lsl	x10, x23, x10
	and	x10, x10, x24
	ccmp	x10, #0, #4, ls
	b.eq	LBB3_32
; %bb.31:                               ;   in Loop: Header=BB3_30 Depth=1
	add	x8, x8, #1
	str	x8, [x19]
	cmp	x8, x9
	b.ne	LBB3_30
LBB3_32:
	cmp	x8, x9
	b.eq	LBB3_80
; %bb.33:
	ldrb	w9, [x8], #1
	cmp	w9, #58
	b.ne	LBB3_80
; %bb.34:
	str	x8, [x19]
LBB3_35:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_36 Depth 2
	add	w1, w20, #1
	mov	x0, x19
	bl	_skip_value
	ldp	x8, x9, [x19]
	cmp	x8, x9
	b.hs	LBB3_38
LBB3_36:                                ;   Parent Loop BB3_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x8]
	cmp	w10, #32
	lsl	x10, x23, x10
	and	x10, x10, x24
	ccmp	x10, #0, #4, ls
	b.eq	LBB3_38
; %bb.37:                               ;   in Loop: Header=BB3_36 Depth=2
	add	x8, x8, #1
	str	x8, [x19]
	cmp	x8, x9
	b.ne	LBB3_36
LBB3_38:                                ;   in Loop: Header=BB3_35 Depth=1
	cmp	x8, x9
	b.ne	LBB3_27
LBB3_39:
	cmp	x8, x9
	b.hs	LBB3_43
; %bb.40:
	mov	w10, #1                         ; =0x1
	mov	x11, #9728                      ; =0x2600
	movk	x11, #1, lsl #32
LBB3_41:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w12, [x8]
	cmp	w12, #32
	lsl	x12, x10, x12
	and	x12, x12, x11
	ccmp	x12, #0, #4, ls
	b.eq	LBB3_43
; %bb.42:                               ;   in Loop: Header=BB3_41 Depth=1
	add	x8, x8, #1
	str	x8, [x19]
	cmp	x8, x9
	b.ne	LBB3_41
LBB3_43:
	cmp	x8, x9
	b.eq	LBB3_45
; %bb.44:
	ldrb	w9, [x8], #1
	cmp	w9, w21
	b.eq	LBB3_53
LBB3_45:
	bl	_skip_value.cold.1
LBB3_46:
	add	x0, sp, #8
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_json_string
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB3_47:
	sub	x8, x8, x9
	cmp	x8, #5
	b.lo	LBB3_84
; %bb.48:
	ldr	w8, [x9]
	ldrb	w10, [x9, #4]
	mov	w11, #24934                     ; =0x6166
	movk	w11, #29548, lsl #16
	cmp	w8, w11
	mov	w8, #101                        ; =0x65
	ccmp	w10, w8, #0, eq
	b.ne	LBB3_84
; %bb.49:
	add	x8, x9, #5
	b	LBB3_53
LBB3_50:
	sub	x8, x8, x9
	cmp	x8, #4
	b.lo	LBB3_85
; %bb.51:
	ldr	w8, [x9]
	mov	w10, #29300                     ; =0x7274
	movk	w10, #25973, lsl #16
	cmp	w8, w10
	b.ne	LBB3_85
LBB3_52:
	add	x8, x9, #4
LBB3_53:
	str	x8, [x19]
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB3_54:
	add	x9, x9, #1
	str	x9, [x19]
	cmp	x9, x8
	b.hs	LBB3_57
LBB3_55:
	ldrb	w10, [x9]
	cmp	w10, #48
	b.ne	LBB3_57
; %bb.56:
	add	x9, x9, #1
	str	x9, [x19]
	b	LBB3_61
LBB3_57:
	cmp	x9, x8
	b.eq	LBB3_82
; %bb.58:
	ldrb	w10, [x9]
	sub	w10, w10, #58
	cmn	w10, #10
	b.lo	LBB3_82
LBB3_59:                                ; =>This Inner Loop Header: Depth=1
	add	x9, x9, #1
	str	x9, [x19]
	cmp	x9, x8
	b.hs	LBB3_61
; %bb.60:                               ;   in Loop: Header=BB3_59 Depth=1
	ldrb	w10, [x9]
	sub	w10, w10, #58
	cmn	w10, #11
	b.hi	LBB3_59
LBB3_61:
	cmp	x9, x8
	b.hs	LBB3_68
; %bb.62:
	ldrb	w10, [x9]
	cmp	w10, #46
	b.ne	LBB3_68
; %bb.63:
	add	x10, x9, #1
	str	x10, [x19]
	cmp	x10, x8
	b.eq	LBB3_87
; %bb.64:
	ldrb	w10, [x10]
	sub	w10, w10, #58
	cmn	w10, #10
	b.lo	LBB3_87
; %bb.65:
	add	x9, x9, #2
	str	x9, [x19]
	cmp	x9, x8
	b.hs	LBB3_68
LBB3_66:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w10, [x9]
	sub	w10, w10, #58
	cmn	w10, #11
	b.ls	LBB3_68
; %bb.67:                               ;   in Loop: Header=BB3_66 Depth=1
	add	x9, x9, #1
	str	x9, [x19]
	cmp	x9, x8
	b.lo	LBB3_66
LBB3_68:
	cmp	x9, x8
	b.hs	LBB3_79
; %bb.69:
	ldrb	w10, [x9]
	orr	w10, w10, #0x20
	cmp	w10, #101
	b.ne	LBB3_79
; %bb.70:
	add	x10, x9, #1
	str	x10, [x19]
	cmp	x10, x8
	b.hs	LBB3_74
; %bb.71:
	ldrb	w11, [x10]
	cmp	w11, #45
	b.eq	LBB3_73
; %bb.72:
	cmp	w11, #43
	b.ne	LBB3_74
LBB3_73:
	add	x10, x9, #2
	str	x10, [x19]
LBB3_74:
	cmp	x10, x8
	b.eq	LBB3_86
; %bb.75:
	ldrb	w9, [x10]
	sub	w9, w9, #58
	cmn	w9, #10
	b.lo	LBB3_86
; %bb.76:
	add	x9, x10, #1
	str	x9, [x19]
	cmp	x9, x8
	b.hs	LBB3_79
LBB3_77:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w10, [x9], #1
	sub	w10, w10, #58
	cmn	w10, #11
	b.ls	LBB3_79
; %bb.78:                               ;   in Loop: Header=BB3_77 Depth=1
	str	x9, [x19]
	cmp	x9, x8
	b.lo	LBB3_77
LBB3_79:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB3_80:
	bl	_skip_value.cold.2
LBB3_81:
	bl	_skip_value.cold.10
LBB3_82:
	bl	_skip_value.cold.7
LBB3_83:
	bl	_skip_value.cold.3
LBB3_84:
	bl	_skip_value.cold.5
LBB3_85:
	bl	_skip_value.cold.6
LBB3_86:
	bl	_skip_value.cold.8
LBB3_87:
	bl	_skip_value.cold.9
                                        ; -- End function
	.p2align	2                               ; -- Begin function finish
_finish:                                ; @finish
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	ldp	x9, x8, [x0]
	cmp	x9, x8
	b.hs	LBB4_4
; %bb.1:
	mov	w10, #1                         ; =0x1
	mov	x11, #9728                      ; =0x2600
	movk	x11, #1, lsl #32
LBB4_2:                                 ; =>This Inner Loop Header: Depth=1
	ldrb	w12, [x9]
	cmp	w12, #32
	lsl	x12, x10, x12
	and	x12, x12, x11
	ccmp	x12, #0, #4, ls
	b.eq	LBB4_4
; %bb.3:                                ;   in Loop: Header=BB4_2 Depth=1
	add	x9, x9, #1
	str	x9, [x0]
	cmp	x9, x8
	b.ne	LBB4_2
	b	LBB4_5
LBB4_4:
	cmp	x9, x8
	b.ne	LBB4_6
LBB4_5:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB4_6:
	bl	_finish.cold.1
                                        ; -- End function
	.p2align	2                               ; -- Begin function compare_product
_compare_product:                       ; @compare_product
; %bb.0:
	ldr	x8, [x0]
	ldr	x9, [x1]
	cmp	x8, x9
	cset	w8, hi
	csinv	w0, w8, wzr, hs
	ret
                                        ; -- End function
	.p2align	2                               ; -- Begin function hex4
_hex4:                                  ; @hex4
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	sub	x8, x1, x0
	cmp	x8, #4
	b.lt	LBB6_23
; %bb.1:
	ldrb	w8, [x0]
	sub	w9, w8, #58
	cmn	w9, #10
	b.hs	LBB6_4
; %bb.2:
	sub	w9, w8, #97
	cmp	w9, #6
	b.hs	LBB6_7
; %bb.3:
	mov	w9, #-87                        ; =0xffffffa9
	ldrb	w10, [x0, #1]
	sub	w11, w10, #58
	cmn	w11, #11
	b.ls	LBB6_5
	b	LBB6_9
LBB6_4:
	mov	w9, #-48                        ; =0xffffffd0
	ldrb	w10, [x0, #1]
	sub	w11, w10, #58
	cmn	w11, #11
	b.hi	LBB6_9
LBB6_5:
	sub	w11, w10, #97
	cmp	w11, #6
	b.hs	LBB6_12
; %bb.6:
	mov	w11, #-87                       ; =0xffffffa9
	ldrb	w12, [x0, #2]
	sub	w13, w12, #58
	cmn	w13, #11
	b.ls	LBB6_10
	b	LBB6_14
LBB6_7:
	sub	w9, w8, #65
	cmp	w9, #6
	b.hs	LBB6_24
; %bb.8:
	mov	w9, #-55                        ; =0xffffffc9
	ldrb	w10, [x0, #1]
	sub	w11, w10, #58
	cmn	w11, #11
	b.ls	LBB6_5
LBB6_9:
	mov	w11, #-48                       ; =0xffffffd0
	ldrb	w12, [x0, #2]
	sub	w13, w12, #58
	cmn	w13, #11
	b.hi	LBB6_14
LBB6_10:
	sub	w13, w12, #97
	cmp	w13, #6
	b.hs	LBB6_17
; %bb.11:
	mov	w13, #-87                       ; =0xffffffa9
	ldrb	w14, [x0, #3]
	sub	w15, w14, #58
	cmn	w15, #11
	b.ls	LBB6_15
	b	LBB6_19
LBB6_12:
	sub	w11, w10, #65
	cmp	w11, #5
	b.hi	LBB6_24
; %bb.13:
	mov	w11, #-55                       ; =0xffffffc9
	ldrb	w12, [x0, #2]
	sub	w13, w12, #58
	cmn	w13, #11
	b.ls	LBB6_10
LBB6_14:
	mov	w13, #-48                       ; =0xffffffd0
	ldrb	w14, [x0, #3]
	sub	w15, w14, #58
	cmn	w15, #11
	b.hi	LBB6_19
LBB6_15:
	sub	w15, w14, #97
	cmp	w15, #6
	b.hs	LBB6_20
; %bb.16:
	mov	w15, #-87                       ; =0xffffffa9
	b	LBB6_22
LBB6_17:
	sub	w13, w12, #65
	cmp	w13, #5
	b.hi	LBB6_24
; %bb.18:
	mov	w13, #-55                       ; =0xffffffc9
	ldrb	w14, [x0, #3]
	sub	w15, w14, #58
	cmn	w15, #11
	b.ls	LBB6_15
LBB6_19:
	mov	w15, #-48                       ; =0xffffffd0
	b	LBB6_22
LBB6_20:
	sub	w15, w14, #65
	cmp	w15, #5
	b.hi	LBB6_24
; %bb.21:
	mov	w15, #-55                       ; =0xffffffc9
LBB6_22:
	add	w10, w11, w10
	add	w8, w9, w8
	add	w9, w15, w14
	lsl	w8, w8, #8
	add	w8, w8, w10, lsl #4
	add	w10, w13, w12
	add	w8, w10, w8
	add	w0, w9, w8, lsl #4
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB6_23:
	bl	_hex4.cold.2
LBB6_24:
	bl	_hex4.cold.1
                                        ; -- End function
	.p2align	2                               ; -- Begin function compare_sale
_compare_sale:                          ; @compare_sale
; %bb.0:
	ldr	x8, [x0]
	ldr	x9, [x1]
	cmp	x8, x9
	b.ne	LBB7_2
; %bb.1:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
Lloh60:
	adrp	x8, __MergedGlobals@PAGE+16
Lloh61:
	ldr	x8, [x8, __MergedGlobals@PAGEOFF+16]
	ldr	x9, [x0, #24]
	mov	w10, #24                        ; =0x18
	madd	x9, x9, x10, x8
	ldp	x0, x9, [x9, #-24]
	ldr	x11, [x1, #24]
	madd	x8, x11, x10, x8
	ldp	x1, x8, [x8, #-24]
	cmp	x9, x8
	csel	x2, x9, x8, lo
	cset	w8, hi
	csinv	w19, w8, wzr, hs
	bl	_memcmp
	cmp	w0, #0
	csel	w0, w19, w0, eq
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
LBB7_2:
	cset	w8, hi
	csinv	w0, w8, wzr, hs
	ret
	.loh AdrpLdr	Lloh60, Lloh61
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.1
_main.cold.1:                           ; @main.cold.1
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh62:
	adrp	x0, l_.str.3@PAGE
Lloh63:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh62, Lloh63
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.2
_main.cold.2:                           ; @main.cold.2
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_13
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.3
_main.cold.3:                           ; @main.cold.3
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.4
_main.cold.4:                           ; @main.cold.4
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.5
_main.cold.5:                           ; @main.cold.5
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_4
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.6
_main.cold.6:                           ; @main.cold.6
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_6
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.7
_main.cold.7:                           ; @main.cold.7
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_5
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.8
_main.cold.8:                           ; @main.cold.8
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_10
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.9
_main.cold.9:                           ; @main.cold.9
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh64:
	adrp	x0, l_.str.12@PAGE
Lloh65:
	add	x0, x0, l_.str.12@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh64, Lloh65
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.10
_main.cold.10:                          ; @main.cold.10
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh66:
	adrp	x0, l_.str.14@PAGE
Lloh67:
	add	x0, x0, l_.str.14@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh66, Lloh67
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.11
_main.cold.11:                          ; @main.cold.11
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.12
_main.cold.12:                          ; @main.cold.12
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_14
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.13
_main.cold.13:                          ; @main.cold.13
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_14
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.14
_main.cold.14:                          ; @main.cold.14
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.15
_main.cold.15:                          ; @main.cold.15
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_3
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.16
_main.cold.16:                          ; @main.cold.16
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.17
_main.cold.17:                          ; @main.cold.17
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.18
_main.cold.18:                          ; @main.cold.18
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.19
_main.cold.19:                          ; @main.cold.19
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.20
_main.cold.20:                          ; @main.cold.20
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.21
_main.cold.21:                          ; @main.cold.21
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_13
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.22
_main.cold.22:                          ; @main.cold.22
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.23
_main.cold.23:                          ; @main.cold.23
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.24
_main.cold.24:                          ; @main.cold.24
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_4
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.25
_main.cold.25:                          ; @main.cold.25
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_6
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.26
_main.cold.26:                          ; @main.cold.26
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_5
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.27
_main.cold.27:                          ; @main.cold.27
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.28
_main.cold.28:                          ; @main.cold.28
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_4
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.29
_main.cold.29:                          ; @main.cold.29
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_6
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.30
_main.cold.30:                          ; @main.cold.30
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_5
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.31
_main.cold.31:                          ; @main.cold.31
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.32
_main.cold.32:                          ; @main.cold.32
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_4
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.33
_main.cold.33:                          ; @main.cold.33
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_6
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.34
_main.cold.34:                          ; @main.cold.34
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_5
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.35
_main.cold.35:                          ; @main.cold.35
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh68:
	adrp	x0, l_.str.48@PAGE
Lloh69:
	add	x0, x0, l_.str.48@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh68, Lloh69
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.36
_main.cold.36:                          ; @main.cold.36
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.37
_main.cold.37:                          ; @main.cold.37
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_3
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.38
_main.cold.38:                          ; @main.cold.38
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.39
_main.cold.39:                          ; @main.cold.39
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.40
_main.cold.40:                          ; @main.cold.40
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_3
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.41
_main.cold.41:                          ; @main.cold.41
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh70:
	adrp	x0, l_.str.44@PAGE
Lloh71:
	add	x0, x0, l_.str.44@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh70, Lloh71
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.42
_main.cold.42:                          ; @main.cold.42
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.43
_main.cold.43:                          ; @main.cold.43
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.44
_main.cold.44:                          ; @main.cold.44
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.45
_main.cold.45:                          ; @main.cold.45
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.46
_main.cold.46:                          ; @main.cold.46
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_2
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.47
_main.cold.47:                          ; @main.cold.47
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_10
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.48
_main.cold.48:                          ; @main.cold.48
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh72:
	adrp	x0, l_.str.43@PAGE
Lloh73:
	add	x0, x0, l_.str.43@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh72, Lloh73
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.49
_main.cold.49:                          ; @main.cold.49
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh74:
	adrp	x0, l_.str.49@PAGE
Lloh75:
	add	x0, x0, l_.str.49@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh74, Lloh75
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.50
_main.cold.50:                          ; @main.cold.50
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.51
_main.cold.51:                          ; @main.cold.51
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh76:
	adrp	x0, l_.str.50@PAGE
Lloh77:
	add	x0, x0, l_.str.50@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh76, Lloh77
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.52
_main.cold.52:                          ; @main.cold.52
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.53
_main.cold.53:                          ; @main.cold.53
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.54
_main.cold.54:                          ; @main.cold.54
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_3
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.55
_main.cold.55:                          ; @main.cold.55
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.56
_main.cold.56:                          ; @main.cold.56
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.57
_main.cold.57:                          ; @main.cold.57
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.58
_main.cold.58:                          ; @main.cold.58
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.59
_main.cold.59:                          ; @main.cold.59
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.60
_main.cold.60:                          ; @main.cold.60
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.61
_main.cold.61:                          ; @main.cold.61
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_3
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.62
_main.cold.62:                          ; @main.cold.62
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh78:
	adrp	x0, l_.str.55@PAGE
Lloh79:
	add	x0, x0, l_.str.55@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh78, Lloh79
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.63
_main.cold.63:                          ; @main.cold.63
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.64
_main.cold.64:                          ; @main.cold.64
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_12
	bl	_OUTLINED_FUNCTION_11
	bl	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.65
_main.cold.65:                          ; @main.cold.65
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function main.cold.66
_main.cold.66:                          ; @main.cold.66
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.1
_json_string.cold.1:                    ; @json_string.cold.1
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_1
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.2
_json_string.cold.2:                    ; @json_string.cold.2
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh80:
	adrp	x0, l_.str.22@PAGE
Lloh81:
	add	x0, x0, l_.str.22@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh80, Lloh81
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.3
_json_string.cold.3:                    ; @json_string.cold.3
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh82:
	adrp	x0, l_.str.21@PAGE
Lloh83:
	add	x0, x0, l_.str.21@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh82, Lloh83
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.4
_json_string.cold.4:                    ; @json_string.cold.4
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh84:
	adrp	x0, l_.str.20@PAGE
Lloh85:
	add	x0, x0, l_.str.20@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh84, Lloh85
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.5
_json_string.cold.5:                    ; @json_string.cold.5
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh86:
	adrp	x0, l_.str.23@PAGE
Lloh87:
	add	x0, x0, l_.str.23@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh86, Lloh87
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.6
_json_string.cold.6:                    ; @json_string.cold.6
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh88:
	adrp	x0, l_.str.19@PAGE
Lloh89:
	add	x0, x0, l_.str.19@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh88, Lloh89
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.7
_json_string.cold.7:                    ; @json_string.cold.7
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_7
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.8
_json_string.cold.8:                    ; @json_string.cold.8
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh90:
	adrp	x0, l_.str.24@PAGE
Lloh91:
	add	x0, x0, l_.str.24@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh90, Lloh91
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.9
_json_string.cold.9:                    ; @json_string.cold.9
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_7
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.10
_json_string.cold.10:                   ; @json_string.cold.10
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_7
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.11
_json_string.cold.11:                   ; @json_string.cold.11
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh92:
	adrp	x0, l_.str.18@PAGE
Lloh93:
	add	x0, x0, l_.str.18@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh92, Lloh93
                                        ; -- End function
	.p2align	2                               ; -- Begin function json_string.cold.12
_json_string.cold.12:                   ; @json_string.cold.12
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.1
_skip_value.cold.1:                     ; @skip_value.cold.1
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.2
_skip_value.cold.2:                     ; @skip_value.cold.2
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_0
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.3
_skip_value.cold.3:                     ; @skip_value.cold.3
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh94:
	adrp	x0, l_.str.36@PAGE
Lloh95:
	add	x0, x0, l_.str.36@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh94, Lloh95
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.4
_skip_value.cold.4:                     ; @skip_value.cold.4
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_9
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.5
_skip_value.cold.5:                     ; @skip_value.cold.5
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_9
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.6
_skip_value.cold.6:                     ; @skip_value.cold.6
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_9
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.7
_skip_value.cold.7:                     ; @skip_value.cold.7
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_8
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.8
_skip_value.cold.8:                     ; @skip_value.cold.8
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_8
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.9
_skip_value.cold.9:                     ; @skip_value.cold.9
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_8
                                        ; -- End function
	.p2align	2                               ; -- Begin function skip_value.cold.10
_skip_value.cold.10:                    ; @skip_value.cold.10
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh96:
	adrp	x0, l_.str.32@PAGE
Lloh97:
	add	x0, x0, l_.str.32@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh96, Lloh97
                                        ; -- End function
	.p2align	2                               ; -- Begin function finish.cold.1
_finish.cold.1:                         ; @finish.cold.1
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	_OUTLINED_FUNCTION_10
                                        ; -- End function
	.p2align	2                               ; -- Begin function hex4.cold.1
_hex4.cold.1:                           ; @hex4.cold.1
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh98:
	adrp	x0, l_.str.27@PAGE
Lloh99:
	add	x0, x0, l_.str.27@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh98, Lloh99
                                        ; -- End function
	.p2align	2                               ; -- Begin function hex4.cold.2
_hex4.cold.2:                           ; @hex4.cold.2
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
Lloh100:
	adrp	x0, l_.str.26@PAGE
Lloh101:
	add	x0, x0, l_.str.26@PAGEOFF
	bl	_fail
	.loh AdrpAdd	Lloh100, Lloh101
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_0
_OUTLINED_FUNCTION_0:                   ; @OUTLINED_FUNCTION_0 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.17@PAGE
	add	x0, x0, l_.str.17@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_1
_OUTLINED_FUNCTION_1:                   ; @OUTLINED_FUNCTION_1 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.6@PAGE
	add	x0, x0, l_.str.6@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_2
_OUTLINED_FUNCTION_2:                   ; @OUTLINED_FUNCTION_2 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.28@PAGE
	add	x0, x0, l_.str.28@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_3
_OUTLINED_FUNCTION_3:                   ; @OUTLINED_FUNCTION_3 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_4
_OUTLINED_FUNCTION_4:                   ; @OUTLINED_FUNCTION_4 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.31@PAGE
	add	x0, x0, l_.str.31@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_5
_OUTLINED_FUNCTION_5:                   ; @OUTLINED_FUNCTION_5 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.29@PAGE
	add	x0, x0, l_.str.29@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_6
_OUTLINED_FUNCTION_6:                   ; @OUTLINED_FUNCTION_6 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.30@PAGE
	add	x0, x0, l_.str.30@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_7
_OUTLINED_FUNCTION_7:                   ; @OUTLINED_FUNCTION_7 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.25@PAGE
	add	x0, x0, l_.str.25@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_8
_OUTLINED_FUNCTION_8:                   ; @OUTLINED_FUNCTION_8 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.38@PAGE
	add	x0, x0, l_.str.38@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_9
_OUTLINED_FUNCTION_9:                   ; @OUTLINED_FUNCTION_9 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.37@PAGE
	add	x0, x0, l_.str.37@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_10
_OUTLINED_FUNCTION_10:                  ; @OUTLINED_FUNCTION_10 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.39@PAGE
	add	x0, x0, l_.str.39@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_11
_OUTLINED_FUNCTION_11:                  ; @OUTLINED_FUNCTION_11 Thunk
; %bb.0:
	ldr	w0, [x0]
	b	_strerror
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_12
_OUTLINED_FUNCTION_12:                  ; @OUTLINED_FUNCTION_12 Thunk
; %bb.0:
	mov	x29, sp
	b	___error
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_13
_OUTLINED_FUNCTION_13:                  ; @OUTLINED_FUNCTION_13 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.16@PAGE
	add	x0, x0, l_.str.16@PAGEOFF
	b	_fail
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_14
_OUTLINED_FUNCTION_14:                  ; @OUTLINED_FUNCTION_14 Thunk
; %bb.0:
	mov	x29, sp
	adrp	x0, l_.str.13@PAGE
	add	x0, x0, l_.str.13@PAGEOFF
	b	_fail
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"data"

l_.str.1:                               ; @.str.1
	.asciz	"products.jsonl"

l_.str.2:                               ; @.str.2
	.asciz	"receipts.jsonl"

l_.str.3:                               ; @.str.3
	.asciz	"cannot set output buffer"

l_.str.4:                               ; @.str.4
	.asciz	"%s/%s"

l_.str.5:                               ; @.str.5
	.asciz	"allocation size overflow"

l_.str.6:                               ; @.str.6
	.asciz	"out of memory"

l_.str.7:                               ; @.str.7
	.asciz	"%s:%zu: %s\n"

l_.str.8:                               ; @.str.8
	.asciz	"%s: %s\n"

l_.str.9:                               ; @.str.9
	.asciz	"%s\n"

l_.str.10:                              ; @.str.10
	.asciz	"id"

l_.str.11:                              ; @.str.11
	.asciz	"name"

l_.str.12:                              ; @.str.12
	.asciz	"missing product field"

l_.str.13:                              ; @.str.13
	.asciz	"catalog too large"

l_.str.14:                              ; @.str.14
	.asciz	"duplicate catalog product ID"

l_.str.15:                              ; @.str.15
	.asciz	"rb"

l_.str.16:                              ; @.str.16
	.asciz	"cannot set input buffer"

l_.str.17:                              ; @.str.17
	.asciz	"unexpected JSON token"

l_.str.18:                              ; @.str.18
	.asciz	"control byte in JSON string"

l_.str.19:                              ; @.str.19
	.asciz	"truncated escape"

l_.str.20:                              ; @.str.20
	.asciz	"missing low surrogate"

l_.str.21:                              ; @.str.21
	.asciz	"invalid low surrogate"

l_.str.22:                              ; @.str.22
	.asciz	"unexpected low surrogate"

l_.str.23:                              ; @.str.23
	.asciz	"invalid JSON escape"

l_.str.24:                              ; @.str.24
	.asciz	"unterminated JSON string"

l_.str.25:                              ; @.str.25
	.asciz	"invalid UTF-8"

l_.str.26:                              ; @.str.26
	.asciz	"truncated Unicode escape"

l_.str.27:                              ; @.str.27
	.asciz	"invalid Unicode escape"

l_.str.28:                              ; @.str.28
	.asciz	"duplicate JSON field"

l_.str.29:                              ; @.str.29
	.asciz	"expected unsigned integer"

l_.str.30:                              ; @.str.30
	.asciz	"integer out of range"

l_.str.31:                              ; @.str.31
	.asciz	"leading zero in number"

l_.str.32:                              ; @.str.32
	.asciz	"missing JSON value"

l_.str.33:                              ; @.str.33
	.asciz	"true"

l_.str.34:                              ; @.str.34
	.asciz	"false"

l_.str.35:                              ; @.str.35
	.asciz	"null"

l_.str.36:                              ; @.str.36
	.asciz	"JSON nesting limit exceeded"

l_.str.37:                              ; @.str.37
	.asciz	"invalid JSON literal"

l_.str.38:                              ; @.str.38
	.asciz	"expected digit"

l_.str.39:                              ; @.str.39
	.asciz	"trailing data after JSON object"

l_.str.40:                              ; @.str.40
	.asciz	"unknown product_id %llu"

l_.str.41:                              ; @.str.41
	.asciz	"currency"

l_.str.42:                              ; @.str.42
	.asciz	"items"

l_.str.43:                              ; @.str.43
	.asciz	"missing receipt field"

l_.str.44:                              ; @.str.44
	.asciz	"basket too large"

l_.str.45:                              ; @.str.45
	.asciz	"product_id"

l_.str.46:                              ; @.str.46
	.asciz	"quantity"

l_.str.47:                              ; @.str.47
	.asciz	"line_total_cents"

l_.str.48:                              ; @.str.48
	.asciz	"missing item field"

l_.str.49:                              ; @.str.49
	.asciz	"summary total overflow"

l_.str.50:                              ; @.str.50
	.asciz	"summary too large"

l_.str.51:                              ; @.str.51
	.asciz	"\nProduct totals:\n"

l_.str.52:                              ; @.str.52
	.asciz	"  "

l_.str.53:                              ; @.str.53
	.asciz	" | %llu units | %llu "

l_.str.54:                              ; @.str.54
	.asciz	" cents\n"

l_.str.55:                              ; @.str.55
	.asciz	"cannot write summary"

.zerofill __DATA,__bss,__MergedGlobals,24,3 ; @_MergedGlobals
.subsections_via_symbols
