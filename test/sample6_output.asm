.data
    a: .word 0
    b: .word 0
    t: .word 0
    x: .word 0
    y: .word 0
.text
.globl main
main:
    li $t0, 3
    sw $t0, a
    li $t1, 4
    sw $t1, b
    lw $t2, a
    lw $t3, b
    mul $t4, $t2, $t3
    sw $t4, t
    li $t5, 5
    sw $t5, x
    li $t6, 7
    sw $t6, x
    lw $t7, x
    li $t8, 1
    add $t9, $t7, $t8
    sw $t9, y
    lw $t0, y
    move $a0, $t0
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
