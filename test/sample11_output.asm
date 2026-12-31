.data
    sq_n: .word 0
    a: .space 12
    i: .word 0
.text
.globl main
main:
    li $t0, 0
    sw $t0, i
for1:
    lw $t1, i
    li $t2, 3
    slt $t3, $t1, $t2
    beq $t3, $zero, endfor2
    lw $t4, i
    lw $t5, i
    li $t6, 1
    add $t7, $t5, $t6
    sw $t7, sq_n
    addi $sp, $sp, -40
    sw $t0, 0($sp)
    sw $t1, 4($sp)
    sw $t2, 8($sp)
    sw $t3, 12($sp)
    sw $t4, 16($sp)
    sw $t5, 20($sp)
    sw $t6, 24($sp)
    sw $t7, 28($sp)
    sw $t8, 32($sp)
    sw $t9, 36($sp)
    jal func_sq
    lw $t0, 0($sp)
    lw $t1, 4($sp)
    lw $t2, 8($sp)
    lw $t3, 12($sp)
    lw $t4, 16($sp)
    lw $t5, 20($sp)
    lw $t6, 24($sp)
    lw $t7, 28($sp)
    lw $t8, 32($sp)
    lw $t9, 36($sp)
    addi $sp, $sp, 40
    move $t8, $v0
    sll $t9, $t4, 2
    la $t0, a
    add $t9, $t9, $t0
    sw $t8, 0($t9)
    lw $t1, i
    li $t2, 1
    add $t3, $t1, $t2
    sw $t3, i
    j for1
endfor2:
    li $t4, 0
    sll $t5, $t4, 2
    la $t6, a
    add $t5, $t5, $t6
    lw $t7, 0($t5)
    li $t8, 1
    sll $t9, $t8, 2
    la $t0, a
    add $t9, $t9, $t0
    lw $t1, 0($t9)
    add $t2, $t7, $t1
    li $t3, 2
    sll $t4, $t3, 2
    la $t5, a
    add $t4, $t4, $t5
    lw $t6, 0($t4)
    add $t7, $t2, $t6
    move $a0, $t7
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
func_sq:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    lw $t8, sq_n
    lw $t9, sq_n
    mul $t0, $t8, $t9
    move $v0, $t0
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
