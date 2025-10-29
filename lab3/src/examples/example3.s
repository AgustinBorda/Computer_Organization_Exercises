/* $begin test */

.section .text
.globl main

main:
	MOVABSQ $0xFF00FF00FF00FF00, %rax
	MOVB $1, %bl
	MOVW %ax, (%rcx, %rbx, 8)
	MOVQ %rax, -8(%rdx)
	MOVL %eax, 7(%rdx, %rbx)
	
	movq $60, %rax       # _exit is system call 60
    movq $0, %rdi        # Arg1: exit status is 0
    syscall
/* $end test */
