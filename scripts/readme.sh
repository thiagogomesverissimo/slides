#!/usr/bin/env bash
# Regenera a lista de apresentações no README.md (entre os marcadores).
set -euo pipefail
cd "$(dirname "$0")/.."

BASE_URL="${BASE_URL:-https://thiagogomesverissimo.github.io/slides}"
INI='<!-- APRESENTACOES:INICIO -->'
FIM='<!-- APRESENTACOES:FIM -->'

campo() { # campo <arquivo> <nome>  -> valor do front matter YAML
  awk -v k="$2" '
    NR==1 && $0!="---" {exit}
    NR>1 && $0=="---" {exit}
    $0 ~ "^"k":" { sub("^"k":[ \t]*",""); gsub(/^["'\'']|["'\'']$/,""); print; exit }
  ' "$1"
}

lista="$(
  find slides -path 'slides/_*' -prune -o -type f \( -name '*.qmd' -o -name '*.md' \) -print | while read -r f; do
    titulo="$(campo "$f" title)"; data="$(campo "$f" date)"
    html="${f%.*}.html"; [[ "$(basename "$f")" == index.* ]] && html="$(dirname "$f")/"
    data_br=""; [[ "$data" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2}) ]] && \
      data_br="${BASH_REMATCH[3]}/${BASH_REMATCH[2]}/${BASH_REMATCH[1]}"
    # a data ISO na 1ª coluna serve só para ordenar; no README aparece dd/mm/aaaa
    printf '%s\t- [%s](%s/%s)%s\n' "${data:-0000}" "${titulo:-$(basename "$(dirname "$f")")}" \
      "$BASE_URL" "$html" "${data_br:+ — $data_br}"
  done | sort -r | cut -f2-
)"

[[ -f README.md ]] || printf '# Apresentações\n' > README.md
if ! grep -qF "$INI" README.md; then
  printf '\n## Apresentações\n\n%s\n%s\n' "$INI" "$FIM" >> README.md
fi

awk -v ini="$INI" -v fim="$FIM" -v lista="$lista" '
  $0==ini {print; print lista; skip=1; next}
  $0==fim {skip=0}
  !skip {print}
' README.md > README.md.tmp && mv README.md.tmp README.md
