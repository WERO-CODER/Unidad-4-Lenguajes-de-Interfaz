[README (1).md](https://github.com/user-attachments/files/36006873/README.1.md)
# Unidad 4 – Prácticas de Lenguaje Ensamblador

**Autor:** Carlos Alfonso Rivas Nuñez

Este repositorio contiene las tres prácticas de la Unidad 4. Están escritas en lenguaje ensamblador x86 (MASM, 32 bits) y usan la biblioteca Irvine32. Una de ellas también usa lenguaje C.

---

## Contenido

| Archivo | Práctica | Descripción |
|---|---|---|
| `U4_P1_Cursor_Movimiento.asm` | P1 | Posiciona el cursor y cambia los colores de la consola |
| `U4_P2_Programacion_hibrida.asm` | P2 | Rutina en ensamblador que suma dos enteros y se llama desde C |
| `main.c` | P2 | Programa en C que llama a la rutina `SumaEnteros` |
| `U4_P3_ConexionUSB.asm` | P3 | Detecta las unidades del equipo y muestra si se conecta o retira una USB |

---

## Requisitos

- Windows
- Visual Studio con las herramientas de C++ (incluye MASM, `ml.exe`)
- Biblioteca **Irvine32** (`Irvine32.inc`, `Irvine32.lib`) configurada en el proyecto, necesaria para P1 y P3
- Proyecto configurado para **x86 (32 bits)**

---

## P1 – Movimiento del cursor

**Archivo:** `U4_P1_Cursor_Movimiento.asm`

Muestra cómo mover el cursor y cómo cambiar el color del texto en la consola.

**Funcionamiento:**
1. Pone la consola con fondo verde y letras blancas, limpia la pantalla y espera una tecla.
2. Escribe la palabra `CASA` en el renglón 5, columna 10.
3. Cambia el color a letras amarillas con fondo rojo y escribe `MA` dos posiciones a la derecha. En pantalla queda **`CAMA`**.
4. Regresa la consola a sus colores normales.

**Procedimientos de Irvine32 usados:** `SetTextColor`, `Clrscr`, `Gotoxy`, `WriteString`, `ReadChar`.

**Procedimiento propio:** `EscribirEn` recibe la cadena en `ESI`, la columna en `BL` y el renglón en `BH`. Mueve el cursor a esa posición y escribe la cadena.

---

## P2 – Programación híbrida (C + ensamblador)

**Archivos:** `main.c` y `U4_P2_Programacion_hibrida.asm`

El programa en C llama a una función escrita en ensamblador, que suma dos números enteros con signo.

**Funcionamiento:**
- En C se declara el prototipo `int __stdcall SumaEnteros(int a, int b);`.
- La rutina `SumaEnteros` del `.asm` recibe los dos valores (`SDWORD`), los suma y deja el resultado en `EAX`, que es el valor de retorno.
- Ambos archivos usan la convención **stdcall**, en la que la función llamada limpia la pila.

**Salida esperada:**
```
45 + (-12) = 33
```

**Nota:** el nombre de la función debe ser igual en los dos archivos. Si no coincide, el enlazador no encuentra el símbolo `_SumaEnteros@8`.

---

## P3 – Conexión USB

**Archivo:** `U4_P3_ConexionUSB.asm`

Lista las unidades lógicas del equipo con la función de la API de Windows `GetLogicalDrives`. Sirve para comprobar cuándo se conecta o se retira una memoria USB.

**Funcionamiento:**
1. `GetLogicalDrives` regresa un mapa de bits: el bit 0 corresponde a `A:`, el bit 1 a `B:`, y así hasta el bit 25, que corresponde a `Z:`.
2. El procedimiento `MostrarUnidades` revisa cada bit con la instrucción `bt`. Por cada unidad que existe imprime su letra (`'A' + índice`) seguida de `:\`.
3. Al final muestra el total de unidades encontradas.
4. Con cualquier tecla la lista se actualiza. Con **ESC** el programa termina.
5. Si la API falla, el procedimiento activa la bandera de acarreo (`CF = 1`) y el programa muestra un mensaje de error.

**Ejemplo de salida:**
```
=== Unidades detectadas en el equipo ===

C:\
D:\
E:\

Total de unidades: 3

Inserte o extraiga su memoria USB y oprima una tecla.
Oprima ESC para salir.
```

---

## Cómo compilar y ejecutar

1. Crear en Visual Studio un proyecto vacío de C++ y activar las personalizaciones de compilación para **masm**: clic derecho en el proyecto → *Dependencias de compilación* → *Personalizaciones de compilación* → marcar `masm`.
2. Agregar el archivo `.asm` de la práctica. Para P2, agregar también `main.c`.
3. Para P1 y P3, configurar las rutas de Irvine32:
   - *Microsoft Macro Assembler → General → Include Paths*: carpeta de Irvine
   - *Vinculador → General → Directorios de bibliotecas adicionales*: carpeta de Irvine
   - *Vinculador → Entrada → Dependencias adicionales*: `Irvine32.lib`
4. Seleccionar la plataforma **x86** y compilar con **Ctrl + F5**.

Cada práctica se compila en su propio proyecto, porque P1 y P3 tienen cada una su propio `main`.
