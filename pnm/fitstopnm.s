	.file	"fitstopnm.c"
	.version	"01.01"
gcc2_compiled.:
.section	.rodata
	.align 32
.LC0:
	.string	"[-image N] [-noraw] [-scanmax] [-printmax] [-min f] [-max f] [FITSfile]"
.LC1:
	.string	"-image"
.LC2:
	.string	"%d"
.LC3:
	.string	"-max"
.LC4:
	.string	"%lf"
.LC5:
	.string	"-min"
.LC6:
	.string	"-scanmax"
.LC7:
	.string	"-noraw"
.LC8:
	.string	"-printmax"
	.align 32
.LC9:
	.string	"FITS file is not in simple format, can't read"
	.align 32
.LC15:
	.string	"unusual bits per pixel (%d), can't read"
	.align 32
.LC16:
	.string	"Warning: FITS file has %d axes"
.LC17:
	.string	"s"
.LC18:
	.string	""
.LC19:
	.string	"only %d plane%s in this file"
	.align 32
.LC20:
	.string	"need to specify a plane using the -imagenum flag"
	.align 32
.LC22:
	.string	"warning: cannot scan max and read from stdin"
	.align 32
.LC23:
	.string	"Scanning file for scaling parameters"
.LC24:
	.string	"%f %f\n"
.LC25:
	.string	"writing PGM file"
.LC26:
	.string	"skipping image plane %d of %d"
.LC27:
	.string	"reading image plane %d of %d"
.LC28:
	.string	"writing PPM file"
.LC29:
	.string	"can't happen"
	.align 8
.LC10:
	.long 0x0,0x406fe000
	.align 8
.LC11:
	.long 0x0,0x40efffe0
	.align 8
.LC12:
	.long 0xffe00000,0x41efffff
	.align 8
.LC13:
	.long 0xe0000000,0x47efffff
	.align 8
.LC14:
	.long 0xffffffff,0x7fefffff
	.align 8
.LC21:
	.long 0xffffffff,0xffefffff
.text
	.align 4
.globl main
	.type	 main,@function
main:
	pushl %ebp
	movl %esp,%ebp
	subl $284,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 12(%ebp),%esi
	movl $0,-180(%ebp)
	movl $0,-184(%ebp)
	movl $0,-188(%ebp)
	movl $0,-192(%ebp)
	movl $0,-196(%ebp)
	addl $-8,%esp
	pushl %esi
	leal 8(%ebp),%eax
	pushl %eax
	call pnm_init
	leal -96(%ebp),%ecx
	movl %ecx,-216(%ebp)
	movl -124(%ebp),%ecx
	movl $1,%ebx
	movl $0,-88(%ebp)
	addl $16,%esp
	leal -88(%ebp),%edx
	movl %edx,-220(%ebp)
	leal -104(%ebp),%edi
	movl $_IO_stdin_,-236(%ebp)
	leal -56(%ebp),%eax
	movl %eax,-228(%ebp)
	leal -112(%ebp),%edx
	movl %edx,-212(%ebp)
	movl %ecx,-208(%ebp)
	movl $0,-204(%ebp)
	leal -72(%ebp),%eax
	movl %eax,-224(%ebp)
	cmpl 8(%ebp),%ebx
	jge .L47
	movl 4(%esi),%eax
	jmp .L166
	.align 4
.L26:
	addl $-4,%esp
	pushl $2
	pushl $.LC1
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L28
	incl %ebx
	cmpl 8(%ebp),%ebx
	je .L44
	movl -220(%ebp),%edx
	addl $-4,%esp
	pushl %edx
	pushl $.LC2
	jmp .L170
	.align 4
.L28:
	addl $-4,%esp
	pushl $3
	pushl $.LC3
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L32
	incl %ebx
	movl $1,-192(%ebp)
	cmpl 8(%ebp),%ebx
	je .L44
	movl -216(%ebp),%ecx
	addl $-4,%esp
	pushl %ecx
	jmp .L171
	.align 4
.L32:
	addl $-4,%esp
	pushl $3
	pushl $.LC5
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L36
	incl %ebx
	movl $1,-188(%ebp)
	cmpl 8(%ebp),%ebx
	je .L44
	addl $-4,%esp
	pushl %edi
.L171:
	pushl $.LC4
