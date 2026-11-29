---
name: minuta-reunion
description: Hace la minuta de una reunión ya celebrada. Busca la reunión, lee la transcripción o las notas y deja dos cosas listas para revisar, un informe corto con decisiones y tareas, y un borrador de correo para todos los asistentes. Úsala cuando el usuario diga «hazme la minuta», «resume la reunión de ayer», «manda el resumen a los asistentes» o «qué se acordó en la reunión con X». No la uses para preparar una reunión que todavía no ha pasado, ni para resumir un documento o un correo que no sean de una reunión.
---

# Minuta de reunión

El objetivo es una minuta que la gente lea de verdad: corta, con lo que se decidió y con quién hace qué y para cuándo. Nada de resumir la conversación entera.

## 1. Encuentra la reunión

- Si el usuario dice cuál es (con quién, qué día), usa esa.
- Si no lo dice, mira el calendario (el conector de calendario o un archivo como `calendario.md`), coge la última reunión que ya haya terminado y confirma con el usuario el título y la fecha antes de seguir.
- Busca la transcripción y las notas en la carpeta de trabajo: primero en una carpeta `reuniones/`, luego en el resto. Valen nombres como `*transcripcion*.md`, `notas-reunion-*.md` o un `.txt`, `.docx` o `.vtt` exportado de Meet, Zoom o Teams. Si hay varias, elige la que coincide en fecha y asistentes.
- Si no encuentras nada, pide al usuario que pegue la transcripción o sus notas. No sigas sin material.

## 2. Reúne el material

- Lee la transcripción entera y, si existen, las notas del usuario de esa reunión. Si no coinciden en algo, márcalo con «[comprobar]»: la transcripción automática se equivoca con cifras y nombres.
- Saca la lista de asistentes del encabezado de la transcripción o del calendario.
- Busca sus direcciones de correo en los correos recibidos (el conector de correo o una carpeta `correos/`). Si no las encuentras, pídeselas al usuario.

## 3. Escribe el informe

Guárdalo donde diga el `CLAUDE.md` del Proyecto para las entregas. Si no dice nada, en una carpeta `minutas/` (créala si no existe). Nombre: `AAAA-MM-DD-minuta-tema.md`, con la fecha de la reunión. Usa esta estructura y nada más:

```
# Minuta · [Título de la reunión] · [fecha]
Asistentes: [nombres]

## Lo que se decidió
- [Una línea por decisión]

## Tareas
| Quién | Qué | Para cuándo |
|---|---|---|
| [Nombre] | [Tarea concreta] | [Fecha] |

## Temas abiertos
- [Lo que se habló y no se cerró]

## Próxima reunión
[Fecha y hora, o «sin fecha»]
```

Reglas:
- Una página como mucho. Si algo no es una decisión, una tarea o un tema abierto, no entra.
- Cada tarea lleva responsable y fecha. Las fechas relativas («hoy», «el viernes», «el martes») pásalas a fecha real contando desde el día de la reunión. Si en la reunión no se dijo, escribe «[sin responsable]» o «[sin fecha]» para que el usuario lo vea.
- Lo que alguien dijo que hay que confirmar (una cifra, un precio) va en temas abiertos o con «[comprobar]», no como decisión.
- Las cifras, los nombres y las fechas, tal cual se dijeron. No inventes nada. Si algo no está claro en la transcripción, márcalo con «[comprobar]».
- Si existe un archivo de estilo del usuario (por ejemplo `estilo.md` o lo que diga su `CLAUDE.md`), escribe en su tono.

## 4. Prepara el correo para los asistentes

- Para: todos los asistentes. Asunto: `Minuta · [Título] · [fecha]`.
- Cuerpo corto, que se lea en el móvil:
  1. Un saludo de una línea.
  2. Las decisiones, en tres puntos como mucho.
  3. Las tareas agrupadas por persona, para que cada uno encuentre lo suyo.
  4. La próxima reunión.
  5. «La minuta completa va adjunta» o el enlace al archivo.
- Si tienes acceso al correo (Gmail u Outlook), déjalo como **borrador**. **Nunca lo envíes.**
- Si no tienes acceso al correo, guarda el texto junto al informe, con el mismo nombre terminado en `-correo.md`.

## 5. Antes de terminar, comprueba

- [ ] Ninguna tarea sin responsable ni fecha sin marcar.
- [ ] Nada en la minuta que no salga de la transcripción o de las notas.
- [ ] El correo tiene a todos los asistentes y no se ha enviado.

Termina con un mensaje corto al usuario: dónde está el informe, dónde está el correo (en borradores o en un archivo) y qué ha quedado marcado como «[sin responsable]», «[sin fecha]» o «[comprobar]».
