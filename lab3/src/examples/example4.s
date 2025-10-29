/* $begin test */

.section .text
.globl main

main:
	MOVL $127, %eax
	PUSHQ %rax
	PUSHQ %rax
	POPQ %rbx
	POPQ %rcx
	
	movq $60, %rax       # _exit is system call 60
    movq $0, %rdi        # Arg1: exit status is 0
    syscall
/* $end test */
