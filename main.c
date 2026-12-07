/*
 * Programacion hibrida: C + ensamblador
 * Autor: Carlos Alfonso Rivas Nuñez
 */
#include <stdio.h>

/*
 * Prototipo de la rutina escrita en ensamblador.
 * Se declara con __stdcall para que coincida con el .model flat, stdcall del .asm
 */
int __stdcall SumaEnteros(int a, int b);

int main(void)
{
    int valorA = 45;
    int valorB = -12;
    int total;

    /* la suma se hace en ensamblador y el resultado regresa en EAX */
    total = SumaEnteros(valorA, valorB);

    printf("%d + (%d) = %d\n", valorA, valorB, total);

    return 0;
}
