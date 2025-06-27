.align 2
.thumb



.global tst_SIMUL
.type tst_SIMUL%function
tst_SIMUL:
push	{ r4, r5, r6, r7, lr }
ldmia   r0!, {r6,r7}
mov r1,#0
loopSIMUL: 
eor r2,r3
mul r2,r3
cmp r1,#10
beq loopCONT
add r1, #1
b loopSIMUL 
loopCONT:	
add r1,r2
add r2,r3
add r2,r3
add r2,r3
add r2,r3
add r2,r3
add r2,r3
add r2,r3
eor r2,r3
mul r2,r3
mov r0,r2
bl loopEND
loopEND:
lsr r2,r3
eor r0,r2
mov r0,#100
eor r0,r2
eor r0,r2
eor r0,r2
eor r0,r2
pop	{ r4, r5, r6, r7, pc }
