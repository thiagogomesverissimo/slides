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

# gerar a imagem final (a mesma publicada) e servir -> http://localhost:8080
docker compose up --build site
```

Os arquivos são criados com o seu usuário (UID/GID 1000 por padrão). Se o seu for outro:
`UID=$(id -u) GID=$(id -g) docker compose run --rm nova "Título"`.

A lista abaixo é atualizada automaticamente ao criar uma apresentação. Se você mudar
o título/data de uma existente ou apagar alguma, atualize com `scripts/readme.sh`.

## Apresentações

<!-- APRESENTACOES:INICIO -->
- [Dockerização no uspdev](https://thiagogomesverissimo.github.io/slides/slides/2026/dockerizacao-no-uspdev/) — 2026-12-05
- [TI FFLCH](https://thiagogomesverissimo.github.io/slides/slides/2026/ti-fflch/) — 2026-03-06
<!-- APRESENTACOES:FIM -->
