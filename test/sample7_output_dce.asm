.data
    u: .word 0
    i: .word 0
    s: .word 0
    tmp: .word 0
.text
.globl main
main:
    li $t0, 0
    sw $t0, s
    li $t1, 0
    sw $t1, i
for1:
    lw $t2, i
    li $t3, 3
    slt $t4, $t2, $t3
    beq $t4, $zero, endfor2
    lw $t5, i
    li $t6, 3
    mul $t7, $t5, $t6
    sw $t7, tmp
    lw $t8, s
    lw $t9, tmp
    add $t0, $t8, $t9
    sw $t0, s
    lw $t1, i
    li $t2, 1
    add $t3, $t1, $t2
    sw $t3, i
    j for1
endfor2:
    lw $t4, s
    move $a0, $t4
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
