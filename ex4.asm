.data
	msg1: .asciiz "\nPrimeira nota = "
	msg2: .asciiz "\nSegunda nota = "
	msg3: .asciiz "\nTerceira nota = "
	msg4: .asciiz "\nQuarta nota = "
	msg5: .asciiz "\nAprovado"
	msg6: .asciiz "\nExame"
	msg7: .asciiz "\nRetido"
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0,5 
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
	
	li $v0, 4
	la $a0, msg4
	syscall 
	li $v0, 5
	syscall 
	add $t4, $v0, 0
	
	add $t0, $t1, $t2
	add $t5, $t3, $t4
	add $t0, $t0, $t5
	
	div $t0, $t0, 4
	
	bge $t0, 6, aprovado
	bge $t0, 3, exame
	blt $t0, 3, retido 
	
	
aprovado:
	li $v0, 4
	la $a0, msg5
	syscall 
	
	j fimse
	
exame:
	li $v0, 4
	la $a0, msg6
	syscall 
	
	j fimse

retido:
	li $v0, 4
	la $a0, msg7
	syscall 
	
	
	
fimse: