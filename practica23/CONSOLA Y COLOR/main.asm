INCLUDE Irvine32.inc
; Materia: Lenguajes de Interfaz 
; Alumno: Leonardo David Garcia Leyva
; Horario: 9:00 - 10:00
; Docente: Dr. José Luis Medina Jiménez 
; Práctica: 01 UNIDAD 4
; Descripción: Colores en la consola y reposicion de caracteres con gotoxy
.data
aviso BYTE "Presione una tecla para continuar.", 0
mensajeInicio BYTE "ABCD", 0
reemplazo BYTE "XY", 0

.code
main PROC
    mov eax, red + (white*16)
    call setTextColor
    call Clrscr

    mov edx, OFFSET aviso
    call WriteString
    call readChar

    mov dl, 60
    mov dh, 20
    call Gotoxy

    mov edx, OFFSET mensajeInicio
    call WriteString
    call readChar

    mov dl, 61
    mov dh, 20
    call Gotoxy
    call readChar

    mov eax, 5 + (white*16)
    call setTextColor

    mov edx, OFFSET reemplazo
    call WriteString
    ; la D desaparece ya que el cursor queda encima de ella y al salir del programa
    ; la consola imprime el texto de salida donde queda despues de imprimir
    ; setcolortext queda activo el atributo de color y la terminal lo hereda para el mensaje de cierre

    ; se restaura el color original 
    mov eax, black + (white*16)
    call SetTextColor

    ; Mover el cursor lejos de la D
    mov dl, 0
    mov dh, 22
    call Gotoxy

    call readChar

    exit
main ENDP
END main