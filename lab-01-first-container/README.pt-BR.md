# lab-01: primeiro container

[English](README.md)

Uma página servida pelo nginx dentro de um container. Foi a primeira coisa a rodar no servidor.

## Como rodar

```bash
docker compose up -d
```

Abra http://localhost:8190. Pra parar: `docker compose down`.

## Experimente

- Edite o `site/index.html` e recarregue a página. Ela muda sem montar de novo, porque a pasta aparece dentro do container.
- Rode `docker compose down` e depois `up -d` de novo. O container é novo e a página é a mesma, porque ela mora fora dele.
- Reinicie o PC com o container rodando. O `restart: unless-stopped` traz ele de volta.

## Notas

- [Imagens, containers e volumes](../notes/docker/01-images-containers-volumes/notes.pt-BR.md)
