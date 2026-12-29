# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `19ff409619cadc66a4eb38dec11b9f0ed9acdd69` |
| Bytes in the listings | 45,825 |
| Code | 17,907 bytes |
| Data, all of it named | 27,918 bytes |
| Instructions | 8,090, 7,547 of them commented: 93.3% |

Reassembled, the two listings give **the whole tape, byte for byte**.

The names of the routines, variables and data were written by hand, and so were some comments. The rest is written by a program of ours from those names.

## The two listings

- `cargador.asm`: what `BLOAD"CAS:",R` loads. It is the same, byte for byte, as the one in Opera's motorcycle game of that year.
- `juego.asm`: the game, from 0x0100 to 0xB000.

## How ten players think

Each player is a 34-byte record, and in every picture does **one of five things**: go to his place for the tip-off, chase a loose ball, carry it, attack without it, or defend.

- **Attacking**: each has eight spots in the other half, and moves from one to another at random.
- **Defending**: each marks one fixed player of the other team. He stands between him and the ball, a few steps away. Whoever marks the ball carrier stands right in front of him. The one nearest to the ball goes for it.
- **Difficulty** enters through a random number: stealing, intercepting, scoring and standing in the right place.

The game keeps track of what is going on with a single number, 0 to 7: the tip-off, in play, sideline throw-in for either team, baseline throw-in for either, and free throws for either. The ball has another, 0 to 11.

## How it is drawn

The court is **155 pieces** made from 34 drawings. Everything is put together in memory and then copied to the screen. Not a single sprite is used. Players are drawn from back to front.

| In `juego.asm` | |
|---|---|
| `t_balon` (0x05B5) | the ball, and whether it goes out |
| `estan_de_cara` (0x15AD) | whether two players face each other |
| `es_de_tres` (0x1607) | whether a shot is worth three |
| `busca_companero` (0x1CA8) | which teammate a pass goes to |
| `quiere_tirar` (0x1EE7) | when the MSX shoots |
| `va_a_entrar` (0x204E) | whether a shot goes in |
| `tira_el_libre_1` (0x29CF) | the free throw |
| `defiende_jugando_1` (0x2AC1) | stealing and defending |
| `reloj_corre` (0x358C) | the clock and the thirty seconds |
| `pinta_una_ficha` (0x794E) | drawing a player, light or dark |
| `inventa_la_clave` (0x9C5F) | making up the code |


## Checked

- All **234 codes**, against the ones the game works out: 0 different.
- The court, at 48 positions of the window, against the one the game builds: **0 points different**.
- By running each case many times: the two-pointer, the three-pointer, dunks, free throws, stealing face to face and from behind, and what the MSX scores at difficulty 0 and 9.
- **A whole demo match**, both halves, right to the final sign. We set two-minute halves instead of twenty.

**Not checked:** we have not played a whole match against the MSX. And we have never seen the paper card.

## Rebuilding it

Put your tape in the root as `goldenbasket.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
