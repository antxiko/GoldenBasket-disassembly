# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `19ff409619cadc66a4eb38dec11b9f0ed9acdd69` |
| Bytes en los listados | 45.825 |
| Código | 17.907 bytes |
| Datos, todos con nombre | 27.918 bytes |
| Instrucciones | 8.090, comentadas 7.547: el 93,3 % |

Reensamblados, los dos listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y algunos comentarios. El resto lo escribe un programa nuestro a partir de esos nombres.

## Los dos listados

- `cargador.asm`: lo que se carga con `BLOAD"CAS:",R`. Es el mismo, byte a byte, que el del juego de motos de Opera de ese año.
- `juego.asm`: el juego, de 0x0100 a 0xB000.

## Cómo piensan diez jugadores

Cada jugador es una ficha de 34 bytes, y en cada imagen hace **una de cinco cosas**: ir a su sitio para el salto inicial, buscar un balón suelto, llevarlo, atacar sin él o defender.

- **Atacar**: cada uno tiene ocho sitios en el campo contrario. Va de uno a otro, al azar.
- **Defender**: cada uno marca a uno fijo del otro equipo. Se pone entre él y el balón, a unos pasos. El que marca al que lo lleva se le planta delante. El más cercano al balón va a por él.
- **La dificultad** entra en un número al azar: robar, cortar pases, acertar y colocarse bien.

El juego sabe en qué momento está con un solo número, de 0 a 7: el salto inicial, en juego, saque de banda de uno u otro, de fondo de uno u otro, y tiros libres de uno u otro. El balón, con otro, de 0 a 11.

## Cómo se pinta

La pista son **155 trozos** que salen de 34 dibujos. Todo se monta en la memoria y después se vuelca a la pantalla. No se usa ni un sprite. Los jugadores se pintan de atrás adelante.

| En `juego.asm` | |
|---|---|
| `t_balon` (0x05B5) | el balón, y si se sale |
| `estan_de_cara` (0x15AD) | si dos jugadores están de cara |
| `es_de_tres` (0x1607) | si un tiro es de tres |
| `busca_companero` (0x1CA8) | a qué compañero va un pase |
| `quiere_tirar` (0x1EE7) | cuándo tira el MSX |
| `va_a_entrar` (0x204E) | si un tiro entra |
| `tira_el_libre_1` (0x29CF) | el tiro libre |
| `defiende_jugando_1` (0x2AC1) | robar y defender |
| `reloj_corre` (0x358C) | el reloj y los treinta segundos |
| `pinta_una_ficha` (0x794E) | pintar un jugador, claro u oscuro |
| `inventa_la_clave` (0x9C5F) | inventarse la clave |


## Comprobado

- Las **234 claves**, contra las que calcula el juego: 0 distintas.
- La pista, en 48 sitios de la ventana, contra la que monta el juego: **0 puntos distintos**.
- Ejecutado muchas veces cada caso: el tiro de dos, el de tres, los mates, los tiros libres, robar de cara y por la espalda, y lo que mete el MSX con la dificultad 0 y la 9.
- **Un partido entero de demostración**, las dos partes, hasta el cartel del final. Le pusimos dos minutos por parte en vez de veinte.

**Sin comprobar:** no hemos jugado un partido entero contra el MSX. Y la tarjeta de papel no la hemos visto.

## Rehacerlo

Pon tu cinta en la raíz como `goldenbasket.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
