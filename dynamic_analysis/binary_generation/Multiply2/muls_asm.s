.thumb
.align 2
.global mul_MLA
.type mul_MLA, %function
mul_MLA:
push	{r4, lr}
push	{r5, lr}
push	{r6, lr}
push	{r7, lr}
mul 	r0, r0, r1
pop     {r4, pc}
pop     {r5, pc}
pop     {r6, pc}
pop     {r7, pc}

.global mul_MLA2
.type mul_MLA2, %function
mul_MLA2:
sub	sp, #8
str	r0, [sp, #4]
str	r1, [sp, #0]

ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2

ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2

ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2

ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2
ldr	r2, [sp, #4]
ldr	r3, [sp, #0]
mul	r3, r2


str	r3, [sp, #4]
ldr	r0, [sp, #4]
add	sp, #8
bx	lr
