; Materia: Lenguajes de Interfaz 
; Alumna: Ilse Marianne Castillo Pimienta - 23170117
; Horario: 8:00-9:00am
; Docente: Dr. José Luis Medina Jiménez 
; Unidad: 4
; Práctica: 03 - Consulta de unidades de almacenamiento y detección de una nueva unidad
; Descripción: Practica que lista las unidades disponibles y actualiza la lista cuando se conecta o 
;			   retira una memoria usb.

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL ;api de windows que devuelve una mascara de unidades

.data

titulo BYTE "Unidades disponibles", 0
aviso BYTE "Conecte o retire la usb y presione una tecla para actualizar", 0
salida BYTE "Presione esc para terminar", 0
msgError BYTE "Error al leer las unidades", 0
unidad BYTE "A:\", 0 
mascara DWORD ? ;copia de la mascara que devuelve la api

.code
main proc

actualizar:
	call Clrscr ;limpia la consola
	mov edx, OFFSET titulo
	call WriteString
	call Crlf
	
	INVOKE GetLogicalDrives ;invoca al procedimiento para obtener las unidades logicas, en eax se guarda la mascara
	cmp eax, 0
	je errorLectura
	
	mov mascara, eax ;se copia la mascara en la variable
	mov unidad, 'A' ; reemplaza el primer byte
	
revisar:
	test mascara, 1 ;compara si el bit menos significativo esta encendido
	jz siguiente ;si no es asi, la unidad no existe
	
	mov edx, OFFSET unidad
	call WriteString ;si es asi, imprime el mensaje de unidad
	call Crlf
	
siguiente:
	shr mascara, 1 ;pasa al bit de la siguiente letra
	inc unidad ;cambia de letra
	
	cmp unidad, 'Z'
	jbe revisar ;sigue revisando mientras que la letra sea <= Z

;Esperar que se presione cualquier letra que sea diferente de esc
esperar:
	call crlf
	mov edx, OFFSET aviso
	call WriteString
	call crlf
	
	mov edx, OFFSET salida
	call WriteString

	call ReadChar ;lee la tecla presionada y se guarda en al
	cmp al, 27 ;codigo ascii de esc
	je fin ;si es igual, se termina el programa
	jmp actualizar ;si es cualquier otra tecla, se vuelven a leer las unidades

errorLectura:
	mov edx, OFFSET msgError
    call WriteString
    call Crlf
    jmp esperar ;si da error, se regresa a esperar una tecla

fin:
	exit
main endp
END main
