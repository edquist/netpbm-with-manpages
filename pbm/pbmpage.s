	.file	"pbmpage.c"
	.version	"01.01"
gcc2_compiled.:
.text
	.align 4
	.type	 getpixel,@function
getpixel:
	pushl %ebp
	movl %esp,%ebp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 8(%ebp),%ebx
	movl 12(%ebp),%esi
	movl %esi,%edx
	imull Pwidth,%edx
	movl %ebx,%eax
	testl %ebx,%ebx
	jge .L26
	leal 7(%ebx),%eax
.L26:
	sarl $3,%eax
	leal (%eax,%edx),%edi
	sall $3,%eax
	movl %ebx,%ecx
	subl %eax,%ecx
	movl $128,%eax
	movl %eax,%edx
	sarl %cl,%edx
	testl %ebx,%ebx
	jl .L31
	cmpl Width,%ebx
	jge .L31
	testl %esi,%esi
	jl .L31
	cmpl Height,%esi
	jl .L30
.L31:
	xorl %eax,%eax
	jmp .L32
	.align 4
.L30:
	movl bitmap,%eax
	testb %dl,(%edi,%eax)
	setne %al
	movzbl %al,%eax
.L32:
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe1:
	.size	 getpixel,.Lfe1-getpixel
	.align 4
	.type	 setpixel,@function
setpixel:
	pushl %ebp
	movl %esp,%ebp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 8(%ebp),%ebx
	movl 12(%ebp),%edi
	movl %edi,%edx
	imull Pwidth,%edx
	movl %ebx,%eax
	testl %ebx,%ebx
	jge .L34
	leal 7(%ebx),%eax
.L34:
	sarl $3,%eax
	leal (%eax,%edx),%esi
	sall $3,%eax
	movl %ebx,%ecx
	subl %eax,%ecx
	movl $128,%eax
	movl %eax,%edx
	sarl %cl,%edx
	testl %ebx,%ebx
	jl .L33
	cmpl Width,%ebx
	jge .L33
	testl %edi,%edi
	jl .L33
	cmpl Height,%edi
	jge .L33
	cmpl $0,16(%ebp)
	je .L40
	movl bitmap,%eax
	orb %dl,(%esi,%eax)
	jmp .L33
	.align 4
.L40:
	movl bitmap,%eax
	notb %dl
	andb %dl,(%esi,%eax)
.L33:
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe2:
	.size	 setpixel,.Lfe2-setpixel
	.align 4
	.type	 setplus,@function
setplus:
	pushl %ebp
	movl %esp,%ebp
	subl $12,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 8(%ebp),%edi
	movl 12(%ebp),%esi
	xorl %ebx,%ebx
	cmpl 16(%ebp),%ebx
	jge .L44
	.align 4
.L46:
	addl $-4,%esp
	pushl $1
	pushl %esi
	leal (%ebx,%edi),%eax
	pushl %eax
	call setpixel
	addl $-4,%esp
	pushl $1
	pushl %esi
	movl %edi,%eax
	subl %ebx,%eax
	pushl %eax
	call setpixel
	addl $32,%esp
	addl $-4,%esp
	pushl $1
	leal (%ebx,%esi),%eax
	pushl %eax
	pushl %edi
	call setpixel
	addl $-4,%esp
	pushl $1
	movl %esi,%eax
	subl %ebx,%eax
	pushl %eax
	pushl %edi
	call setpixel
	addl $32,%esp
	incl %ebx
	cmpl 16(%ebp),%ebx
	jl .L46
