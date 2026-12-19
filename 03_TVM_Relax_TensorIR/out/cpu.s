	.file	"TVMMod"
	.text
	.globl	__tvm_ffi_fused_matmul_add_relu
	.p2align	4
	.type	__tvm_ffi_fused_matmul_add_relu,@function
__tvm_ffi_fused_matmul_add_relu:
.Lfunc_begin0:
	.file	1 "." "IRModule.CodeGenLLVM"
	.loc	1 0 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	cmpl	$4, %edx
	jne	.LBB0_74
.Ltmp0:
	testq	%rsi, %rsi
	je	.LBB0_75
.Ltmp1:
	movl	(%rsi), %ecx
.Ltmp2:
	cmpl	$63, %ecx
	jg	.LBB0_5
.Ltmp3:
	cmpl	$7, %ecx
	ja	.LBB0_69
.Ltmp4:
	movl	$145, %eax
	btl	%ecx, %eax
	jae	.LBB0_69
.Ltmp5:
.LBB0_5:
	movq	8(%rsi), %rax
	xorl	%r8d, %r8d
	cmpl	$70, %ecx
	movl	$24, %ecx
.Ltmp6:
	cmoveq	%rcx, %r8
	movl	16(%rsi), %edx
.Ltmp7:
	cmpl	$63, %edx
	jg	.LBB0_8
.Ltmp8:
	cmpl	$7, %edx
	ja	.LBB0_70
.Ltmp9:
	movl	$145, %edi
	btl	%edx, %edi
	jae	.LBB0_70
.Ltmp10:
.LBB0_8:
	movq	24(%rsi), %r9
	xorl	%r10d, %r10d
	cmpl	$70, %edx
	cmoveq	%rcx, %r10
	movl	32(%rsi), %ecx
.Ltmp11:
	cmpl	$63, %ecx
	jg	.LBB0_11
.Ltmp12:
	cmpl	$7, %ecx
	ja	.LBB0_71
.Ltmp13:
	movl	$145, %edx
.Ltmp14:
	btl	%ecx, %edx
	jae	.LBB0_71
.Ltmp15:
.LBB0_11:
	movq	40(%rsi), %r11
	xorl	%ebx, %ebx
	cmpl	$70, %ecx
	movl	$24, %ecx
.Ltmp16:
	cmoveq	%rcx, %rbx
	movl	48(%rsi), %edx
.Ltmp17:
	cmpl	$63, %edx
	jg	.LBB0_14
.Ltmp18:
	cmpl	$7, %edx
	ja	.LBB0_72
.Ltmp19:
	movl	$145, %edi
	btl	%edx, %edi
	jae	.LBB0_72
.Ltmp20:
.LBB0_14:
	xorl	%r14d, %r14d
	cmpl	$70, %edx
	cmoveq	%rcx, %r14
	testq	%rax, %rax
	je	.LBB0_69
.Ltmp21:
	cmpl	$2, 16(%rax,%r8)
	jne	.LBB0_76
.Ltmp22:
	cmpw	$1, 22(%rax,%r8)
	jne	.LBB0_77
.Ltmp23:
	cmpb	$32, 21(%rax,%r8)
	jne	.LBB0_77
.Ltmp24:
	cmpb	$2, 20(%rax,%r8)
	jne	.LBB0_77
.Ltmp25:
	cmpl	$1, 8(%rax,%r8)
	jne	.LBB0_78
.Ltmp26:
	testq	%r9, %r9
	je	.LBB0_70
.Ltmp27:
	cmpl	$2, 16(%r9,%r10)
	jne	.LBB0_79
.Ltmp28:
	cmpw	$1, 22(%r9,%r10)
	jne	.LBB0_80
.Ltmp29:
	cmpb	$32, 21(%r9,%r10)
	jne	.LBB0_80
.Ltmp30:
	cmpb	$2, 20(%r9,%r10)
	jne	.LBB0_80
.Ltmp31:
	cmpl	$1, 8(%r9,%r10)
	jne	.LBB0_81
.Ltmp32:
	testq	%r11, %r11
	je	.LBB0_71
.Ltmp33:
	cmpl	$1, 16(%r11,%rbx)
	jne	.LBB0_82
.Ltmp34:
	cmpw	$1, 22(%r11,%rbx)
	jne	.LBB0_83
.Ltmp35:
	cmpb	$32, 21(%r11,%rbx)
	jne	.LBB0_83
.Ltmp36:
	cmpb	$2, 20(%r11,%rbx)
	jne	.LBB0_83
.Ltmp37:
	cmpl	$1, 8(%r11,%rbx)
	jne	.LBB0_84
.Ltmp38:
	movq	56(%rsi), %r15
.Ltmp39:
	testq	%r15, %r15
	je	.LBB0_72
.Ltmp40:
	cmpl	$2, 16(%r15,%r14)
	jne	.LBB0_85
.Ltmp41:
	cmpw	$1, 22(%r15,%r14)
	jne	.LBB0_86
.Ltmp42:
	cmpb	$32, 21(%r15,%r14)
	jne	.LBB0_86
.Ltmp43:
	cmpb	$2, 20(%r15,%r14)
	jne	.LBB0_86
.Ltmp44:
	cmpl	$1, 8(%r15,%r14)
	jne	.LBB0_87
.Ltmp45:
	movq	24(%rax,%r8), %rcx
.Ltmp46:
	movq	%rcx, 24(%rsp)
	movq	32(%rax,%r8), %rcx
.Ltmp47:
	movl	12(%rax,%r8), %esi
.Ltmp48:
	movq	(%rax,%r8), %rdi
.Ltmp49:
	movq	24(%r9,%r10), %rdx
.Ltmp50:
	movq	%rdx, 16(%rsp)
	movq	32(%r9,%r10), %rdx
.Ltmp51:
	movq	(%r9,%r10), %r12
.Ltmp52:
	movq	%r12, 48(%rsp)
	movq	24(%r11,%rbx), %r12
.Ltmp53:
	movq	%r12, 8(%rsp)
	movq	32(%r11,%rbx), %r13
.Ltmp54:
	movq	(%r11,%rbx), %rbp
.Ltmp55:
	movq	%rbp, 40(%rsp)
	movq	24(%r15,%r14), %r12
.Ltmp56:
	movq	%r12, (%rsp)
	movq	32(%r15,%r14), %rbp
.Ltmp57:
	movq	(%r15,%r14), %r12
