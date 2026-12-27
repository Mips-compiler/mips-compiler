.data
    u: .word 0
    i: .word 0
    s: .word 0
    tmp: .word 0
.text
.globl main
main:
    li $t0, 10
    sw $t0, u
    li $t1, 0
    sw $t1, s
    li $t2, 0
    sw $t2, i
for1:
    lw $t3, i
    li $t4, 3
    slt $t5, $t3, $t4
    beq $t5, $zero, endfor2
    lw $t6, i
    li $t7, 2
    mul $t8, $t6, $t7
    sw $t8, tmp
    lw $t9, i
    li $t0, 3
    mul $t1, $t9, $t0
    sw $t1, tmp
    lw $t2, s
    lw $t3, tmp
    add $t4, $t2, $t3
    sw $t4, s
    lw $t5, s
    li $t6, 100
    add $t7, $t5, $t6
    sw $t7, u
    lw $t8, i
    li $t9, 1
    add $t0, $t8, $t9
    sw $t0, i
    j for1
endfor2:
    lw $t1, s
    move $a0, $t1
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
