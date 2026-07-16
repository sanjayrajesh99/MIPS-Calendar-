box:	.struct
ul:	.byte	0 # upper left
top:	.byte	0
ur:	.byte	0 # upper right
left:	.byte	0
middle:	.byte	0
right:	.byte	0
ll:	.byte	0 # lower left
bot:	.byte	0 # bottom
lr:	.byte	0 # lower right
	.data
boxd:	.ascii	"ÉÍ»"
	.ascii	"º º"
	.ascii	"ÈÍ¼"
boxs:	.ascii	"ÚÄ¿"
	.ascii	"³ ³"
	.ascii	"ÀÄÙ"
mouse.int	=	4
md:	.struct
x:	.half	0
y:	.half	0
shift:	.byte	0
con:	.byte	0
wheel:	.half	0
	.data
mouse:		.struct 0xa0000018	# { start from mouse base address
flags:		.byte 0
mask:		.byte 0
		.half 0
		.word 0
move:		.word 0,0
down:		.word 0,0
up:		.word 0,0
wheel:		.word 0,0
wheeldown:	.word 0,0
wheelup:	.word 0,0
		.data	
mouseFlag:	.struct		# enum mo
move		= 1
down		= 2
up		= 4
wheel		= 8
wheeldown	= 16
wheelup		= 32
		.data
keyboard:	.struct 0xa0000000	#{ start from hardware base address
flags:		.byte 0
mask:		.byte 0
		.half 0
keypress: 	.byte 0,0,0
presscon: 	.byte 0
keydown:	.half 0
shiftdown:	.byte 0
downcon:	.byte 0
keyup:		.half 0
upshift:	.byte 0
upcon:		.byte 0
		.data
keyboardFlag:	.struct
press:		= 1
down:		= 2
up:		= 4
		.data
keycode:	.struct
LEFT_ARROW 	= 37
UP_ARROW 	= 38
RIGHT_ARROW 	= 39
DOWN_ARROW 	= 40
		.data
timer:		.struct 0xa0000050 	
flags:		.byte 0
mask:		.byte 0
		.half 0
t1:		.word 0
t2:		.word 0
t3:		.word 0
t4:		.word 0
t5:		.word 0
t6:		.word 0
t7:		.word 0			
		.data
space4:	.asciiz "    "
	.align 3
times:	.double	0,0
	.double 0,0.125
	.double 0,0.25
	.double	0,0.5
	.double	0,1.0
	.double	0,2.0
	.double	0,5.0
	.double	0,10.0
	.globl main   		