.Ltmp58:
	movq	%r12, 32(%rsp)
.Ltmp59:
	testq	%rcx, %rcx
	je	.LBB0_41
.Ltmp60:
	cmpq	$3, (%rcx)
	jne	.LBB0_89
.Ltmp61:
	cmpq	$1, 8(%rcx)
	jne	.LBB0_89
.Ltmp62:
.LBB0_41:
	testq	%rdi, %rdi
	je	.LBB0_88
.Ltmp63:
	testq	%rdx, %rdx
	je	.LBB0_45
.Ltmp64:
	cmpq	$4, (%rdx)
	jne	.LBB0_91
.Ltmp65:
	cmpq	$1, 8(%rdx)
	jne	.LBB0_91
.Ltmp66:
.LBB0_45:
	cmpl	12(%r9,%r10), %esi
	jne	.LBB0_90
.Ltmp67:
	movq	48(%rsp), %r12
	testq	%r12, %r12
	je	.LBB0_92
.Ltmp68:
	testq	%r13, %r13
	je	.LBB0_49
.Ltmp69:
	cmpq	$1, (%r13)
	jne	.LBB0_93
.Ltmp70:
.LBB0_49:
	cmpl	12(%r11,%rbx), %esi
	jne	.LBB0_94
.Ltmp71:
	movq	40(%rsp), %rdx
.Ltmp72:
	testq	%rdx, %rdx
	je	.LBB0_95
.Ltmp73:
	testq	%rbp, %rbp
	je	.LBB0_54
.Ltmp74:
	cmpq	$4, (%rbp)
	jne	.LBB0_97
.Ltmp75:
	cmpq	$1, 8(%rbp)
	jne	.LBB0_97
.Ltmp76:
.LBB0_54:
	cmpl	12(%r15,%r14), %esi
	jne	.LBB0_96
.Ltmp77:
	movq	32(%rsp), %rcx
.Ltmp78:
	testq	%rcx, %rcx
	movq	24(%rsp), %rsi
.Ltmp79:
	je	.LBB0_100
.Ltmp80:
	cmpq	$2, (%rsi)
	jne	.LBB0_104
.Ltmp81:
	cmpq	$3, 8(%rsi)
	jne	.LBB0_105
.Ltmp82:
	cmpq	$0, 40(%rax,%r8)
	jne	.LBB0_107
.Ltmp83:
	movq	16(%rsp), %rax
	cmpq	$3, (%rax)
	jne	.LBB0_108
.Ltmp84:
	cmpq	$4, 8(%rax)
	jne	.LBB0_109
.Ltmp85:
	cmpq	$0, 40(%r9,%r10)
	jne	.LBB0_110
.Ltmp86:
	movq	8(%rsp), %rax
	cmpq	$4, (%rax)
	jne	.LBB0_113
.Ltmp87:
	cmpq	$0, 40(%r11,%rbx)
	jne	.LBB0_114
.Ltmp88:
	movq	(%rsp), %rax
	cmpq	$2, (%rax)
	jne	.LBB0_116
.Ltmp89:
	cmpq	$4, 8(%rax)
	jne	.LBB0_117
.Ltmp90:
	cmpq	$0, 40(%r15,%r14)
	jne	.LBB0_118
.Ltmp91:
	movq	%r12, %rsi
	callq	fused_matmul_add_relu_compute_
.Ltmp92:
	xorl	%eax, %eax
.Ltmp93:
.LBB0_68:
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Ltmp94:
.LBB0_69:
	.cfi_def_cfa_offset 112
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.9(%rip), %rcx
	jmp	.LBB0_73
.Ltmp95:
.LBB0_70:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.12(%rip), %rcx
	jmp	.LBB0_73
.Ltmp96:
.LBB0_71:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
	leaq	.L.str.13(%rip), %rcx
	jmp	.LBB0_73
