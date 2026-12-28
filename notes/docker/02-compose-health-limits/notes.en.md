# Compose, health checks and limits

[Português](notes.pt-BR.md)

Date: 2026-12-27.

## Compose

A project is rarely one container. Mine usually have three: site, API and database. `compose.yaml` describes all of them, and `docker compose up -d` makes reality match the file.

## Running is not the same as working

A container can be running while the API inside it answers nothing. The health check is a command Docker repeats to ask "are you well?". For a site, it opens the page. For PostgreSQL, it is `pg_isready`.

I use it in two places:

- **Startup order**: the API only starts when the database is healthy (`condition: service_healthy`).
- **Deploy**: `docker compose up --wait` fails if a service does not become healthy, and that is what triggers the rollback.

## How often to ask

At first my APIs were checked every 5 seconds. Each check opened Python just to make one request, and that used about 9% of a processor core per API, all day, with no visitors. I changed it to 30 seconds and it fell to about 1%.

To keep deploys fast, there is `start_interval: 5s`: it checks every 5 seconds only while starting.

## Limits

`mem_limit` sets the maximum memory of each container. Without it, a leak in one project could take the memory of all the others. With it, only the guilty container is stopped, and it restarts.

Example: [site-api-banco/compose.yaml](../../../examples/server/modelos/site-api-banco/compose.yaml)
