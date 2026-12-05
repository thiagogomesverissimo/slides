# --- quarto: imagem com o Quarto (usada também pelo docker compose) ---
FROM debian:bookworm-slim AS quarto
ARG QUARTO_VERSION=1.9.29
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && ARCH="$(dpkg --print-architecture)" \
 && curl -fsSL -o /tmp/quarto.deb \
    "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-${ARCH}.deb" \
 && apt-get install -y /tmp/quarto.deb \
 && rm -rf /tmp/quarto.deb /var/lib/apt/lists/*
ENV HOME=/tmp
WORKDIR /src

# --- build: renderiza o site ---
FROM quarto AS build
COPY . .
RUN quarto render

# --- runtime: serve os arquivos estáticos ---
FROM nginx:1.27-alpine
COPY --from=build /src/_site /usr/share/nginx/html
EXPOSE 80
