# Túnel, HTTPS e TLS

[English](notes.en.md)

Data: 27/12/2026. Escrita durante a montagem do servidor. Ainda vou estudar esse tema, com o [guia de estudo](../03-study-guide/notes.pt-BR.md).

## Sem túnel

O jeito comum de publicar de casa é abrir uma porta no roteador. Isso mostra o endereço da casa pra todo mundo, e nem funciona em muitos provedores, que dividem um endereço entre vários clientes (CGNAT).

## Com túnel

Um programa pequeno, o `cloudflared`, roda no PC e abre uma conexão **de dentro pra fora** com o Cloudflare. A conexão fica aberta, e os pedidos dos visitantes descem por ela. O roteador não precisa de nenhuma porta aberta.

O caminho de um pedido:

1. O navegador pede `aureaden.felipebsa.com.br` e chega no Cloudflare.
2. O Cloudflare procura a regra desse nome e manda o pedido pelo túnel.
3. O `cloudflared` entrega em `http://aureaden:8080`, na rede do Docker.

Um nome sem regra recebe um 404.

## TLS e SSL

O TLS é o que coloca o "S" no HTTPS. Ele faz duas coisas: cifra a conversa, pra ninguém no caminho ler, e prova com um certificado que o site é quem diz ser. SSL é o nome antigo, que na prática não se usa mais, mas pegou.

- Entre o visitante e o Cloudflare: TLS, com um certificado que o Cloudflare cria e renova.
- Entre o Cloudflare e o PC: o túnel também é cifrado.
- Entre o `cloudflared` e o container: HTTP simples, mas isso não sai do PC.

Um detalhe honesto: o Cloudflare abre o tráfego no meio pra conseguir entregar. Usar o túnel é confiar nele.

O **Always Use HTTPS** manda quem digitou `http://` pro `https://`.

## O túnel não é um login

Ele protege a porta da casa, não a aplicação. Quem tem o endereço chega no projeto. Senha fraca ou rota aberta continua fraca e aberta.

Arquivos: [examples/server/tunel](../../../examples/server/tunel)
