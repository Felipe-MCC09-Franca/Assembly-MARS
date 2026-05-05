.data
    msg1: .asciiz "Digite o valor do primeiro cateto: "
    msg2: .asciiz "Digite o valor do segundo cateto: "
    msg3: .asciiz "\nO valor da hipotenusa e de "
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

    mul $t0, $t0, $t0
    mul $t1, $t1, $t1
    add $t2, $t0, $t1
    
    li $t3, 1
    li $t4, 1

comeco:
    mul $t5, $t4, $t3
    
    bne $t5, $t2, loop
    j fim
   
loop:
    add $t3, $t3, 1
    add $t4, $t4, 1
    j comeco

fim:  
    li $v0, 4
    la $a0, msg3
    syscall
    
    li $v0, 1
    add $a0, $t3, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall