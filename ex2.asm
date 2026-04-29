.data 
	msg1: .asciiz "\nRaio = "
	msg2: .asciiz "\nComprimento = "
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5
	syscall 
	add $t1, $v0, 0
	
	mul $t0, $t1, 6
	
	
	li $v0, 4
	la $a0, msg2
	syscall
	li $v0, 1
	add $a0, $t0, 0
	syscall 