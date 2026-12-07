; ---------------------------------------------------------
; Rutina de suma llamada desde C (programacion hibrida)
; Recibe dos enteros con signo y regresa la suma en EAX
; Autor: Carlos Alfonso Rivas Nuñez
; ---------------------------------------------------------
.386
.model flat, stdcall
option casemap:none

.code

SumaEnteros PROC USES ebx, valorA:SDWORD, valorB:SDWORD
    mov  ebx, valorA        ; primer operando en EBX
    mov  eax, valorB        ; segundo operando en EAX
    add  eax, ebx           ; EAX <- valorB + valorA (valor de retorno)
    ret                     ; stdcall: la rutina limpia la pila
SumaEnteros ENDP

END