.L44:
	leal -24(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe3:
	.size	 setplus,.Lfe3-setplus
	.align 4
.globl setx
	.type	 setx,@function
setx:
	pushl %ebp
	movl %esp,%ebp
	subl $12,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 16(%ebp),%eax
	movl $0,-4(%ebp)
	cmpl %eax,-4(%ebp)
	jge .L50
	.align 4
.L52:
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%ebx
	addl -4(%ebp),%ebx
	pushl %ebx
	movl 8(%ebp),%edi
	addl -4(%ebp),%edi
	pushl %edi
	call setpixel
	addl $-4,%esp
	pushl $1
	pushl %ebx
	movl 8(%ebp),%esi
	subl -4(%ebp),%esi
	pushl %esi
	call setpixel
	addl $32,%esp
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%ebx
	subl -4(%ebp),%ebx
	pushl %ebx
	pushl %edi
	call setpixel
	addl $-4,%esp
	pushl $1
	pushl %ebx
	pushl %esi
	call setpixel
	movl 16(%ebp),%eax
	addl $32,%esp
	incl -4(%ebp)
	cmpl %eax,-4(%ebp)
	jl .L52
.L50:
	leal -24(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe4:
	.size	 setx,.Lfe4-setx
	.align 4
	.type	 setblock,@function
setblock:
	pushl %ebp
	movl %esp,%ebp
	subl $12,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 16(%ebp),%edi
	xorl %eax,%eax
	cmpl %edi,%eax
	jge .L56
	.align 4
.L58:
	xorl %ebx,%ebx
	leal 1(%eax),%edx
	movl %edx,-4(%ebp)
	cmpl %edi,%ebx
	jge .L57
	movl 8(%ebp),%esi
	addl %eax,%esi
	.align 4
.L62:
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	addl %ebx,%eax
	pushl %eax
	pushl %esi
	call setpixel
	addl $16,%esp
	incl %ebx
	cmpl %edi,%ebx
	jl .L62
.L57:
	movl -4(%ebp),%eax
	cmpl %edi,%eax
	jl .L58
.L56:
	leal -24(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe5:
	.size	 setblock,.Lfe5-setblock
.data
	.align 32
	.type	 charmap.75,@object
	.size	 charmap.75,50
charmap.75:
.byte 62
.byte 65
.byte 65
.byte 65
.byte 62
.byte 0
.byte 66
.byte 127
.byte 64
.byte 0
.byte 66
.byte 97
.byte 81
.byte 73
.byte 70
.byte 34
.byte 65
.byte 73
.byte 73
.byte 54
.byte 24
.byte 20
.byte 18
.byte 127
.byte 16
.byte 39
.byte 69
.byte 69
.byte 69
.byte 57
.byte 62
.byte 73
.byte 73
.byte 73
.byte 50
.byte 1
.byte 1
.byte 97
.byte 25
.byte 7
.byte 54
.byte 73
.byte 73
.byte 73
.byte 54
.byte 38
.byte 73
.byte 73
.byte 73
.byte 62
.text
	.align 4
	.type	 setchar,@function
setchar:
	pushl %ebp
	movl %esp,%ebp
	subl $28,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movb 16(%ebp),%cl
	leal -48(%ecx),%eax
	cmpb $9,%al
	ja .L66
	xorl %edx,%edx
	movsbl %cl,%eax
	leal -240(%eax,%eax,4),%eax
	movl %eax,-4(%ebp)
	.align 4
.L70:
	movl -4(%ebp),%ecx
	movl 12(%ebp),%ebx
	movl 8(%ebp),%edi
	xorl %esi,%esi
	leal 1(%edx),%eax
	movl %eax,-12(%ebp)
	addl %edx,%ecx
	movl %ecx,-8(%ebp)
	leal (%edx,%edx,2),%eax
	addl %eax,%edi
	.align 4
.L74:
	movl -8(%ebp),%ecx
	movl $charmap.75,%edx
	movsbl (%ecx,%edx),%eax
	btl %esi,%eax
	jnc .L73
	addl $-4,%esp
	pushl $3
	pushl %ebx
	pushl %edi
	call setblock
	addl $16,%esp
.L73:
	addl $3,%ebx
	incl %esi
	cmpl $7,%esi
	jle .L74
	movl -12(%ebp),%edx
	cmpl $4,%edx
	jle .L70
.L66:
	leal -40(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe6:
	.size	 setchar,.Lfe6-setchar
	.align 4
	.type	 setstring,@function
setstring:
	pushl %ebp
	movl %esp,%ebp
	subl $12,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 16(%ebp),%ebx
	movl 12(%ebp),%edi
	xorl %esi,%esi
	cmpb $0,(%ebx)
	je .L80
	.align 4
.L82:
	addl $-4,%esp
	movsbl (%ebx),%eax
	pushl %eax
	pushl %edi
	movl 8(%ebp),%eax
	addl %esi,%eax
	pushl %eax
	call setchar
	addl $16,%esp
	addl $21,%esi
	incl %ebx
	cmpb $0,(%ebx)
	jne .L82
.L80:
	leal -24(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe7:
	.size	 setstring,.Lfe7-setstring
.section	.rodata
	.align 8
.LC0:
	.long 0x0,0x40a38800
.text
	.align 4
.globl setCG
	.type	 setCG,@function
setCG:
	pushl %ebp
	movl %esp,%ebp
	subl $44,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	xorl %esi,%esi
	.align 4
.L88:
	movl %esi,%eax
	imull %eax,%eax
	movl %eax,-4(%ebp)
	fildl -4(%ebp)
	fldl .LC0
	fsubp %st,%st(1)
	fld %st(0)
	fsqrt
	fucom %st(0)
	fnstsw %ax
	andb $69,%ah
	cmpb $64,%ah
	je .L96
	fstp %st(0)
	addl $-8,%esp
	subl $8,%esp
	fstpl (%esp)
	call sqrt
	addl $16,%esp
	jmp .L89
.L96:
	fstp %st(1)
.L89:
	fnstcw -6(%ebp)
	movw -6(%ebp),%ax
	orw $3072,%ax
	movw %ax,-8(%ebp)
	fldcw -8(%ebp)
	fistpl -12(%ebp)
	fldcw -6(%ebp)
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	addl -12(%ebp),%eax
	movl %eax,-16(%ebp)
	pushl %eax
	movl 8(%ebp),%eax
	addl %esi,%eax
	movl %eax,-20(%ebp)
	pushl %eax
	call setpixel
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	addl %esi,%eax
	pushl %eax
	movl 8(%ebp),%eax
	addl -12(%ebp),%eax
	pushl %eax
	call setpixel
	addl $32,%esp
	addl $-4,%esp
	pushl $1
	movl -12(%ebp),%edi
	movl 12(%ebp),%ebx
	incl %edi
	subl %edi,%ebx
	pushl %ebx
	incl %esi
	movl %esi,-24(%ebp)
	movl 8(%ebp),%esi
	subl -24(%ebp),%esi
	pushl %esi
	call setpixel
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	subl -24(%ebp),%eax
	pushl %eax
	movl 8(%ebp),%eax
	subl %edi,%eax
	pushl %eax
	call setpixel
	addl $32,%esp
	addl $-4,%esp
	pushl $1
	pushl %ebx
	movl -20(%ebp),%eax
	pushl %eax
	call setpixel
	addl $-4,%esp
	pushl $1
	movl -16(%ebp),%eax
	pushl %eax
	pushl %esi
	call setpixel
	movl -20(%ebp),%eax
	movl -24(%ebp),%edi
	xorl %esi,%esi
	addl $32,%esp
	movl %eax,-28(%ebp)
	cmpl -12(%ebp),%esi
	jge .L87
	.align 4
.L93:
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	leal 1(%esi),%ebx
	subl %ebx,%eax
	pushl %eax
	movl -28(%ebp),%eax
	pushl %eax
	call setpixel
	addl $-4,%esp
	pushl $1
	movl 12(%ebp),%eax
	addl %esi,%eax
	pushl %eax
	movl 8(%ebp),%eax
	subl %edi,%eax
	pushl %eax
	call setpixel
	addl $32,%esp
	movl %ebx,%esi
	cmpl -12(%ebp),%esi
	jl .L93
.L87:
	movl %edi,%esi
	cmpl $50,%esi
	jle .L88
	leal -56(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe8:
	.size	 setCG,.Lfe8-setCG
	.align 4
	.type	 output_pbm,@function
output_pbm:
	pushl %ebp
	movl %esp,%ebp
	subl $12,%esp
	pushl %edi
	movl 12(%ebp),%edi
	movl 16(%ebp),%eax
	pushl %esi
	pushl %ebx
	pushl $0
	pushl %eax
	pushl %edi
	movl 8(%ebp),%ecx
	pushl %ecx
	call pbm_writepbminit
	addl $-8,%esp
	pushl $1
	leal 7(%edi),%eax
	testl %eax,%eax
	jge .L98
	leal 14(%edi),%eax
.L98:
	andb $248,%al
	pushl %eax
	call pm_allocrow
	movl %eax,%ebx
	xorl %esi,%esi
	xorl %edx,%edx
	addl $32,%esp
	cmpl 16(%ebp),%edx
	jge .L100
	.align 4
.L102:
	xorl %eax,%eax
	incl %edx
	movl %edx,-4(%ebp)
	cmpl %edi,%eax
	jge .L104
	movl 20(%ebp),%ecx
	leal (%ecx,%esi),%edx
	.align 4
.L106:
	movb (%edx),%cl
	andb $128,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $64,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $32,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $16,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $8,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $4,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $2,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	movb (%edx),%cl
	andb $1,%cl
	movb %cl,(%eax,%ebx)
	incl %eax
	incl %edx
	incl %esi
	cmpl %edi,%eax
	jl .L106
.L104:
	pushl $0
	pushl %edi
	pushl %ebx
	movl 8(%ebp),%eax
	pushl %eax
	call pbm_writepbmrow
	movl -4(%ebp),%edx
	addl $16,%esp
	cmpl 16(%ebp),%edx
	jl .L102
.L100:
	addl $-12,%esp
	pushl %ebx
	call pm_freerow
	movl 8(%ebp),%ecx
	addl $-12,%esp
	pushl %ecx
	call pm_close
	leal -24(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe9:
	.size	 output_pbm,.Lfe9-output_pbm
.section	.rodata
.LC1:
	.string	"-a4"
.LC2:
	.string	"%d"
	.align 32
.LC3:
	.string	"%s: unknown test pattern (%d)\n"
.text
	.align 4
.globl main
	.type	 main,@function
main:
	pushl %ebp
	movl %esp,%ebp
	subl $156,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 12(%ebp),%ebx
	movl $1,-132(%ebp)
	addl $-8,%esp
	leal 8(%ebp),%edx
	movl (%ebx),%eax
	movl %eax,-136(%ebp)
	pushl %ebx
	pushl %edx
	call pbm_init
	movl $5100,Width
	movl $6600,Height
	movl 8(%ebp),%eax
	addl $16,%esp
	cmpl $1,%eax
	jle .L110
	movl 4(%ebx),%esi
	movl $.LC1,%edi
	movl $4,%ecx
	cld
	testb $0,%al
	repz
	cmpsb
	jne .L110
	movl $4960,Width
	movl $7016,Height
	decl %eax
	movl %eax,8(%ebp)
	addl $4,%ebx
.L110:
	movl Width,%edx
	leal 7(%edx),%eax
	testl %eax,%eax
	jge .L111
	leal 14(%edx),%eax
.L111:
	sarl $3,%eax
	movl %eax,Pwidth
	imull Height,%eax
	addl $-12,%esp
	pushl %eax
	call malloc
	movl %eax,bitmap
	addl $16,%esp
	cmpl $1,8(%ebp)
	jle .L112
	movl 4(%ebx),%eax
	pushl $0
	pushl $10
	pushl $0
	pushl %eax
	call __strtol_internal
	addl $16,%esp
	movl %eax,-132(%ebp)
.L112:
	cmpl $2,-132(%ebp)
	je .L161
	jg .L175
	cmpl $1,-132(%ebp)
	je .L116
	jmp .L173
	.align 4
.L175:
	cmpl $3,-132(%ebp)
	je .L167
	jmp .L173
	.align 4
.L116:
	movl Width,%eax
	xorl %edi,%edi
	cmpl %eax,%edi
	jge .L118
	.align 4
.L120:
	xorl %ebx,%ebx
	leal 100(%edi),%esi
	cmpl Height,%ebx
	jge .L119
	.align 4
.L124:
	addl $-4,%esp
	pushl $4
	pushl %ebx
	pushl %edi
	call setplus
	addl $16,%esp
	addl $100,%ebx
	cmpl Height,%ebx
	jl .L124
.L119:
	movl Width,%eax
	movl %esi,%edi
	cmpl %eax,%edi
	jl .L120
.L118:
	xorl %edi,%edi
	cmpl %eax,%edi
	jge .L128
	leal -128(%ebp),%ebx
	.align 4
.L130:
	addl $-4,%esp
	pushl %edi
	pushl $.LC2
	pushl %ebx
	call sprintf
	addl $-4,%esp
	pushl %ebx
	movl Height,%ecx
	movl $1374389535,%esi
	movl %esi,%eax
	imull %ecx
	movl %edx,%esi
	sarl $6,%esi
	movl %ecx,%edx
	sarl $31,%edx
	subl %edx,%esi
	imull $100,%esi,%eax
	addl $3,%eax
	pushl %eax
	leal 3(%edi),%eax
	pushl %eax
	call setstring
	addl $32,%esp
	addl $100,%edi
	cmpl Width,%edi
	jl .L130
.L128:
	xorl %ebx,%ebx
	cmpl Height,%ebx
	jge .L133
	leal -128(%ebp),%esi
	.align 4
.L135:
	addl $-4,%esp
	pushl %ebx
	pushl $.LC2
	pushl %esi
	call sprintf
	addl $-4,%esp
	pushl %esi
	leal 3(%ebx),%eax
	pushl %eax
	movl Width,%ecx
	movl $1374389535,%edi
	movl %edi,%eax
	imull %ecx
	movl %edx,%edi
	sarl $6,%edi
	movl %ecx,%edx
	sarl $31,%edx
	subl %edx,%edi
	imull $100,%edi,%eax
	addl $3,%eax
	pushl %eax
	call setstring
	addl $32,%esp
	addl $100,%ebx
	cmpl Height,%ebx
	jl .L135
.L133:
	movl Width,%eax
	xorl %edi,%edi
	cmpl %eax,%edi
	jge .L138
	.align 4
.L140:
	xorl %ebx,%ebx
	leal 10(%edi),%eax
	movl %eax,-140(%ebp)
	cmpl Height,%ebx
	jge .L139
	movl $1374389535,%edx
	movl %edx,%eax
	imull %edi
	sarl $5,%edx
	movl %edi,%eax
	sarl $31,%eax
	subl %eax,%edx
	imull $100,%edx,%eax
	movl %edi,%esi
	subl %eax,%esi
	.align 4
.L144:
	addl $-4,%esp
	movl $1,%eax
	cmpl $50,%esi
	jne .L145
	movl $2,%eax
.L145:
	pushl %eax
	pushl %ebx
	pushl %edi
	call setplus
	addl $16,%esp
	addl $100,%ebx
	cmpl Height,%ebx
	jl .L144
.L139:
	movl -140(%ebp),%edi
	movl Width,%eax
	cmpl %eax,%edi
	jl .L140
.L138:
	xorl %edi,%edi
	cmpl %eax,%edi
	jge .L150
	.align 4
.L152:
	xorl %ebx,%ebx
	leal 100(%edi),%esi
	cmpl Height,%ebx
	jge .L151
	.align 4
.L156:
	movl $1374389535,%edx
	movl %edx,%eax
	imull %ebx
	sarl $5,%edx
	movl %ebx,%eax
	sarl $31,%eax
	subl %eax,%edx
	imull $100,%edx,%eax
	addl $-4,%esp
	movl %ebx,%edx
	subl %eax,%edx
	movl $1,%eax
	cmpl $50,%edx
	jne .L157
	movl $2,%eax
.L157:
	pushl %eax
	pushl %ebx
	pushl %edi
	call setplus
	addl $16,%esp
	addl $10,%ebx
	cmpl Height,%ebx
	jl .L156
.L151:
	movl %esi,%edi
	cmpl Width,%edi
	jl .L152
.L150:
	movl Height,%eax
	addl $-8,%esp
	shrl $31,%eax
	addl Height,%eax
	sarl $1,%eax
	pushl %eax
	movl Width,%eax
	shrl $31,%eax
	addl Width,%eax
	sarl $1,%eax
	pushl %eax
	call setCG
	addl $16,%esp
	jmp .L115
	.align 4
.L161:
	xorl %ebx,%ebx
	.align 4
.L165:
	addl $-4,%esp
	pushl $1
	movl Height,%eax
	shrl $31,%eax
	addl Height,%eax
	sarl $1,%eax
	subl %ebx,%eax
	pushl %eax
	movl Width,%eax
	shrl $31,%eax
	addl Width,%eax
	sarl $1,%eax
	pushl %eax
	call setpixel
	addl $16,%esp
	incl %ebx
	cmpl $299,%ebx
	jle .L165
	jmp .L115
	.align 4
.L167:
	xorl %ebx,%ebx
	.align 4
.L171:
	addl $-4,%esp
	pushl $1
	pushl %ebx
	pushl %ebx
	call setpixel
	addl $-4,%esp
	pushl $1
	movl Height,%eax
	incl %ebx
	subl %ebx,%eax
	pushl %eax
	movl Width,%eax
	subl %ebx,%eax
	pushl %eax
	call setpixel
	addl $32,%esp
	cmpl $299,%ebx
	jle .L171
	jmp .L115
	.align 4
.L173:
	movl -132(%ebp),%edx
	pushl %edx
	movl -136(%ebp),%eax
	pushl %eax
	pushl $.LC3
	pushl $_IO_stderr_
	call fprintf
	movl $1,%eax
	jmp .L176
	.align 4
.L115:
	movl bitmap,%eax
	pushl %eax
	movl Height,%eax
	pushl %eax
	movl Width,%eax
	pushl %eax
	pushl $_IO_stdout_
	call output_pbm
	xorl %eax,%eax
.L176:
	leal -168(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe10:
	.size	 main,.Lfe10-main
	.comm	Width,4,4
	.comm	Height,4,4
	.comm	Pwidth,4,4
	.comm	bitmap,4,4
	.ident	"GCC: (GNU) 2.95.2 19991024 (release)"
