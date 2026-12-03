# El brain de tu equipo (plantilla)

Tu repositorio del proyecto, compartido con el equipo y al día solo.
Lo que apunta uno, al día siguiente lo sabe el resto. Al empezar trae lo último; al acabar cada respuesta sube los cambios.

Es la plantilla de la lección 9.3 del curso Claude Agentic. No es un repositorio nuevo: es lo que le añades al que ya tienes.
Antes, haz la lección 9.1: ahí subes tu carpeta del proyecto a un repositorio privado de GitHub.

## Qué lleva el brain

Todo lo que has montado en el curso, más tres piezas de esta plantilla: los hooks, las decisiones y aprendizajes, y las sesiones.

| Ya lo tienes | Para qué |
|---|---|
| `CLAUDE.md` | Las reglas del proyecto. |
| La ficha del negocio, `estilo.md`, `marca/` | Quiénes sois, cómo escribís y cómo es la marca. |
| `reuniones/` | Transcripciones y minutas. |
| `entregas/` | Lo que ya habéis entregado. |
| `.claude/skills` | Vuestras skills: qa-bot, minuta… |

| Lo añade esta plantilla | Para qué |
|---|---|
| `.claude/hooks/traer.sh` | Al empezar: trae lo último y le cuenta a Claude qué ha cambiado. |
| `.claude/hooks/guardar.sh` | Al acabar cada respuesta: si hay cambios, los guarda y los sube. |
| `.claude/settings.json` | Activa los dos hooks. |
| `decisiones.md` | Lo que ya está decidido: fecha, qué y quién. |
| `aprendizajes.md` | Lo que os funciona y lo que no, en una línea. |
| `sesiones/` y la skill `guardar-sesion` | Un resumen de cada sesión: qué se hizo, qué se decidió y qué queda. |
| `CLAUDE-equipo.md` | El bloque que se añade a tu CLAUDE.md: cómo leer, apuntar y guardar en equipo. |
| Líneas de `.gitignore` y `.gitattributes` | Lo que nunca sube (claves, `privado/`) y que dos líneas nuevas a la vez se queden las dos. |

Un hook es una orden que Claude Code ejecuta solo, en un momento fijo. No depende de que Claude se acuerde.

Lo que **no** va en el brain: lo personal de cada uno (quién eres, tu rol). Va en `privado/sobre-mi.md`, que no se sube, o en tus instrucciones globales (Módulo 2).
Lo que ya subiste antes sigue en el historial de GitHub: si era sensible, pídele a Claude que lo limpie.

## Dónde se guarda cada cosa

- **Lo que se decide, se aprende o se cambia** va a los archivos de texto del repositorio.
- **Cada sesión**, si dices «guarda la sesión», va a `sesiones/AAAA-MM-DD-autor-tema.md`.
- **Cada cambio** queda en GitHub, con quién lo hizo y cuándo. Puedes ver el historial de cada archivo y volver a la versión de ayer.
- **La conversación entera** no se sube: se queda solo en tu ordenador.

No hace falta base de datos. Son archivos de texto que Claude lee directamente y GitHub guarda con su historial.

## Cómo se monta

1. Descarga `brain-equipo.zip` en tu carpeta de Descargas.
2. Abre Claude Code en la carpeta de tu proyecto (la que subiste a GitHub en la lección 9.1) y pégale esto:

```
Convierte este repositorio en el brain de mi equipo con la plantilla brain-equipo.zip, de mis Descargas.
1. Copia a esta carpeta su .claude (hooks, settings y la skill guardar-sesion), decisiones.md, aprendizajes.md y la carpeta sesiones. Si algo ya existe, júntalo sin borrar lo mío.
2. Añade al final de mi CLAUDE.md lo que pone su CLAUDE-equipo.md, y a mi .gitignore y .gitattributes las líneas de los suyos.
3. Lo que dice quién soy yo (nombre y rol) pásalo a privado/sobre-mi.md, que no se sube. Las reglas de trabajo y el contexto del proyecto se quedan en el CLAUDE.md: son del equipo. Dime qué has movido.
4. Sube los cambios a mi repositorio de GitHub y explícame en tres frases qué hacen los dos hooks.
5. Dime qué tienen que hacer mis compañeros para usarlo.
6. Para escribir en .claude, pídeme permiso y espera. No me des scripts para hacerlo yo.
```

   Te pedirá permiso para escribir en `.claude/`, donde van los hooks: Claude Code lo protege. Dile que sí.
