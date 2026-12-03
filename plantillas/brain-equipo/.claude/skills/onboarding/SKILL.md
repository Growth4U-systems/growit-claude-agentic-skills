---
name: onboarding
description: Conoce a quien entra por primera vez en el brain del equipo. Le hace unas preguntas (nombre, rol, de qué se ocupa, con qué clientes y cómo quiere las respuestas) y guarda su ficha en equipo/<nombre>.md. Úsala cuando el hook de inicio diga «ONBOARDING DEL BRAIN», cuando alguien diga que es nuevo, «hazme el onboarding» o «actualiza mi ficha».
---

# Onboarding

La primera vez que alguien trabaja con el brain, Claude no sabe quién es. Esta skill se lo pregunta y guarda las respuestas en `equipo/<nombre>.md`. La ficha se sube, así que el resto del equipo, y las sesiones en la nube, saben quién es cada uno y qué hace.

## Pasos

1. **Avisa en una línea.** «Eres nuevo en el brain: te hago unas preguntas para saber cómo ayudarte.» Si ya te había pedido algo, dile que lo haces justo después. No lo pierdas.
2. **Lee antes de preguntar.** El `CLAUDE.md`, la ficha del negocio si la hay, `equipo/` (quién está ya) y `decisiones.md`. Las opciones de las preguntas salen de ahí: los clientes, los roles y las tareas que ya aparecen en el brain. No te las inventes.
3. **El nombre, si el hook no lo sabe.** Pregúntalo solo, antes que lo demás (texto libre). El archivo es `equipo/` más el nombre en minúsculas, sin tildes y con guiones en vez de espacios: `equipo/ana-lopez.md`. Si el hook te ha dado la ruta, usa esa.
4. **El resto, en una sola vez**, con AskUserQuestion. Si no la tienes, en un mensaje con las preguntas numeradas, y espera. Cuatro preguntas como mucho:
   - Su rol en la empresa. Opciones: los roles que salen en el brain.
   - De qué se ocupa en el día a día. Opciones según el negocio.
   - Con qué clientes o proyectos trabaja. Puede elegir varios. Opciones: los del brain.
   - Cómo quiere las respuestas: «Directo y corto», «Con el detalle y el porqué» o «Paso a paso, estoy aprendiendo».
5. **Escribe la ficha** con el formato de abajo. Solo lo que ha contestado.
6. **Que git sepa su nombre**, para que sus cambios salgan firmados por él o ella:
   - En su ordenador, si `git config user.name` está vacío, ponlo solo en este repositorio: `git config user.name "<Nombre>"`. Si ya tiene uno, no lo cambies.
   - En la nube (`CLAUDE_CODE_REMOTE` es `true`), ponlo igual en esta copia. Pero la copia se borra al cerrar la sesión. Para que la próxima ya le conozca, el nombre tiene que ir en el script de configuración de su entorno: el `configuracion-nube.sh` del brain, con su nombre en `NOMBRE`. Si tienes una herramienta para cambiar el entorno, propónselo con ella. Si no, dile que lo pegue en la configuración de su entorno en Claude Code.
7. **Cierra en una línea**: el archivo y que se sube solo al acabar la respuesta. Luego sigue con lo que había pedido.

## Formato de la ficha

```markdown
# <Nombre>

- **Rol:** <su rol>
- **Se ocupa de:** <lo que hace en el día a día>
- **Clientes o proyectos:** <los que lleva>
- **Cómo quiere las respuestas:** <su respuesta>
- **En el brain desde:** <AAAA-MM-DD>
```

## Reglas

- Si ya existe su ficha, no repitas el onboarding: léela. Solo la cambias si te lo pide («actualiza mi ficha»).
- Nada de teléfonos, direcciones, documentos ni datos personales: la ficha la lee todo el equipo.
- Cada uno cambia solo su ficha. No toques las de los demás.
