# Apresentações

Apresentações feitas com [Quarto](https://quarto.org) + reveal.js.

## Estrutura

Cada apresentação fica em uma pasta própria, com espaço para imagens:

```
slides/2026/minha-apresentacao/
├── index.qmd     # os slides
└── img/          # imagens usadas: ![](img/foto.png)
```

O modelo usado para novas apresentações está em `slides/_modelo/apresentacao.qmd`.

## Uso (com Docker)

Requer Docker com o plugin `docker compose`.

```bash
# criar uma nova apresentação em slides/<ano>/<slug>/
docker compose run --rm nova "Minha apresentação"

# pré-visualizar com recarga automática ao salvar -> http://localhost:4200
docker compose up preview

# reiniciar o preview (se não atualizar sozinho)
docker compose restart preview

# gerar a imagem final (a mesma publicada) e servir -> http://localhost:8080
docker compose up --build site
```

## Apresentações

<!-- APRESENTACOES:INICIO -->
- [Dockerização no uspdev](https://thiagogomesverissimo.github.io/slides/slides/2026/dockerizacao-no-uspdev/) — 09/12/2026
- [TI FFLCH](https://thiagogomesverissimo.github.io/slides/slides/2026/ti-fflch/) — 06/03/2026
<!-- APRESENTACOES:FIM -->