.L170:
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L31
	jmp .L44
	.align 4
.L36:
	addl $-4,%esp
	pushl $2
	pushl $.LC6
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L40
	movl $1,-180(%ebp)
	jmp .L31
	.align 4
.L40:
	addl $-4,%esp
	pushl $2
	pushl $.LC7
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L42
	movl $1,-184(%ebp)
	jmp .L31
	.align 4
.L42:
	addl $-4,%esp
	pushl $2
	pushl $.LC8
	movl (%esi,%ebx,4),%eax
	pushl %eax
	call pm_keymatch
	addl $16,%esp
	testl %eax,%eax
	je .L44
	movl $1,-196(%ebp)
	jmp .L31
	.align 4
.L44:
	addl $-12,%esp
	pushl $.LC0
	call pm_usage
	addl $16,%esp
.L31:
	incl %ebx
	cmpl 8(%ebp),%ebx
	jge .L47
	movl (%esi,%ebx,4),%eax
.L166:
	cmpb $45,(%eax)
	jne .L25
	cmpb $0,1(%eax)
	jne .L26
.L25:
	cmpl 8(%ebp),%ebx
	jge .L47
	movl (%esi,%ebx,4),%esi
	movl %esi,-176(%ebp)
	addl $-12,%esp
	pushl %esi
	call pm_openr
	movl %eax,-116(%ebp)
	incl %ebx
	addl $16,%esp
	jmp .L48
	.align 4
.L47:
	movl -236(%ebp),%eax
	movl %eax,-116(%ebp)
.L48:
	cmpl 8(%ebp),%ebx
	je .L49
	addl $-12,%esp
	pushl $.LC0
	call pm_usage
	addl $16,%esp
.L49:
	movl -228(%ebp),%edx
	addl $-8,%esp
	pushl %edx
	movl -116(%ebp),%ecx
	pushl %ecx
	call read_fits_header
	addl $16,%esp
	cmpl $0,-56(%ebp)
	jne .L50
	addl $-12,%esp
	pushl $.LC9
	call pm_error
	addl $16,%esp
.L50:
	movl -52(%ebp),%eax
	cmpl $8,%eax
	je .L52
	jg .L59
	cmpl $-64,%eax
	je .L56
	cmpl $-32,%eax
	je .L55
	jmp .L57
	.align 4
.L59:
	cmpl $16,%eax
	je .L53
	cmpl $32,%eax
	je .L54
	jmp .L57
	.align 4
.L52:
	fldl .LC10
	fstpl -136(%ebp)
	jmp .L51
	.align 4
.L53:
	fldl .LC11
	fstpl -136(%ebp)
	jmp .L51
	.align 4
.L54:
	fldl .LC12
	fstpl -136(%ebp)
	jmp .L51
	.align 4
.L55:
	fldl .LC13
	fstpl -136(%ebp)
	jmp .L51
	.align 4
.L56:
	fldl .LC14
	fstpl -136(%ebp)
	jmp .L51
	.align 4
.L57:
	addl $-8,%esp
	pushl %eax
	pushl $.LC15
	call pm_error
	addl $16,%esp
.L51:
	movl -48(%ebp),%edx
	leal -2(%edx),%eax
	cmpl $1,%eax
	jbe .L60
	addl $-8,%esp
	pushl %edx
	pushl $.LC16
	call pm_message
	addl $16,%esp
.L60:
	movl -44(%ebp),%eax
	movl -40(%ebp),%edx
	movl %eax,-160(%ebp)
	movl %edx,-156(%ebp)
	cmpl $2,-48(%ebp)
	jne .L61
	movl $1,-88(%ebp)
	movl $1,-164(%ebp)
	jmp .L62
	.align 4
.L61:
	movl -36(%ebp),%ecx
	movl %ecx,-164(%ebp)
.L62:
	movl -164(%ebp),%eax
	cmpl %eax,-88(%ebp)
	jle .L63
	addl $-4,%esp
	movl $.LC18,%eax
	cmpl $1,-164(%ebp)
	jle .L64
	movl $.LC17,%eax
.L64:
	pushl %eax
	movl -164(%ebp),%edx
	pushl %edx
	pushl $.LC19
	call pm_error
	addl $16,%esp
.L63:
	cmpl $3,-164(%ebp)
	je .L66
	cmpl $1,-164(%ebp)
	jle .L66
	cmpl $0,-88(%ebp)
	jne .L66
	addl $-12,%esp
	pushl $.LC20
	call pm_error
	addl $16,%esp
.L66:
	movl $20530,-168(%ebp)
	cmpl $3,-164(%ebp)
	jne .L67
	cmpl $0,-88(%ebp)
	jne .L67
	movl $20531,-168(%ebp)
.L67:
	cmpl $0,-188(%ebp)
	je .L68
	fldl -104(%ebp)
	fstpl -32(%ebp)
.L68:
	cmpl $0,-192(%ebp)
	je .L69
	fldl -96(%ebp)
	fstpl -24(%ebp)
.L69:
	cmpl $0,-180(%ebp)
	jne .L71
	fldl -32(%ebp)
	fldl .LC21
	fucompp
	fnstsw %ax
	andb $69,%ah
	cmpb $64,%ah
	je .L71
	fldl -24(%ebp)
	fldl .LC14
	fucompp
	fnstsw %ax
	andb $68,%ah
	xorb $64,%ah
	jne .L70
.L71:
	cmpl $_IO_stdin_,-116(%ebp)
	jne .L72
	addl $-12,%esp
	pushl $.LC22
	call pm_message
	addl $16,%esp
	jmp .L70
	.align 4
.L72:
	addl $-12,%esp
	pushl $.LC23
	call pm_message
	fldl -136(%ebp)
	fchs
	fldl -136(%ebp)
	fstpl -144(%ebp)
	movl -164(%ebp),%eax
	movl $1,-120(%ebp)
	addl $16,%esp
	cmpl %eax,-120(%ebp)
	jg .L172
	.align 4
.L77:
	movl -120(%ebp),%edi
	xorl %ebx,%ebx
	incl %edi
	cmpl -156(%ebp),%ebx
	jge .L79
	.align 4
.L81:
	incl %ebx
	movl %ebx,-232(%ebp)
	cmpl $0,-160(%ebp)
	jle .L80
	movl -160(%ebp),%esi
	.align 4
.L85:
	movl -212(%ebp),%edx
	addl $-4,%esp
	pushl %edx
	movl -52(%ebp),%eax
	pushl %eax
	movl -116(%ebp),%ecx
	pushl %ecx
	fstpt -256(%ebp)
	call read_val
	movl -120(%ebp),%eax
	addl $16,%esp
	fldt -256(%ebp)
	cmpl -88(%ebp),%eax
	je .L87
	cmpl $20531,-168(%ebp)
	jne .L84
.L87:
	fldl -112(%ebp)
	fcom %st(1)
	fnstsw %ax
	andb $69,%ah
	jne .L88
	fstp %st(1)
	fld %st(0)
.L88:
	fcoml -144(%ebp)
	fnstsw %ax
	andb $69,%ah
	cmpb $1,%ah
	jne .L173
	fstpl -144(%ebp)
	jmp .L84
.L173:
	fstp %st(0)
.L84:
	decl %esi
	jnz .L85
.L80:
	movl -232(%ebp),%ebx
	cmpl -156(%ebp),%ebx
	jl .L81
.L79:
	movl -116(%ebp),%edx
	addl $-12,%esp
	pushl %edx
	fstpt -256(%ebp)
	call pm_close
	fldz
	addl $16,%esp
	fldt -256(%ebp)
	fxch %st(1)
	fcompl -8(%ebp)
	fnstsw %ax
	andb $69,%ah
	jne .L92
	fldl -144(%ebp)
	fxch %st(1)
	fstpl -144(%ebp)
.L92:
	movl -176(%ebp),%edx
	addl $-12,%esp
	pushl %edx
	fstpt -256(%ebp)
	call pm_openr
	movl -228(%ebp),%ecx
	movl %eax,-116(%ebp)
	addl $-8,%esp
	pushl %ecx
	pushl %eax
	call read_fits_header
	addl $32,%esp
	fldt -256(%ebp)
	cmpl $0,-188(%ebp)
	jne .L93
	fldl -144(%ebp)
	fmull -8(%ebp)
	faddl -16(%ebp)
	jmp .L167
	.align 4
