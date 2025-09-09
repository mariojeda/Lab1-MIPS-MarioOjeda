# OjedaMario_Mayor.asm
# Encuentra el número mayor entre N números (N entre 3 y 5)

.data
prompt_count: .asciiz "Cuantos numeros desea comparar? (3-5): "  # Mensaje para pedir la cantidad N
prompt_num:   .asciiz "Ingrese numero: "                       # Mensaje para pedir cada número
err_count:    .asciiz "Error: ingrese un numero entre 3 y 5.\n" # Mensaje de error si N está fuera del rango
res_msg:      .asciiz "El numero mayor es: "                   # Mensaje previo al resultado mayor
newline:      .asciiz "\n"                                     # Salto de línea

.text
.globl main                # Hacer visible la etiqueta main al enlazador

main:
    # -------------------------------
    # Pedir cantidad N al usuario
    # -------------------------------
    li $v0,4               # $v0 = 4 -> syscall: print_string
    la $a0,prompt_count    # $a0 = dirección de prompt_count (cadena)
    syscall                # llamar al sistema para imprimir el mensaje

    li $v0,5               # $v0 = 5 -> syscall: read_int
    syscall                # ejecutar lectura de entero desde teclado
    move $t0,$v0           # $t0 = N (cantidad de números a comparar)

    # -------------------------------
    # Validar que 3 <= N <= 5
    # -------------------------------
    li $t7,3               # $t7 = 3 (límite inferior)
    blt $t0,$t7,invalid_count  # si N < 3 saltar a invalid_count

    li $t7,5               # $t7 = 5 (límite superior)
    bgt $t0,$t7,invalid_count  # si N > 5 saltar a invalid_count

    # -------------------------------
    # Leer primer número -> inicializar max en $t3
    # -------------------------------
    li $v0,4               # $v0 = 4 -> print_string
    la $a0,prompt_num      # $a0 = dirección de prompt_num
    syscall                # imprimir "Ingrese numero:"

    li $v0,5               # $v0 = 5 -> read_int
    syscall                # leer entero ingresado
    move $t3,$v0           # $t3 = max = primer número leido

    # -------------------------------
    # Inicializar contador i = 2 (ya leímos el primer número)
    # -------------------------------
    li $t1,2               # $t1 = i = 2  (próxima lectura será la número 2)

read_loop:
    # Si i > N saltar a imprimir resultado
    bgt $t1,$t0,print_result  # si i > N -> hemos leído todos los números -> ir a imprimir resultado

    # -------------------------------
    # Pedir y leer siguiente número -> $t2
    # -------------------------------
    li $v0,4               # $v0 = 4 -> print_string
    la $a0,prompt_num      # $a0 = dirección de prompt_num
    syscall                # imprimir "Ingrese numero:"

    li $v0,5               # $v0 = 5 -> read_int
    syscall                # leer entero ingresado
    move $t2,$v0           # $t2 = número recién leído

    # -------------------------------
    # Comparar $t2 con $t3 (max actual)
    # Si $t2 <= $t3 -> saltar update; si $t2 > $t3 -> actualizar max
    # -------------------------------
    ble $t2,$t3,skip_update  # si $t2 <= $t3 -> saltar la actualización
    move $t3,$t2             # (si no saltó) $t3 = $t2 -> actualizar max

skip_update:
    addi $t1,$t1,1         # i = i + 1  -> avanzar al siguiente índice
    j read_loop            # saltar al inicio del ciclo para la siguiente iteración

print_result:
    # -------------------------------
    # Imprimir mensaje y el número mayor ($t3)
    # -------------------------------
    li $v0,4               # $v0 = 4 -> print_string
    la $a0,res_msg         # $a0 = dirección de res_msg
    syscall                # imprimir "El numero mayor es: "

    move $a0,$t3           # $a0 = valor máximo (para imprimir entero)
    li $v0,1               # $v0 = 1 -> print_int
    syscall                # imprimir el entero almacenado en $a0

    li $v0,4               # $v0 = 4 -> print_string
    la $a0,newline         # $a0 = dirección de newline ("\n")
    syscall                # imprimir salto de línea

    # Salir del programa
    li $v0,10              # $v0 = 10 -> syscall: exit
    syscall                # terminar ejecución

invalid_count:
    # -------------------------------
    # Caso de error: N fuera de rango -> mostrar mensaje y salir
    # -------------------------------
    li $v0,4               # $v0 = 4 -> print_string
    la $a0,err_count       # $a0 = dirección de err_count
    syscall                # imprimir mensaje de error

    li $v0,10              # $v0 = 10 -> exit
    syscall                # terminar ejecución
