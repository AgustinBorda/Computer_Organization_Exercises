/* $begin test */

.section .text
.globl main

main:
	MOVL $0x89ABCDEF, %eax
	CLTQ
	MOVZBW %bl, %ax
	MOVQ $0x89AB, %rbx
	MOVSWL %bx, %eax
	MOVZBQ %al, %rax
	
	movq $60, %rax       # _exit is system call 60
    movq $0, %rdi        # Arg1: exit status is 0
    syscall
/* $end test */
