#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Golden Basket'
EDITOR = 'Opera Soft'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/GoldenBasket-disassembly'
SHA1 = '19ff409619cadc66a4eb38dec11b9f0ed9acdd69'
TAM = 45825
CODIGO = 17907
DATOS = 27918
RUTINAS = 978
INSTRUCCIONES = 8090
COMENTARIOS = 7547


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Golden Basket</em> es un juego de Opera Soft de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de '
       'sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Golden Basket</em> is a 1990 Opera Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Golden Basket - desensamblado comentado',
        'claim': 'Baloncesto cinco contra cinco, con <b>una clave de letras griegas</b> antes de empezar. Aqu&iacute; '
                 'est&aacute; <b>la tarjeta entera</b>, por si perdiste la tuya. Y el momento exacto en que hay que soltar el '
                 'bal&oacute;n para que <b>entre siempre</b>.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>uno o dos</b> jugadores',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>19ff4096...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Golden Basket - commented disassembly',
        'claim': 'Five-a-side basketball, with <b>a code in Greek letters</b> before you can start. Here is <b>the whole '
                 'card</b>, in case you lost yours. And the exact moment to let go of the ball so that it <b>always goes in</b>.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>one or two</b> players',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>19ff4096...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, menus and rules', 'teclas, men&uacute;s y reglas'),
  ('THE-CODE.html', 'LA-CLAVE.html', 'The code', 'La clave', 'the whole card, rebuilt', 'la tarjeta entera, rehecha'),
  ('HOW-TO-WIN.html',
   'COMO-SE-GANA.html',
   'How to win',
   'C&oacute;mo se gana',
   'scoring every time, and stealing',
   'meter siempre, y robar'),
  ('THE-DRAWINGS.html',
   'LOS-DIBUJOS.html',
   'The drawings',
   'Los dibujos',
   'the court and the players',
   'la pista y los jugadores'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'one tune and six effects', 'una m&uacute;sica y seis efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it says, translated',
   'todo lo que dice, traducido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'hidden colours, and a shared key',
   'colores escondidos, y una tecla compartida')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'how ten players think',
   'c&oacute;mo piensan diez jugadores')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
