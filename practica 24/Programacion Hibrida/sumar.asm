INCLUDE Irvine32.inc
; Materia: Lenguajes de Interfaz 
; Alumno: Leonardo David Garcia Leyva
; Horario: 9:00 - 10:00
; Docente: Dr. José Luis Medina Jiménez 
; Práctica: 02 UNIDAD 4
; Descripción: Programacion hibrida haciendo uso de STDCall
option casemap:none	; hace que ensamblador no distinga entre minusculas y mayusculas
.data
	
.code
sumar PROC PUBLIC primero: SDWORD, segundo: SDWORD	; LA S ANTES DE DWORD PERMITE RECIBIR NUMEROS NEGATIVOS
	mov eax, primero
	add eax, segundo

	RET ; retorna eax
	
sumar ENDP
END