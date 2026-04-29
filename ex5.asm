.data
	msg1: .asciiz "\nPrimeiro numero = "
	msg2: .asciiz "\nSegundo numero = "
	msg3: .asciiz "\nSomatoria = "
	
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
	
	bgt $t1, $t2, se
	j fimse
	
se:
	add $t3, $t1, 0
	add $t1, $t2, 0 
	add $t2, $t3, 0 
	
fimse:
	
	rem $t3, $t1, 2
	bnez $t3, seimpar
	add $t1, $t1, 1
	ble $t1, $t2, fimse
	j fim
	
seimpar:
	add $t0, $t0, $t1
	add $t1, $t1, 1
	j fimse
	
fim: 
	li $v0, 4
	la $a0, msg3
	syscall 
	li $v0, 1 
	add $a0, $t0, 0
	syscall 
	

