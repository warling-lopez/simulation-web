#!/bin/zsh
# Abre Simulación en el navegador desde esta carpeta (servidor local en el puerto 8800).
cd "$(dirname "$0")" || exit 1
PUERTO=8800
if ! curl -s -o /dev/null "http://127.0.0.1:$PUERTO/index.html"; then
  python3 -m http.server $PUERTO --bind 127.0.0.1 >/dev/null 2>&1 &
  sleep 1
fi
open "http://127.0.0.1:$PUERTO/index.html"
echo "Simulación en http://127.0.0.1:$PUERTO  ·  Cierra esta ventana para apagar el servidor."
wait
