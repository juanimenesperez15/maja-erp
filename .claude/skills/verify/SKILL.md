---
name: verify
description: Comprueba que un cambio del ERP de MAJA funciona de verdad. Usar después de cada cambio de código, antes de commitear.
---

1. `bash scripts/check.sh` (pruebas sobre una base vacía y build). Requiere Node 24.
2. Para mirar la app, levantar el servidor con una base temporal, nunca con `data/`, que es la real: `DATA_DIR=$(mktemp -d) PORT=4398 npm start` después del build.
3. Recorrer la parte tocada con el perfil que corresponda (dueña, vendedora, marca) y probar también algo que tiene que fallar, sobre todo un perfil sin permiso.
4. Mostrar el resultado: salida del chequeo y captura. Decir qué quedó sin probar.
