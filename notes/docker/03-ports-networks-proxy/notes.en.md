# Ports, networks and the reverse proxy

[Português](notes.pt-BR.md)

Date: 2026-12-27.

## Ports

`"127.0.0.1:8101:8080"` reads as: on this PC, port 8101 leads to port 8080 of the container. The `127.0.0.1` in front matters. Without it, Docker opens the port to the whole home network, and it can do so even with the `ufw` firewall on, because it writes its own rules.

The database has no `ports` at all. Only the containers of the same project can reach it.

## Networks

Compose creates a private network for each project. Inside it, containers find each other by name: the API connects to `db:5432`, without knowing any IP address.

There is a second network, `tunel`, shared with the container that talks to Cloudflare. A project is only reachable from the internet if I put its site on that network. The databases never join it. It works as a lock: publishing is a decision, not an accident.

## Reverse proxy

Caddy receives every request and decides where it goes:

- `/api/...` goes to FastAPI, without the `/api` in front;
- everything else is a file of the site.

Because site and API share the same address, the browser treats them as the same origin and I do not need to configure CORS. Only one service needs to be published.

Example: [Caddyfile](../../../examples/server/modelos/site-api-banco/Caddyfile)
