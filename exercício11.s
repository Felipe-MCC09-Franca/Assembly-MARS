.data
	msg1: .asciiz "Digite um numero: "
	msg2: .asciiz "\nA quantidade de numeros entre 0 e 100 foram de "
	msg0: .asciiz "\n"
.text
main:
	li $t0, 0
loop:

	li $v0, 4
	la $a0, msg1
	syscall

	li $v0, 5
	syscall
	add $t0, $v0, 0
	
	bgt $t0, 100, loop
	
	blt $t0, 0, fim
	
	add $t1, $t1, 1
	j loop
	
fim:
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t1, 0
	syscall
	
	li $v0, 4
    	la $a0, msg0
    	syscall