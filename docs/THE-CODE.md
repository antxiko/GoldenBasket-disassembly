# The code

![the code](imagenes/clave.gif)

*Here it asks for row K, column 5.*

At the start a random **row** (FILA) and **column** (COLUMNA) come up, and you must enter four symbols. Choose with the **cursor keys** and enter with **RETURN**. You can fail as often as you like: it asks for the same one again.

## The card

[![the card](imagenes/tarjeta.png)](imagenes/tarjeta.png)

*All 234 squares. Click to see it at full size.*

This card **is not copied from any other**: we drew it from the formula inside the game, and all 234 match the ones it works out.

![the ten symbols](imagenes/simbolos.png)

## How it is worked out

Number the symbols from 0 to 9, starting with the top row. The row is *F* (A is 0) and the column *C* (1 is 0). Of each sum, only **the last digit** counts:

| Symbol | |
|---|---|
| 1st | 16 × F + 32 × C + 24 |
| 2nd | 16 × F + C + 27 |
| 3rd | 32 × F + 32 × C + 256 |
| 4th | F + 2 × C + 3 + the third one |

There are 234 squares but only **90 different codes**: row K is the same as A, L the same as B, and so on.

## The one that skipped it

There is a copy of the tape on the internet that asks for nothing. It is the same one **with a single byte changed**: at 0x010A, where it said «call the code routine», it says «load a number».
