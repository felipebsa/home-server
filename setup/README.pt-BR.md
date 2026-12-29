# Montagem

[English](README.md)

De um Linux Mint vazio até um projeto publicado. Eu usei o Linux Mint 22.3. No Ubuntu 24.04 os comandos devem ser os mesmos, mas não testei nele.

Você precisa de um PC que possa ficar ligado, uma conta no GitHub e, só pro passo 7, um domínio e uma conta no Cloudflare.

## 1. Instalar o Docker e o GitHub CLI

```bash
sudo apt-get update
sudo apt-get install -y docker.io docker-compose-v2 gh git
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"
```

A última linha permite usar o `docker` sem `sudo`. Quem tá nesse grupo tem, na prática, poder de administrador no PC, então coloque só o seu usuário.

**Reinicie o PC**, porque o grupo só vale depois de um novo login. Depois confira:

```bash
docker run --rm hello-world
```

Nota: [Imagens, containers e volumes](../notes/docker/01-images-containers-volumes/notes.pt-BR.md).

## 2. Entrar no GitHub

```bash
gh auth login
```

Escolha GitHub.com, HTTPS, "Yes" pra autenticar o Git, e entre pelo navegador. O PC já consegue baixar os seus repositórios, inclusive os privados.

O HTTPS usa um token que o `gh` guarda pra você. O SSH usa um par de chaves: a privada fica no PC e a pública vai pro GitHub. Os dois funcionam aqui. Escolhi HTTPS porque tem menos passos.

## 3. Copiar os arquivos do servidor

```bash
git clone https://github.com/felipebsa/home-server ~/home-server
mkdir -p ~/servidor/projetos ~/servidor/backups
cp -r ~/home-server/examples/server/{bin,tunel,modelos} ~/servidor/
chmod 700 ~/servidor/backups
docker network create tunel
```

`tunel` é a rede em que entram os projetos que devem aparecer na internet.

## 4. Montar o primeiro projeto

O exemplo usa um repositório chamado `meusite`, com um `Dockerfile` que serve o site na porta 8080.

```bash
mkdir ~/servidor/projetos/meusite
cd ~/servidor/projetos/meusite
git clone https://github.com/SEU-USUARIO/meusite codigo
cp ~/servidor/modelos/site/compose.yaml .
~/servidor/bin/deploy meusite
```

Abra http://localhost:8101. Nos próximos projetos, troque a porta e o nome em `aliases` dentro do `compose.yaml`.

Pra um site com API e PostgreSQL, copie tudo de `modelos/site-api-banco`, inclusive os arquivos ocultos, e troque o endereço da verificação de saúde por uma rota que exista na sua API:

```bash
cp -r ~/servidor/modelos/site-api-banco/. .
cp .env.example .env
chmod 600 .env
```

Preencha o `.env` com valores gerados por `openssl rand -hex 32`. Pra uma chave que vem de outro serviço, como o de e-mail, use o script abaixo. Ele pede o valor sem mostrar, então a chave não fica no histórico do terminal:

```bash
~/servidor/bin/guardar-segredo meusite RESEND_API_KEY
~/servidor/bin/deploy meusite
```

A primeira palavra é o projeto e a segunda é o **nome** da variável, nunca a chave em si. A variável também precisa estar em `environment` no `compose.yaml`.

Notas: [Compose, verificação de saúde e limites](../notes/docker/02-compose-health-limits/notes.pt-BR.md) e [Portas, redes e o proxy reverso](../notes/docker/03-ports-networks-proxy/notes.pt-BR.md).

## 5. Ligar o deploy e o backup automáticos

```bash
mkdir -p ~/.config/systemd/user
cp ~/home-server/examples/server/systemd/* ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now deploy.timer backup.timer
sudo loginctl enable-linger "$USER"
```

A última linha faz os timers rodarem mesmo sem ninguém logado. Pra conferir:

```bash
systemctl --user list-timers
journalctl --user -u deploy.service -n 20
```

Envie um commit pra `main` e espere cerca de um minuto.

Notas: [Serviços e timers](../notes/linux/01-services-and-timers/notes.pt-BR.md) e [Deploy automático](../notes/deploy/01-automatic-deploys/notes.pt-BR.md).

## 6. Testar o backup antes de precisar

```bash
~/servidor/bin/backup
~/servidor/bin/restaurar NOME
```

O segundo comando só lista as cópias. Pra treinar uma restauração de verdade sem arriscar os seus dados, rode o [lab-03](../lab-03-backup-restore/README.pt-BR.md).

## 7. Publicar na internet

Antes, responda com sinceridade: um estranho consegue apagar algo, ver dados pessoais ou virar administrador nesse projeto? Se sim, resolva isso primeiro.

1. Adicione o domínio no Cloudflare, no plano grátis, e troque os nameservers no lugar onde você comprou. Confira se os registros de DNS que já existiam foram importados, senão um site que já usa o domínio pode parar.
2. No painel do Cloudflare, crie um túnel do tipo Cloudflared e escolha Docker. Aparece um comando `docker run` com um token. **Não rode esse comando**: o token ficaria no histórico do terminal. Copie e rode:

   ```bash
   ~/servidor/bin/tunel-token
   ```

   Cole quando ele pedir. Nada aparece na tela, de propósito. O script guarda só o token num arquivo protegido e liga o túnel.
3. No túnel, adicione uma "published application": subdomínio `meusite`, o seu domínio, serviço `http://meusite:8080`.
4. Em SSL/TLS, Edge Certificates, ligue o Always Use HTTPS.
5. Abra o endereço no celular com o Wi-Fi desligado.

Notas: [Domínio e DNS](../notes/cloudflare/01-domain-and-dns/notes.pt-BR.md), [Túnel e TLS](../notes/cloudflare/02-tunnel-and-tls/notes.pt-BR.md) e [Segredos e o que expor](../notes/security/01-secrets-and-exposure/notes.pt-BR.md).

## 8. Reiniciar e conferir

Reinicie o PC e abra o site sem mexer em mais nada. Se abrir, o servidor se vira sozinho depois de uma queda de energia, desde que o PC ligue de novo. Muitas BIOS têm uma opção pra isso, geralmente chamada "Restore on AC power loss".

Desligue também a suspensão automática nas configurações de energia do Mint.

## 9. Site estático pode ficar fora do PC (opcional)

Um site sem API nem banco pode rodar direto no Cloudflare e continuar no ar com o PC desligado. O passo a passo tá em [Um site estático no Cloudflare Workers](../notes/cloudflare/04-static-site-on-workers/notes.pt-BR.md).

## Quando algo der errado

```bash
docker ps
journalctl --user -u deploy.service -n 50
docker compose logs --tail 50
```

Rode o último dentro da pasta do projeto. Nunca rode `docker compose down -v` num projeto com banco: o `-v` apaga os dados.
