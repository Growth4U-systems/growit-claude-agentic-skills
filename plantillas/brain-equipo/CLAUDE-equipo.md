## El brain del equipo

Este repositorio lo compartimos todo el equipo por GitHub. Lo que apuntas aquí, mañana lo lee un compañero.

### Quién te habla
- Cada uno trabaja en su ordenador con su copia. Quien te habla es el de `git config user.name`.
- Lo personal de cada uno (quién es, su rol) está en `privado/sobre-mi.md`, que no se sube. Léelo si existe.
- Las reglas de este CLAUDE.md son de todo el equipo, no de una persona.

### Cómo lo lees
- Al empezar, un hook trae lo último del equipo y te dice qué ha cambiado.
  Si hay novedades, cuéntaselas al usuario en una línea al principio de tu primera respuesta.
- Antes de un encargo, lee lo que haya de ese tema en `decisiones.md`. Lo decidido manda sobre el resto.
- `decisiones.md` es lo que ya está decidido. No lo cambies sin decírselo al usuario.
- `aprendizajes.md` es lo que nos funciona y lo que no. Úsalo antes de proponer.
- `sesiones/` tiene un resumen de lo que ha hecho cada uno. Míralo si te preguntan qué se hizo o quién lleva algo.

### Cómo apuntas
- Si se decide algo, a `decisiones.md`: fecha, qué y quién. Si no te dicen quién lo decide, pregúntalo. No lo supongas.
- En `decisiones.md` y `aprendizajes.md` no cambies una línea: añade otra nueva arriba que diga qué sustituye.
- Si aprendemos algo que le sirva al equipo, a `aprendizajes.md`: una línea, con el porqué.
- Si el usuario se despide después de una sesión con cambios, ofrécele guardar la sesión (skill `guardar-sesion`).
- Añade o cambia solo lo necesario. No reescribas lo que han escrito otros.
- Nunca claves, contraseñas ni datos personales de clientes (correos, teléfonos, listados).

### Cómo se guarda
- Al acabar cada respuesta, un hook guarda los cambios y los sube. No hace falta que hagas commit.
- El hook solo sube los archivos `.md` y las skills de `.claude/skills`.
  Si guardas otro archivo (un PDF, un Excel), súbelo tú y díselo al usuario.
- En la nube el hook no hace nada: al acabar, sube los cambios a tu rama y dile al usuario que queda un PR por juntar.
- Si el hook te avisa de un conflicto, es que tú y un compañero habéis cambiado lo mismo.
  Abre el archivo, junta los dos cambios sin perder ninguno, quita las marcas
  `<<<<<<<`, `=======` y `>>>>>>>`, y cuéntale al usuario qué has juntado.
- Si los dos cambios se contradicen (dos precios, dos fechas), no elijas tú:
  deja los dos, marca la línea con «[POR DECIDIR]» y pregunta al usuario cuál vale.
  Si uno de los dos ya estaba en `decisiones.md`, añade arriba una línea «[POR DECIDIR]»
  que diga que esa decisión queda en el aire hasta que el usuario conteste.
