#!/usr/bin/env bash
# AL EMPEZAR: trae lo último del equipo y le cuenta a Claude qué ha cambiado.
# Lo que este script escribe en pantalla, Claude lo lee como contexto.

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
[ "$CLAUDE_CODE_REMOTE" = "true" ] && exit 0      # En la nube ya empieza con una copia nueva.
git rev-parse --git-dir >/dev/null 2>&1 || exit 0  # Si la carpeta no es un repositorio, no hace nada.
export GIT_TERMINAL_PROMPT=0                       # Nunca se queda esperando una contraseña.
export GIT_SSH_COMMAND="ssh -o BatchMode=yes"

# Lo último que ya te contó: si el hook de guardar trajo cosas a mitad de sesión, también salen como novedad.
visto="$(git rev-parse --git-path brain-visto)"
antes=$(cat "$visto" 2>/dev/null)
git cat-file -e "$antes^{commit}" 2>/dev/null || antes=$(git rev-parse HEAD 2>/dev/null)
git pull --no-rebase --ff --no-edit --autostash -q >/dev/null 2>&1
ok=$?
despues=$(git rev-parse HEAD 2>/dev/null)
yo=$(git config user.name); [ -n "$yo" ] || yo="(sin nombre)"

conflicto=$(git -c core.quotePath=false diff --name-only --diff-filter=U | paste -sd " " -)
if [ -n "$conflicto" ]; then
  echo "AVISO DEL BRAIN: al traer lo último hay un conflicto en: $conflicto"
  echo "Antes de nada, díselo al usuario y junta los dos cambios en ese archivo, sin perder ninguno."
elif [ -n "$(git log --no-merges --format='%an' "$antes..$despues" 2>/dev/null | grep -vxF "$yo")" ]; then
  echo "Brain al día. Novedades del equipo desde tu última sesión:"
  git -c core.quotePath=false log --no-merges --format='%an: %s' "$antes..$despues" | grep -vF "$yo: " | head -20 | sed 's/^/- /'
  echo "Lo que han añadido o cambiado (primeras líneas):"
  git -c core.quotePath=false diff --no-color -U0 "$antes" "$despues" -- '*.md' ':(exclude)sesiones/**' \
    | grep -E '^\+[^+]' | cut -c2- | head -15 | sed 's/^/  /'
  sesiones=$(git -c core.quotePath=false diff --name-only --diff-filter=A "$antes" "$despues" -- 'sesiones/*.md' | head -5)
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
[ -z "$conflicto" ] && [ -n "$despues" ] && echo "$despues" > "$visto"
exit 0
