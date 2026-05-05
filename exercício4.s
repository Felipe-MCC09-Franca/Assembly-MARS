.data
    msg1: .asciiz "Digite a base menor do trapezio: "
    msg2: .asciiz "Digite a base maior do trapezio: "
    msg3: .asciiz "Digite a altura do trapezio: "
    msg4: .asciiz "\nA area do trapezio e de "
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

    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 5
    syscall
    add $t2, $v0, 0

    add $t3, $t1, $t0
    mul $t3, $t3, $t2
    div $t3, $t3, 2
    
    li $v0, 4
    la $a0, msg4
    syscall

    li $v0, 1
    add $a0, $t3, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall