.data
	msg1: .asciiz "\nComprimento = "
	msg2: .asciiz "\nLargura = "
	msg3: .asciiz "\nAltura = "
	msg4: .asciiz "\nArea = "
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
	
	li $v0, 4
	la $a0, msg3
	syscall
	li $v0, 5
	syscall 
	add $t3, $v0, 0
	
	mul $t0, $t1, $t2 
	mul $t0, $t0, $t3
	
	li $v0, 4
	la $a0, msg4
	syscall
	li $v0, 1
	add $a0, $t0, 0
	syscall 
	
	
	