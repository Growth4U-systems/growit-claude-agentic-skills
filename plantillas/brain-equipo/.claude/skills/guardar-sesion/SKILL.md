---
name: guardar-sesion
description: Guarda un resumen de la sesión de trabajo en sesiones/ para que lo lea el equipo. Úsala cuando el usuario diga «guarda la sesión», «guárdalo para el equipo», «deja constancia de lo que hemos hecho», o cuando se despida después de una sesión con cambios.
---

# Guardar la sesión

Escribe un resumen corto de esta sesión en `sesiones/`. No copies la conversación: el equipo quiere saber qué ha pasado, no leerla entera.

## Pasos

1. **Quién eres.** El autor es el nombre de `git config user.name`. Si no hay, pregúntalo.
2. **El archivo.** `sesiones/AAAA-MM-DD-autor-tema.md`, con la fecha de hoy, el autor en minúsculas y el tema en dos o tres palabras (`2026-12-02-ana-brief-tiktok.md`). Si ya guardaste esta misma sesión hoy, actualiza ese archivo en lugar de crear otro.
3. **Lo decidido y lo aprendido, en su sitio.** Si en la sesión se ha decidido algo, comprueba que está en `decisiones.md` (fecha, qué y quién). Si se ha aprendido algo útil, en `aprendizajes.md`. El resumen lo menciona, pero la fuente es esa.
4. **Escribe el resumen** con esta forma, en 30 líneas como mucho:

```markdown
# <Tema> · <fecha> · <autor>

## Qué se ha hecho
- <una línea por cosa, con el archivo si lo hay>

## Qué se ha decidido
- <o «Nada»>

## Qué se ha aprendido
- <o «Nada»>

## Pendiente
- <qué falta, de quién y para cuándo, o «Nada»>
```

5. **Díselo al usuario** en una línea: el nombre del archivo y que se sube solo al acabar la respuesta.

## Reglas

- Nada de claves, contraseñas ni datos personales de clientes (correos, teléfonos, listados).
- Solo lo que ha pasado en esta sesión. Si no ha habido cambios ni decisiones, dilo y no crees el archivo.
- No reescribas los resúmenes de otros.
