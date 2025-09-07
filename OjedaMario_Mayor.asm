# OjedaMario_Mayor.asm
# Encuentra el numero mayor entre N numeros (3-5)
.data
prompt_count: .asciiz "Cuantos numeros desea comparar? (3-5): "
prompt_num:   .asciiz "Ingrese numero: "
err_count:    .asciiz "Error: ingrese un numero entre 3 y 5.\n"
res_msg:      .asciiz "El numero mayor es: "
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
    move $t0,$v0        # $t0 = cantidad N

    # Validar 3 <= N <= 5
    li $t7,3
    blt $t0,$t7,invalid_count
    li $t7,5
    bgt $t0,$t7,invalid_count

    # Leer primer numero -> inicializar max en $t3
    li $v0,4
    la $a0,prompt_num
    syscall
    li $v0,5
    syscall
    move $t3,$v0        # $t3 = max

    # Inicializar contador i = 2
    li $t1,2

read_loop:
    # Si i > N saltar a imprimir resultado
    bgt $t1,$t0,print_result

    # Pedir y leer siguiente numero -> $t2
    li $v0,4
    la $a0,prompt_num
    syscall
    li $v0,5
    syscall
    move $t2,$v0

    # Si $t2 > $t3 entonces actualizar max
    ble $t2,$t3,skip_update
    move $t3,$t2

skip_update:
    addi $t1,$t1,1
    j read_loop

print_result:
    # Imprimir mensaje y el mayor
    li $v0,4
    la $a0,res_msg
    syscall

    move $a0,$t3
    li $v0,1
    syscall

    li $v0,4
    la $a0,newline
    syscall

    # Salir
    li $v0,10
    syscall

invalid_count:
    li $v0,4
    la $a0,err_count
    syscall
    li $v0,10
    syscall