.L93:
	fldl -104(%ebp)
.L167:
	fstpl -32(%ebp)
	cmpl $0,-192(%ebp)
	jne .L95
	fld %st(0)
	fmull -8(%ebp)
	faddl -16(%ebp)
	jmp .L168
	.align 4
.L95:
	fldl -96(%ebp)
.L168:
	fstpl -24(%ebp)
	movl -164(%ebp),%edx
	movl %edi,-120(%ebp)
	cmpl %edx,%edi
	jle .L77
.L172:
	fstp %st(0)
.L70:
	movl $0,-152(%ebp)
	movl $1072693248,-148(%ebp)
	fldl -32(%ebp)
	fldl -24(%ebp)
	fucom %st(1)
	fnstsw %ax
	andb $69,%ah
	cmpb $64,%ah
	je .L98
	fildll -208(%ebp)
	fstpl -152(%ebp)
	fld %st(0)
	fsub %st(2),%st
	fdivrl -152(%ebp)
	fstpl -152(%ebp)
.L98:
	cmpl $0,-196(%ebp)
	je .L174
	addl $-12,%esp
	subl $8,%esp
	fstpl (%esp)
	subl $8,%esp
	fstpl (%esp)
	pushl $.LC24
	call printf
	movl -116(%ebp),%eax
	addl $32,%esp
	addl $-12,%esp
	pushl %eax
	call pm_close
	addl $-12,%esp
	pushl $_IO_stdout_
	call pm_close
	addl $32,%esp
	addl $-12,%esp
	pushl $0
	call exit
.L174:
	fstp %st(0)
	fstp %st(0)
	addl $-4,%esp
	pushl $12
	movl -156(%ebp),%edx
	pushl %edx
	movl -160(%ebp),%ecx
	pushl %ecx
	call pm_allocarray
	movl %eax,-172(%ebp)
	addl $16,%esp
	cmpl $20531,-168(%ebp)
	je .L159
	cmpl $20534,-168(%ebp)
	je .L159
	cmpl $20530,-168(%ebp)
	je .L161
	cmpl $20533,-168(%ebp)
	je .L161
	cmpl $20529,-168(%ebp)
	je .L165
	cmpl $20532,-168(%ebp)
	jne .L163
.L165:
	movl $20529,%eax
	jmp .L160
	.align 4
.L163:
	movl $-1,%eax
	jmp .L160
	.align 4
.L161:
	movl $20530,%eax
	jmp .L160
	.align 4
.L159:
	movl $20531,%eax
.L160:
	cmpl $20530,%eax
	je .L101
	cmpl $20531,%eax
	je .L131
	jmp .L157
	.align 4
.L101:
	addl $-12,%esp
	pushl $.LC25
	call pm_message
	movl -88(%ebp),%eax
	movl $1,-120(%ebp)
	addl $16,%esp
	cmpl %eax,-120(%ebp)
	jg .L100
	.align 4
.L105:
	cmpl %eax,-120(%ebp)
	je .L106
	movl -164(%ebp),%eax
	addl $-4,%esp
	pushl %eax
	movl -120(%ebp),%edx
	pushl %edx
	pushl $.LC26
	jmp .L169
	.align 4
.L106:
	cmpl $1,-164(%ebp)
	jle .L107
	movl -164(%ebp),%ecx
	addl $-4,%esp
	pushl %ecx
	movl -120(%ebp),%eax
	pushl %eax
	pushl $.LC27
.L169:
	call pm_message
	addl $16,%esp
.L107:
	xorl %ebx,%ebx
	cmpl -156(%ebp),%ebx
	jge .L104
	.align 4
.L112:
	leal 1(%ebx),%edx
	movl %edx,-232(%ebp)
	cmpl $0,-160(%ebp)
	jle .L111
	fldz
	movl -160(%ebp),%esi
	xorl %edi,%edi
	.align 4
