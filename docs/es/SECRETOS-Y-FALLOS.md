# Secretos y fallos

No hay ningún truco: ninguna tecla escondida da ventaja. Lo que hay es esto.

## La pista en colores

![la pista en colores](../imagenes/pista_colores.png)

*Así es la pista **con los colores que lleva en la cinta**. En la pantalla sale entera en amarillo y negro.*

Los colores están ahí, y el juego trabaja con ellos: en cada imagen prepara los **640** que tocan. Pero **no los manda nunca a la pantalla**. Lo hemos medido: los escribe todos y no lee ni uno.

Hasta el público lleva los suyos. No sabemos por qué se quedaron fuera.

## Un botón para dos

Con dos jugadores en el teclado, de fábrica **el botón de los dos es ESPACIO**. Lo que haga uno lo hace también el otro. Se arregla en CONTROLES, con REDEFINE.

## El tiro infalible

De dos, soltando en lo más alto, **el juego ni echa la suerte**: entra. Está en [Cómo se gana](COMO-SE-GANA.html).

## La demostración te cambia el tiempo

MODO DEMO se juega siempre a **veinte minutos** por parte, y al salir no los quita. El partido siguiente también es de veinte, hasta que elijas otra vez en TIEMPO.

## Una pregunta que no sirve

En el salto entre dos, el MSX mira un dato para decidir si salta (0x8C3D). Ese dato **no lo escribe nadie**. Justo al lado está el que dice quién lleva el equipo 2 (0x8C3C). Puede que quisieran mirar ese.

## El arranque se borra solo

Los colores que no se ven se preparan **encima de las rutinas del arranque**. En la primera imagen quedan machacadas; ya no hacían falta. Lo mismo les pasa a los dibujos de la clave, que están donde después se monta la pantalla.

## Lo que se quedó dentro sin usar

- Andar hacia el balón, de otra manera.
- Una lista de parejas, para repartirse a quién marcar.
- Copias de rutinas del MSX.

## Las ediciones

La cinta original, la de FERPECT y la del recopilatorio *Opera Super Sports* son **iguales byte a byte**. La que no pide clave cambia un solo byte: está en [La clave](LA-CLAVE.html).
