# lab-01: first container

[Português](README.pt-BR.md)

A page served by nginx inside a container. It was the first thing to run on the server.

## How to run

```bash
docker compose up -d
```

Open http://localhost:8190. To stop: `docker compose down`.

## Try it

- Edit `site/index.html` and reload the page. It changes without a rebuild, because the folder is mounted in the container.
- Run `docker compose down`, then `up -d` again. The container is new and the page is the same, because it lives outside the container.
- Restart the PC with the container running. `restart: unless-stopped` brings it back.

## Notes

- [Images, containers and volumes](../notes/docker/01-images-containers-volumes/notes.en.md)
