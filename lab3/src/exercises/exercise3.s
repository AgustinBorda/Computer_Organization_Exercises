/* $begin test */

.section .text
.globl main

main:
	MOVQ $254, %rax
	MOVW $0x7FFF, %bx
	MOVZWL %bx, %ebx
	MOVB $0xFF, %cl
	MOVZBQ %cl, %rcx
	
	INC %rax
	ADDQ $1, %rbx
	SUBQ %rax, %rcx
	SALQ $48, %rbx
	ADDQ %rbx, %rbx
	SUBQ %rax, %rbx
	
	movq $60, %rax       # _exit is system call 60
    movq $0, %rdi        # Arg1: exit status is 0
    syscall
/* $end test */
