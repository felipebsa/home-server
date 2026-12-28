#!/usr/bin/env bash
# Publica três versões de um site de teste e mostra o deploy voltando sozinho quando a terceira falha.
# Usa uma pasta temporária e um "GitHub" local: não toca no seu ~/servidor.
set -euo pipefail
AQUI=$(cd "$(dirname "$0")" && pwd)
export SERVIDOR; SERVIDOR=$(mktemp -d)
P="$SERVIDOR/projetos/lab02"
limpar() { (cd "$P" 2>/dev/null && docker compose down --rmi local >/dev/null 2>&1) || true; rm -rf "$SERVIDOR"; }
trap limpar EXIT

cp -r "$AQUI/../examples/server/bin" "$SERVIDOR/"
mkdir -p "$P"
cat > "$P/compose.yaml" <<'YAML'
services:
  web:
    build: ./codigo
    ports: ["127.0.0.1:8191:80"]
    healthcheck:
      test: ["CMD", "wget", "-qO/dev/null", "http://127.0.0.1/"]
      interval: 1s
      retries: 3
YAML

# faz o papel do GitHub
git init -q -b main "$SERVIDOR/origem"
g() { git -C "$SERVIDOR/origem" -c user.name=lab -c user.email=lab@example.com "$@"; }
versao() { echo "$1" > "$SERVIDOR/origem/index.html"; g add -A; g commit -qm "$1"; }
no_ar() { echo "    no ar: $(curl -fsS --retry 5 --retry-all-errors http://127.0.0.1:8191/)"; }

printf 'FROM nginx:alpine\nCOPY index.html /usr/share/nginx/html/\n' > "$SERVIDOR/origem/Dockerfile"
echo "==> 1. primeira versão"
versao "versao 1"; git clone -q "$SERVIDOR/origem" "$P/codigo"
"$SERVIDOR/bin/deploy" lab02 2>/dev/null | grep "^\["; no_ar

echo "==> 2. commit novo, publicado pelo mesmo comando do timer"
versao "versao 2"; "$SERVIDOR/bin/deploy" --todos 2>/dev/null | grep "^\["; no_ar

echo "==> 3. commit quebrado: a imagem sobe sem o index.html"
echo 'RUN rm /usr/share/nginx/html/index.html' >> "$SERVIDOR/origem/Dockerfile"
versao "versao 3"; "$SERVIDOR/bin/deploy" --todos 2>/dev/null | grep '^\[' || true; no_ar

echo "==> 4. o timer passa de novo e não insiste no commit que falhou"
"$SERVIDOR/bin/deploy" --todos 2>/dev/null && echo "    nada a fazer"; no_ar
