#!/usr/bin/env bash
# Cria um banco de teste, faz o backup, apaga os dados e restaura.
# Usa uma pasta temporária: não toca no seu ~/servidor.
set -euo pipefail
AQUI=$(cd "$(dirname "$0")" && pwd)
export SERVIDOR; SERVIDOR=$(mktemp -d)
P="$SERVIDOR/projetos/lab03"
# o -v apaga o volume: aqui pode, porque o banco é só deste laboratório
limpar() { (cd "$P" 2>/dev/null && docker compose down -v >/dev/null 2>&1) || true; rm -rf "$SERVIDOR"; }
trap limpar EXIT

cp -r "$AQUI/../examples/server/bin" "$SERVIDOR/"
mkdir -p "$P"; cp "$AQUI/compose.yaml" "$P/"; cd "$P"
sql() { docker compose exec -T db psql -qAt -U lab -d lab -c "$1" </dev/null; }

echo "==> 1. banco com 3 linhas"
docker compose up -d --wait 2>/dev/null
sql "create table filmes (titulo text); insert into filmes values ('A'), ('B'), ('C')"
echo "    linhas: $(sql 'select count(*) from filmes')"

echo "==> 2. backup"
"$SERVIDOR/bin/backup" lab03
arquivo=$(basename "$SERVIDOR"/backups/lab03/*.dump)

echo "==> 3. acidente: a tabela é apagada"
sql "drop table filmes"
sql "select count(*) from filmes" 2>&1 | head -1 || true

echo "==> 4. restauração"
"$SERVIDOR/bin/restaurar" lab03 "$arquivo" <<<"lab03" 2>/dev/null
echo "    linhas: $(sql 'select count(*) from filmes')"
