	.file	"ex1.c"
	.text
	.globl	add3
	.type	add3, @function
add3:
	addq	%rsi, %rdi
	leaq	(%rdi,%rdx), %rax
	ret
	.size	add3, .-add3
	.globl	scale
	.type	scale, @function
scale:
	leaq	(%rdi,%rdi,4), %rax
	leaq	(%rsi,%rsi,2), %rdx
	leaq	7(%rax,%rdx,4), %rax
	ret
	.size	scale, .-scale
	.globl	get
	.type	get, @function
get:
	movq	(%rdi,%rsi,8), %rax
	ret
	.size	get, .-get
	.globl	put
	.type	put, @function
put:
	movl	%edx, (%rdi,%rsi,4)
	ret
	.size	put, .-put
	.globl	absdiff
	.type	absdiff, @function
absdiff:
	cmpq	%rsi, %rdi
	jge	.L6
	movq	%rsi, %rax
	subq	%rdi, %rax
	ret
.L6:
	movq	%rdi, %rax
	subq	%rsi, %rax
	ret
	.size	absdiff, .-absdiff
	.globl	sum_to
	.type	sum_to, @function
sum_to:
	movl	$1, %eax
	movl	$0, %edx
	jmp	.L9
	.p2align 4
.L10:
	addq	%rax, %rdx
	addq	$1, %rax
.L9:
	cmpq	%rdi, %rax
	jle	.L10
	movq	%rdx, %rax
	ret
	.size	sum_to, .-sum_to
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
