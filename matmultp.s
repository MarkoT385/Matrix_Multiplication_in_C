	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 12, 0	sdk_version 13, 1
	.globl	_main                           ## -- Begin function main
	.p2align	4, 0x90
_main:                                  ## @main
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$208, %rsp
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movl	$0, -12(%rbp)
	movl	$0, -32(%rbp)
LBB0_1:                                 ## =>This Inner Loop Header: Depth=1
	cmpl	$1, -32(%rbp)
	je	LBB0_14
## %bb.2:                               ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str(%rip), %rdi
	movb	$0, %al
	callq	_printf
	callq	_getInt
	movl	%eax, -16(%rbp)
	cmpl	$1, -16(%rbp)
	jge	LBB0_4
## %bb.3:                               ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB0_4:                                 ##   in Loop: Header=BB0_1 Depth=1
	callq	_getInt
	movl	%eax, -16(%rbp)
	leaq	L_.str.2(%rip), %rdi
	movb	$0, %al
	callq	_printf
	callq	_getInt
	movl	%eax, -20(%rbp)
	cmpl	$1, -20(%rbp)
	jge	LBB0_6
## %bb.5:                               ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB0_6:                                 ##   in Loop: Header=BB0_1 Depth=1
	callq	_getInt
	movl	%eax, -20(%rbp)
	leaq	L_.str.3(%rip), %rdi
	movb	$0, %al
	callq	_printf
	callq	_getInt
	movl	%eax, -24(%rbp)
	cmpl	$1, -24(%rbp)
	jge	LBB0_8
## %bb.7:                               ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB0_8:                                 ##   in Loop: Header=BB0_1 Depth=1
	callq	_getInt
	movl	%eax, -24(%rbp)
	leaq	L_.str.4(%rip), %rdi
	movb	$0, %al
	callq	_printf
	callq	_getInt
	movl	%eax, -28(%rbp)
	cmpl	$1, -28(%rbp)
	jge	LBB0_10
## %bb.9:                               ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB0_10:                                ##   in Loop: Header=BB0_1 Depth=1
	callq	_getInt
	movl	%eax, -28(%rbp)
	movl	-20(%rbp), %eax
	cmpl	-24(%rbp), %eax
	je	LBB0_12
## %bb.11:                              ##   in Loop: Header=BB0_1 Depth=1
	leaq	L_.str.5(%rip), %rdi
	movb	$0, %al
	callq	_printf
	jmp	LBB0_13
LBB0_12:                                ##   in Loop: Header=BB0_1 Depth=1
	movl	$1, -32(%rbp)
LBB0_13:                                ##   in Loop: Header=BB0_1 Depth=1
	jmp	LBB0_1
