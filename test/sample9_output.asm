.data
    i: .word 0
    c: .word 0
.text
.globl main
main:
    li $t0, 0
    sw $t0, c
    li $t1, 0
    sw $t1, i
for1:
    lw $t2, i
    li $t3, 6
    slt $t4, $t2, $t3
    beq $t4, $zero, endfor2
    lw $t5, i
    li $t6, 2
    slt $t7, $t6, $t5
    beq $t7, $zero, else3
    lw $t8, c
    li $t9, 1
    add $t0, $t8, $t9
    sw $t0, c
    j endif4
else3:
endif4:
    lw $t1, i
    li $t2, 1
    slt $t3, $t1, $t2
    beq $t3, $zero, else5
    lw $t4, c
    li $t5, 10
    add $t6, $t4, $t5
    sw $t6, c
    j endif6
else5:
endif6:
    lw $t7, i
    li $t8, 1
    add $t9, $t7, $t8
    sw $t9, i
    j for1
endfor2:
    lw $t0, c
    move $a0, $t0
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
