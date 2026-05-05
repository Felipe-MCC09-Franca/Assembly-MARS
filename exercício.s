.data
    msg1: .asciiz "Digite a altura do terreno: "
    msg2: .asciiz "Digite a largura do terreno: "
    msg3: .asciiz "\nA área do terreno e de "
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

    mul $t1, $t1, $t0

    li $v0, 4
    la  $a0, msg3
    syscall

    li $v0, 1
    add $a0, $t1, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall
