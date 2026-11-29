; Materia: Lenguajes de Interfaz 
; Alumna: Ilse Marianne Castillo Pimienta - 23170117
; Horario: 8:00-9:00am
; Docente: Dr. José Luis Medina Jiménez 
; Unidad: 4
; Práctica: 01 - Posicionamiento del cursor y cambio de colores en consola
; Descripción: Practica que cambia el color de texto y fondo de la consola y reemplaza un texto por otro en 
;			   una posicion definida.

INCLUDE Irvine32.inc

.data
	aviso BYTE "Presiona un tecla para avanzar.", 0
	textoInicial BYTE "ABCD", 0 ;texto a modificar
	reemplazo BYTE "XY", 0 ;texto el cual se va a poner sobre el modificado

.code
main PROC
	;manipulacion de color de consola y texto
	mov eax, 0101b + (0111b*16) ;5 en decimal, magenta y 7 en decimal, gris claro
	call setTextColor ;aplica el color a lo que se escriba
	call Clrscr ;limpia la consola 

	mov edx, OFFSET aviso
	call WriteString
	call ReadChar ;no cambia nada hasta que se presione una tecla

	mov dl, 60 ;desplazamiento de columnas
	mov dh, 2 ;desplazamiento de filas
	call Gotoxy ;va a esa posicion en X y Y

	mov edx, OFFSET textoInicial
	call WriteString
	call ReadChar

	mov dl, 61
	mov dh, 2
	call Gotoxy

	mov eax, black + (cyan*16) ;cambia el color del texto, ahora es negro sobre fondo cyan
	call setTextColor 
	call ReadChar

	mov edx, OFFSET reemplazo
	call WriteString
	call ReadChar

	mov eax, 0101b + (0111b*16) ;cambia el texto y el fondo a los colores que se pusieron inicialmente (magenta para texto y gris claro para el fondo)
	call setTextColor

	exit
main ENDP
END main