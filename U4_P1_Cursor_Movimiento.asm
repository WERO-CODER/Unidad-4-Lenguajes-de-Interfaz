; ---------------------------------------------------------
; Practica: posicionamiento del cursor y colores de consola
; Escribe "CASA" y despues sobrescribe "SA" con "MA" -> "CAMA"
; Autor: Carlos Alfonso Rivas Nuñez
; ---------------------------------------------------------
INCLUDE Irvine32.inc

FILA    = 5                     ; renglon donde se escribe la palabra
COLUMNA = 10                    ; columna inicial de la palabra

.data
    mensaje  BYTE "Oprima cualquier tecla para continuar...", 0
    palabra  BYTE "CASA", 0
    nuevo    BYTE "MA", 0

.code
main PROC
    ; fondo verde con letras blancas
    mov  eax, white + (green * 16)
    call SetTextColor
    call Clrscr

    mov  edx, OFFSET mensaje
    call WriteString
    call ReadChar

    ; escribir la palabra original
    mov  esi, OFFSET palabra
    mov  bl, COLUMNA
    mov  bh, FILA
    call EscribirEn
    call ReadChar

    ; cambiar color y sobrescribir las ultimas dos letras
    mov  eax, yellow + (red * 16)
    call SetTextColor

    mov  esi, OFFSET nuevo
    mov  bl, COLUMNA + 2        ; dos posiciones a la derecha
    mov  bh, FILA
    call EscribirEn
    call ReadChar

    ; dejar la consola con sus colores normales
    mov  eax, lightGray + (black * 16)
    call SetTextColor

    exit
main ENDP

; ---------------------------------------------------------
; EscribirEn
; Mueve el cursor y escribe una cadena.
; Entrada: ESI = direccion de la cadena
;          BL  = columna
;          BH  = renglon
; ---------------------------------------------------------
EscribirEn PROC USES edx
    mov  dl, bl
    mov  dh, bh
    call Gotoxy
    mov  edx, esi
    call WriteString
    ret
EscribirEn ENDP

END main
