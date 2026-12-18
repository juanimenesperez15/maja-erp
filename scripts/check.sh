#!/bin/bash
# Todos los chequeos de MAJA. Lo usan Claude, el hook de cierre y GitHub Actions.
cd "$(dirname "$0")/.." || exit 1
[ -d node_modules ] || npm ci || exit 1
# "build" corre las pruebas sobre una base vacía y después compila.
npm run build || { echo "FALLÓ: pruebas o build"; exit 1; }
echo "OK: pruebas y build"
