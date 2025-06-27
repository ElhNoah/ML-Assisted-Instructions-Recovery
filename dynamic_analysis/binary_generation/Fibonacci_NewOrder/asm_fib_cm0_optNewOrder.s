
#########################################################################
#                                                                       #
# ARM Cortex M0 ASM for demonstrating register-only optimization for    #
# recursive code. This code is optimized to use no recursion, but       #
# performs the same operations in less time with little to no resource  #
# usage. It calculates the fibonacci number for any input from 1-40.    #
#                                                                       #
#########################################################################

 	.syntax unified
 	.cpu cortex-m0
 	.align	2
 	.global	asm_fib2
 	.thumb
 	.thumb_func
// modif HPE we add random in r1,r2	
 asm_fib2:
   		push	{r7, lr}
		#r0 holds value of n and return
  		#check to see if n is 0, 1, 2, or greater than 20
  		cmp r0, #1
  		beq end0
  		cmp r0, #20
  		beq end1
  		#loop to calculate i.
  		#r0=n, r1=i, r2=i1, r3=i2, r4=j
        rev  r3, r1
        lsrs r1, r3, #31
  		cmp r0, #2
		beq end1
		movs r3, #13
		tst  r3,r1
		ldr  r3, [PC, #100]  
		eors r1,r3
		add  r1,r3
		mov  r1,r2
  		cmp r0, #0
  		beq end1
        add  r1,r3        
		bl test1
  		movs r1, #0
  		movs r2, #1
  		movs r3, #1
  		movs r4, #3
  		adds r0, #1
loop:
		#loop to calculate the value of fib for n
		mov r3, r2
		adds r1, r2, r3
        adds r4, r4, #1
		mov r2, r1
 		mov r2, r3       
		cmp r0, r4
		ble endYes
		b loop
 end0:
 		movs r0, #0
 		b end
 end1:
 		movs r0, #1
 		b end
 endYes:     #General case return value
 		mov r0, r4
 end:
  		pop	{r7, pc}
test1:
	  	adds r1, r0, r3
		mov	r3,r2
		movs r3, #1
		rev  r3,r1
        muls   r4,r3
        subs  r2,r3,#1
		movs  r3,#1
		adds r0, #1
		subs  r2,r3,#2
		mov   r2,r1
	    bics  r2,r2,r3 
		movs  r4, #3
		cmp   r3,#2
		beq   loop
		b loop