.L116:
	movl -212(%ebp),%ecx
	addl $-4,%esp
	pushl %ecx
	movl -52(%ebp),%eax
	pushl %eax
	movl -116(%ebp),%eax
	pushl %eax
	fstpt -256(%ebp)
	call read_val
	fldl -112(%ebp)
	fmull -8(%ebp)
	faddl -16(%ebp)
	fsubl -32(%ebp)
	fldl -152(%ebp)
	fmulp %st,%st(1)
	fildll -208(%ebp)
	addl $16,%esp
	fldt -256(%ebp)
	fxch %st(2)
	fcom %st(1)
	fnstsw %ax
	andb $69,%ah
	cmpb $1,%ah
	jne .L119
	fstp %st(1)
	fcom %st(1)
	fnstsw %ax
	andb $69,%ah
	cmpb $1,%ah
	je .L175
	jmp .L120
	.align 4
.L119:
	fxch %st(1)
	fcomp %st(2)
	fnstsw %ax
	andb $69,%ah
	cmpb $1,%ah
	je .L176
.L120:
	fildll -208(%ebp)
	fcom %st(1)
	fnstsw %ax
	andb $69,%ah
	jne .L177
	fstp %st(0)
	jmp .L121
.L177:
	fstp %st(1)
.L121:
	fnstcw -82(%ebp)
	movw -82(%ebp),%cx
	orw $3072,%cx
	movw %cx,-84(%ebp)
	fldcw -84(%ebp)
	fistpll -80(%ebp)
	movl -80(%ebp),%eax
	movl -76(%ebp),%edx
	fldcw -82(%ebp)
	movl %eax,%edx
	jmp .L118
.L175:
.L176:
	fstp %st(0)
	xorl %edx,%edx
.L118:
	movl -120(%ebp),%eax
	cmpl -88(%ebp),%eax
	jne .L115
	movl -172(%ebp),%ecx
	movl (%ecx,%ebx,4),%eax
	movl $0,(%eax,%edi)
	movl (%ecx,%ebx,4),%eax
	movl $0,4(%eax,%edi)
	movl (%ecx,%ebx,4),%eax
	movl %edx,8(%eax,%edi)
	.align 4
.L115:
	addl $12,%edi
	decl %esi
	jnz .L116
	fstp %st(0)
.L111:
	movl -232(%ebp),%ebx
	cmpl -156(%ebp),%ebx
	jl .L112
.L104:
	movl -88(%ebp),%eax
	incl -120(%ebp)
	cmpl %eax,-120(%ebp)
	jle .L105
	jmp .L100
	.align 4
.L131:
	addl $-12,%esp
	pushl $.LC28
	call pm_message
	movl -164(%ebp),%eax
	movl $1,-120(%ebp)
	addl $16,%esp
	cmpl %eax,-120(%ebp)
	jg .L100
	.align 4
.L135:
	movl -164(%ebp),%edx
	addl $-4,%esp
	pushl %edx
	movl -120(%ebp),%ecx
	pushl %ecx
	pushl $.LC27
	call pm_message
	xorl %ebx,%ebx
	addl $16,%esp
	cmpl -156(%ebp),%ebx
	jge .L134
	.align 4
.L139:
	leal 1(%ebx),%eax
	movl %eax,-232(%ebp)
	cmpl $0,-160(%ebp)
	jle .L138
	movl -120(%ebp),%edx
	fldz
	movl -160(%ebp),%esi
	sall $2,%edx
	movl %edx,-200(%ebp)
	xorl %edi,%edi
	.align 4
.L143:
	movl -212(%ebp),%ecx
	addl $-4,%esp
	pushl %ecx
	movl -52(%ebp),%eax
	pushl %eax
	movl -116(%ebp),%eax
	pushl %eax
	fstpt -256(%ebp)
	call read_val
	movl -172(%ebp),%edx
	fldl -112(%ebp)
	fmull -8(%ebp)
	movl (%edx,%ebx,4),%eax
	fldl -152(%ebp)
	fxch %st(1)
	movl (%eax,%edi),%eax
	faddl -16(%ebp)
	movl %eax,-68(%ebp)
	movl (%edx,%ebx,4),%eax
	addl $16,%esp
	fsubl -32(%ebp)
	movl 4(%eax,%edi),%eax
	movl %eax,-64(%ebp)
	fmulp %st,%st(1)
	movl (%edx,%ebx,4),%eax
	fldt -256(%ebp)
	fildll -208(%ebp)
	movl 8(%eax,%edi),%eax
	movl %eax,-60(%ebp)
	fcom %st(2)
	fnstsw %ax
	andb $69,%ah
	jne .L146
	fstp %st(0)
	fcom %st(1)
	fnstsw %ax
	andb $69,%ah
	je .L178
	jmp .L147
	.align 4
