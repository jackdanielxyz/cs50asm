	.file	"helloyou.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"What's your name? "
.LC1:
	.string	"hello, %s!\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB0:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	lea	rax, .LC0[rip]
	mov	rsi, rax
	mov	edi, 0
	mov	eax, 0
	call	"get_string"@PLT
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, .LC1[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
