.data
	msg1: .asciiz "Digite sua altura: "
	msg2: .asciiz "\nA maior altura e de: "
	msg3: .asciiz "\nA menor altura e de: "
	msg4: .asciiz "cm"
	msg0: .asciiz "\n"
.text
main:
	li $t1, 1
	li $t2, 0
	li $t3, 0
loop:
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, 0
	
	bgt $t0, $t2, maior
	beq $t3, 0, menor
	blt $t0, $t3, menor
	j cont
maior:
	add $t2, $t0, 0
	j cont

menor:
	add $t3, $t0, 0
	
cont:
	add $t1, $t1, 1
	ble $t1, 15, loop
	j fim
	
fim:
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t2, 0 
	syscall
	
	li $v0, 4
	la $a0, msg4
	syscall
	
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0, 1
	add $a0, $t3, 0 
	syscall
	
	li $v0, 4
	la $a0, msg4
	syscall
	
	li $v0, 4
    	la $a0, msg0
    	syscall