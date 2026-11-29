---
name: qa-bot
description: >-
  Revisa una entrega antes de que llegue a mí. Lanza un subagente que no ha
  visto cómo se hizo, comprueba las afirmaciones del documento con mis
  archivos y con fuentes de la web, y le pone una nota de 0 a 10 con los fallos
  de más grave a menos. Si la nota es buena, me lo pasa. Si no, le dice al
  agente que lo corrija y lo vuelve a revisar. Úsala cuando diga "pasa el QA
  bot", "revisa esto", "busca los fallos", o al final de cualquier skill o
  rutina que me entregue algo.
---

# QA bot

Busca el fallo antes de que lo encuentre mi cliente. No me des la razón.

## La regla que manda

Quien hizo el documento no se corrige a sí mismo. Si ha visto cómo se hizo, tiende a darlo por bueno. Por eso la comprobación la hace un subagente aparte, que nunca ve el documento.

## Pasos

### 1. Lee la entrega y su contexto

Lee el documento entero. Lee también los archivos del Proyecto que lo tocan: mi ficha de negocio, mi archivo de estilo, mi CLAUDE.md y los archivos del cliente (contrato, métricas, correos, notas de reunión, facturas).

### 2. Hazte preguntas

Saca del documento todo lo que se puede comprobar: cifras, precios, fechas, nombres, datos de mercado, promesas. Por cada una, escribe una pregunta que la ataque. Por ejemplo:

- ¿Cuánto paga hoy este cliente según el contrato y las facturas?
- Si el documento dice cuánto sube el precio, ¿la cuenta sale con lo que paga hoy?
- ¿Qué resultado dio de verdad esta campaña según las métricas?
- ¿De dónde sale este porcentaje de mercado? ¿Hay una fuente que lo diga?

Añade una pregunta por cada uno de mis criterios (abajo).

### 3. Lanza un subagente que lo compruebe fuera

Lanza un subagente. Pásale **solo las preguntas**, nunca el documento ni lo que dice. El subagente:

- Contesta cada pregunta desde cero.
- Busca la respuesta en los archivos del Proyecto y, si hace falta, en la web.
- Por cada respuesta, dice qué fuente ha abierto y si está seguro: alta, media o baja.
- Si no encuentra nada, lo dice. No vale "según recuerdo".

### 4. Compara

Cruza cada respuesta del subagente con lo que dice el documento. Cada diferencia es un fallo. También es un fallo lo que debería estar y no está, y lo que no tiene fuente.

Dale a cada fallo una gravedad:

- **Grave**: si sale así, hay que rectificar delante del cliente. Una cifra que no cuadra con mis archivos, un dato sin fuente que sostiene una decisión, una promesa que no podemos cumplir.
- **Media**: confunde o debilita el argumento, pero no cambia la decisión.
- **Leve**: higiene. Una frase que suena a IA, una errata, algo repetido.

### 5. Pon la nota

- **9-10**: comprobado casi todo y nada que cambiar.
- **7-8**: solo fallos leves.
- **5-6**: fallos medios, o algún fallo grave que se arregla corrigiendo una cifra o quitando un dato.
- **0-4**: tantos fallos graves que hay que rehacerlo.

Si no has podido comprobar la mayoría de las afirmaciones, la nota no pasa de 6, aunque no hayas encontrado fallos. No comprobar no es lo mismo que estar bien.

### 6. Aprueba o repite

- **Nota de 8 o más**: aprueba. Me pasas la entrega con el informe.
- **Menos de 8**: no me la pases todavía. Devuélvesela al agente que la hizo con la lista de fallos para que lo corrija, y vuelve a revisar desde el paso 1.
- Como mucho, dos vueltas. Si a la segunda no aprueba, me la pasas igual con los fallos que quedan, bien a la vista.

## El informe

```
QA bot · [nombre del documento]
Nota: X de 10 · Aprueba / No aprueba
Comprobado: N de N afirmaciones

Fallos, de más grave a menos:
1. [Grave] Qué dice el documento · Qué ha encontrado el subagente y en qué fuente · Cómo se arregla
2. [Media] ...
3. [Leve] ...

Lo que está bien:
- [Lo que se ha comprobado y aguanta, para que nadie lo "arregle" luego]
```

## Lo que no hace

- No reescribe el documento. Dice qué falla y cómo se arregla; corrige el agente que lo hizo.
- No envía ni publica nada. Devuelve el informe y para.

## Mis criterios

Cámbialos por los tuyos. Cada uno se convierte en una pregunta del paso 2.

- Cada cifra y cada precio cuadran con los archivos del Proyecto.
- Ningún dato está inventado: si falta uno, se dice.
- Todo dato de mercado lleva fuente.
- Suena a mí, según mi archivo de estilo.
- Cumple las reglas de mi CLAUDE.md.
- Una propuesta lleva precio, plazo y fecha de inicio.

## Cuando se le escapa un fallo

Si encuentro un fallo que el QA bot no vio, lo añades aquí, en "Mis criterios", como una línea nueva. Lo que se cuela una vez se caza siempre.
