# OjedaMario_Fibonacci.asm
# Genera los primeros N términos de Fibonacci (0,1,1,2,3,...) y calcula la suma total

.data
prompt_n:  .asciiz "Cuantos terminos de la serie Fibonacci desea generar?: "   # Mensaje para pedir N
err_n:     .asciiz "Error: ingrese un numero entero >= 1.\n"                   # Mensaje de error si N < 1
comma:     .asciiz ", "                                                       # Separador de términos
newline:   .asciiz "\n"                                                       # Salto de línea
sum_msg:   .asciiz "Suma de la serie: "                                       # Mensaje para la suma final

.text
.globl main
main:
    # -------------------------------
    # Pedir N al usuario
    # -------------------------------
    li $v0,4                # 4 = imprimir cadena
    la $a0,prompt_n         # cargar dirección del mensaje en $a0
    syscall                 # imprimir "Cuantos terminos..."

    li $v0,5                # 5 = leer entero
    syscall                 # ejecutar la lectura
    move $t0,$v0            # $t0 = N (número de términos)

    # -------------------------------
    # Validar que N >= 1
    # -------------------------------
    li $t7,1                # $t7 = 1 (valor mínimo permitido)
    blt $t0,$t7,invalid_n   # si N < 1 → ir a invalid_n

    # -------------------------------
    # Inicializar variables Fibonacci
    # -------------------------------
    li $t2,0                # $t2 = a = 0 (primer término)
    li $t3,1                # $t3 = b = 1 (segundo término)
    li $t4,0                # $t4 = suma = 0 (acumulador)

    # -------------------------------
    # Si N >= 1: imprimir primer término (a)
    # -------------------------------
    move $a0,$t2            # $a0 = a
    li $v0,1                # 1 = imprimir entero
    syscall                 # imprimir a
    add $t4,$t4,$t2         # suma += a

    # Verificar si N == 1
    li $t1,1                # $t1 = 1
    beq $t0,$t1,print_sum   # si N == 1 → ir a imprimir suma

    # -------------------------------
    # Imprimir separador y segundo término (b)
    # -------------------------------
    li $v0,4                # 4 = imprimir cadena
    la $a0,comma            # cargar dirección de ", "
    syscall                 # imprimir ", "

    move $a0,$t3            # $a0 = b
    li $v0,1                # 1 = imprimir entero
    syscall                 # imprimir b
    add $t4,$t4,$t3         # suma += b

    # Verificar si N == 2
    li $t1,2                # $t1 = 2
    beq $t0,$t1,print_sum   # si N == 2 → ir a imprimir suma

    # -------------------------------
    # Ciclo desde i = 3 hasta N
    # -------------------------------
    li $t1,3                # $t1 = i = 3

fib_loop:
    bgt $t1,$t0,fib_done    # si i > N → terminar ciclo

    # Calcular siguiente término: next = a + b
    add $t5,$t2,$t3         # $t5 = next

    # Imprimir ", " y el término
    li $v0,4                # 4 = imprimir cadena
    la $a0,comma            # cargar dirección de ", "
    syscall                 # imprimir ", "

    move $a0,$t5            # $a0 = next
    li $v0,1                # 1 = imprimir entero
    syscall                 # imprimir next

    # Actualizar suma
    add $t4,$t4,$t5         # suma += next

    # Desplazar valores: a = b, b = next
    move $t2,$t3            # $t2 = b
    move $t3,$t5            # $t3 = next

    # Incrementar i
    addi $t1,$t1,1          # i++
    j fib_loop              # repetir ciclo

fib_done:
    # Imprimir salto de línea
    li $v0,4                # 4 = imprimir cadena
    la $a0,newline          # cargar dirección de "\n"
    syscall                 # imprimir salto de línea

print_sum:
    # -------------------------------
    # Imprimir mensaje y suma final
    # -------------------------------
    li $v0,4                # 4 = imprimir cadena
    la $a0,sum_msg          # cargar dirección de "Suma de la serie: "
    syscall                 # imprimir mensaje

    move $a0,$t4            # $a0 = suma
    li $v0,1                # 1 = imprimir entero
    syscall                 # imprimir suma

    li $v0,4                # 4 = imprimir cadena
    la $a0,newline          # cargar dirección de "\n"
    syscall                 # imprimir salto de línea

    # Salir del programa
    li $v0,10               # 10 = exit
    syscall                 # finalizar

invalid_n:
    # -------------------------------
    # Mensaje de error si N < 1
    # -------------------------------
    li $v0,4                # 4 = imprimir cadena
    la $a0,err_n            # cargar dirección de mensaje de error
    syscall                 # imprimir mensaje

    li $v0,10               # 10 = exit
    syscall                 # finalizar