num0:	.word	z0,z1,z2,z3,z4,z5
z0:	.asciiz	" ÛÛÛ  "  	
z1:	.asciiz	"Û   Û "  
z2:	.asciiz	"Û  ÛÛ "   
z3:	.asciiz	"Û Û Û "   
z4:	.asciiz	"ÛÛ  Û "   
z5:	.asciiz	" ÛÛÛ  "   
num1:	.word	o0,o1,o2,o3,o4,o5
o0:	.asciiz	"    Û "  	
o1:	.asciiz	"    Û "  
o2:	.asciiz	"    Û "   
o3:	.asciiz	"    Û "   
o4:	.asciiz	"    Û "   
o5:	.asciiz	"    Û "   
num2:	.word	t0,t1,t2,t3,t4,t5
t0:	.asciiz	"ßßßßÛ "  	
t1:	.asciiz	"    Û "  
t2:	.asciiz	"    Û "   
t3:	.asciiz	"Ûßßßß "   
t4:	.asciiz	"Û     "   
t5:	.asciiz	"ÛÜÜÜÜ "  
num3:	.word	th0,th1,th2,th3,th4,th5
th0:	.asciiz	"ßßßßÛ "  	
th1:	.asciiz	"    Û "  
th2:	.asciiz	"    Û "   
th3:	.asciiz	"ßßßßÛ "   
th4:	.asciiz	"    Û "   
th5:	.asciiz	"ÜÜÜÜÛ "  
num4:	.word	f0,f1,f2,f3,f4,f5
f0:	.asciiz	"Û   Û "  	
f1:	.asciiz	"Û   Û "  
f2:	.asciiz	"Û   Û "   
f3:	.asciiz	"ßßßßÛ "   
f4:	.asciiz	"    Û "   
f5:	.asciiz	"    Û "  
num5:	.word	fi0,fi1,fi2,fi3,fi4,fi5
fi0:	.asciiz	"Ûßßßß "  	
fi1:	.asciiz	"Û     "  
fi2:	.asciiz	"Û     "   
fi3:	.asciiz	"ßßßßÛ "   
fi4:	.asciiz	"    Û "   
fi5:	.asciiz	"ÜÜÜÜÛ "  
num6:	.word	s0,s1,s2,s3,s4,s5
s0:	.asciiz	"Ûßßßß "  	
s1:	.asciiz	"Û     "  
s2:	.asciiz	"Û     "   
s3:	.asciiz	"ÛßßßÛ "   
s4:	.asciiz	"Û   Û "   
s5:	.asciiz	"ÛÜÜÜÛ "  
num7:	.word	se0,se1,se2,se3,se4,se5
se0:	.asciiz	"ßßßßÛ "  	
se1:	.asciiz	"    Û "  
se2:	.asciiz	"    Û "   
se3:	.asciiz	"    Û "   
se4:	.asciiz	"    Û "   
se5:	.asciiz	"    Û "   
num8:	.word	e0,e1,e2,e3,e4,e5
e0:	.asciiz	"ÛßßßÛ "  	
e1:	.asciiz	"Û   Û "  
e2:	.asciiz	"Û   Û "   
e3:	.asciiz	"ÛßßßÛ "   
e4:	.asciiz	"Û   Û "   
e5:	.asciiz	"ÛÜÜÜÛ "   
num9:	.word	n0,n1,n2,n3,n4,n5
n0:	.asciiz	"ÛßßßÛ "  	
n1:	.asciiz	"Û   Û "  
n2:	.asciiz	"Û   Û "   
n3:	.asciiz	"ßßßßÛ "   
n4:	.asciiz	"    Û "   
n5:	.asciiz	"ÜÜÜÜÛ "   
bncolon:	.word	co0,co1,co2,co3,co4,co5
co0:	.asciiz	"   "  	
co1:	.asciiz	" Ü "  
co2:	.asciiz	" Û "   
co3:	.asciiz	"   "     
co4:	.asciiz	" Û "   
co5:	.asciiz	" ß "   
top:	.ascii	"ÉÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍ»\n"
	.asciiz	"º Sun ³ Mon ³ Tue ³ Wed ³ Thu ³ Fri ³ Sat º\n"
div:	.asciiz	"ÇÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ¶\n"
body:	.asciiz	"º     ³     ³     ³     ³     ³     ³     º\n"
bot:	.asciiz	"ÈÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍ¼"
spac:	.ascii	"                                           \n"
	.asciiz	"                                           \n"

january:	.asciiz	"January "
february:	.asciiz	"February "
march:	.asciiz	"March    "
april:	.asciiz	"April    "
maay:	.asciiz	"May      "
june:	.asciiz	"June     "
july:	.asciiz	"July     "
august:	.asciiz	"August   "
ra:	.asciiz	"¯"
la:	.asciiz	"®"
da:	.asciiz	"_"
ua:	.asciiz	"^"
september:	.asciiz	"September"
october:	.asciiz	"October  "
november:	.asciiz	"November "
december:	.asciiz	"December "
coma:	.asciiz	", "
space:	.asciiz	" "
colon:	.asciiz	":"
antim:	.asciiz	" A.M. \n"
postm:	.asciiz	" P.M. \n"
	.text