.L146:
	fcomp %st(1)
	fnstsw %ax
	andb $69,%ah
	cmpb $1,%ah
	je .L179
.L147:
	fildll -208(%ebp)
	fcom %st(2)
	fnstsw %ax
	andb $69,%ah
	jne .L180
	fstp %st(0)
	fxch %st(1)
	movl -224(%ebp),%ecx
	movl -200(%ebp),%eax
	fnstcw -82(%ebp)
	movw -82(%ebp),%dx
	orw $3072,%dx
	movw %dx,-84(%ebp)
	fldcw -84(%ebp)
	fistpll -264(%ebp)
	fldcw -82(%ebp)
	movl -264(%ebp),%edx
	movl %edx,(%eax,%ecx)
	jmp .L145
.L180:
	fstp %st(2)
	fxch %st(1)
	fnstcw -82(%ebp)
	movw -82(%ebp),%cx
	orw $3072,%cx
	movw %cx,-84(%ebp)
	fldcw -84(%ebp)
	fistpll -264(%ebp)
	fldcw -82(%ebp)
	movl -264(%ebp),%ecx
	movl -224(%ebp),%eax
	movl -200(%ebp),%edx
	movl %ecx,(%edx,%eax)
	jmp .L145
.L178:
.L179:
	fstp %st(1)
	movl -224(%ebp),%eax
	movl -200(%ebp),%edx
	movl $0,(%edx,%eax)
.L145:
	movl -172(%ebp),%ecx
	movl -68(%ebp),%eax
	movl (%ecx,%ebx,4),%edx
	movl %eax,(%edx,%edi)
	movl (%ecx,%ebx,4),%edx
	movl -64(%ebp),%eax
	movl %eax,4(%edx,%edi)
	movl (%ecx,%ebx,4),%edx
	movl -60(%ebp),%eax
	movl %eax,8(%edx,%edi)
	addl $12,%edi
	decl %esi
	jnz .L143
	fstp %st(0)
	.align 4
.L138:
	movl -232(%ebp),%ebx
	cmpl -156(%ebp),%ebx
	jl .L139
.L134:
	movl -164(%ebp),%eax
	incl -120(%ebp)
	cmpl %eax,-120(%ebp)
	jle .L135
	jmp .L100
	.align 4
.L157:
	addl $-12,%esp
	pushl $.LC29
	call pm_error
	addl $16,%esp
.L100:
	movl -184(%ebp),%edx
	addl $-4,%esp
	pushl %edx
	movl -168(%ebp),%ecx
	pushl %ecx
	movl -124(%ebp),%eax
	pushl %eax
	movl -156(%ebp),%edx
	pushl %edx
	movl -160(%ebp),%ecx
	pushl %ecx
	movl -172(%ebp),%eax
	pushl %eax
	pushl $_IO_stdout_
	call pnm_writepnm
	movl -156(%ebp),%edx
	addl $32,%esp
	addl $-8,%esp
	pushl %edx
	movl -172(%ebp),%ecx
	pushl %ecx
	call pm_freearray
	movl -116(%ebp),%eax
	addl $-12,%esp
	pushl %eax
	call pm_close
	addl $32,%esp
	addl $-12,%esp
	pushl $_IO_stdout_
	call pm_close
	addl $-12,%esp
	pushl $0
	call exit
.Lfe1:
	.size	 main,.Lfe1-main
.section	.rodata
.LC30:
	.string	"EOF / read error"
.LC31:
	.string	"Strange bitpix in read_value"
.text
	.align 4
	.type	 read_val,@function
read_val:
	pushl %ebp
	movl %esp,%ebp
	subl $44,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 8(%ebp),%esi
	movl 12(%ebp),%eax
	cmpl $8,%eax
	je .L183
	jg .L227
	cmpl $-64,%eax
	je .L216
	cmpl $-32,%eax
	je .L207
	jmp .L225
	.align 4
.L227:
	cmpl $16,%eax
	je .L187
	cmpl $32,%eax
	je .L196
	jmp .L225
	.align 4
.L183:
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L184
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L185
	.align 4
