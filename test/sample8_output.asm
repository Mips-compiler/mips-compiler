.data
    x: .word 0
    y: .word 0
.text
.globl main
main:
    li $t0, 5
    sw $t0, x
    lw $t1, x
    li $t2, 1
    add $t3, $t1, $t2
    sw $t3, y
    lw $t4, y
    li $t5, 3
    slt $t6, $t5, $t4
    beq $t6, $zero, else1
    lw $t7, y
    move $a0, $t7
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j endif2
else1:
endif2:
    lw $t8, x
    li $t9, 10
    slt $t0, $t9, $t8
    beq $t0, $zero, else3
    lw $t1, x
    move $a0, $t1
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j endif4
else3:
endif4:
    lw $t2, x
    move $a0, $t2
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
