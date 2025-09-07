# OjedaMario_Fibonacci.asm
# Genera los primeros N terminos de Fibonacci (0,1,1,2,3,...) y suma total
.data
prompt_n:  .asciiz "Cuantos terminos de la serie Fibonacci desea generar?: "
err_n:     .asciiz "Error: ingrese un numero entero >= 1.\n"
comma:     .asciiz ", "
newline:   .asciiz "\n"
sum_msg:   .asciiz "Suma de la serie: "

.text
.globl main
main:
    # Pedir N
    li $v0,4
    la $a0,prompt_n
    syscall

    li $v0,5
    syscall
    move $t0,$v0        # $t0 = N

    # validar N >= 1
    li $t7,1
    blt $t0,$t7,invalid_n

    # Inicializar a=0, b=1
    li $t2,0            # a
    li $t3,1            # b
    li $t4,0            # suma

    # Si N >= 1: imprimir a
    move $a0,$t2
    li $v0,1
    syscall
    add $t4,$t4,$t2     # suma += a

    # Si N == 1 saltar a imprimir suma
    li $t1,1
    beq $t0,$t1,print_sum

    # Imprimir separador y b (segundo termino)
    li $v0,4
    la $a0,comma
    syscall

    move $a0,$t3
    li $v0,1
    syscall
    add $t4,$t4,$t3     # suma += b

    # Si N == 2 saltar a imprimir suma
    li $t1,2
    beq $t0,$t1,print_sum

    # Empezar ciclo desde i = 3 hasta N
    li $t1,3

fib_loop:
    bgt $t1,$t0,fib_done

    # next = a + b  ($t5 = next)
    add $t5,$t2,$t3

    # imprimir ", " y next
    li $v0,4
    la $a0,comma
    syscall

    move $a0,$t5
    li $v0,1
    syscall

    # suma += next
    add $t4,$t4,$t5

    # desplazar: a=b, b=next
    move $t2,$t3
    move $t3,$t5

    addi $t1,$t1,1
    j fib_loop

fib_done:
    # nueva linea
    li $v0,4
    la $a0,newline
    syscall

print_sum:
    # imprimir mensaje de suma y el valor
    li $v0,4
    la $a0,sum_msg
    syscall

    move $a0,$t4
    li $v0,1
    syscall

    li $v0,4
    la $a0,newline
    syscall

    li $v0,10
    syscall

invalid_n:
    li $v0,4
    la $a0,err_n
    syscall
    li $v0,10
    syscall