.L184:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L185:
	cmpl $-1,%ebx
	jne .L186
	addl $-12,%esp
	pushl $.LC30
	call pm_error
.L186:
	movl %ebx,-4(%ebp)
	fildl -4(%ebp)
	jmp .L228
	.align 4
.L187:
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L188
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L189
	.align 4
.L188:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L189:
	cmpl $-1,%ebx
	jne .L190
	addl $-12,%esp
	pushl $.LC30
	call pm_error
	addl $16,%esp
.L190:
	movb %bl,-24(%ebp)
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L191
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L192
	.align 4
.L191:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L192:
	cmpl $-1,%ebx
	jne .L193
	addl $-12,%esp
	pushl $.LC30
	call pm_error
.L193:
	movl -24(%ebp),%ecx
	movzbl %bl,%eax
	sall $8,%eax
	xorb %ch,%ch
	orl %eax,%ecx
	movl %ecx,-24(%ebp)
	movb -24(%ebp),%al
	testb %al,%al
	jge .L194
	movzbl %al,%edx
	sall $8,%edx
	shrl $8,%ecx
	movzbl %cl,%eax
	orl $-65536,%eax
	jmp .L229
	.align 4
.L194:
	movzbl %al,%edx
	sall $8,%edx
	shrl $8,%ecx
	movzbl %cl,%eax
.L229:
	orl %eax,%edx
	movl %edx,-4(%ebp)
	fildl -4(%ebp)
	movl 16(%ebp),%edx
	fstpl (%edx)
	jmp .L182
	.align 4
.L196:
	xorl %edi,%edi
	leal -24(%ebp),%eax
	movl %eax,-28(%ebp)
	.align 4
.L200:
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L201
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L202
	.align 4
.L201:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L202:
	cmpl $-1,%ebx
	jne .L203
	addl $-12,%esp
	pushl $.LC30
	call pm_error
	addl $16,%esp
.L203:
	movl -28(%ebp),%edx
	movb %bl,(%edi,%edx)
	incl %edi
	cmpl $3,%edi
	jle .L200
	movzbl -24(%ebp),%ecx
	sall $24,%ecx
	leal -24(%ebp),%edx
	movzbl 1(%edx),%eax
	sall $16,%eax
	orl %eax,%ecx
	movzbl 2(%edx),%eax
	sall $8,%eax
	orl %eax,%ecx
	movzbl 3(%edx),%eax
	orl %eax,%ecx
	movl %ecx,-4(%ebp)
	fildl -4(%ebp)
	movl 16(%ebp),%eax
	fstpl (%eax)
.L207:
	xorl %edi,%edi
	leal -24(%ebp),%edx
	movl %edx,-28(%ebp)
	.align 4
.L211:
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L212
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L213
	.align 4
.L212:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L213:
	cmpl $-1,%ebx
	jne .L214
	addl $-12,%esp
	pushl $.LC30
	call pm_error
	addl $16,%esp
.L214:
	movl -28(%ebp),%eax
	movb %bl,(%edi,%eax)
	incl %edi
	cmpl $3,%edi
	jle .L211
	flds -24(%ebp)
	movl 16(%ebp),%edx
	fstpl (%edx)
	jmp .L182
	.align 4
.L216:
	xorl %edi,%edi
	leal -24(%ebp),%eax
	movl %eax,-28(%ebp)
	.align 4
.L220:
	movl 4(%esi),%eax
	cmpl 8(%esi),%eax
	jb .L221
	addl $-12,%esp
	pushl %esi
	call __uflow
	addl $16,%esp
	movl %eax,%ebx
	jmp .L222
	.align 4
.L221:
	movzbl (%eax),%ebx
	incl 4(%esi)
.L222:
	cmpl $-1,%ebx
	jne .L223
	addl $-12,%esp
	pushl $.LC30
	call pm_error
	addl $16,%esp
.L223:
	movl -28(%ebp),%edx
	movb %bl,(%edi,%edx)
	incl %edi
	cmpl $7,%edi
	jle .L220
	fldl -24(%ebp)
.L228:
	movl 16(%ebp),%eax
	fstpl (%eax)
	jmp .L182
	.align 4
.L225:
	addl $-12,%esp
	pushl $.LC31
	call pm_error