LBB0_14:
	movl	-16(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -200(%rbp)                ## 8-byte Spill
	movl	-20(%rbp), %ecx
                                        ## kill: def $rcx killed $ecx
	movq	%rcx, -192(%rbp)                ## 8-byte Spill
	movq	%rsp, %rdx
	movq	%rdx, -40(%rbp)
	imulq	%rcx, %rax
	shlq	$2, %rax
	callq	____chkstk_darwin
	movq	-200(%rbp), %rcx                ## 8-byte Reload
	addq	$15, %rax
	andq	$-16, %rax
	subq	%rax, %rsp
	movq	-192(%rbp), %rax                ## 8-byte Reload
	movq	%rsp, %rdx
	movq	%rdx, -168(%rbp)                ## 8-byte Spill
	movq	%rdx, -120(%rbp)                ## 8-byte Spill
	movq	%rcx, -48(%rbp)
	movq	%rax, -56(%rbp)
	movl	-24(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -184(%rbp)                ## 8-byte Spill
	movl	-28(%rbp), %ecx
                                        ## kill: def $rcx killed $ecx
	movq	%rcx, -176(%rbp)                ## 8-byte Spill
	imulq	%rcx, %rax
	shlq	$2, %rax
	callq	____chkstk_darwin
	movq	-184(%rbp), %rcx                ## 8-byte Reload
	movq	-168(%rbp), %rdx                ## 8-byte Reload
	addq	$15, %rax
	andq	$-16, %rax
	subq	%rax, %rsp
	movq	-176(%rbp), %rax                ## 8-byte Reload
	movq	%rsp, %rsi
	movq	%rsi, -160(%rbp)                ## 8-byte Spill
	movq	%rsi, -112(%rbp)                ## 8-byte Spill
	movq	%rcx, -64(%rbp)
	movq	%rax, -72(%rbp)
	movl	-16(%rbp), %edi
	movl	-20(%rbp), %esi
	callq	_inputNumbers
	leaq	L_.str.6(%rip), %rdi
	xorl	%eax, %eax
                                        ## kill: def $al killed $al killed $eax
	movb	%al, -137(%rbp)                 ## 1-byte Spill
	callq	_printf
	movq	-168(%rbp), %rdx                ## 8-byte Reload
	movl	-16(%rbp), %edi
	movl	-20(%rbp), %esi
	callq	_printMatrix
	movb	-137(%rbp), %al                 ## 1-byte Reload
	leaq	L_.str.7(%rip), %rdi
	movq	%rdi, -152(%rbp)                ## 8-byte Spill
	callq	_printf
	movq	-160(%rbp), %rdx                ## 8-byte Reload
	movl	-24(%rbp), %edi
	movl	-28(%rbp), %esi
	callq	_inputNumbers
	movb	-137(%rbp), %al                 ## 1-byte Reload
	leaq	L_.str.8(%rip), %rdi
	callq	_printf
	movq	-160(%rbp), %rdx                ## 8-byte Reload
	movl	-24(%rbp), %edi
	movl	-28(%rbp), %esi
	callq	_printMatrix
	movq	-152(%rbp), %rdi                ## 8-byte Reload
	movb	-137(%rbp), %al                 ## 1-byte Reload
	callq	_printf
	movl	-16(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -136(%rbp)                ## 8-byte Spill
	movl	-28(%rbp), %ecx
                                        ## kill: def $rcx killed $ecx
	movq	%rcx, -128(%rbp)                ## 8-byte Spill
	imulq	%rcx, %rax
	shlq	$2, %rax
	callq	____chkstk_darwin
	movq	-136(%rbp), %rdx                ## 8-byte Reload
	movq	-128(%rbp), %rcx                ## 8-byte Reload
	movq	-120(%rbp), %r8                 ## 8-byte Reload
	movq	-112(%rbp), %r9                 ## 8-byte Reload
	addq	$15, %rax
	andq	$-16, %rax
	subq	%rax, %rsp
	movq	%rsp, %rax
	movq	%rax, -104(%rbp)                ## 8-byte Spill
	movq	%rdx, -80(%rbp)
	movq	%rcx, -88(%rbp)
	movl	-16(%rbp), %edi
	movl	-24(%rbp), %esi
	movl	-20(%rbp), %edx
	movl	-28(%rbp), %ecx
	subq	$16, %rsp
	movq	%rax, (%rsp)
	callq	_multiplyMatrices
	addq	$16, %rsp
	leaq	L_.str.9(%rip), %rdi
	movb	$0, %al
	callq	_printf
	movq	-104(%rbp), %rdx                ## 8-byte Reload
	movl	-16(%rbp), %edi
	movl	-28(%rbp), %esi
	callq	_printMatrix
	movl	$0, -12(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rsp
	movl	-12(%rbp), %eax
	movl	%eax, -92(%rbp)                 ## 4-byte Spill
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	-8(%rbp), %rcx
	cmpq	%rcx, %rax
	jne	LBB0_16
## %bb.15:
	movl	-92(%rbp), %eax                 ## 4-byte Reload
	movq	%rbp, %rsp
	popq	%rbp
	retq
LBB0_16:
	callq	___stack_chk_fail
	ud2
	.cfi_endproc
                                        ## -- End function
	.globl	_getInt                         ## -- Begin function getInt
	.p2align	4, 0x90
_getInt:                                ## @getInt
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$128, %rsp
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movb	$1, -117(%rbp)
LBB1_1:                                 ## =>This Inner Loop Header: Depth=1
	leaq	-112(%rbp), %rdi
	movq	___stdinp@GOTPCREL(%rip), %rax
	movq	(%rax), %rdx
	movl	$100, %esi
	callq	_fgets
	leaq	-112(%rbp), %rdi
	leaq	-116(%rbp), %rsi
	callq	_parseInt
	andb	$1, %al
	movb	%al, -117(%rbp)
	testb	$1, -117(%rbp)
	jne	LBB1_3
## %bb.2:                               ##   in Loop: Header=BB1_1 Depth=1
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB1_3:                                 ##   in Loop: Header=BB1_1 Depth=1
	jmp	LBB1_4
LBB1_4:                                 ##   in Loop: Header=BB1_1 Depth=1
	movb	-117(%rbp), %al
	xorb	$-1, %al
	testb	$1, %al
	jne	LBB1_1
## %bb.5:
	movl	-116(%rbp), %eax
	movl	%eax, -124(%rbp)                ## 4-byte Spill
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	-8(%rbp), %rcx
	cmpq	%rcx, %rax
	jne	LBB1_7
## %bb.6:
	movl	-124(%rbp), %eax                ## 4-byte Reload
	addq	$128, %rsp
	popq	%rbp
	retq
LBB1_7:
	callq	___stack_chk_fail
	ud2
	.cfi_endproc
                                        ## -- End function
	.globl	_inputNumbers                   ## -- Begin function inputNumbers
	.p2align	4, 0x90
_inputNumbers:                          ## @inputNumbers
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movq	%rdx, -16(%rbp)
	movl	-8(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -32(%rbp)                 ## 8-byte Spill
	movl	$0, -20(%rbp)
LBB2_1:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_3 Depth 2
	movl	-20(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jge	LBB2_8
## %bb.2:                               ##   in Loop: Header=BB2_1 Depth=1
	movl	$0, -24(%rbp)
LBB2_3:                                 ##   Parent Loop BB2_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	movl	-24(%rbp), %eax
	cmpl	-8(%rbp), %eax
	jge	LBB2_6
## %bb.4:                               ##   in Loop: Header=BB2_3 Depth=2
	movl	-20(%rbp), %esi
	movl	-24(%rbp), %edx
	leaq	L_.str.10(%rip), %rdi
	movb	$0, %al
	callq	_printf
	callq	_getInt
	movq	-32(%rbp), %rsi                 ## 8-byte Reload
	movl	%eax, %edx
	movq	-16(%rbp), %rax
	movslq	-20(%rbp), %rcx
	imulq	%rsi, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movslq	-24(%rbp), %rcx
	movl	%edx, (%rax,%rcx,4)
## %bb.5:                               ##   in Loop: Header=BB2_3 Depth=2
	movl	-24(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -24(%rbp)
	jmp	LBB2_3
LBB2_6:                                 ##   in Loop: Header=BB2_1 Depth=1
	jmp	LBB2_7
LBB2_7:                                 ##   in Loop: Header=BB2_1 Depth=1
	movl	-20(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -20(%rbp)
	jmp	LBB2_1
LBB2_8:
	addq	$32, %rsp
	popq	%rbp
	retq
	.cfi_endproc
                                        ## -- End function
	.globl	_printMatrix                    ## -- Begin function printMatrix
	.p2align	4, 0x90
_printMatrix:                           ## @printMatrix
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movq	%rdx, -16(%rbp)
	movl	-8(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -32(%rbp)                 ## 8-byte Spill
	movl	$0, -20(%rbp)
LBB3_1:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_3 Depth 2
	movl	-20(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jge	LBB3_12
## %bb.2:                               ##   in Loop: Header=BB3_1 Depth=1
	movl	$0, -24(%rbp)
LBB3_3:                                 ##   Parent Loop BB3_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	movl	-24(%rbp), %eax
	cmpl	-8(%rbp), %eax
	jge	LBB3_10
## %bb.4:                               ##   in Loop: Header=BB3_3 Depth=2
	cmpl	$0, -24(%rbp)
	jne	LBB3_6
## %bb.5:                               ##   in Loop: Header=BB3_3 Depth=2
	leaq	L_.str.11(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB3_6:                                 ##   in Loop: Header=BB3_3 Depth=2
	movq	-32(%rbp), %rdx                 ## 8-byte Reload
	movq	-16(%rbp), %rax
	movslq	-20(%rbp), %rcx
	imulq	%rdx, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movslq	-24(%rbp), %rcx
	movl	(%rax,%rcx,4), %esi
	leaq	L_.str.12(%rip), %rdi
	movb	$0, %al
	callq	_printf
	movl	-24(%rbp), %eax
	movl	-8(%rbp), %ecx
	subl	$1, %ecx
	cmpl	%ecx, %eax
	jne	LBB3_8
## %bb.7:                               ##   in Loop: Header=BB3_3 Depth=2
	leaq	L_.str.13(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB3_8:                                 ##   in Loop: Header=BB3_3 Depth=2
	jmp	LBB3_9
LBB3_9:                                 ##   in Loop: Header=BB3_3 Depth=2
	movl	-24(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -24(%rbp)
	jmp	LBB3_3
LBB3_10:                                ##   in Loop: Header=BB3_1 Depth=1
	leaq	L_.str.7(%rip), %rdi
	movb	$0, %al
	callq	_printf
## %bb.11:                              ##   in Loop: Header=BB3_1 Depth=1
	movl	-20(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -20(%rbp)
	jmp	LBB3_1
LBB3_12:
	addq	$32, %rsp
	popq	%rbp
	retq
	.cfi_endproc
                                        ## -- End function
	.globl	_multiplyMatrices               ## -- Begin function multiplyMatrices
	.p2align	4, 0x90
_multiplyMatrices:                      ## @multiplyMatrices
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movq	16(%rbp), %rax
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	%edx, -12(%rbp)
	movl	%ecx, -16(%rbp)
	movq	%r8, -24(%rbp)
	movq	%r9, -32(%rbp)
	movl	-12(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -72(%rbp)                 ## 8-byte Spill
	movl	-16(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -64(%rbp)                 ## 8-byte Spill
	movl	-16(%rbp), %eax
                                        ## kill: def $rax killed $eax
	movq	%rax, -56(%rbp)                 ## 8-byte Spill
	movl	$0, -36(%rbp)
LBB4_1:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB4_3 Depth 2
                                        ##       Child Loop BB4_5 Depth 3
	movl	-36(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jge	LBB4_12
## %bb.2:                               ##   in Loop: Header=BB4_1 Depth=1
	movl	$0, -40(%rbp)
LBB4_3:                                 ##   Parent Loop BB4_1 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB4_5 Depth 3
	movl	-40(%rbp), %eax
	cmpl	-16(%rbp), %eax
	jge	LBB4_10
## %bb.4:                               ##   in Loop: Header=BB4_3 Depth=2
	movl	$0, -44(%rbp)
	movl	$0, -48(%rbp)
LBB4_5:                                 ##   Parent Loop BB4_1 Depth=1
                                        ##     Parent Loop BB4_3 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
	movl	-48(%rbp), %eax
	cmpl	-12(%rbp), %eax
	jge	LBB4_8
## %bb.6:                               ##   in Loop: Header=BB4_5 Depth=3
	movq	-64(%rbp), %rdi                 ## 8-byte Reload
	movq	-72(%rbp), %rsi                 ## 8-byte Reload
	movl	-44(%rbp), %eax
	movq	-24(%rbp), %rcx
	movslq	-36(%rbp), %rdx
	imulq	%rsi, %rdx
	shlq	$2, %rdx
	addq	%rdx, %rcx
	movslq	-48(%rbp), %rdx
	movl	(%rcx,%rdx,4), %ecx
	movq	-32(%rbp), %rdx
	movslq	-48(%rbp), %rsi
	imulq	%rdi, %rsi
	shlq	$2, %rsi
	addq	%rsi, %rdx
	movslq	-40(%rbp), %rsi
	imull	(%rdx,%rsi,4), %ecx
	addl	%ecx, %eax
	movl	%eax, -44(%rbp)
## %bb.7:                               ##   in Loop: Header=BB4_5 Depth=3
	movl	-48(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -48(%rbp)
	jmp	LBB4_5
LBB4_8:                                 ##   in Loop: Header=BB4_3 Depth=2
	movq	-56(%rbp), %rsi                 ## 8-byte Reload
	movl	-44(%rbp), %edx
	movq	16(%rbp), %rax
	movslq	-36(%rbp), %rcx
	imulq	%rsi, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movslq	-40(%rbp), %rcx
	movl	%edx, (%rax,%rcx,4)
## %bb.9:                               ##   in Loop: Header=BB4_3 Depth=2
	movl	-40(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -40(%rbp)
	jmp	LBB4_3
LBB4_10:                                ##   in Loop: Header=BB4_1 Depth=1
	jmp	LBB4_11
LBB4_11:                                ##   in Loop: Header=BB4_1 Depth=1
	movl	-36(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -36(%rbp)
	jmp	LBB4_1
LBB4_12:
	popq	%rbp
	retq
	.cfi_endproc
                                        ## -- End function
	.globl	_parseInt                       ## -- Begin function parseInt
	.p2align	4, 0x90
_parseInt:                              ## @parseInt
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$160, %rsp
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movq	%rdi, -128(%rbp)
	movq	%rsi, -136(%rbp)
	movl	$0, -140(%rbp)
LBB5_1:                                 ## =>This Inner Loop Header: Depth=1
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	_isspace
	cmpl	$0, %eax
	je	LBB5_3
## %bb.2:                               ##   in Loop: Header=BB5_1 Depth=1
	movl	-140(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -140(%rbp)
	jmp	LBB5_1
LBB5_3:
	movq	-128(%rbp), %rdi
	callq	_strlen
                                        ## kill: def $eax killed $eax killed $rax
	movl	%eax, -144(%rbp)
	movl	-144(%rbp), %eax
	cmpl	-140(%rbp), %eax
	jne	LBB5_5
## %bb.4:
	movb	$0, -113(%rbp)
	jmp	LBB5_22
LBB5_5:
	movl	$0, -148(%rbp)
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$45, %eax
	jne	LBB5_9
## %bb.6:
	movslq	-148(%rbp), %rax
	movb	$45, -112(%rbp,%rax)
	movl	-148(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -148(%rbp)
	movl	-140(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -140(%rbp)
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	_isdigit
	cmpl	$0, %eax
	jne	LBB5_8
## %bb.7:
	movb	$0, -113(%rbp)
	jmp	LBB5_22
LBB5_8:
	jmp	LBB5_9
LBB5_9:
	jmp	LBB5_10
LBB5_10:                                ## =>This Inner Loop Header: Depth=1
	movl	-144(%rbp), %ecx
	xorl	%eax, %eax
                                        ## kill: def $al killed $al killed $eax
	cmpl	-140(%rbp), %ecx
	movb	%al, -149(%rbp)                 ## 1-byte Spill
	jle	LBB5_12
## %bb.11:                              ##   in Loop: Header=BB5_10 Depth=1
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	_isspace
	cmpl	$0, %eax
	setne	%al
	xorb	$-1, %al
	movb	%al, -149(%rbp)                 ## 1-byte Spill
LBB5_12:                                ##   in Loop: Header=BB5_10 Depth=1
	movb	-149(%rbp), %al                 ## 1-byte Reload
	testb	$1, %al
	jne	LBB5_13
	jmp	LBB5_16
LBB5_13:                                ##   in Loop: Header=BB5_10 Depth=1
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	_isdigit
	cmpl	$0, %eax
	jne	LBB5_15
## %bb.14:
	movb	$0, -113(%rbp)
	jmp	LBB5_22
LBB5_15:                                ##   in Loop: Header=BB5_10 Depth=1
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movb	(%rax,%rcx), %cl
	movslq	-148(%rbp), %rax
	movb	%cl, -112(%rbp,%rax)
	movl	-148(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -148(%rbp)
	movl	-140(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -140(%rbp)
	jmp	LBB5_10
LBB5_16:
	movslq	-148(%rbp), %rax
	movb	$0, -112(%rbp,%rax)
LBB5_17:                                ## =>This Inner Loop Header: Depth=1
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	_isspace
	cmpl	$0, %eax
	je	LBB5_19
## %bb.18:                              ##   in Loop: Header=BB5_17 Depth=1
	movl	-140(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -140(%rbp)
	jmp	LBB5_17
LBB5_19:
	movq	-128(%rbp), %rax
	movslq	-140(%rbp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$0, %eax
	je	LBB5_21
## %bb.20:
	movb	$0, -113(%rbp)
	jmp	LBB5_22
LBB5_21:
	leaq	-112(%rbp), %rdi
	callq	_atoi
	movl	%eax, %ecx
	movq	-136(%rbp), %rax
	movl	%ecx, (%rax)
	movb	$1, -113(%rbp)
LBB5_22:
	movb	-113(%rbp), %al
	movb	%al, -150(%rbp)                 ## 1-byte Spill
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	-8(%rbp), %rcx
	cmpq	%rcx, %rax
	jne	LBB5_24
## %bb.23:
	movb	-150(%rbp), %al                 ## 1-byte Reload
	andb	$1, %al
	movzbl	%al, %eax
	addq	$160, %rsp
	popq	%rbp
	retq
LBB5_24:
	callq	___stack_chk_fail
	ud2
	.cfi_endproc
                                        ## -- End function
	.section	__TEXT,__cstring,cstring_literals
L_.str:                                 ## @.str
	.asciz	"Enter the number of rows for the first matrix: "

L_.str.1:                               ## @.str.1
	.asciz	"Must be a positive integer.\n"

L_.str.2:                               ## @.str.2
	.asciz	"Enter the number of columns for the first matrix: "

L_.str.3:                               ## @.str.3
	.asciz	"Enter the number of rows for the second matrix: "

L_.str.4:                               ## @.str.4
	.asciz	"Enter the number of columns for the second matrix: "

L_.str.5:                               ## @.str.5
	.asciz	"These two matrices cannot be multiplied, pick again. \n\n"

L_.str.6:                               ## @.str.6
	.asciz	"Matrix1: \n"

L_.str.7:                               ## @.str.7
	.asciz	"\n"

L_.str.8:                               ## @.str.8
	.asciz	"Matrix2: \n"

L_.str.9:                               ## @.str.9
	.asciz	"Result: \n"

L_.str.10:                              ## @.str.10
	.asciz	"Enter a value for [%d][%d]: "

L_.str.11:                              ## @.str.11
	.asciz	"|  "

L_.str.12:                              ## @.str.12
	.asciz	"%d "

L_.str.13:                              ## @.str.13
	.asciz	" |"

.subsections_via_symbols
