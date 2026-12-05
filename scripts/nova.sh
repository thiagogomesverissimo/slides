#!/usr/bin/env bash
# Cria slides/<ano>/<slug>/index.qmd (+ img/) a partir de slides/_modelo/apresentacao.qmd
# Uso: scripts/nova.sh "Título da apresentação" [slug]
set -euo pipefail
cd "$(dirname "$0")/.."

titulo="${1:-}"
if [[ -z "$titulo" ]]; then
  echo "Uso: $0 \"Título da apresentação\" [slug]" >&2
  exit 1
fi

slug="${2:-$(echo "$titulo" | LC_ALL=C.UTF-8 iconv -f utf-8 -t ascii//TRANSLIT 2>/dev/null \
  | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')}"
ano="$(date +%Y)"
data="$(date +%F)"
pasta="slides/$ano/$slug"
destino="$pasta/index.qmd"

if [[ -e "$pasta" ]]; then
  echo "Já existe: $pasta" >&2
  exit 1
fi

mkdir -p "$pasta/img"
touch "$pasta/img/.gitkeep"
titulo_esc="$(printf '%s' "$titulo" | sed 's/[&|\\]/\\&/g; s/"/\\\\"/g')"
sed -e "s|__TITULO__|$titulo_esc|" -e "s|__DATA__|$data|" slides/_modelo/apresentacao.qmd > "$destino"

scripts/readme.sh
echo "Criado: $destino (coloque imagens em $pasta/img/)"
echo "Pré-visualizar: docker compose up preview  ->  http://localhost:4200"
