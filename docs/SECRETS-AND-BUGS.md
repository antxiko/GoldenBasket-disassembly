# Secrets and bugs

There is no cheat: no hidden key gives you an edge. What there is, is this.

## The court in colour

![the court in colour](imagenes/pista_colores.png)

*This is the court **with the colours it carries on the tape**. On screen it is all yellow and black.*

The colours are there, and the game works on them: in every picture it prepares the **640** that belong. But it **never sends them to the screen**. We measured it: it writes them all and reads not one.

Even the crowd has its own. We do not know why they were left out.

## One button for two

With two players on the keyboard, out of the box **both have SPACE as their button**. Whatever one does, the other does too. You can fix it in CONTROLES, with REDEFINE.

## The shot that cannot miss

For two, letting go at the very top, **the game does not even roll the dice**: it goes in. See [How to win](HOW-TO-WIN.html).

## The demo changes your time

MODO DEMO always plays **twenty-minute** halves, and does not undo it when you leave. The next match is twenty minutes too, until you choose again in TIEMPO.

## A pointless question

At the tip-off, the MSX looks at a value to decide whether to jump (0x8C3D). **Nobody ever writes** that value. Right next to it is the one that says who plays team 2 (0x8C3C). Perhaps they meant to look at that one.

## The start-up erases itself

The colours nobody sees are prepared **on top of the start-up routines**. The first picture wipes them out; they were no longer needed. The same happens to the drawings of the code, which sit where the screen is later put together.

## Left inside, unused

- Another way of walking towards the ball.
- A list of pairs, for sharing out who marks whom.
- Copies of routines from the MSX itself.

## The editions

The original tape, the FERPECT one and the one in the *Opera Super Sports* compilation are **the same, byte for byte**. The one that asks for no code changes a single byte: see [The code](THE-CODE.html).
