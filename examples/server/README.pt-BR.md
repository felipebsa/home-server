# Arquivos do servidor

[English](README.md)

O que roda no meu servidor. O [setup/README.pt-BR.md](../../setup/README.pt-BR.md) mostra onde vai cada arquivo.

| Arquivo | O que faz |
|---|---|
| `bin/deploy` | Publica um projeto, ou todos os que têm commit novo, e volta se falhar |
| `bin/backup` | Copia o banco PostgreSQL de todos os projetos |
| `bin/restaurar` | Lista as cópias ou restaura uma |
| `bin/tunel-token` | Guarda o token do túnel sem mostrar e liga o túnel |
| `bin/guardar-segredo` | Guarda uma senha ou chave no `.env` de um projeto sem mostrar |
| `bin/copiar-railway` | Copia um banco do Railway por SSH, só lendo |
| `systemd/` | Timers do deploy (a cada minuto) e do backup (03:00) |
| `tunel/` | Arquivo do Compose do túnel do Cloudflare |
| `modelos/site` | Modelo pra projeto que é só site |
| `modelos/site-api-banco` | Modelo pra site com FastAPI e PostgreSQL |

No servidor, tudo mora em `~/servidor`:

```text
~/servidor/
├── bin/
├── modelos/
├── tunel/
├── backups/NOME/
└── projetos/NOME/
    ├── compose.yaml
    ├── .env
    └── codigo/        o repositório do projeto
```

Pra usar outra pasta, defina a variável `SERVIDOR`. Os labs fazem isso.

O `copiar-railway` espera a chave SSH em `~/.ssh/railway_ed25519`, cadastrada na sua conta do Railway.
