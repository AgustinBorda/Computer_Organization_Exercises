/* $begin test */

.section .text
.globl main

main:
	MOVQ $255, %rbx
	MOVQ $26, %rcx
	MOVQ $100, %rdx
	
	CMPQ %rcx, %rbx
	JG L1
	CMPQ %rdx, %rcx
	jnl L2
	MOVQ %rdx, %rax
	JMP RET
L1:
	CMPQ %rdx, %rbx
	JG L3
	MOVQ %rdx, %rax
	JMP RET
L2:
	MOVQ %rcx, %rax
	JMP RET
L3:
	MOVQ %rbx, %rax
	
RET:
	movq $60, %rax       # _exit is system call 60
    movq $0, %rdi        # Arg1: exit status is 0
    syscall
/* $end test */
