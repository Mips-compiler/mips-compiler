.data
    a: .word 0
    b: .word 0
    t: .word 0
    x: .word 0
    y: .word 0
.text
.globl main
main:
    li $t0, 7
    sw $t0, x
    lw $t1, x
    li $t2, 1
    add $t3, $t1, $t2
    sw $t3, y
    lw $t4, y
    move $a0, $t4
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
