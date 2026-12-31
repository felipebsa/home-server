# Home Server

[English](README.md)

Eu tinha um PC com Linux Mint em casa e vários projetos meus na nuvem. Queria gastar menos com hospedagem e entender o que acontece entre um `git push` e um site abrindo no celular de alguém. Então transformei o PC em servidor.

Esse repositório tem as anotações desse estudo, a montagem passo a passo e os scripts que rodam na máquina hoje.

## Status

Rodando desde 27 de dezembro de 2026. Os projetos com endereço público abrem pela internet, com HTTPS, e nenhuma porta tá aberta no roteador de casa.

| Projeto | Tecnologias | Endereço |
|---|---|---|
| Aurea Den | FastAPI, PostgreSQL | [aureaden.felipebsa.com.br](https://aureaden.felipebsa.com.br) |
| Democrápsulas | FastAPI, PostgreSQL | [democrapsulas.felipebsa.com.br](https://democrapsulas.felipebsa.com.br) |
| Nidaris | FastAPI, PostgreSQL, Next.js | [nidaris.felipebsa.com.br](https://nidaris.felipebsa.com.br) |

Dois sites estáticos não dependem do PC: o meu site principal, [felipebsa.com.br](https://felipebsa.com.br), e o [Woodshop](https://woodshop.felipebsa.com.br), que começou nesse servidor. Os dois rodam no Cloudflare Workers, como explico [nessa nota](notes/cloudflare/04-static-site-on-workers/notes.pt-BR.md).

Se um dos links da tabela estiver fora, o PC pode estar desligado ou sem internet. A nota [Casa ou nuvem](notes/operations/01-home-or-cloud/notes.pt-BR.md) explica por que eu aceito isso em alguns projetos e em outros não.

## Como funciona

```mermaid
flowchart LR
    V[Visitante] -->|HTTPS| CF[Cloudflare]
    subgraph PC[PC de casa, Linux Mint]
        T[cloudflared] --> W[Site: Caddy]
        W -->|"/api"| A[API: FastAPI]
        A --> D[(PostgreSQL)]
        TD[timer de deploy, a cada minuto] -.->|monta e troca| W
        TB[timer de backup, 03:00] -.->|copia| D
    end
    T ==>|conexão de saída| CF
    CF -->|pelo túnel| T
    GH[GitHub] -.->|commit novo na main| TD
```

1. Eu envio um commit pra `main`.
2. Em cerca de um minuto, um timer no PC vê o commit novo, monta a imagem e troca a versão que tá rodando. Se a nova não passar na verificação de saúde, a anterior volta.
3. O PC mantém uma conexão de saída com o Cloudflare. O visitante chega no Cloudflare, e o pedido desce por essa conexão.
4. Toda noite os bancos PostgreSQL são copiados, e as cópias com mais de 14 dias são apagadas.

## Como montar o seu

Siga o [setup/README.pt-BR.md](setup/README.pt-BR.md). Ele vai de um Linux Mint vazio até um projeto publicado, e cada passo aponta pra nota que explica o assunto.

## Como tá organizado

- `setup/`: o passo a passo.
- `notes/`: o que eu estudei, separado por área: `linux`, `docker`, `deploy`, `database`, `cloudflare`, `security` e `operations`. Toda pasta tem a mesma nota em inglês (`.en.md`) e português (`.pt-BR.md`).
- `lab-NN/`: experimentos pequenos que rodam em qualquer PC com Docker, sem domínio nem conta no Cloudflare.
- `examples/server/`: os scripts, timers e arquivos do Compose do meu servidor, mais dois modelos de projeto. Os comentários e mensagens tão em português, porque sou eu que uso no dia a dia.

Os temas que eu ainda quero estudar tão no [ROADMAP.pt-BR.md](ROADMAP.pt-BR.md).

## Labs

- [lab-01-first-container](lab-01-first-container/README.pt-BR.md): uma página servida por um container.
- [lab-02-deploy-rollback](lab-02-deploy-rollback/README.pt-BR.md): publica uma versão quebrada de propósito e mostra a anterior voltando.
- [lab-03-backup-restore](lab-03-backup-restore/README.pt-BR.md): apaga uma tabela e traz de volta pelo backup.

## Anotações

| Área | Tema | English | Português |
|---|---|---|---|
| Linux | Serviços, timers e o que sobrevive a um reinício | [English](notes/linux/01-services-and-timers/notes.en.md) | [Português](notes/linux/01-services-and-timers/notes.pt-BR.md) |
| Docker | Imagens, containers e volumes | [English](notes/docker/01-images-containers-volumes/notes.en.md) | [Português](notes/docker/01-images-containers-volumes/notes.pt-BR.md) |
| Docker | Compose, verificação de saúde e limites | [English](notes/docker/02-compose-health-limits/notes.en.md) | [Português](notes/docker/02-compose-health-limits/notes.pt-BR.md) |
| Docker | Portas, redes e o proxy reverso | [English](notes/docker/03-ports-networks-proxy/notes.en.md) | [Português](notes/docker/03-ports-networks-proxy/notes.pt-BR.md) |
| Deploy | Deploy automático com volta | [English](notes/deploy/01-automatic-deploys/notes.en.md) | [Português](notes/deploy/01-automatic-deploys/notes.pt-BR.md) |
| Banco | Backup e restauração | [English](notes/database/01-backup-and-restore/notes.en.md) | [Português](notes/database/01-backup-and-restore/notes.pt-BR.md) |
| Banco | Trazendo um banco da nuvem | [English](notes/database/02-moving-a-database/notes.en.md) | [Português](notes/database/02-moving-a-database/notes.pt-BR.md) |
| Cloudflare | Domínio, nameservers e DNS | [English](notes/cloudflare/01-domain-and-dns/notes.en.md) | [Português](notes/cloudflare/01-domain-and-dns/notes.pt-BR.md) |
| Cloudflare | Túnel, HTTPS e TLS | [English](notes/cloudflare/02-tunnel-and-tls/notes.en.md) | [Português](notes/cloudflare/02-tunnel-and-tls/notes.pt-BR.md) |
| Cloudflare | Guia de estudo (a estudar) | [English](notes/cloudflare/03-study-guide/notes.en.md) | [Português](notes/cloudflare/03-study-guide/notes.pt-BR.md) |
| Cloudflare | Um site estático no Workers | [English](notes/cloudflare/04-static-site-on-workers/notes.en.md) | [Português](notes/cloudflare/04-static-site-on-workers/notes.pt-BR.md) |
| Segurança | Segredos e o que expor | [English](notes/security/01-secrets-and-exposure/notes.en.md) | [Português](notes/security/01-secrets-and-exposure/notes.pt-BR.md) |
| Operação | Casa ou nuvem | [English](notes/operations/01-home-or-cloud/notes.en.md) | [Português](notes/operations/01-home-or-cloud/notes.pt-BR.md) |

## O que foi testado

- Depois de reiniciar o PC, os serviços voltaram sozinhos.
- Um commit real entrou no ar 55 segundos depois do push.
- Dois bancos vieram da nuvem com o mesmo número de linhas em todas as tabelas.
- O site principal saiu do Netlify pro Cloudflare, e o Woodshop saiu do PC pro Cloudflare, e as páginas, os redirecionamentos e a página 404 foram conferidos nos endereços novos.
- Os três labs rodam do começo ao fim.

Não testei: queda de energia longa, falha do disco e muito acesso ao mesmo tempo.

## Limitações

- É um PC, um disco e uma internet. Se um deles falhar, os projetos caem.
- Os backups ainda ficam no mesmo disco dos bancos.
- Voltar um deploy traz o código de volta, mas não desfaz uma migração do banco.
- Projetos com SQLite ainda não entram no backup automático.

## Referências

- [Docker Compose](https://docs.docker.com/compose/)
- [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/)
- [PostgreSQL: pg_dump](https://www.postgresql.org/docs/current/app-pgdump.html)
- [systemd.timer](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- [Caddy](https://caddyserver.com/docs/)
