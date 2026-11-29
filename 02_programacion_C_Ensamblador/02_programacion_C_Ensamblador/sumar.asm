; Materia: Lenguajes de Interfaz 
; Alumna: Ilse Marianne Castillo Pimienta - 23170117
; Horario: 8:00-9:00am
; Docente: Dr. José Luis Medina Jiménez 
; Unidad: 4
; Práctica: 02 - Programación híbrida entre C y ensamblador
; Descripción: Practica que combina el lenguaje de programacion C con lenguaje ensamblador para hacer un 
;			   programa que realice la suma de dos numeros.

INCLUDE Irvine32.inc

option casemap:none ;reconoce los nombres de los procedimientos con mayusculas y minusculas, nos indica que debemos llamar el procedimiento exactamente a como le pusimos el nombre

.data

.code
;PUBLIC, PRIVATE, PROTECTED definen el acceso de los metodos
sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD ;SDWORD permite trabajar con valores con signo
	mov eax, primero ;se copia en eax el valor del primer numero
	add eax, segundo ;se realiza la suma con el valor del segundo numero

	ret ;quita la direccion de la siguiente instruccion de C y los dos valores que estamos agregando

	;agregar esto en el proyecto, se puede utilizar otro lenguaje, solo quiere ver que hagamos la convinacion de la parte hibrida de los programas

sumar ENDP
END ;se deja como solo end porque ya no estamos trabajando con main