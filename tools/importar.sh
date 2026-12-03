#!/usr/bin/env bash
# Importa (o reimporta) un curso desde su repositorio de origen a la carpeta <slug>/ de esta web.
# Uso: tools/importar.sh <slug> <ruta-repo-origen> <id-curso>
# Copia index.html, admin/, assets/, genially/ (juegos con código, ver README) y los PDF de la raíz (versión confirmada en git, HEAD) y adapta la página:
#  - cabecera X-Course en las llamadas a la API (todas las carpetas comparten el mismo origen),
#  - URL absoluta de la API (la web única no sirve /api),
#  - redirección a la URL con barra final para que las rutas relativas funcionen.
set -euo pipefail
slug="$1"; src="$2"; id="$3"
root="$(cd "$(dirname "$0")/.." && pwd)"
dst="$root/$slug"
tmp="$(mktemp -d)"
git -C "$src" archive HEAD | tar -x -C "$tmp"
rm -rf "$dst"; mkdir -p "$dst"
cp "$tmp/index.html" "$dst/"
[ -d "$tmp/admin" ] && cp -r "$tmp/admin" "$dst/"
[ -d "$tmp/assets" ] && cp -r "$tmp/assets" "$dst/"
[ -d "$tmp/genially" ] && cp -r "$tmp/genially" "$dst/"
for f in "$tmp"/*.pdf; do [ -e "$f" ] && cp "$f" "$dst/"; done
rm -rf "$tmp"
python3 - "$dst/index.html" "$id" <<'PY'
import sys,re
p,cid=sys.argv[1],sys.argv[2]
s=open(p,encoding="utf-8").read()
if '"X-Course":' not in s:
    old='headers:{"Content-Type":"application/json",...(TOKEN'
    assert s.count(old)==1, "patrón api() no encontrado"
    s=s.replace(old,'headers:{"Content-Type":"application/json","X-Course":"%s",...(TOKEN'%cid)
else:
    assert '"X-Course":"%s"'%cid in s, "X-Course de otro curso"
# En la web única la API está en otro origen: la URL de la API debe ser siempre absoluta.
api_abs='const API="https://curso-prl-taf-api.onrender.com";'
s,n=re.subn(r'const API=[^\n;]*;', lambda m: api_abs, s, count=1)
assert n==1 and api_abs in s, "constante API no encontrada"
fix='<script>if(!location.pathname.endsWith("/"))location.replace(location.pathname+"/"+location.search+location.hash)</script>'
if fix not in s:
    s=re.sub(r'(<head[^>]*>)', lambda m:m.group(1)+fix, s, count=1)
    assert fix in s
open(p,"w",encoding="utf-8").write(s)
PY
echo "OK $slug <- $src ($id)"
