; ---------------------------------------------------------
; Practica: conexion USB - deteccion de unidades con la API de Windows
; Se usa GetLogicalDrives, que regresa un mapa de bits:
; bit 0 = A:, bit 1 = B:, ... bit 25 = Z:
; Autor: Carlos Alfonso Rivas Nuñez
; ---------------------------------------------------------
INCLUDE Irvine32.inc

GetLogicalDrives PROTO

TECLA_ESC = 27

.data
    encabezado       BYTE "=== Unidades detectadas en el equipo ===", 0
    instruccion      BYTE "Inserte o extraiga su memoria USB y oprima una tecla.", 0
    instruccionSalir BYTE "Oprima ESC para salir.", 0
    textoTotal       BYTE "Total de unidades: ", 0
    textoFallo       BYTE "No fue posible obtener la lista de unidades.", 0
    sufijo           BYTE ":\", 0

.code
main PROC
Ciclo:
    call Clrscr
    call MostrarUnidades        ; CF = 1 si hubo error
    jc   Falla

    call Crlf
    mov  edx, OFFSET instruccion
    call WriteString
    call Crlf
    mov  edx, OFFSET instruccionSalir
    call WriteString
    call Crlf

    call ReadChar               ; AL = tecla oprimida
    cmp  al, TECLA_ESC
    jne  Ciclo                  ; cualquier otra tecla refresca la lista
    jmp  Salir

Falla:
    mov  edx, OFFSET textoFallo
    call WriteString
    call Crlf
    call WaitMsg

Salir:
    exit
main ENDP

; ---------------------------------------------------------
; MostrarUnidades
; Imprime cada unidad existente y el total encontrado.
; Salida: CF = 0 si todo bien, CF = 1 si la API fallo
; ---------------------------------------------------------
MostrarUnidades PROC USES eax ebx ecx edx esi
    mov  edx, OFFSET encabezado
    call WriteString
    call Crlf
    call Crlf

    INVOKE GetLogicalDrives
    test eax, eax
    jz   SinUnidades

    mov  ebx, eax               ; EBX = mapa de bits
    xor  esi, esi               ; ESI = indice de letra (0 = A)
    xor  ecx, ecx               ; ECX = unidades encontradas

Recorrer:
    bt   ebx, esi               ; copia el bit ESI al acarreo
    jnc  NoExiste

    mov  eax, esi
    add  al, 'A'                ; convertir indice a letra
    call WriteChar
    mov  edx, OFFSET sufijo
    call WriteString
    call Crlf
    inc  ecx

NoExiste:
    inc  esi
    cmp  esi, 26
    jb   Recorrer

    call Crlf
    mov  edx, OFFSET textoTotal
    call WriteString
    mov  eax, ecx
    call WriteDec
    call Crlf

    clc
    ret

SinUnidades:
    stc
    ret
MostrarUnidades ENDP

END main
