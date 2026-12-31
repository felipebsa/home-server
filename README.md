# Home Server

[Português](README.pt-BR.md)

I had a PC running Linux Mint at home and several projects of mine in the cloud. I wanted to spend less on hosting, and to understand what happens between a `git push` and a website opening on someone's phone. So I turned the PC into a server.

This repository has the notes from that study, the setup step by step and the scripts that run on the machine today.

## Status

Running since December 27, 2026. Projects with a public address open from the internet, with HTTPS, and no port is open on the home router.

| Project | Stack | Address |
|---|---|---|
| Aurea Den | FastAPI, PostgreSQL | [aureaden.felipebsa.com.br](https://aureaden.felipebsa.com.br) |
| Democrápsulas | FastAPI, PostgreSQL | [democrapsulas.felipebsa.com.br](https://democrapsulas.felipebsa.com.br) |
| Nidaris | FastAPI, PostgreSQL, Next.js | [nidaris.felipebsa.com.br](https://nidaris.felipebsa.com.br) |

Two static sites do not depend on the PC: my main site, [felipebsa.com.br](https://felipebsa.com.br), and [Woodshop](https://woodshop.felipebsa.com.br), which started on this server. Both run on Cloudflare Workers, as explained in [this note](notes/cloudflare/04-static-site-on-workers/notes.en.md).

If one of the links in the table is down, the PC may be off or without internet. [Home or cloud](notes/operations/01-home-or-cloud/notes.en.md) explains why I accept that for some projects and not for others.

## How it works

```mermaid
flowchart LR
    V[Visitor] -->|HTTPS| CF[Cloudflare]
    subgraph PC[PC at home, Linux Mint]
        T[cloudflared] --> W[Site: Caddy]
        W -->|"/api"| A[API: FastAPI]
        A --> D[(PostgreSQL)]
        TD[deploy timer, every minute] -.->|builds and replaces| W
        TB[backup timer, 03:00] -.->|copies| D
    end
    T ==>|outbound connection| CF
    CF -->|through the tunnel| T
    GH[GitHub] -.->|new commit on main| TD
```

1. I push to `main`.
2. Within about a minute, a timer on the PC sees the new commit, builds the image and replaces the running version. If the new version fails its health check, the previous one comes back.
3. The PC keeps an outbound connection to Cloudflare. Visitors reach Cloudflare, and the request comes down through that connection.
4. Every night the PostgreSQL databases are copied, and copies older than 14 days are deleted.

## How to set up your own

Follow [setup/README.md](setup/README.md). It goes from an empty Linux Mint to a published project, and each step links to the note that explains it.

## How it's organized

- `setup/`: the step by step.
- `notes/`: what I studied, split by area: `linux`, `docker`, `deploy`, `database`, `cloudflare`, `security` and `operations`. Every folder has the same note in English (`.en.md`) and Portuguese (`.pt-BR.md`).
- `lab-NN/`: small experiments that run on any PC with Docker, without a domain or a Cloudflare account.
- `examples/server/`: the scripts, timers and Compose files from my server, plus two project templates. Comments and messages are in Portuguese, because I am the one who uses them every day.

The topics I still want to study are in [ROADMAP.md](ROADMAP.md).

## Labs

- [lab-01-first-container](lab-01-first-container): a page served by a container.
- [lab-02-deploy-rollback](lab-02-deploy-rollback): publishes a broken version on purpose and watches the previous one come back.
- [lab-03-backup-restore](lab-03-backup-restore): deletes a table and brings it back from the backup.

## Notes

| Area | Topic | English | Português |
|---|---|---|---|
| Linux | Services, timers and what survives a reboot | [English](notes/linux/01-services-and-timers/notes.en.md) | [Português](notes/linux/01-services-and-timers/notes.pt-BR.md) |
| Docker | Images, containers and volumes | [English](notes/docker/01-images-containers-volumes/notes.en.md) | [Português](notes/docker/01-images-containers-volumes/notes.pt-BR.md) |
| Docker | Compose, health checks and limits | [English](notes/docker/02-compose-health-limits/notes.en.md) | [Português](notes/docker/02-compose-health-limits/notes.pt-BR.md) |
| Docker | Ports, networks and the reverse proxy | [English](notes/docker/03-ports-networks-proxy/notes.en.md) | [Português](notes/docker/03-ports-networks-proxy/notes.pt-BR.md) |
| Deploy | Automatic deploys with rollback | [English](notes/deploy/01-automatic-deploys/notes.en.md) | [Português](notes/deploy/01-automatic-deploys/notes.pt-BR.md) |
| Database | Backup and restore | [English](notes/database/01-backup-and-restore/notes.en.md) | [Português](notes/database/01-backup-and-restore/notes.pt-BR.md) |
| Database | Moving a database from the cloud | [English](notes/database/02-moving-a-database/notes.en.md) | [Português](notes/database/02-moving-a-database/notes.pt-BR.md) |
| Cloudflare | Domain, nameservers and DNS | [English](notes/cloudflare/01-domain-and-dns/notes.en.md) | [Português](notes/cloudflare/01-domain-and-dns/notes.pt-BR.md) |
| Cloudflare | Tunnel, HTTPS and TLS | [English](notes/cloudflare/02-tunnel-and-tls/notes.en.md) | [Português](notes/cloudflare/02-tunnel-and-tls/notes.pt-BR.md) |
| Cloudflare | Study guide (to study) | [English](notes/cloudflare/03-study-guide/notes.en.md) | [Português](notes/cloudflare/03-study-guide/notes.pt-BR.md) |
| Cloudflare | A static site on Workers | [English](notes/cloudflare/04-static-site-on-workers/notes.en.md) | [Português](notes/cloudflare/04-static-site-on-workers/notes.pt-BR.md) |
| Security | Secrets and what to expose | [English](notes/security/01-secrets-and-exposure/notes.en.md) | [Português](notes/security/01-secrets-and-exposure/notes.pt-BR.md) |
| Operations | Home or cloud | [English](notes/operations/01-home-or-cloud/notes.en.md) | [Português](notes/operations/01-home-or-cloud/notes.pt-BR.md) |

## What was tested

- After restarting the PC, the services came back on their own.
- A real commit went live 55 seconds after the push.
- Two databases came from the cloud with the same number of rows in every table.
- The main site moved from Netlify to Cloudflare, and Woodshop from the PC to Cloudflare, and the pages, redirects and 404 page were checked on the new addresses.
- The three labs run from start to finish.

Not tested: a long power cut, a disk failure and heavy traffic.

## Limitations

- One PC, one disk and one internet connection. If any of them fails, the projects go down.
- The backups are still on the same disk as the databases.
- Undoing a deploy brings the code back, but not a database migration.
- SQLite projects are not in the automatic backup yet.

## References

- [Docker Compose](https://docs.docker.com/compose/)
- [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/)
- [PostgreSQL: pg_dump](https://www.postgresql.org/docs/current/app-pgdump.html)
- [systemd.timer](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- [Caddy](https://caddyserver.com/docs/)
