#!/bin/bash
# Solo en sesiones en la nube: los hooks corren fuera del sandbox.
[ "$CLAUDE_CODE_REMOTE" = "true" ] || exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 2
log=/tmp/check.log
tries=/tmp/check.tries
if bash scripts/check.sh > "$log" 2>&1 < /dev/null; then
  rm -f "$tries"
  exit 0
fi
echo x >> "$tries"
# Al tercer intento fallido se deja terminar, con aviso, para no quedar en bucle.
if [ "$(wc -l < "$tries")" -ge 3 ]; then
  rm -f "$tries"
  echo '{"systemMessage": "scripts/check.sh sigue fallando después de tres intentos"}'
  exit 0
fi
tail -n 80 "$log" | tail -c 8000 >&2
echo "Arreglá la causa. Si algo lo impide, decí qué es en vez de esquivar el chequeo." >&2
echo "Checks failed"
exit 2
