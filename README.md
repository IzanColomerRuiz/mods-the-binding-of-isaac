# AVISO

Este mod está hecho en una tarde por aburrimiento y con IA. Simplemente estaba una mañana estudiando, me salió una canción en Spotify y dije "coño, qué bien quedaría como canción personalizada del modo Berserker del Isaac", y aquí estoy. Este mod trae por defecto una canción que, a mi parecer, está tope wapa, pero te dejo abajo una guía de cómo cambiarla a tu gusto de forma MUY sencilla.

## Cómo cambiar la canción por la que quieras

1. Entra a los archivos locales del mod con la ruta `C:\Program Files (x86)\Steam\steamapps\common\The Binding of Isaac Rebirth\mods\! [IZAN] Tainted Samson - Custom Music`.

2. Entra a `resources/sfx/`

3. Sustituye el ya existente `berserkstart.wav` por la canción que quieras.

¡ATENCIÓN!

La canción que se sustiya debe cumplir x requisitos:

1. **DEBE** tener la extensión `.wav`.

2. **DEBE** llamarse berserkstart. (En su conjunto, el archivo **SIEMPRE** se llamará `berserkstart.wav`).

3. La canción **DEBE** estar en 44.100 kHz. Para esto, recomiendo pasar la canción por algún programa como `Audacity` y exportar la canción en un .wav y en 44.100 kHz.

## Ajustar el volumen

La canción de normal está a un volumen medio, pero si quieres puedes modificar el volumen en el que se escucha de forma locaa de la siguiente forma:

Abre `main.lua` con el Bloc de notas y modifica el número de la línea:

`local VOLUMEN = 0.5`

Sustituye `0.5` por un valor entre `0.0` y `1.0`.

Enhorabuena, disfruta del mod. <3
