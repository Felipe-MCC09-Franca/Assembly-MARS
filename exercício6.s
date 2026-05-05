.data
    msg1: .asciiz "Digite o valor de A: "
    msg2: .asciiz "Digite o valor de B: "
    msg3: .asciiz "\nO valor de C e de "
    msg0: .asciiz "\n"
.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    add $t0, $v0, 0

    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    add $t1, $v0, 0

    beq $t0, $t1, soma
    j mult

soma: 
    add $t2, $t1, $t0
    j fim

mult:
    mul $t2, $t1, $t0

fim:
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 1
    add $a0, $t2, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall