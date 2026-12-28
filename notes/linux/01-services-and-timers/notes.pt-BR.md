# Serviços, timers e o que sobrevive a um reinício

[English](notes.en.md)

Data: 27/12/2026.

Um servidor é um PC normal com uma diferença: os programas precisam ligar, continuar de pé e voltar sem ninguém clicar em nada.

## Serviço

Serviço é um programa que o sistema cuida. No Mint quem faz isso é o systemd. O Docker é um deles: `systemctl enable docker` faz ele ligar junto com o PC, e o `--now` também liga na hora.

Eu não criei um serviço pra cada projeto. O Docker liga com o PC, e cada container tem `restart: unless-stopped`, então é o Docker que traz os projetos de volta.

## Timer

Um timer roda um serviço em certo momento. Eu tenho dois:

- `deploy.timer`: um minuto depois que a última execução termina, olha o GitHub de novo. Contar a partir do fim impede que duas execuções se atropelem.
- `backup.timer`: todo dia às 03:00. Com `Persistent=true`, se o PC estava desligado nessa hora, ele roda quando ligar.

O `cron` também serviria. Escolhi o systemd porque ele guarda o registro de cada execução, que eu leio com `journalctl --user -u deploy.service`.

## Serviço de usuário e linger

Esses timers são do meu usuário, não do administrador. Um erro no script tem menos espaço pra quebrar o sistema. Só que serviço de usuário normalmente para quando a pessoa sai da sessão. O `loginctl enable-linger` mantém eles rodando desde que o PC liga, mesmo antes de alguém entrar.

Os arquivos tão em [examples/server/systemd](../../../examples/server/systemd).
