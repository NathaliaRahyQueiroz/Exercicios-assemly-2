.data 
	msg1: .asciiz "\nPrimeiro valor = "
	msg2: .asciiz "\nSegundo valor = "
	msg3: .asciiz "\nA diferença = "
.text 
main:
	li $v0, 4
	la $a0, msg1
	syscall
	li $v0, 5
	syscall
	add $t1, $v0, 0
	
	li $v0, 4
	la $a0, msg2
	syscall
	li $v0, 5
	syscall
	add $t2, $v0, 0
	
	bgt $t1, $t2 se
	j senao 

se:
	sub $t0, $t1, $t2
	j fimse
senao:

	sub $t0, $t2, $t1
	

fimse:
	li $v0, 4
	la $a0, msg3
	syscall 
	li $v0, 1
	add $a0, $t0, 0
	syscall 
	