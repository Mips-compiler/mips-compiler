.data
    add_a: .word 0
    add_b: .word 0
    x: .word 0
.text
.globl main
main:
    li $t0, 3
    sw $t0, add_a
    li $t1, 4
    sw $t1, add_b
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
    jal func_add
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
    move $t2, $v0
    sw $t2, x
    lw $t3, x
    move $a0, $t3
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $t4, 10
    sw $t4, add_a
    li $t5, 20
    sw $t5, add_b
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
    jal func_add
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
    move $t6, $v0
    li $t7, 2
    mul $t8, $t6, $t7
    move $a0, $t8
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
func_add:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    lw $t9, add_a
    lw $t0, add_b
    add $t1, $t9, $t0
    move $v0, $t1
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
