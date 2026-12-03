## El brain del equipo

Este repositorio lo compartimos todo el equipo por GitHub. Lo que apuntas aquí, mañana lo lee un compañero.
Funciona igual en el ordenador de cada uno y en las sesiones en la nube.

### Quién te habla
- Al empezar, el hook te dice quién te habla (el nombre de `git config user.name`) y dónde está su ficha: `equipo/<nombre>.md`. Léela antes de contestar.
- Si el hook dice «ONBOARDING DEL BRAIN», es alguien nuevo: usa la skill `onboarding` en tu primera respuesta. Si ya te había pedido algo, hazlo después.
- Las reglas de este CLAUDE.md son de todo el equipo, no de una persona.

### Cómo lo lees
- Al empezar, un hook trae lo último del equipo y te dice qué ha cambiado.
  Si hay novedades, cuéntaselas al usuario en una línea al principio de tu primera respuesta.
- Antes de un encargo, lee lo que haya de ese tema en `decisiones.md`. Lo decidido manda sobre el resto.
- `decisiones.md` es lo que ya está decidido. No lo cambies sin decírselo al usuario.
- `aprendizajes.md` es lo que nos funciona y lo que no. Úsalo antes de proponer.
- `sesiones/` tiene un resumen de lo que ha hecho cada uno. Míralo si te preguntan qué se hizo o quién lleva algo.
- `equipo/` tiene la ficha de cada uno: su rol, de qué se ocupa y con qué clientes. Mírala si te preguntan quién lleva algo.

### Cómo apuntas
- Si se decide algo, a `decisiones.md`: fecha, qué y quién. Si no te dicen quién lo decide, pregúntalo. No lo supongas.
- En `decisiones.md` y `aprendizajes.md` no cambies una línea: añade otra nueva arriba que diga qué sustituye.
- Si aprendemos algo que le sirva al equipo, a `aprendizajes.md`: una línea, con el porqué.
- Si el usuario se despide después de una sesión con cambios, ofrécele guardar la sesión (skill `guardar-sesion`).
- Añade o cambia solo lo necesario. No reescribas lo que han escrito otros. Cada uno cambia solo su ficha de `equipo/`.
- Nunca claves, contraseñas ni datos personales de clientes (correos, teléfonos, listados).

### Cómo se guarda
- Al acabar cada respuesta, un hook guarda los cambios y los sube a la rama principal. No hace falta que hagas commit.
- El hook solo sube los archivos `.md` y las skills de `.claude/skills`.
  Si guardas otro archivo (un PDF, un Excel), súbelo tú a la rama principal y díselo al usuario.
- En la nube, igual: el brain trabaja en la rama principal, no en una rama aparte ni con PR.
  El hook de inicio ya te pasa a la principal. No crees otra rama. Si el hook te avisa de que estás en otra, díselo al usuario.
- Si el hook te avisa de un conflicto, es que tú y un compañero habéis cambiado lo mismo.
  Abre el archivo, junta los dos cambios sin perder ninguno, quita las marcas
  `<<<<<<<`, `=======` y `>>>>>>>`, y cuéntale al usuario qué has juntado.
- Si los dos cambios se contradicen (dos precios, dos fechas), no elijas tú:
  deja los dos, marca la línea con «[POR DECIDIR]» y pregunta al usuario cuál vale.
  Si uno de los dos ya estaba en `decisiones.md`, añade arriba una línea «[POR DECIDIR]»
  que diga que esa decisión queda en el aire hasta que el usuario conteste.
