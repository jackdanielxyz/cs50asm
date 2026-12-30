	.file	"compare.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"What's your x? "
.LC1:
	.string	"What's your y? "
.LC2:
	.string	"x is less than y"
.LC3:
	.string	"x is greater that y"
.LC4:
	.string	"x is equal to y"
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
	call	"get_int"@PLT
	mov	DWORD PTR -8[rbp], eax
	lea	rax, .LC1[rip]
	mov	rdi, rax
	mov	eax, 0
	call	"get_int"@PLT
	mov	DWORD PTR -4[rbp], eax
	mov	eax, DWORD PTR -8[rbp]
	cmp	eax, DWORD PTR -4[rbp]
	jge	.L2
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	"puts"@PLT
	jmp	.L3
.L2:
	mov	eax, DWORD PTR -8[rbp]
	cmp	eax, DWORD PTR -4[rbp]
	jle	.L4
	lea	rax, .LC3[rip]
	mov	rdi, rax
	call	"puts"@PLT
	jmp	.L3
.L4:
	lea	rax, .LC4[rip]
	mov	rdi, rax
	call	"puts"@PLT
.L3:
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