3. En GitHub, invita a tus compañeros al repositorio.
4. Cada compañero se lo baja (clona) en su ordenador y abre Claude Code **en esa carpeta**. Los hooks solo funcionan si la sesión se abre ahí. Si quiere, crea su propio `privado/sobre-mi.md`.

## Pruébalo tú solo, con dos carpetas

No necesitas a nadie. Haces de los dos compañeros en tu ordenador.

1. En tu carpeta, pídele a Claude:
   «Bájate otra copia de mi repositorio en una carpeta al lado de esta, que se llame brain-pablo, y pon de autor «Pablo» solo en esa carpeta.»
2. En tu carpeta: «Apunta que el brief de TikTok de NovaTech sale el viernes 18 de diciembre. Lo decide Carlos.»
   Mira GitHub: hay un cambio nuevo con tu nombre, sin que hayas dicho «súbelo».
3. Abre una sesión **nueva** de Claude Code en la carpeta `brain-pablo` y pregunta: «¿Cuándo sale el brief de TikTok de NovaTech?»
   Te cuenta la novedad y contesta «el viernes 18». Si te sale esto, funciona.
4. La sesión. En tu carpeta: «Guarda la sesión.» Aparece un archivo nuevo en `sesiones/`.
   Abre otra sesión nueva en `brain-pablo` y pregunta: «¿Qué ha hecho hoy el equipo?»
5. El choque. Deja abierta la sesión de Pablo. En tu carpeta: «Cambia el fee de NovaTech: ahora son 3.500 € al mes desde enero. Lo decide Carlos.»
   Vuelve a la sesión de Pablo, **la misma**, y pide: «Cambia el fee de NovaTech: ahora son 3.200 € al mes e incluye TikTok.»
   Claude junta los dos cambios y te pregunta cuál vale.

Cuando acabes, borra la carpeta `brain-pablo` y, si quieres, los cambios de prueba.

## Si dos tocan lo mismo

- Si cambiáis partes distintas, aunque sea del mismo archivo, se juntan solas.
- En `decisiones.md` y `aprendizajes.md` se añade, no se cambia: si los dos añadís una línea a la vez, se quedan las dos, y Claude ve si se contradicen.
- Cada sesión es un archivo distinto, así que los resúmenes nunca chocan.
- Si cambiáis la misma línea, el hook se lo dice a Claude y él junta los dos cambios.
- Si se contradicen (dos precios, dos fechas), la plantilla le pide que no elija: que deje los dos marcados con `[POR DECIDIR]` y te pregunte. En las pruebas, a veces se queda con lo que le has pedido tú y te avisa de que lo confirmes.

Lee siempre lo que te cuenta que ha juntado.

## Lo que hay que vigilar

- **Solo repositorios de tu equipo.** Los hooks de un repositorio se ejecutan en tu ordenador. La primera vez, Claude Code te pregunta si confías en la carpeta; si dices que sí, sus hooks corren cada vez. Míralos antes.
- **Nada de claves ni datos personales.** Todo lo que se apunta lo lee el equipo entero. Las claves van en los secretos del entorno (lección 9.1).
- **Solo sube texto.** El hook guarda los `.md` y las skills de `.claude/skills`. Otros archivos (PDF, Excel, imágenes) los subes tú, pidiéndoselo a Claude.
- **En la nube, los hooks no hacen nada.** La sesión ya empieza con una copia nueva, y lo que cambie lo sube Claude a una rama aparte, para que lo revises (lección 9.1). En un hilo en la nube dentro de un Proyecto, los hooks del repositorio no se ejecutan [verificar en pantalla].
- **Sin conexión no sube.** Te sale un aviso, y lo vuelve a intentar en la siguiente respuesta. Lo mismo si cortas una respuesta a medias: se sube en la siguiente.
- **Aquí se sube directo a la rama principal.** Es texto y el historial lo deshace. Si queréis revisar cada cambio antes de que entre, este no es vuestro sistema: rama aparte y PR, como en la lección 9.1.
- **Si un cambio no aparece en GitHub**, pídele a Claude que mire el estado de git y te lo explique.
- **En Windows**, los hooks necesitan Git Bash, que se instala con Git para Windows. Y git tiene que saber tu nombre: si al guardar te sale un aviso, pídele a Claude que lo configure. [verificar en Windows: la plantilla solo está probada en Mac]

## Lo que ves en GitHub

Cada guardado es un cambio con el nombre de quien lo hizo: «Actualiza decisiones.md». Después de un choque verás también uno que empieza por «Merge branch 'main'»: es la fusión de los dos cambios.
