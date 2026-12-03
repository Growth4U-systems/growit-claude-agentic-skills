#!/usr/bin/env bash
# AL EMPEZAR: trae lo último del equipo, le cuenta a Claude qué ha cambiado
# y, si no te conoce, le pide que te haga el onboarding.
# Funciona igual en tu ordenador y en la nube.
# Lo que este script escribe en pantalla, Claude lo lee como contexto.

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0  # Si la carpeta no es un repositorio, no hace nada.
export GIT_TERMINAL_PROMPT=0                       # Nunca se queda esperando una contraseña.
export GIT_SSH_COMMAND="ssh -o BatchMode=yes"
g() { git -c core.quotePath=false "$@"; }          # Nombres con tildes y espacios, tal cual.
nube=false; [ "$CLAUDE_CODE_REMOTE" = "true" ] && nube=true

# La rama principal del repositorio (casi siempre main).
principal=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')
[ -n "$principal" ] || principal=main

# En la nube la sesión empieza en una rama suya (claude/...). El brain trabaja en la principal:
# si esa rama no tiene nada propio, se pasa a la principal.
aviso_rama=""
if [ "$nube" = true ] && [ "$(git branch --show-current)" != "$principal" ]; then
  git fetch -q origin "$principal" 2>/dev/null
  if [ -z "$(git log --oneline "origin/$principal..HEAD" 2>/dev/null)" ]; then
    git checkout -q -B "$principal" "origin/$principal" 2>/dev/null \
      || aviso_rama="no he podido pasar a la rama $principal"
  else
    aviso_rama="estás en la rama $(git branch --show-current), que tiene cambios que no están en $principal"
  fi
fi

# Lo último que ya te contó: si el hook de guardar trajo cosas a mitad de sesión, también salen como novedad.
visto="$(git rev-parse --git-path brain-visto)"
antes=$(cat "$visto" 2>/dev/null)
git cat-file -e "$antes^{commit}" 2>/dev/null || antes=""
# En la nube cada sesión es una copia nueva y no recuerda la anterior: las novedades son las de los últimos 3 días.
[ -z "$antes" ] && [ "$nube" = true ] && antes=$(git rev-list -1 --before="3 days ago" HEAD 2>/dev/null)
[ -n "$antes" ] || antes=$(git rev-parse HEAD 2>/dev/null)
git pull --no-rebase --ff --no-edit --autostash -q >/dev/null 2>&1
ok=$?
despues=$(git rev-parse HEAD 2>/dev/null)

# Quién te habla: el nombre de git. En la nube, si nadie lo ha puesto, git firma como «Claude».
yo=$(git config user.name)
[ "$yo" = "Claude" ] && yo=""
ficha=""
if [ -n "$yo" ]; then
  # «José Núñez» → jose-nunez: sin tildes, en minúsculas y con guiones.
  nombre_archivo=$(printf '%s' "$yo" |
    sed 's/á/a/g; s/à/a/g; s/ä/a/g; s/Á/a/g; s/é/e/g; s/è/e/g; s/É/e/g; s/í/i/g; s/ï/i/g; s/Í/i/g;
         s/ó/o/g; s/ò/o/g; s/Ó/o/g; s/ú/u/g; s/ü/u/g; s/Ú/u/g; s/Ü/u/g; s/ñ/n/g; s/Ñ/n/g; s/ç/c/g; s/Ç/c/g' |
    tr '[:upper:]' '[:lower:]' | LC_ALL=C sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')
  ficha="equipo/$nombre_archivo.md"
fi

conflicto=$(g diff --name-only --diff-filter=U | paste -sd " " -)
if [ -n "$conflicto" ]; then
  echo "AVISO DEL BRAIN: al traer lo último hay un conflicto en: $conflicto"
  echo "Antes de nada, díselo al usuario y junta los dos cambios en ese archivo, sin perder ninguno."
elif [ -n "$(git log --no-merges --format='%an' "$antes..$despues" 2>/dev/null | grep -vxF "${yo:-(sin nombre)}")" ]; then
  echo "Brain al día. Novedades del equipo desde tu última sesión:"
  g log --no-merges --format='%an: %s' "$antes..$despues" | grep -vF "${yo:-(sin nombre)}: " | head -20 | sed 's/^/- /'
  echo "Lo que han añadido o cambiado (primeras líneas):"
  g diff --no-color -U0 "$antes" "$despues" -- '*.md' ':(exclude)sesiones/**' ':(exclude).claude/**' \
    | grep -E '^\+[^+]' | cut -c2- | head -15 | sed 's/^/  /'
  sesiones=$(g diff --name-only --diff-filter=A "$antes" "$despues" -- 'sesiones/*.md' | head -5)
  if [ -n "$sesiones" ]; then
    echo "Sesiones nuevas del equipo (léelas si tienen que ver con lo que te pidan):"
    echo "$sesiones" | sed 's/^/  /'
  fi
  echo "Cuéntaselas al usuario en una línea al principio de tu primera respuesta, y tenlas en cuenta al contestar."
elif [ $ok -ne 0 ]; then
  echo "AVISO DEL BRAIN: no he podido traer lo último. Díselo al usuario."
else
  echo "Brain al día. Sin novedades del equipo."
fi
[ -n "$aviso_rama" ] && echo "AVISO DEL BRAIN: $aviso_rama. El brain trabaja en $principal. Díselo al usuario y pregúntale si paso sus cambios a $principal."

# Onboarding: la primera vez que alguien trabaja con el brain, Claude le hace unas preguntas.
if [ -z "$yo" ]; then
  echo "ONBOARDING DEL BRAIN: no sé quién es el usuario (git no tiene su nombre). En tu primera respuesta usa la skill onboarding, empezando por preguntarle su nombre. Si ya te ha pedido algo, hazlo después."
elif [ ! -f "$ficha" ]; then
  echo "ONBOARDING DEL BRAIN: $yo es nuevo en el brain (no existe $ficha). En tu primera respuesta usa la skill onboarding y guarda su ficha en $ficha. Si ya te ha pedido algo, hazlo después."
else
  echo "Quien te habla es $yo. Su ficha está en $ficha: léela antes de contestar."
fi

[ -z "$conflicto" ] && [ -n "$despues" ] && echo "$despues" > "$visto"
exit 0
