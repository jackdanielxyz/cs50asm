	.file	"agree.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"Do you agree? [y/N]\n"
.LC1:
	.string	"Agreed!"
.LC2:
	.string	"Not agreed."
.LC3:
	.string	"Try again :)"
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
	mov	rdi, rax
	mov	eax, 0
	call	"get_char"@PLT
	mov	BYTE PTR -1[rbp], al
	cmp	BYTE PTR -1[rbp], 121
	je	.L2
	cmp	BYTE PTR -1[rbp], 89
	jne	.L3
.L2:
	lea	rax, .LC1[rip]
	mov	rdi, rax
	call	"puts"@PLT
	jmp	.L4
.L3:
	cmp	BYTE PTR -1[rbp], 110
	je	.L5
	cmp	BYTE PTR -1[rbp], 78
	jne	.L6
.L5:
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	"puts"@PLT
	jmp	.L4
.L6:
	lea	rax, .LC3[rip]
	mov	rdi, rax
	call	"puts"@PLT
.L4:
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
