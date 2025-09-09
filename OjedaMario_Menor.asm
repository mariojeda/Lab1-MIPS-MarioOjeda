# OjedaMario_Menor.asm
# Encuentra el número menor entre N números (N entre 3 y 5)

.data
prompt_count: .asciiz "Cuantos numeros desea comparar? (3-5): "  # Mensaje para pedir cantidad N
prompt_num:   .asciiz "Ingrese numero: "                       # Mensaje para pedir cada número
err_count:    .asciiz "Error: ingrese un numero entre 3 y 5.\n" # Mensaje si N está fuera del rango
res_msg:      .asciiz "El numero menor es: "                   # Mensaje antes de imprimir el menor
newline:      .asciiz "\n"                                     # Salto de línea

.text
.globl main                # Hacer visible la etiqueta main

main:
    # -------------------------------
    # Pedir cantidad N
    # -------------------------------
    li $v0,4               # $v0 = 4 → syscall: print_string
    la $a0,prompt_count    # $a0 = dirección de prompt_count
    syscall                # Imprimir "Cuantos numeros desea comparar? (3-5): "

    li $v0,5               # $v0 = 5 → syscall: read_int
    syscall                # Leer entero ingresado por usuario
    move $t0,$v0           # Guardar en $t0 la cantidad N

    # -------------------------------
    # Validar que 3 <= N <= 5
    # -------------------------------
    li $t7,3               # $t7 = 3 (límite inferior)
    blt $t0,$t7,invalid_count2  # Si N < 3 → ir a error

    li $t7,5               # $t7 = 5 (límite superior)
    bgt $t0,$t7,invalid_count2  # Si N > 5 → ir a error

    # -------------------------------
    # Leer primer número → inicializar min
    # -------------------------------
    li $v0,4               # $v0 = 4 → print_string
    la $a0,prompt_num      # $a0 = dirección de prompt_num
    syscall                # Imprimir "Ingrese numero: "

    li $v0,5               # $v0 = 5 → read_int
    syscall                # Leer entero
    move $t3,$v0           # Guardar en $t3 el mínimo inicial (primer número leído)

    li $t1,2               # Inicializar contador i = 2 (ya tenemos el primer número)

# -------------------------------
# Bucle para leer el resto de números
# -------------------------------
read_loop2:
    bgt $t1,$t0,print_result2   # Si i > N → terminar y mostrar resultado

    # Pedir y leer siguiente número
    li $v0,4               # $v0 = 4 → print_string
    la $a0,prompt_num      # $a0 = dirección de prompt_num
    syscall                # Imprimir "Ingrese numero: "

    li $v0,5               # $v0 = 5 → read_int
    syscall                # Leer entero
    move $t2,$v0           # Guardar número leído en $t2

    # -------------------------------
    # Comparar con el mínimo actual
    # Si $t2 < $t3 → actualizar min
    # -------------------------------
    bge $t2,$t3,skip_update2  # Si $t2 >= $t3 → no actualizar
    move $t3,$t2              # Si $t2 < $t3 → actualizar min = $t2

skip_update2:
    addi $t1,$t1,1         # i = i + 1
    j read_loop2           # Repetir ciclo hasta N

# -------------------------------
# Imprimir resultado
# -------------------------------
print_result2:
    li $v0,4               # $v0 = 4 → print_string
    la $a0,res_msg         # $a0 = dirección de res_msg
    syscall                # Imprimir "El numero menor es: "

    move $a0,$t3           # $a0 = valor del mínimo encontrado
    li $v0,1               # $v0 = 1 → print_int
    syscall                # Imprimir número mínimo

    li $v0,4               # $v0 = 4 → print_string
    la $a0,newline         # $a0 = dirección de salto de línea
    syscall                # Imprimir nueva línea

    li $v0,10              # $v0 = 10 → syscall: exit
    syscall                # Terminar programa

# -------------------------------
# Caso de error si N no está en [3,5]
# -------------------------------
invalid_count2:
    li $v0,4               # $v0 = 4 → print_string
    la $a0,err_count       # $a0 = dirección del mensaje de error
    syscall                # Imprimir error

    li $v0,10              # $v0 = 10 → exit
    syscall                # Finalizar ejecución
