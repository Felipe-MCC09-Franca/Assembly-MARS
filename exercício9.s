.data
    msg1: .asciiz "Digite um numero inteiro: "
    msg2: .asciiz "Digite um numero inteiro novamente: "
    msg3: .asciiz "\nO quociente é de "
    msg0: .asciiz "\n"
.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    add $t0, $v0, 0
    
 n2:
    li $v0, 4
    la $a0, msg2
    syscall
 
    li $v0, 5
    syscall
    add $t1, $v0, 0
    
    beq $t1, 0, n2
    
    div $t0, $t0, $t1
   
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 1
    add $a0, $t0, 0
    syscall
    
    li $v0, 4
    la $a0, msg0
    syscall