main:	syscall	$date_time
	.extern	year,2
	.extern	month,1
	.extern	day,1
	.extern	hour,1
	.extern	bnh,1		#big num hour 10
	.extern	bnh1,1		#big num hour 1
	.extern	min,1
	.extern	bnm,1		#big num min 10
	.extern	bnm1,1		#big num min 1
	.extern	sec,1
	.extern	no_weeks,1
	.extern	no_days,1
	.extern	starting_day,1
	.extern	mnum,4
	.extern	am_pm,1
	.extern	byear,2
	.extern	bmonth,1
	jal	get_time
	jal	months
	syscall	$print_string
	la	$a0,space
	syscall	$print_string
	jal	days
	syscall	$print_int
	la	$a0,coma
	syscall	$print_string
	jal	years
	syscall	$print_int
	la	$a0,space
	syscall	$print_string
	jal	hours
	syscall	$print_int
	la	$a0,colon
	syscall	$print_string
	jal	minute
	syscall	$print_int
	jal	meridiem
	syscall	$print_string
	jal	daynum
	jal	no_week
	jal	calender
	jal	numberinput
	jal	bignum
	jal	buttons
	jal	doublebox
	jal	monthbox
	jal	yearbox
	j	keycheck


	b	exit
get_time:
	syscall	$date_time
	mov	$t0,$v1
	srl	$t1,$t0,9
	sh	$t1,year($gp)
	srl	$t1,$t0,5
	andi	$t1,$t1,15
	sb	$t1,month($gp)
	andi	$t1,$t0,31
	sb	$t1,day($gp)
	mov	$t0,$v0
	srl	$t1,$t0,27
	sb	$t1,hour($gp)
	srl	$t1,$t0,21
	andi	$t1,$t1,63
	sb	$t1,min($gp)
	srl	$t1,$t0,15
	andi	$t1,$t1,63
	sb	$t1,sec($gp)
	jr	$ra

months:	li	$t7,1
	lb	$t2,month($gp)
	beq	$t7,$t2,jan
	li	$t7,2
	beq	$t7,$t2,feb
	li	$t7,3
	beq	$t7,$t2,mar
	li	$t7,4
	beq	$t7,$t2,apr
	li	$t7,5
	beq	$t7,$t2,may
	li	$t7,6
	beq	$t7,$t2,jun
	li	$t7,7
	beq	$t7,$t2,jul
	li	$t7,8
	beq	$t7,$t2,aug
	li	$t7,9
	beq	$t7,$t2,sep
	li	$t7,10
	beq	$t7,$t2,oct
	li	$t7,11
	beq	$t7,$t2,nov
	li	$t7,12
	beq	$t7,$t2,dec


jan:	la	$a0,january
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

feb:	la	$a0,february
	lh	$t0,year($gp)
	div	$t0,4
	mfhi	$t0
	beqz	$t0,leapyear
	li	$t0,28
	sb	$t0,no_days($gp)
	jr	$ra

leapyear:
	li	$t0,29
	sb	$t0,no_days($gp)
	jr	$ra

mar:	la	$a0,march
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

apr:	la	$a0,april
	li	$t0,30
	sb	$t0,no_days($gp)
	jr	$ra

may:	la	$a0,maay
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

jun:	la	$a0,june
	li	$t0,30
	sb	$t0,no_days($gp)
	jr	$ra

jul:	la	$a0,july
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

aug:	la	$a0,august
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

sep:	la	$a0,september
	li	$t0,30
	sb	$t0,no_days($gp)
	jr	$ra

oct:	la	$a0,october
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

nov:	la	$a0,november
	li	$t0,30
	sb	$t0,no_days($gp)
	jr	$ra

dec:	la	$a0,december
	li	$t0,31
	sb	$t0,no_days($gp)
	jr	$ra

days:	lb	$a0,day($gp)
	jr	$ra

years:	lh	$a0,year($gp)
	jr	$ra

hours:	lb	$t4,hour($gp)
	bgt	$t4,12,pm
	div	$t4,10
	mfhi	$t2
	mflo	$t1
	sb	$t1,bnh($gp)
	sb	$t2,bnh1($gp)	
	li	$t1,0
	sb	$t1,am_pm($gp)
	mov	$a0,$t4
	jr	$ra

pm:	li	$t1,1
	sb	$t1,am_pm($gp)
	li	$t7,12
	sub	$a0,$t4,$t7
	div	$t4,10
	mflo	$t1
	mfhi	$t2
	
	sb	$t1,bnh($gp)
	sb	$t2,bnh1($gp)

	jr	$ra

minute:	
	lb	$a0,min($gp)
	div	$a0,10
	mfhi	$t1
	mflo	$t0
	sb	$t0,bnm($gp)
	sb	$t1,bnm1($gp)
	lb	$a0,min($gp)
	jr	$ra

sec:	lb	$a0,sec($gp)
	jr	$ra

meridiem:
	lb	$t1,am_pm($gp)
	beq	$t1,1,pmm
	la	$a0,antim
	jr	$ra

pmm:	la	$a0,postm
	jr	$ra

daynum:	
	lb	$t0,month($gp)#A
	lh	$t1,year($gp)#NewYear
	li	$t6,1
	li	$t7,2
	beq	$t0,$t6,lor2
	beq	$t0,$t7,lor2
	sub	$t0,$t0,$t7
	b	c1
	

lor2:
	addi	$t0,$t0,10
	sub	$t1,$t1,$t6

c1:	li	$t2,1#B
	mul	$t3,$t0,13
	sub	$t3,$t3,$t6
	div	$t3,$t3,5#W 
	div	$t1,100
	mfhi	$t4#C
	mflo	$t5#D
	div	$t6,$t4,4#X
	div	$t7,$t5,4#Y
	add	$t8,$t3,$t6
	add	$t8,$t8,$t7
	add	$t8,$t8,$t2
	add	$t8,$t8,$t4
	mul	$t9,$t5,2
	sub	$t8,$t8,$t9#Z
	div	$t8,7
	mfhi	$t9

	bltz	$t9,add7
	sb	$t9,starting_day($gp)
	jr	$ra


add7:	addi	$t9,$t9,7
	sb	$t9,starting_day($gp)
	jr	$ra

no_week:
	lb	$t0,starting_day($gp)
	lb	$t1,no_days($gp)
	add	$t2,$t0,$t1
	div	$t2,7
	mflo	$t3
	mfhi	$t4
	sb	$t3,no_weeks($gp)
	bnez	$t4,add_1
	jr	$ra

add_1:
	addi	$t3,$t3,1
	sb	$t3,no_weeks($gp)
	jr	$ra

calender:
	li	$a0,0
	li	$a1,1
	syscall	$xy
	la	$a0,top
	syscall	$print_string
	lb	$t0,no_weeks($gp)
	li	$t7,0
rows:
	beq	$t0,$t7,bottom
	la	$a0,div
	syscall	$print_string
	la	$a0,body
	syscall	$print_string
	addi	$t7,$t7,1
	b	rows

bottom:
	la	$a0,bot
	syscall	$print_string
	ble	$t0,8,spaces
	jr	$ra

spaces:	addi	$t0,1
	la	$a0,spac
	syscall	$print_string
	ble	$t0,7,spaces
	jr	$ra

numberinput:
	lb	$t0,starting_day($gp)
	lb	$t1,no_days($gp)
	li	$t2,1#print date
	li	$t4,4
loop:
	bgt	$t2,$t1,nexit
	sub	$t3,$t2,1
	div	$t3,7
	mfhi	$t3
	mul	$t3,$t3,6
	addi	$t3,$t3,1
	mul	$t8,$t0,6
	add	$t3,$t3,$t8
back:	bge	$t3,43,c3
	mov	$a0,$t3
	mov	$a1,$t4
	syscall	$xy
	mov	$a0,$t2
	syscall	$print_int
	addi	$t2,$t2,1	
	beq	$t3,37,c2
	b	loop

c2:	addi	$t4,$t4,2
	b	loop

c3:	sub	$t7,$t3,37
	div	$t7,7
	mflo	$t6
	mul	$t6,$t6,6
	addi	$t3,$t6,1
	b	back

nexit:	jr	$ra

bignum:
	addi	$sp,$sp,-4
	sw	$ra,0($sp)

	lb	$t0,bnh($gp)
	lb	$t1,bnh1($gp)
	lb	$t2,bnm($gp)
	lb	$t3,bnm1($gp)
	mov	$t4,$t0
	li	$a0,44
	li	$a1,4
	jal	numcheck
	mov	$t4,$t1
	li	$a0,50
	li	$a1,4
	jal	numcheck
	li	$a0,56
	li	$a1,4
	jal	bcolon
	mov	$t4,$t2
	li	$a0,60
	li	$a1,4
	jal	numcheck
	mov	$t4,$t3
	li	$a0,66
	li	$a1,4
	jal	numcheck
	
	lw	$ra,0($sp)
	addi	$sp,$sp,4
	jr	$ra


numcheck:
	beq	$t4,0,zero
	beq	$t4,1,one
	beq	$t4,2,two
	beq	$t4,3,three
	beq	$t4,4,four
	beq	$t4,5,five
	beq	$t4,6,six
	beq	$t4,7,seven
	beq	$t4,8,eight
	beq	$t4,9,nine

zero:
	li	$t5,0
	la	$t7,num0
l0:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l0

one:
	li	$t5,0
	la	$t7,num1
l1:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l1

two:
	li	$t5,0
	la	$t7,num2
l2:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l2

three:
	li	$t5,0
	la	$t7,num3
l3:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l3

four:
	li	$t5,0
	la	$t7,num4
l4:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l4

five:
	li	$t5,0
	la	$t7,num5
l5:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l5

six:
	li	$t5,0
	la	$t7,num6
l6:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l6

seven:
	li	$t5,0
	la	$t7,num7
l7:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l7

eight:
	li	$t5,0
	la	$t7,num8
l8:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l8

nine:
	li	$t5,0
	la	$t7,num9
l9:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l9

bcolon:
	li	$t5,0
	la	$t7,bncolon
l11:	beq	$t5,6,return
	syscall	$xy
	mov	$t8,$a0
	lw	$a0,0($t7)
	syscall	$print_string
	mov	$a0,$t8
	addi	$a1,$a1,1
	addi	$t5,$t5,1
	addi	$t7,$t7,4
	j	l11

	
return:	jr	$ra

box.draw:
	mov	$t9,$a0 # save x for re-use
	syscall $xy #
	lb	$a0,box.ul($s0)
	syscall $print_char
	lb	$a0,box.top($s0)
	mov	$t0,$a2
	b 	2f
1: 	syscall $print_char
	addi	$t0,$t0,-1
2: 	bgtz	$t0,1b
	lb	$a0,box.ur($s0)
	syscall $print_char
	mov	$a0,$t9
	addi	$a1,$a1,1
	syscall $xy
	b	4f
3: 	lb	$a0,box.left($s0)
	syscall	$print_char
	lb	$a0,box.middle($s0)#
	mov	$t0,$a2
	b 	2f
1: 	syscall	$print_char
	addi	$t0,$t0,-1
2: 	bgtz	$t0,1b
	lb	$a0,box.right($s0)
	syscall	$print_char
	mov	$a0,$t9
	addi	$a1,$a1,1
	syscall	$xy
	addi	$a3,$a3,-1
4: 	bgtz	$a3,3b
	lb	$a0,box.ll($s0)
	syscall	$print_char
	lb	$a0,box.bot($s0)
	mov	$t0,$a2
	b	2f
1: 	syscall $print_char
	addi	$t0,$t0,-1
2: 	bgtz	$t0,1b
	lb	$a0,box.lr($s0)
	syscall $print_char
	jr	$ra

buttons:
	addi	$sp,$sp,-4
	sw	$ra,0($sp)
#Month
	li	$a0,5
	li	$a1,19
	li	$a2,9
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
#year
	li	$a0,33
	li	$a1,19
	li	$a2,4
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
	
	lw	$ra,0($sp)
	addi	$sp,$sp,4
	jr	$ra

doublebox:
	addi	$sp,$sp,-4
	sw	$ra,0($sp)
	li	$a0,2
	li	$a1,19
	li	$a2,1
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
	li	$a0,3
	li	$a1,20
	syscall	$xy
	la	$a0,la
	syscall	$print_string

	li	$a0,16
	li	$a1,19
	li	$a2,1
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
	li	$a0,17
	li	$a1,20
	syscall	$xy
	la	$a0,ra
	syscall	$print_string

	li	$a0,30
	li	$a1,19
	li	$a2,1
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
	li	$a0,31
	li	$a1,20
	syscall	$xy
	la	$a0,da
	syscall	$print_string

	li	$a0,39
	li	$a1,19
	li	$a2,1
	li	$a3,1
	la	$s0,boxd
	jal	box.draw
	li	$a0,40
	li	$a1,20
	syscall	$xy
	la	$a0,ua
	syscall	$print_string
	
	lw	$ra,0($sp)
	addi	$sp,$sp,4
	jr	$ra

monthbox:
	addi	$sp,$sp,-4
	sw	$ra,0($sp)

	li	$a0,6
	li	$a1,20
	syscall	$xy
	jal	months
	syscall	$print_string
	
	lw	$ra,0($sp)
	addi	$sp,$sp,4
	jr	$ra

yearbox:
	addi	$sp,$sp,-4
	sw	$ra,0($sp)

	li	$a0,34
	li	$a1,20
	syscall	$xy
	jal	years
	syscall	$print_int
	
	lw	$ra,0($sp)
	addi	$sp,$sp,4
	jr	$ra
	

down:	
	la	$a0,keyboard.keydown	# hardware address of keyboard code
	addi	$a1,$0,2		# 2 bytes of data
	syscall	$IO_read
	move	$a0,$v0
	beq	$a0,37,lowmonth
	beq	$a0,39,incmonth
	beq	$a0,40,lowyear
	beq	$a0,38,incyear	

	j	keycheck

keycheck:					# do{
	la	$a0,keyboard.flags	# hardware address of keyboard flags
	addi	$a1,$0,1		# 1 byte of data
loop1:	
	syscall $IO_read
	beq	$v0,2,mousecheck		# read flags
	move	$t0,$v0		# branch if no keyboard flags
	
	andi	$t1,$t0,2		# flag bit 1
	neg	$t1,$t1			# allows use of bltzal
	bltzal	$t1,down		# if(keydown) down();

	b	loop1

lowmonth:
	lb	$t1,month($gp)
	sub	$t1,$t1,1
	sb	$t1,month($gp)
	jal	monthbox
	jal	daynum
	jal	no_week
	jal	calender
	jal	numberinput

	j	keycheck

incmonth:
	lb	$t1,month($gp)
	addi	$t1,$t1,1
	sb	$t1,month($gp)
	jal	monthbox
	jal	daynum
	jal	no_week
	jal	calender
	jal	numberinput

	j	keycheck

lowyear:
	lb	$t1,year($gp)
	sub	$t1,$t1,1
	sb	$t1,year($gp)
	jal	yearbox
	jal	daynum
	jal	no_week
	jal	calender
	jal	numberinput

	j	keycheck

incyear:
	lb	$t1,year($gp)
	addi	$t1,$t1,1
	sb	$t1,year($gp)
	jal	yearbox
	jal	daynum
	jal	no_week
	jal	calender
	jal	numberinput

	j	keycheck

mousecheck:	
	la	$a0,mouse.flags
	addi	$a1,$0,1
	syscall	$IO_read
	beqz	$v0,keycheck
	
	la	$a0,mouse.down+md.x
	li	$a1,2
	syscall	$IO_read
	move	$t0,$v0		#x
	
	la	$a0,mouse.down+md.y
	li	$a1,2
	syscall	$IO_read
	move	$t1,$v0		#y

	beq	$t1,19,xcheck
	beq	$t1,20,xcheck
	beq	$t1,21,xcheck

	la	$a0,mouse.down
	li	$a1,4
	syscall	$IO_read
	
	j	keycheck

xcheck:
	beq	$t0,2,lowmonth
	beq	$t0,3,lowmonth
	beq	$t0,4,lowmonth

	beq	$t0,16,incmonth
	beq	$t0,17,incmonth
	beq	$t0,18,incmonth

	beq	$t0,30,lowyear
	beq	$t0,31,lowyear
	beq	$t0,32,lowyear

	beq	$t0,39,incyear
	beq	$t0,40,incyear
	beq	$t0,41,incyear

	la	$a0,mouse.down
	li	$a1,4
	syscall	$IO_read
	
exit:
