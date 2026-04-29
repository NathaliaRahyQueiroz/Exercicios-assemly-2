.data 
	msg1: .asciiz "\nDigite um numero: "
	msg2: .asciiz "\nMenor = "
	msg3: .asciiz "\nMaior = "
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5
	syscall 
	add $t1, $v0, 0
	
	bltz $t1, main
	
	add $t2, $t1, 0
	add $t3, $t1, 0
	
	add $t0, $t0, 1
	
main2:
	bgt $t0, 9, fim
	
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5
	syscall 
	add $t1, $v0, 0
	
	bltz $t1, main2
	
	add $t0, $t0, 1
	

	ble $t1, $t2, semenor
	bge $t1, $t3, semaior
	j main2
	
	
semenor: 
	add $t2, $t1, 0
	j main2
	
semaior: 
	add $t3, $t1, 0
	j main2 
	
fim:
	li $v0, 4
	la $a0, msg2
	syscall
	li $v0, 1
	add $a0, $t2, 0
	syscall 
	
	li $v0, 4
	la $a0, msg3
	syscall
	li $v0, 1
	add $a0, $t3, 0
	syscall
	
	
	
	  