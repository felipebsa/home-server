# Server files

[Português](README.pt-BR.md)

What runs on my server. [setup/README.md](../../setup/README.md) shows where each file goes.

| File | What it does |
|---|---|
| `bin/deploy` | Publishes a project, or every project with a new commit, and goes back if it fails |
| `bin/backup` | Copies the PostgreSQL database of every project |
| `bin/restaurar` | Lists the copies or restores one |
| `bin/tunel-token` | Saves the tunnel token without showing it and starts the tunnel |
| `bin/guardar-segredo` | Saves a password or key in a project's `.env` without showing it |
| `bin/copiar-railway` | Copies a database from Railway over SSH, only reading |
| `systemd/` | Timers for the deploy (every minute) and the backup (03:00) |
| `tunel/` | Compose file of the Cloudflare tunnel |
| `modelos/site` | Template for a project that is only a site |
| `modelos/site-api-banco` | Template for a site with FastAPI and PostgreSQL |

On the server, everything lives in `~/servidor`:

```text
~/servidor/
├── bin/
├── modelos/
├── tunel/
├── backups/NAME/
└── projetos/NAME/
    ├── compose.yaml
    ├── .env
    └── codigo/        the project's repository
```

To use another folder, set the `SERVIDOR` variable. The labs do that.

`copiar-railway` expects the SSH key at `~/.ssh/railway_ed25519`, registered in your Railway account.