.L182:
	leal -56(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe2:
	.size	 read_val,.Lfe2-read_val
.section	.rodata
.LC34:
	.string	"SIMPLE = %c"
.LC35:
	.string	"BITPIX = %d"
.LC36:
	.string	"NAXIS = %d"
.LC37:
	.string	"NAXIS1 = %d"
.LC38:
	.string	"NAXIS2 = %d"
.LC39:
	.string	"NAXIS3 = %d"
.LC40:
	.string	"DATAMIN = %lf"
.LC41:
	.string	"DATAMAX = %lf"
.LC42:
	.string	"BZERO = %lf"
.LC43:
	.string	"BSCALE = %lf"
.LC44:
	.string	"END "
	.align 8
.LC32:
	.long 0xffffffff,0xffefffff
	.align 8
.LC33:
	.long 0xffffffff,0x7fefffff
.text
	.align 4
	.type	 read_fits_header,@function
read_fits_header:
	pushl %ebp
	movl %esp,%ebp
	subl $108,%esp
	pushl %edi
	pushl %esi
	pushl %ebx
	movl 12(%ebp),%esi
	movl $0,-88(%ebp)
	movl $0,40(%esi)
	movl $0,44(%esi)
	movl $0,48(%esi)
	movl $1072693248,52(%esi)
	fldl .LC32
	fstpl 24(%esi)
	fldl .LC33
	fstpl 32(%esi)
	movl $0,(%esi)
	leal -80(%ebp),%ebx
	leal -81(%ebp),%eax
	movl %eax,-92(%ebp)
	.align 4
.L233:
	movl $35,%edi
	.align 4
.L237:
	addl $-8,%esp
	leal -80(%ebp),%eax
	pushl %eax
	movl 8(%ebp),%eax
	pushl %eax
	call read_card
	movl -92(%ebp),%eax
	addl $-4,%esp
	pushl %eax
	pushl $.LC34
	leal -80(%ebp),%eax
	pushl %eax
	call sscanf
	addl $32,%esp
	cmpl $1,%eax
	jne .L238
	movb -81(%ebp),%al
	cmpb $84,%al
	je .L240
	cmpb $116,%al
	jne .L236
.L240:
	movl $1,(%esi)
	jmp .L236
	.align 4
.L238:
	addl $-4,%esp
	leal 4(%esi),%eax
	pushl %eax
	pushl $.LC35
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 8(%esi),%eax
	pushl %eax
	pushl $.LC36
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 12(%esi),%eax
	pushl %eax
	pushl $.LC37
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 16(%esi),%eax
	pushl %eax
	pushl $.LC38
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 20(%esi),%eax
	pushl %eax
	pushl $.LC39
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 24(%esi),%eax
	pushl %eax
	pushl $.LC40
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 32(%esi),%eax
	pushl %eax
	pushl $.LC41
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 40(%esi),%eax
	pushl %eax
	pushl $.LC42
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	leal 48(%esi),%eax
	pushl %eax
	pushl $.LC43
	pushl %ebx
	call sscanf
	addl $16,%esp
	cmpl $1,%eax
	je .L236
	addl $-4,%esp
	pushl $4
	pushl $.LC44
	pushl %ebx
	call strncmp
	addl $16,%esp
	testl %eax,%eax
	jne .L236
	movl $1,-88(%ebp)
.L236:
	decl %edi
	jns .L237
	cmpl $0,-88(%ebp)
	je .L233
	leal -120(%ebp),%esp
	popl %ebx
	popl %esi
	popl %edi
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe3:
	.size	 read_fits_header,.Lfe3-read_fits_header
.section	.rodata
.LC45:
	.string	"error reading header"
.text
	.align 4
	.type	 read_card,@function
read_card:
	pushl %ebp
	movl %esp,%ebp
	subl $8,%esp
	movl 8(%ebp),%eax
	movl 12(%ebp),%edx
	pushl %eax
	pushl $80
	pushl $1
	pushl %edx
	call fread
	addl $16,%esp
	testl %eax,%eax
	jne .L264
	addl $-12,%esp
	pushl $.LC45
	call pm_error
.L264:
	movl %ebp,%esp
	popl %ebp
	ret
.Lfe4:
	.size	 read_card,.Lfe4-read_card
	.ident	"GCC: (GNU) 2.95.2 19991024 (release)"
