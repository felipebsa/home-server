# Portas, redes e o proxy reverso

[English](notes.en.md)

Data: 27/12/2026.

## Portas

`"127.0.0.1:8101:8080"` se lê assim: neste PC, a porta 8101 leva pra porta 8080 do container. O `127.0.0.1` na frente importa. Sem ele, o Docker abre a porta pra rede de casa inteira, e pode fazer isso até com o firewall `ufw` ligado, porque ele escreve as próprias regras.

O banco não tem `ports` nenhum. Só os containers do mesmo projeto chegam nele.

## Redes

O Compose cria uma rede privada pra cada projeto. Dentro dela, os containers se acham pelo nome: a API conecta em `db:5432`, sem saber nenhum endereço IP.

Existe uma segunda rede, a `tunel`, dividida com o container que fala com o Cloudflare. Um projeto só aparece na internet se eu colocar o site dele nessa rede. Os bancos nunca entram nela. Funciona como uma trava: publicar é uma decisão, não um acidente.

## Proxy reverso

O Caddy recebe todos os pedidos e decide pra onde vai cada um:

- `/api/...` vai pro FastAPI, sem o `/api` na frente;
- o resto é arquivo do site.

Como site e API dividem o mesmo endereço, o navegador trata os dois como a mesma origem, e eu não preciso configurar CORS. Só um serviço precisa ser publicado.

Exemplo: [Caddyfile](../../../examples/server/modelos/site-api-banco/Caddyfile)
