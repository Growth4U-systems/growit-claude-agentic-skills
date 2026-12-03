# Brain del equipo: script de configuración del entorno en la nube de Claude Code.
# Va en el entorno de cada persona, no se ejecuta desde aquí.
# Cambia NOMBRE por el tuyo, el mismo que usas en tu ordenador (git config user.name).
# Deja cada repositorio con brain listo: firmando con tu nombre y en la rama principal.
NOMBRE="Tu nombre"

for repo in */; do
  [ -f "${repo}.claude/hooks/traer.sh" ] || continue
  git -C "$repo" config user.name "$NOMBRE"
  principal=$(git -C "$repo" symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')
  [ -n "$principal" ] || principal=main
  git -C "$repo" fetch -q origin "$principal" || continue
  if [ -z "$(git -C "$repo" log --oneline "origin/$principal..HEAD")" ]; then
    git -C "$repo" checkout -q -B "$principal" "origin/$principal" || true
  fi
done
exit 0