.Ltmp97:
.LBB0_72:
	leaq	.L.str.11(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.8(%rip), %rdx
.Ltmp98:
	leaq	.L.str.14(%rip), %rcx
.Ltmp99:
.LBB0_73:
	leaq	.L.str.4(%rip), %r8
	leaq	.L.str.5(%rip), %r9
	jmp	.LBB0_102
.Ltmp100:
.LBB0_74:
	leaq	.L.str.6(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.1(%rip), %rdx
.Ltmp101:
	leaq	.L.str.2(%rip), %rcx
	leaq	.L.str.3(%rip), %r8
	jmp	.LBB0_101
.Ltmp102:
.LBB0_75:
	subq	$16, %rsp
	.cfi_adjust_cfa_offset 16
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rsp)
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.7(%rip), %rdx
.Ltmp103:
	leaq	.L.str.4(%rip), %rcx
	leaq	.L.str.5(%rip), %r8
	leaq	.L.str.6(%rip), %r9
	movl	$4, %esi
.Ltmp104:
	jmp	.LBB0_103
.Ltmp105:
.LBB0_76:
	.cfi_def_cfa_offset 112
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp106:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_121
.Ltmp107:
.LBB0_77:
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp108:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_121
.Ltmp109:
.LBB0_78:
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp110:
	leaq	.L.str.17(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_121
.Ltmp111:
.LBB0_79:
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp112:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB0_112
.Ltmp113:
.LBB0_80:
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp114:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB0_112
.Ltmp115:
.LBB0_81:
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp116:
	leaq	.L.str.23(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB0_112
.Ltmp117:
.LBB0_82:
	leaq	.L.str.12(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp118:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_121
.Ltmp119:
.LBB0_83:
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp120:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_121
.Ltmp121:
.LBB0_84:
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp122:
	leaq	.L.str.24(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_121
.Ltmp123:
.LBB0_85:
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp124:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.18(%rip), %r8
	jmp	.LBB0_120
.Ltmp125:
.LBB0_86:
	leaq	.L.str.20(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp126:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.19(%rip), %r8
	jmp	.LBB0_120
.Ltmp127:
.LBB0_87:
	leaq	.L.str.22(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
	leaq	.L.str.16(%rip), %rdx
.Ltmp128:
	leaq	.L.str.25(%rip), %rcx
	leaq	.L.str.21(%rip), %r8
	jmp	.LBB0_120
.Ltmp129:
.LBB0_88:
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp130:
	leaq	.L.str.17(%rip), %rdx
.Ltmp131:
	leaq	.L.str.28(%rip), %rcx
.Ltmp132:
	leaq	.L.str.9(%rip), %r8
	jmp	.LBB0_101
.Ltmp133:
.LBB0_89:
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.15(%rip), %rdi
.Ltmp134:
	leaq	.L.str.16(%rip), %rdx
.Ltmp135:
	leaq	.L.str.17(%rip), %rcx
.Ltmp136:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_98
.Ltmp137:
.LBB0_90:
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp138:
	leaq	.L.str.16(%rip), %rdx
.Ltmp139:
	leaq	.L.str.30(%rip), %rcx
.Ltmp140:
	jmp	.LBB0_111
.Ltmp141:
.LBB0_91:
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.15(%rip), %rdi
.Ltmp142:
	leaq	.L.str.16(%rip), %rdx
.Ltmp143:
	leaq	.L.str.23(%rip), %rcx
.Ltmp144:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB0_98
.Ltmp145:
.LBB0_92:
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp146:
	leaq	.L.str.23(%rip), %rdx
.Ltmp147:
	leaq	.L.str.28(%rip), %rcx
.Ltmp148:
	leaq	.L.str.12(%rip), %r8
	jmp	.LBB0_101
.Ltmp149:
.LBB0_93:
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.15(%rip), %rdi
.Ltmp150:
	leaq	.L.str.16(%rip), %rdx
.Ltmp151:
	leaq	.L.str.24(%rip), %rcx
.Ltmp152:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_98
.Ltmp153:
.LBB0_94:
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp154:
	leaq	.L.str.16(%rip), %rdx
.Ltmp155:
	leaq	.L.str.34(%rip), %rcx
.Ltmp156:
	jmp	.LBB0_115
.Ltmp157:
.LBB0_95:
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp158:
	leaq	.L.str.24(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
.Ltmp159:
	leaq	.L.str.13(%rip), %r8
	jmp	.LBB0_101
.Ltmp160:
.LBB0_96:
	leaq	.L.str.33(%rip), %rax
	leaq	.L.str.32(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp161:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.35(%rip), %rcx
.Ltmp162:
	jmp	.LBB0_119
.Ltmp163:
.LBB0_97:
	leaq	.L.str.27(%rip), %rax
	leaq	.L.str.15(%rip), %rdi
.Ltmp164:
	leaq	.L.str.16(%rip), %rdx
	leaq	.L.str.25(%rip), %rcx
.Ltmp165:
	leaq	.L.str.26(%rip), %r8
	leaq	.L.str.14(%rip), %r9
.Ltmp166:
.LBB0_98:
	movl	$7, %esi
.Ltmp167:
	pushq	$0
.Ltmp168:
	.cfi_adjust_cfa_offset 8
.LBB0_99:
	pushq	%rax
.Ltmp169:
	.cfi_adjust_cfa_offset 8
	jmp	.LBB0_122
.Ltmp170:
.LBB0_100:
	.cfi_def_cfa_offset 112
	leaq	.L.str.29(%rip), %rax
	leaq	.L.str.5(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp171:
	leaq	.L.str.25(%rip), %rdx
	leaq	.L.str.28(%rip), %rcx
	leaq	.L.str.14(%rip), %r8
.Ltmp172:
.LBB0_101:
	leaq	.L.str.4(%rip), %r9
.Ltmp173:
.LBB0_102:
	movl	$6, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp174:
.LBB0_103:
	callq	__tvm_set_raised_6
	jmp	.LBB0_123
.Ltmp175:
.LBB0_104:
	.cfi_def_cfa_offset 112
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp176:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.37(%rip), %rcx
	jmp	.LBB0_106
.Ltmp177:
.LBB0_105:
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp178:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.38(%rip), %rcx
.Ltmp179:
.LBB0_106:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.9(%rip), %r9
	jmp	.LBB0_121
.Ltmp180:
.LBB0_107:
	leaq	.L.str.9(%rip), %r9
	leaq	.L.str.10(%rip), %rax
	leaq	.L.str.15(%rip), %rdi
.Ltmp181:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.39(%rip), %rcx
	leaq	.L.str.31(%rip), %r8
	movl	$8, %esi
	pushq	%r9
.Ltmp182:
	.cfi_adjust_cfa_offset 8
	jmp	.LBB0_99
.Ltmp183:
.LBB0_108:
	.cfi_def_cfa_offset 112
	leaq	.L.str.14(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp184:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.40(%rip), %rcx
	jmp	.LBB0_111
.Ltmp185:
.LBB0_109:
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp186:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.41(%rip), %rcx
	jmp	.LBB0_111
.Ltmp187:
.LBB0_110:
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp188:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.42(%rip), %rcx
.Ltmp189:
.LBB0_111:
	leaq	.L.str.31(%rip), %r8
.Ltmp190:
.LBB0_112:
	leaq	.L.str.12(%rip), %r9
	jmp	.LBB0_121
.Ltmp191:
.LBB0_113:
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp192:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.43(%rip), %rcx
	jmp	.LBB0_115
.Ltmp193:
.LBB0_114:
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp194:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.44(%rip), %rcx
.Ltmp195:
.LBB0_115:
	leaq	.L.str.31(%rip), %r8
	leaq	.L.str.13(%rip), %r9
	jmp	.LBB0_121
.Ltmp196:
.LBB0_116:
	leaq	.L.str.13(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp197:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.45(%rip), %rcx
	jmp	.LBB0_119
.Ltmp198:
.LBB0_117:
	leaq	.L.str.2(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp199:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.46(%rip), %rcx
	jmp	.LBB0_119
.Ltmp200:
.LBB0_118:
	leaq	.L.str.9(%rip), %rax
	leaq	.L.str.10(%rip), %r10
	leaq	.L.str.15(%rip), %rdi
.Ltmp201:
	leaq	.L.str.36(%rip), %rdx
	leaq	.L.str.47(%rip), %rcx
.Ltmp202:
.LBB0_119:
	leaq	.L.str.31(%rip), %r8
.Ltmp203:
.LBB0_120:
	leaq	.L.str.14(%rip), %r9
.Ltmp204:
.LBB0_121:
	movl	$8, %esi
	pushq	%rax
	.cfi_adjust_cfa_offset 8
	pushq	%r10
	.cfi_adjust_cfa_offset 8
.Ltmp205:
.LBB0_122:
	callq	__tvm_set_raised_12
.Ltmp206:
.LBB0_123:
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
	movl	$-1, %eax
	jmp	.LBB0_68
.Ltmp207:
.Lfunc_end0:
	.size	__tvm_ffi_fused_matmul_add_relu, .Lfunc_end0-__tvm_ffi_fused_matmul_add_relu
	.cfi_endproc

	.p2align	4
	.type	__tvm_set_raised_6,@function
__tvm_set_raised_6:
.Lfunc_begin1:
	.cfi_startproc
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	movl	%esi, %eax
	movaps	64(%rsp), %xmm0
	movq	%rdx, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r9, 32(%rsp)
	movups	%xmm0, 40(%rsp)
	leaq	8(%rsp), %rsi
	movl	%eax, %edx
	callq	TVMFFIErrorSetRaisedFromCStrParts@PLT
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	__tvm_set_raised_6, .Lfunc_end1-__tvm_set_raised_6
	.cfi_endproc

	.p2align	4
	.type	__tvm_set_raised_12,@function
__tvm_set_raised_12:
.Lfunc_begin2:
	.cfi_startproc
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	movl	%esi, %eax
	movaps	112(%rsp), %xmm0
	movq	%rdx, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r9, 32(%rsp)
	leaq	.L.str.4(%rip), %rcx
	movq	%rcx, 40(%rsp)
	leaq	.L.str.5(%rip), %rcx
	movq	%rcx, 48(%rsp)
	movups	%xmm0, 56(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 72(%rsp)
	movups	%xmm0, 88(%rsp)
	leaq	8(%rsp), %rsi
	movl	%eax, %edx
	callq	TVMFFIErrorSetRaisedFromCStrParts@PLT
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	__tvm_set_raised_12, .Lfunc_end2-__tvm_set_raised_12
	.cfi_endproc

	.p2align	4
	.type	fused_matmul_add_relu_compute_,@function
fused_matmul_add_relu_compute_:
.Lfunc_begin3:
	.loc	1 0 0
	.cfi_startproc
	movaps	(%rsi), %xmm4
	movaps	16(%rsi), %xmm2
	movaps	32(%rsi), %xmm0
	movss	(%rdi), %xmm5
	movss	4(%rdi), %xmm6
	movss	8(%rdi), %xmm7
.Ltmp208:
	movss	12(%rdi), %xmm3
	shufps	$0, %xmm5, %xmm5
	mulps	%xmm4, %xmm5
	xorps	%xmm1, %xmm1
	addps	%xmm1, %xmm5
	shufps	$0, %xmm6, %xmm6
	mulps	%xmm2, %xmm6
	addps	%xmm5, %xmm6
	shufps	$0, %xmm7, %xmm7
	mulps	%xmm0, %xmm7
	addps	%xmm6, %xmm7
	movaps	(%rdx), %xmm5
	addps	%xmm5, %xmm7
	maxps	%xmm1, %xmm7
	movss	16(%rdi), %xmm6
	movss	20(%rdi), %xmm8
	movaps	%xmm7, (%rcx)
	shufps	$0, %xmm3, %xmm3
	mulps	%xmm4, %xmm3
	addps	%xmm1, %xmm3
	shufps	$0, %xmm6, %xmm6
	mulps	%xmm2, %xmm6
	addps	%xmm3, %xmm6
	shufps	$0, %xmm8, %xmm8
	mulps	%xmm0, %xmm8
	addps	%xmm6, %xmm8
	addps	%xmm5, %xmm8
	maxps	%xmm1, %xmm8
	movaps	%xmm8, 16(%rcx)
.Ltmp209:
	retq
.Ltmp210:
.Lfunc_end3:
	.size	fused_matmul_add_relu_compute_, .Lfunc_end3-fused_matmul_add_relu_compute_
	.cfi_endproc

	.weak	__tvm_ffi_main
	.p2align	4
	.type	__tvm_ffi_main,@function
__tvm_ffi_main:
.Lfunc_begin4:
	.cfi_startproc
	jmp	__tvm_ffi_fused_matmul_add_relu@PLT
.Lfunc_end4:
	.size	__tvm_ffi_main, .Lfunc_end4-__tvm_ffi_main
	.cfi_endproc

	.section	.text.tvm.fp16.conv,"ax",@progbits
	.weak	__truncsfhf2
	.p2align	4
	.type	__truncsfhf2,@function
__truncsfhf2:
.Lfunc_begin5:
	.cfi_startproc
	movd	%xmm0, %eax
	movl	%eax, %edx
	andl	$2147483647, %edx
	leal	-947912704(%rdx), %ecx
	leal	-1199570944(%rdx), %esi
	cmpl	%esi, %ecx
	jae	.LBB5_5
	movl	%eax, %edx
	shrl	$13, %edx
	movl	%eax, %esi
	andl	$8191, %esi
	cmpl	$4097, %esi
	jb	.LBB5_3
	addl	$-114687, %edx
	movl	%edx, %ecx
	jmp	.LBB5_13
.LBB5_5:
	cmpl	$2139095041, %edx
	jb	.LBB5_7
	movl	%eax, %ecx
	shrl	$13, %ecx
	andl	$511, %ecx
	orl	$32256, %ecx
	jmp	.LBB5_13
.LBB5_3:
	leal	-114688(%rdx), %ecx
	cmpl	$4096, %esi
	jne	.LBB5_13
	andl	$1, %edx
	addl	%edx, %ecx
	jmp	.LBB5_13
.LBB5_7:
	movl	$31744, %ecx
	cmpl	$1199570943, %edx
	ja	.LBB5_13
	xorl	%ecx, %ecx
	cmpl	$754974720, %edx
	jb	.LBB5_13
	shrl	$23, %edx
	movl	%eax, %esi
	andl	$8388607, %esi
	orl	$8388608, %esi
	leal	-81(%rdx), %ecx
	movl	%esi, %edi
	shll	%cl, %edi
	xorl	%r8d, %r8d
	testl	%edi, %edi
	setne	%r8b
	movb	$113, %cl
	subb	%dl, %cl
	shrl	%cl, %esi
	movl	%esi, %ecx
	shrl	$13, %ecx
	andl	$8191, %esi
	orl	%r8d, %esi
	cmpl	$4097, %esi
	jb	.LBB5_11
	incl	%ecx
	jmp	.LBB5_13
.LBB5_11:
	cmpl	$4096, %esi
	jne	.LBB5_13
	movl	%ecx, %edx
	andl	$1, %edx
	addl	%edx, %ecx
.LBB5_13:
	shrl	$16, %eax
	andl	$32768, %eax
	orl	%ecx, %eax
	pinsrw	$0, %eax, %xmm0
	retq
.Lfunc_end5:
	.size	__truncsfhf2, .Lfunc_end5-__truncsfhf2
	.cfi_endproc

	.weak	__extendhfsf2
	.p2align	4
	.type	__extendhfsf2,@function
__extendhfsf2:
.Lfunc_begin6:
	.cfi_startproc
	pextrw	$0, %xmm0, %eax
	movl	%eax, %edx
	andl	$32767, %edx
	leal	-1024(%rdx), %ecx
	movzwl	%cx, %ecx
	cmpl	$30719, %ecx
	ja	.LBB6_2
	shll	$13, %edx
	addl	$939524096, %edx
	jmp	.LBB6_7
.LBB6_2:
	cmpl	$31744, %edx
	jb	.LBB6_4
	shll	$13, %edx
	orl	$2139095040, %edx
	jmp	.LBB6_7
.LBB6_4:
	testl	%edx, %edx
	je	.LBB6_5
	movl	%edx, %ecx
	shrl	$8, %ecx
	xorl	%esi, %esi
	cmpl	$256, %edx
	setb	%sil
	cmovbl	%edx, %ecx
	leal	24(,%rsi,8), %edi
	movl	%ecx, %r8d
	shrl	$4, %r8d
	cmpl	$16, %ecx
	leal	20(,%rsi,8), %esi
	cmovbl	%ecx, %r8d
	cmovbl	%edi, %esi
	movl	%r8d, %ecx
	shrl	$2, %ecx
	leal	-2(%rsi), %edi
	cmpl	$4, %r8d
	cmovbl	%r8d, %ecx
	cmovbl	%esi, %edi
	movl	%ecx, %esi
	negl	%esi
	cmpl	$2, %ecx
	movl	$-2, %r8d
	cmovbl	%esi, %r8d
	addl	%edi, %r8d
	leal	-8(%r8), %ecx
	shll	%cl, %edx
	xorl	$8388608, %edx
	shll	$23, %r8d
	movl	$1124073472, %ecx
	subl	%r8d, %ecx
	orl	%edx, %ecx
	movl	%ecx, %edx
	jmp	.LBB6_7
.LBB6_5:
	xorl	%edx, %edx
.LBB6_7:
	andl	$32768, %eax
	shll	$16, %eax
	orl	%edx, %eax
	movd	%eax, %xmm0
	retq
.Lfunc_end6:
	.size	__extendhfsf2, .Lfunc_end6-__extendhfsf2
	.cfi_endproc

	.type	.L.str,@object
	.section	.rodata,"a",@progbits
.L.str:
	.asciz	"TypeError"
	.size	.L.str, 10

	.type	.L.str.1,@object
.L.str.1:
	.asciz	"Expected "
	.size	.L.str.1, 10

	.type	.L.str.2,@object
.L.str.2:
	.asciz	"4"
	.size	.L.str.2, 2

	.type	.L.str.3,@object
.L.str.3:
	.asciz	" arguments"
	.size	.L.str.3, 11

	.type	.L.str.4,@object
.L.str.4:
	.asciz	" when calling:\n  `"
	.size	.L.str.4, 19

	.type	.L.str.5,@object
.L.str.5:
	.asciz	"fused_matmul_add_relu(a: Tensor([T.int64(2), T.int64(3)], float32), b: Tensor([T.int64(3), T.int64(4)], float32), bias: Tensor([T.int64(4)], float32), compute_intermediate: Tensor([T.int64(2), T.int64(4)], float32))"
	.size	.L.str.5, 216

	.type	.L.str.6,@object
.L.str.6:
	.asciz	"`"
	.size	.L.str.6, 2

	.type	.L.str.7,@object
.L.str.7:
	.asciz	"args pointer is NULL"
	.size	.L.str.7, 21

	.type	.L.str.8,@object
.L.str.8:
	.asciz	"Mismatched type on argument #"
	.size	.L.str.8, 30

	.type	.L.str.9,@object
.L.str.9:
	.asciz	"0"
	.size	.L.str.9, 2

	.type	.L.str.10,@object
.L.str.10:
	.asciz	"`,\n  expected "
	.size	.L.str.10, 15

	.type	.L.str.11,@object
.L.str.11:
	.asciz	"Tensor"
	.size	.L.str.11, 7

	.type	.L.str.12,@object
.L.str.12:
	.asciz	"1"
	.size	.L.str.12, 2

	.type	.L.str.13,@object
.L.str.13:
	.asciz	"2"
	.size	.L.str.13, 2

	.type	.L.str.14,@object
.L.str.14:
	.asciz	"3"
	.size	.L.str.14, 2

	.type	.L.str.15,@object
.L.str.15:
	.asciz	"ValueError"
	.size	.L.str.15, 11

	.type	.L.str.16,@object
.L.str.16:
	.asciz	"Mismatched "
	.size	.L.str.16, 12

	.type	.L.str.17,@object
.L.str.17:
	.asciz	"a"
	.size	.L.str.17, 2

	.type	.L.str.18,@object
.L.str.18:
	.asciz	".ndim on argument #"
	.size	.L.str.18, 20

	.type	.L.str.19,@object
.L.str.19:
	.asciz	".dtype on argument #"
	.size	.L.str.19, 21

	.type	.L.str.20,@object
.L.str.20:
	.asciz	"float32"
	.size	.L.str.20, 8

	.type	.L.str.21,@object
.L.str.21:
	.asciz	".device_type on argument #"
	.size	.L.str.21, 27

	.type	.L.str.22,@object
.L.str.22:
	.asciz	"cpu"
	.size	.L.str.22, 4

	.type	.L.str.23,@object
.L.str.23:
	.asciz	"b"
	.size	.L.str.23, 2

	.type	.L.str.24,@object
.L.str.24:
	.asciz	"bias"
	.size	.L.str.24, 5

	.type	.L.str.25,@object
.L.str.25:
	.asciz	"compute_intermediate"
	.size	.L.str.25, 21

	.type	.L.str.26,@object
.L.str.26:
	.asciz	".strides on argument #"
	.size	.L.str.26, 23

	.type	.L.str.27,@object
.L.str.27:
	.asciz	"`,\n  expected to be compact array"
	.size	.L.str.27, 34

	.type	.L.str.28,@object
.L.str.28:
	.asciz	" data pointer is NULL on argument #"
	.size	.L.str.28, 36

	.type	.L.str.29,@object
.L.str.29:
	.asciz	"`,\n  expected non-NULL data pointer"
	.size	.L.str.29, 36

	.type	.L.str.30,@object
.L.str.30:
	.asciz	"b.device_id"
	.size	.L.str.30, 12

	.type	.L.str.31,@object
.L.str.31:
	.asciz	" on argument #"
	.size	.L.str.31, 15

	.type	.L.str.32,@object
.L.str.32:
	.asciz	"`,\n  expected to match "
	.size	.L.str.32, 24

	.type	.L.str.33,@object
.L.str.33:
	.asciz	"a.device_id"
	.size	.L.str.33, 12

	.type	.L.str.34,@object
.L.str.34:
	.asciz	"bias.device_id"
	.size	.L.str.34, 15

	.type	.L.str.35,@object
.L.str.35:
	.asciz	"compute_intermediate.device_id"
	.size	.L.str.35, 31

	.type	.L.str.36,@object
.L.str.36:
	.asciz	"Invalid "
	.size	.L.str.36, 9

	.type	.L.str.37,@object
.L.str.37:
	.asciz	"a.shape[0]"
	.size	.L.str.37, 11

	.type	.L.str.38,@object
.L.str.38:
	.asciz	"a.shape[1]"
	.size	.L.str.38, 11

	.type	.L.str.39,@object
.L.str.39:
	.asciz	"a.byte_offset"
	.size	.L.str.39, 14

	.type	.L.str.40,@object
.L.str.40:
	.asciz	"b.shape[0]"
	.size	.L.str.40, 11

	.type	.L.str.41,@object
.L.str.41:
	.asciz	"b.shape[1]"
	.size	.L.str.41, 11

	.type	.L.str.42,@object
.L.str.42:
	.asciz	"b.byte_offset"
	.size	.L.str.42, 14

	.type	.L.str.43,@object
.L.str.43:
	.asciz	"bias.shape[0]"
	.size	.L.str.43, 14

	.type	.L.str.44,@object
.L.str.44:
	.asciz	"bias.byte_offset"
	.size	.L.str.44, 17

	.type	.L.str.45,@object
.L.str.45:
	.asciz	"compute_intermediate.shape[0]"
	.size	.L.str.45, 30

	.type	.L.str.46,@object
.L.str.46:
	.asciz	"compute_intermediate.shape[1]"
	.size	.L.str.46, 30

	.type	.L.str.47,@object
.L.str.47:
	.asciz	"compute_intermediate.byte_offset"
	.size	.L.str.47, 33

	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp48-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp48-.Lfunc_begin0
	.quad	.Ltmp94-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp94-.Lfunc_begin0
	.quad	.Ltmp104-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp104-.Lfunc_begin0
	.quad	.Ltmp105-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	.Ltmp105-.Lfunc_begin0
	.quad	.Ltmp129-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	84
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc1:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp100-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp100-.Lfunc_begin0
	.quad	.Ltmp101-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp101-.Lfunc_begin0
	.quad	.Ltmp102-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	.Ltmp102-.Lfunc_begin0
	.quad	.Ltmp103-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp103-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4
	.byte	243
	.byte	1
	.byte	81
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc2:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp2-.Lfunc_begin0
	.quad	.Ltmp6-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc3:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Ltmp14-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc4:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.short	1
	.byte	82
	.quad	0
	.quad	0
.Ldebug_loc5:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp50-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp97-.Lfunc_begin0
	.quad	.Ltmp98-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp105-.Lfunc_begin0
	.quad	.Ltmp106-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp107-.Lfunc_begin0
	.quad	.Ltmp108-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp109-.Lfunc_begin0
	.quad	.Ltmp110-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp111-.Lfunc_begin0
	.quad	.Ltmp112-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp113-.Lfunc_begin0
	.quad	.Ltmp114-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp115-.Lfunc_begin0
	.quad	.Ltmp116-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp117-.Lfunc_begin0
	.quad	.Ltmp118-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp119-.Lfunc_begin0
	.quad	.Ltmp120-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp121-.Lfunc_begin0
	.quad	.Ltmp122-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp123-.Lfunc_begin0
	.quad	.Ltmp124-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp125-.Lfunc_begin0
	.quad	.Ltmp126-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	.Ltmp127-.Lfunc_begin0
	.quad	.Ltmp128-.Lfunc_begin0
	.short	1
	.byte	81
	.quad	0
	.quad	0
.Ldebug_loc6:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp46-.Lfunc_begin0
	.quad	.Ltmp47-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	24
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc7:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp47-.Lfunc_begin0
	.quad	.Ltmp78-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp132-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp133-.Lfunc_begin0
	.quad	.Ltmp136-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp137-.Lfunc_begin0
	.quad	.Ltmp140-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp141-.Lfunc_begin0
	.quad	.Ltmp144-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp148-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp152-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp153-.Lfunc_begin0
	.quad	.Ltmp156-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp157-.Lfunc_begin0
	.quad	.Ltmp159-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp160-.Lfunc_begin0
	.quad	.Ltmp162-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp165-.Lfunc_begin0
	.short	2
	.byte	114
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc8:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp48-.Lfunc_begin0
	.quad	.Ltmp79-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp167-.Lfunc_begin0
	.short	1
	.byte	84
	.quad	0
	.quad	0
.Ldebug_loc9:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp49-.Lfunc_begin0
	.quad	.Ltmp92-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp130-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp133-.Lfunc_begin0
	.quad	.Ltmp134-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp137-.Lfunc_begin0
	.quad	.Ltmp138-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp141-.Lfunc_begin0
	.quad	.Ltmp142-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp146-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp150-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp153-.Lfunc_begin0
	.quad	.Ltmp154-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp157-.Lfunc_begin0
	.quad	.Ltmp158-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp160-.Lfunc_begin0
	.quad	.Ltmp161-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp163-.Lfunc_begin0
	.quad	.Ltmp164-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp171-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp176-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp177-.Lfunc_begin0
	.quad	.Ltmp178-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp180-.Lfunc_begin0
	.quad	.Ltmp181-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp184-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp185-.Lfunc_begin0
	.quad	.Ltmp186-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp187-.Lfunc_begin0
	.quad	.Ltmp188-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp192-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp193-.Lfunc_begin0
	.quad	.Ltmp194-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp196-.Lfunc_begin0
	.quad	.Ltmp197-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp198-.Lfunc_begin0
	.quad	.Ltmp199-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	.Ltmp200-.Lfunc_begin0
	.quad	.Ltmp201-.Lfunc_begin0
	.short	2
	.byte	117
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc10:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp50-.Lfunc_begin0
	.quad	.Ltmp51-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	16
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc11:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp51-.Lfunc_begin0
	.quad	.Ltmp72-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp131-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp133-.Lfunc_begin0
	.quad	.Ltmp135-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp137-.Lfunc_begin0
	.quad	.Ltmp139-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp141-.Lfunc_begin0
	.quad	.Ltmp143-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp145-.Lfunc_begin0
	.quad	.Ltmp147-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp149-.Lfunc_begin0
	.quad	.Ltmp151-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	.Ltmp153-.Lfunc_begin0
	.quad	.Ltmp155-.Lfunc_begin0
	.short	2
	.byte	113
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc12:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp52-.Lfunc_begin0
	.quad	.Ltmp53-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	48
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc13:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp53-.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	8
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc14:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp54-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	2
	.byte	125
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc15:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp55-.Lfunc_begin0
	.quad	.Ltmp57-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	40
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc16:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.quad	.Ltmp58-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp60-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	3
	.byte	119
	.byte	0
	.byte	6
	.quad	0
	.quad	0
.Ldebug_loc17:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp57-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	2
	.byte	118
	.byte	0
	.quad	0
	.quad	0
.Ldebug_loc18:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Ltmp58-.Lfunc_begin0
	.quad	.Ltmp59-.Lfunc_begin0
	.short	2
	.byte	124
	.byte	0
	.quad	.Ltmp59-.Lfunc_begin0
	.quad	.Ltmp93-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp129-.Lfunc_begin0
	.quad	.Ltmp169-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp170-.Lfunc_begin0
	.quad	.Ltmp172-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp175-.Lfunc_begin0
	.quad	.Ltmp182-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp183-.Lfunc_begin0
	.quad	.Ltmp190-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	.Ltmp191-.Lfunc_begin0
	.quad	.Ltmp203-.Lfunc_begin0
	.short	6
	.byte	119
	.byte	32
	.byte	148
	.byte	8
	.byte	6
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc19:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp208-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	0
	.byte	159
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	1
	.byte	159
	.quad	.Ltmp209-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	2
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc20:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp209-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	3
	.byte	159
	.quad	.Ltmp209-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	4
	.byte	159
	.quad	0
	.quad	0
.Ldebug_loc21:
	.quad	-1
	.quad	.Lfunc_begin0
	.quad	.Lfunc_begin3-.Lfunc_begin0
	.quad	.Ltmp208-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	3
	.byte	159
	.quad	.Ltmp208-.Lfunc_begin0
	.quad	.Lfunc_end3-.Lfunc_begin0
	.short	3
	.byte	17
	.byte	7
	.byte	159
	.quad	0
	.quad	0
	.section	.debug_abbrev,"",@progbits
	.byte	1
	.byte	17
	.byte	1
	.byte	37
	.byte	14
	.byte	19
	.byte	5
	.byte	3
	.byte	14
	.byte	16
	.byte	23
	.byte	27
	.byte	14
	.ascii	"\264B"
	.byte	25
	.byte	17
	.byte	1
	.byte	85
	.byte	23
	.byte	0
	.byte	0
	.byte	2
	.byte	46
	.byte	1
	.byte	17
	.byte	1
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	3
	.byte	14
	.byte	39
	.byte	25
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	3
	.byte	5
	.byte	0
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	4
	.byte	5
	.byte	0
	.byte	2
	.byte	23
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	5
	.byte	52
	.byte	0
	.byte	2
	.byte	23
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	6
	.byte	46
	.byte	1
	.byte	17
	.byte	1
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	3
	.byte	14
	.byte	39
	.byte	25
	.byte	54
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	7
	.byte	5
	.byte	0
	.byte	2
	.byte	24
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	8
	.byte	52
	.byte	0
	.byte	28
	.byte	13
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	9
	.byte	52
	.byte	0
	.byte	3
	.byte	14
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	10
	.byte	36
	.byte	0
	.byte	3
	.byte	14
	.byte	62
	.byte	11
	.byte	11
	.byte	11
	.byte	0
	.byte	0
	.byte	11
	.byte	15
	.byte	0
	.byte	0
	.byte	0
	.byte	12
	.byte	15
	.byte	0
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0
.Ldebug_info_start0:
	.short	4
	.long	.debug_abbrev
	.byte	8
	.byte	1
	.long	.Linfo_string0
	.short	2
	.long	.Linfo_string1
	.long	.Lline_table_start0
	.long	.Linfo_string2

	.quad	0
	.long	.Ldebug_ranges0
	.byte	2
	.quad	.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	5
	.byte	156
	.byte	17
	.ascii	"\220\177"
	.byte	34
	.long	.Linfo_string3

	.long	532
	.byte	3
	.long	.Linfo_string26
	.long	539
	.byte	4
	.long	.Ldebug_loc0
	.long	.Linfo_string6
	.long	539
	.byte	4
	.long	.Ldebug_loc1
	.long	.Linfo_string7
	.long	532
	.byte	3
	.long	.Linfo_string27
	.long	539
	.byte	5
	.long	.Ldebug_loc2
	.long	.Linfo_string8
	.long	532
	.byte	5
	.long	.Ldebug_loc3
	.long	.Linfo_string9
	.long	532
	.byte	5
	.long	.Ldebug_loc4
	.long	.Linfo_string10
	.long	532
	.byte	5
	.long	.Ldebug_loc5
	.long	.Linfo_string11
	.long	532
	.byte	5
	.long	.Ldebug_loc6
	.long	.Linfo_string12
	.long	539
	.byte	5
	.long	.Ldebug_loc7
	.long	.Linfo_string13
	.long	539
	.byte	5
	.long	.Ldebug_loc8
	.long	.Linfo_string14
	.long	532
	.byte	5
	.long	.Ldebug_loc9
	.long	.Linfo_string15
	.long	540
	.byte	5
	.long	.Ldebug_loc10
	.long	.Linfo_string17
	.long	539
	.byte	5
	.long	.Ldebug_loc11
	.long	.Linfo_string18
	.long	539
	.byte	5
	.long	.Ldebug_loc12
	.long	.Linfo_string19
	.long	540
	.byte	5
	.long	.Ldebug_loc13
	.long	.Linfo_string20
	.long	539
	.byte	5
	.long	.Ldebug_loc14
	.long	.Linfo_string21
	.long	539
	.byte	5
	.long	.Ldebug_loc15
	.long	.Linfo_string22
	.long	540
	.byte	5
	.long	.Ldebug_loc16
	.long	.Linfo_string23
	.long	539
	.byte	5
	.long	.Ldebug_loc17
	.long	.Linfo_string24
	.long	539
	.byte	5
	.long	.Ldebug_loc18
	.long	.Linfo_string25
	.long	540
	.byte	0
	.byte	6
	.quad	.Lfunc_begin3
	.long	.Lfunc_end3-.Lfunc_begin3
	.byte	1
	.byte	87
	.long	.Linfo_string5

	.byte	3
	.long	532
	.byte	7
	.byte	1
	.byte	85
	.long	.Linfo_string15
	.long	540
	.byte	7
	.byte	1
	.byte	84
	.long	.Linfo_string19
	.long	540
	.byte	7
	.byte	1
	.byte	81
	.long	.Linfo_string22
	.long	540
	.byte	7
	.byte	1
	.byte	82
	.long	.Linfo_string25
	.long	540
	.byte	5
	.long	.Ldebug_loc19
	.long	.Linfo_string28
	.long	532
	.byte	8
	.byte	2
	.long	.Linfo_string29
	.long	532
	.byte	8
	.byte	3
	.long	.Linfo_string30
	.long	532
	.byte	8
	.byte	2
	.long	.Linfo_string31
	.long	532
	.byte	8
	.byte	2
	.long	.Linfo_string32
	.long	532
	.byte	8
	.byte	7
	.long	.Linfo_string33
	.long	532
	.byte	9
	.long	.Linfo_string34
	.long	540
	.byte	8
	.byte	2
	.long	.Linfo_string35
	.long	532
	.byte	8
	.byte	4
	.long	.Linfo_string36
	.long	532
	.byte	8
	.byte	7
	.long	.Linfo_string37
	.long	532
	.byte	5
	.long	.Ldebug_loc20
	.long	.Linfo_string38
	.long	532
	.byte	5
	.long	.Ldebug_loc21
	.long	.Linfo_string39
	.long	532
	.byte	0
	.byte	10
	.long	.Linfo_string4
	.byte	5
	.byte	4
	.byte	11
	.byte	12
	.long	545
	.byte	10
	.long	.Linfo_string16
	.byte	4
	.byte	4
	.byte	0
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Lfunc_begin0
	.quad	.Lfunc_end0
	.quad	.Lfunc_begin3
	.quad	.Lfunc_end3
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"TVM"
.Linfo_string1:
	.asciz	"IRModule.CodeGenLLVM"
.Linfo_string2:
	.asciz	"."
.Linfo_string3:
	.asciz	"__tvm_ffi_fused_matmul_add_relu"
.Linfo_string4:
	.asciz	"int32"
.Linfo_string5:
	.asciz	"fused_matmul_add_relu_compute_"
.Linfo_string6:
	.asciz	"args"
.Linfo_string7:
	.asciz	"num_args"
.Linfo_string8:
	.asciz	"p_a.type_index"
.Linfo_string9:
	.asciz	"p_b.type_index"
.Linfo_string10:
	.asciz	"p_bias.type_index"
.Linfo_string11:
	.asciz	"p_output0.type_index"
.Linfo_string12:
	.asciz	"fused_matmul_add_relu.p_a_shape"
.Linfo_string13:
	.asciz	"fused_matmul_add_relu.p_a_strides"
.Linfo_string14:
	.asciz	"dev_id"
.Linfo_string15:
	.asciz	"a"
.Linfo_string16:
	.asciz	"float32"
.Linfo_string17:
	.asciz	"fused_matmul_add_relu.p_b_shape"
.Linfo_string18:
	.asciz	"fused_matmul_add_relu.p_b_strides"
.Linfo_string19:
	.asciz	"b"
.Linfo_string20:
	.asciz	"fused_matmul_add_relu.p_bias_shape"
.Linfo_string21:
	.asciz	"fused_matmul_add_relu.p_bias_strides"
.Linfo_string22:
	.asciz	"bias"
.Linfo_string23:
	.asciz	"fused_matmul_add_relu.p_output0_shape"
.Linfo_string24:
	.asciz	"fused_matmul_add_relu.p_output0_strides"
.Linfo_string25:
	.asciz	"compute"
.Linfo_string26:
	.asciz	"self_handle"
.Linfo_string27:
	.asciz	"result"
.Linfo_string28:
	.asciz	"i0"
.Linfo_string29:
	.asciz	"i1_0"
.Linfo_string30:
	.asciz	"k"
.Linfo_string31:
	.asciz	"i1_1"
.Linfo_string32:
	.asciz	"cse_v1"
.Linfo_string33:
	.asciz	"cse_v4"
.Linfo_string34:
	.asciz	"matmul"
.Linfo_string35:
	.asciz	"ax0"
.Linfo_string36:
	.asciz	"ax1"
.Linfo_string37:
	.asciz	"cse_v2"
.Linfo_string38:
	.asciz	"i1"
.Linfo_string39:
	.asciz	"cse_v3"
	.section	.debug_pubnames,"",@progbits
	.long	.LpubNames_end0-.LpubNames_start0
.LpubNames_start0:
	.short	2
	.long	.Lcu_begin0
	.long	553
	.long	42
	.asciz	"__tvm_ffi_fused_matmul_add_relu"
	.long	335
	.asciz	"fused_matmul_add_relu_compute_"
	.long	0
.LpubNames_end0:
	.section	.debug_pubtypes,"",@progbits
	.long	.LpubTypes_end0-.LpubTypes_start0
.LpubTypes_start0:
	.short	2
	.long	.Lcu_begin0
	.long	553
	.long	532
	.asciz	"int32"
	.long	545
	.asciz	"float32"
	.long	0
.LpubTypes_end0:
	.section	".note.GNU-stack","",@progbits
	.section	.debug_line,"",@progbits
.Lline_table_start0:
