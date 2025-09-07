# OjedaMario_Menor.asm
# Encuentra el numero menor entre N numeros (3-5)
.data
prompt_count: .asciiz "Cuantos numeros desea comparar? (3-5): "
prompt_num:   .asciiz "Ingrese numero: "
err_count:    .asciiz "Error: ingrese un numero entre 3 y 5.\n"
res_msg:      .asciiz "El numero menor es: "
newline:      .asciiz "\n"

.text
.globl main
main:
    # Pedir cantidad
    li $v0,4
    la $a0,prompt_count
    syscall

    li $v0,5
    syscall
    move $t0,$v0        # $t0 = N

    # Validar 3 <= N <= 5
    li $t7,3
    blt $t0,$t7,invalid_count2
    li $t7,5
    bgt $t0,$t7,invalid_count2

    # Leer primer numero -> inicializar min en $t3
    li $v0,4
    la $a0,prompt_num
    syscall
    li $v0,5
    syscall
    move $t3,$v0        # $t3 = min

    li $t1,2            # i = 2

read_loop2:
    bgt $t1,$t0,print_result2

    li $v0,4
    la $a0,prompt_num
    syscall
    li $v0,5
    syscall
    move $t2,$v0

    # Si $t2 < $t3 entonces actualizar min
    bge $t2,$t3,skip_update2
    move $t3,$t2

skip_update2:
    addi $t1,$t1,1
    j read_loop2

print_result2:
    li $v0,4
    la $a0,res_msg
    syscall

    move $a0,$t3
    li $v0,1
    syscall

    li $v0,4
    la $a0,newline
    syscall

    li $v0,10
    syscall

invalid_count2:
    li $v0,4
    la $a0,err_count
    syscall
    li $v0,10
    syscall
