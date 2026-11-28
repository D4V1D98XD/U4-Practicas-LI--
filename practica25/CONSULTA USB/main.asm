INCLUDE Irvine32.inc
; Materia: Lenguajes de Interfaz 
; Alumno: Leonardo David Garcia Leyva
; Horario: 9:00 - 10:00
; Docente: Dr. José Luis Medina Jiménez 
; Práctica: 03 UNIDAD 4
; Descripción: Deteccion de memoria usb

GetLogicalDrives PROTO STDCALL			; obtiene la mascara de bits de las unidades logicas disponibles

.data
	titulo	BYTE "Unidades Disponibles", 0
	aviso	BYTE "Concecte o retire una USB y presione una tecla", 0
	salir	BYTE "Presione ESC para terminar", 0
	error	BYTE "Error", 0
	unidad	BYTE "A:\", 0
	mascara DWORD ?
.code

main PROC
	Actualizar:
		call Clrscr						; limpia la pantalla

		mov edx, OFFSET titulo
		call WriteString
		call Crlf

		INVOKE GetLogicalDrives			

		cmp eax, 0						; compara la mascara obtenida con 0, si es 0 se va a errorLectura
		je ErrorLectura

		mov mascara, eax
		mov unidad, 'A'

	Revisar:							; revisa uno por uno las unidades disponibles
		test mascara, 1
		jz Siguiente

		mov edx, OFFSET unidad
		call WriteString
		call Crlf

	Siguiente:							; hace el salto entre uno y uno incrementando la unidad para verificar cuantas hay
		shr mascara, 1					
		inc unidad

		cmp unidad, 'Z'
		jbe Revisar

		jmp Esperar

	ErrorLectura:
		mov edx, OFFSET error
		call WriteString
		call Crlf
	Esperar:							; espera que un cracter sea ingresado para poder actualizar la pantalla en Actualizar
		mov edx,OFFSET aviso
		call WriteString
		call Crlf

		mov edx, OFFSET salir
		call WriteString
		call Crlf

		call ReadChar

		cmp al, 27
		jmp Actualizar

		exit
main ENDP
END main