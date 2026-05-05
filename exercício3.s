.data
    msg1: .asciiz "Digite a quantidade de horas normais trabalhadas: "
    msg2: .asciiz "Digite a quantidade de horas extras trabalhadas: "
    msg3: .asciiz "Digite a entrada de desconto do salario: "
    msg4: .asciiz "\nO salario bruto e de "
    msg5: .asciiz "\nO salario liquido e de "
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
    mul $t4, $t1, 15
    
    add $t5, $t4, $t3

    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 5
    syscall
    add $t2, $v0, 0
    
    mul $t6, $t5, $t2
    div $t2, $t6, 100 
    sub $t7, $t5, $t2
    
    li $v0, 4
    la $a0, msg4
    syscall
    
    li $v0, 1
    add $a0, $t5, 0
    syscall
    
    li $v0, 4
    la $a0, msg5
    syscall

    li $v0, 1
    add $a0, $t7, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall