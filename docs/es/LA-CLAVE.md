# La clave

![la clave](../imagenes/clave.gif)

*Aquí pide la fila K, columna 5.*

Al empezar salen una **fila** y una **columna** al azar, y hay que marcar cuatro símbolos. Se elige con los **cursores** y se marca con **RETURN**. Puedes fallar las veces que quieras: vuelve a pedir la misma.

## La tarjeta

[![la tarjeta](../imagenes/tarjeta.png)](../imagenes/tarjeta.png)

*Las 234 casillas. Pulsa para verla a tamaño real.*

Esta tarjeta **no está copiada de ninguna**: la hemos dibujado con la fórmula que lleva el juego, y las 234 coinciden con las que él calcula.

![los diez símbolos](../imagenes/simbolos.png)

## Cómo se calcula

Numera los símbolos del 0 al 9, primero la fila de arriba. La fila es *F* (la A es 0) y la columna, *C* (la 1 es 0). De cada cuenta, solo vale **la última cifra**:

| Símbolo | |
|---|---|
| 1.º | 16 × F + 32 × C + 24 |
| 2.º | 16 × F + C + 27 |
| 3.º | 32 × F + 32 × C + 256 |
| 4.º | F + 2 × C + 3 + el tercero |

Hay 234 casillas, pero solo **90 claves distintas**: la fila K es igual que la A, la L que la B, y así.

## El que se la saltaba

En internet hay una copia de la cinta que no pide nada. Es la misma **con un solo byte cambiado**: en 0x010A, donde decía «llama a la rutina de la clave», dice «carga un número».
