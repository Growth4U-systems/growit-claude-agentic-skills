#!/usr/bin/env bash
# AL ACABAR CADA RESPUESTA: si hay cambios, los guarda y los sube.
# Si no hay cambios, no hace nada. Funciona igual en tu ordenador y en la nube.

entrada=$(cat)                                     # Lo que manda Claude Code al hook.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
export GIT_TERMINAL_PROMPT=0                       # Nunca se queda esperando una contraseña.
export GIT_SSH_COMMAND="ssh -o BatchMode=yes"
g() { git -c core.quotePath=false "$@"; }          # Nombres con tildes y espacios, tal cual.

# Avisa al usuario (Claude Code lo enseña en pantalla) y termina.
# Para meter un texto dentro de un JSON: escapa \ y ".
json() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

avisa() {
  printf '{"systemMessage": "%s"}\n' "$(json "$1")"
  exit 0
}

# En la nube el brain trabaja en la rama principal, como en tu ordenador.
# Si la sesión se ha ido a otra rama, no sube nada a escondidas: avisa.
if [ "$CLAUDE_CODE_REMOTE" = "true" ]; then
  principal=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')
  [ -n "$principal" ] || principal=main
  rama=$(git branch --show-current)
  [ "$rama" != "$principal" ] && avisa "Brain: estás en la rama $rama, no en $principal, y no he subido nada. Pídele a Claude que pase los cambios a $principal."
fi

# Si ya le pedimos a Claude que resolviera un conflicto, no se lo volvemos a pedir.
ya_avisado=false
echo "$entrada" | grep -q '"stop_hook_active" *: *true' && ya_avisado=true

pide_juntar() {
  [ "$ya_avisado" = true ] && avisa "Brain: queda un conflicto sin juntar en $1. Pídele a Claude que lo junte."
  printf '{"hookSpecificOutput": {"hookEventName": "Stop", "additionalContext": "%s"}}\n' \
    "CONFLICTO EN EL BRAIN: tú y un compañero habéis cambiado lo mismo en: $(json "$1"). Abre el archivo y junta los dos cambios sin perder ninguno. Quita las marcas <<<<<<<, ======= y >>>>>>>. Si se contradicen (dos precios, dos fechas), no elijas tú: deja los dos, marca la línea con [POR DECIDIR] y pregunta al usuario."
  exit 0                                           # Claude sigue trabajando para resolverlo (sin aviso de error).
}

# ¿Queda un conflicto sin juntar? Se ve por las marcas dentro del archivo.
# $1: "U" mira los archivos en conflicto; "cached", los que se van a guardar.
con_marcas() {
  if [ "$1" = "U" ]; then git diff -z --name-only --diff-filter=U; else git diff -z --cached --name-only; fi |
    while IFS= read -r -d '' f; do
      grep -qE '^(<<<<<<<|>>>>>>>)' "$f" 2>/dev/null && printf '%s ' "$f"
    done
}
sin_juntar() { con_marcas U; }
pendiente=$(sin_juntar | sed "s/ $//")
[ -n "$pendiente" ] && pide_juntar "$pendiente"

# 1. Guarda (commit) lo que haya cambiado: los .md y las skills del equipo.
#    Fuera las carpetas ocultas de otras herramientas (.obsidian, .memsearch...).
git add -A -- '*.md' ':(exclude).*/**' 2>/dev/null
git add -A -- .claude/skills 2>/dev/null
# Nunca guarda un archivo que aún tenga las marcas de un conflicto.
marcado=$(con_marcas cached | sed "s/ $//")
[ -n "$marcado" ] && pide_juntar "$marcado"
if [ -f "$(git rev-parse --git-path MERGE_HEAD)" ]; then
  git commit -q --no-edit || avisa "Brain: no he podido guardar. Pídele a Claude que mire el estado de git."
elif ! git diff --cached --quiet; then
  archivos=$(g diff --cached --name-only | head -3 | paste -sd ',' - | sed 's/,/, /g')
  git commit -q -m "Actualiza $archivos" || avisa "Brain: no he podido guardar. Pídele a Claude que mire el estado de git."
fi

# 2. Si no hay nada sin subir, termina.
[ -z "$(git log '@{u}..' --oneline 2>/dev/null)" ] && git rev-parse '@{u}' >/dev/null 2>&1 && exit 0

# 3. Trae lo de los compañeros y sube lo tuyo.
git pull --no-rebase --ff --no-edit --autostash -q >/dev/null 2>&1
conflicto=$(sin_juntar | sed "s/ $//")
[ -n "$conflicto" ] && pide_juntar "$conflicto"
git push -q -u origin HEAD >/dev/null 2>&1 || avisa "Brain: no se ha podido subir. Se reintenta en la próxima respuesta. Si sigue, pídele a Claude que mire el estado de git."
exit 0
