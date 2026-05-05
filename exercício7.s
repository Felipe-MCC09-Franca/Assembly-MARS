.data
    msg1: .asciiz "Digite um valor inteiro: "
    msg2: .asciiz "\nO resultado e de "
    msg0: .asciiz "\n"
.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    add $t0, $v0, 0

    rem $t1, $t0, 2

    beq $t1, 0, par
    j impar

par:
    add $t0, $t0, 5
    j fim

impar:
    add $t0, $t0, 8

fim:
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 1
    add $a0, $t0, 0
    syscall

    li $v0, 4
    la $a0, msg0
    syscall