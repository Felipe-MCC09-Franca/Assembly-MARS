.data
    msg1: .asciiz "Digite o numero de camisetas pequenas: "
    msg2: .asciiz "Digite o numero de camisetas medias: "
    msg3: .asciiz "Digite o numero de camisetas grandes: "
    msg4: .asciiz "\nO valor total e de "
    msg0: .asciiz "\n"
.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    add $t0, $v0, 0
    mul $t3, $t0, 10

    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    add $t1, $v0, 0
    mul $t4, $t1, 12

    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 5
    syscall
    add $t2, $v0, 0
    mul $t5, $t2, 15

    add $t6, $t3, $t4
    add $t7, $t6, $t5
    
    li $v0, 4
    la $a0, msg4
    syscall

    li $v0, 1
    add $a0, $t7, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall