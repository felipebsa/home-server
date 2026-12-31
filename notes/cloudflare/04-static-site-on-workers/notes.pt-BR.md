# Um site estático no Cloudflare Workers

[English](notes.en.md)

Data: 29/12/2026. Atualizada em 31/12/2026, depois de mudar um segundo site.

O meu site principal, [felipebsa.com.br](https://felipebsa.com.br), é só HTML, CSS e imagens. Ele não precisa do meu PC, então eu passei ele do Netlify pro Cloudflare Workers. Agora ele continua no ar mesmo com o PC desligado.

## Túnel ou Workers

| | Túnel | Arquivos estáticos no Workers |
|---|---|---|
| Onde ficam os arquivos | No meu PC | No Cloudflare |
| PC desligado | O site cai | O site continua no ar |
| Serve pra | Tudo que roda num container | Aqui, só site sem API nem banco |
| Quem monta | O timer de deploy no PC | O Cloudflare, a cada push na `main` |

## 1. Dois arquivos no repositório

O `wrangler.jsonc` diz pro Cloudflare qual pasta publicar. O meu site usa Astro, que coloca os arquivos finais em `dist`:

```jsonc
{
  "name": "meusite",
  "compatibility_date": "2026-12-17",
  "assets": {
    "directory": "./dist",
    "not_found_handling": "404-page"
  }
}
```

O `404-page` mostra o meu próprio `404.html` quando o endereço não existe.

O `public/_redirects` mantém os links antigos funcionando. Uma regra por linha: endereço antigo, endereço novo, código.

```text
/links / 301
```

`301` quer dizer que a mudança é permanente.

## 2. Conectar o repositório

No painel do Cloudflare: **Workers & Pages > Create application > GitHub**. Dei acesso só ao repositório do site.

| Campo | Valor |
|---|---|
| Nome do projeto | O mesmo `name` do `wrangler.jsonc` |
| Build command | `npm run build` |
| Deploy command | `npx wrangler deploy` |

Se o build precisar de uma variável, ela vai nas configurações de **Build**. A outra lista de variáveis só existe depois que o site tá rodando. O meu precisava do endereço público, senão a imagem de prévia do link saía incompleta. Uma variável nova só vale pro próximo build.

No fim aparece um endereço `.workers.dev`. Testei as páginas, os redirecionamentos e o 404 ali antes de mexer no domínio.

## 3. Trocar o domínio

O Cloudflare não aceita o domínio no Worker enquanto existir um CNAME com o mesmo nome. Então:

1. Anote o registro antigo, pra conseguir voltar atrás.
2. Em **DNS > Records**, apague só o CNAME do domínio principal.
3. Logo depois, no Worker: aba **Domains**, no topo da página, e adicione um domínio próprio. Não é o **Domains** do menu lateral. Digite o endereço inteiro, com o subdomínio.

Entre o passo 2 e o 3 o site fica fora do ar, por isso fiz um logo depois do outro. O Cloudflare cria o registro novo e o certificado.

O `www` é outro nome, com registro próprio. O meu ainda passa pelo Netlify, que só redireciona pro endereço sem `www`.

### Quando o endereço tava no túnel

O Woodshop rodava no meu PC, então o endereço dele levava ao túnel. A ordem foi:

1. No túnel, apagar a rota desse endereço.
2. No DNS, conferir se o CNAME dele também saiu e, se não, apagar.
3. Adicionar o domínio próprio no Worker.

Deixei o container ligado no PC até testar o endereço novo. Pra voltar atrás, era só criar a rota de novo.

Na primeira vez eu adicionei o domínio sem o subdomínio, e o site ficou fora do ar com o erro 1016 até eu perceber. Esse erro quer dizer que o Cloudflare não sabe pra onde mandar o endereço. O passo só termina quando o endereço aparece na lista da aba **Domains**.

## O que eu aprendi

- Trocar de hospedagem é trocar pra onde um nome aponta. O domínio e o código continuam os mesmos.
- Primeiro testar no endereço temporário. O domínio é o último passo.
- Os outros registros da mesma lista, como os de e-mail, não têm nada a ver com o site e não devem ser mexidos.

## Referências

- [Arquivos estáticos](https://developers.cloudflare.com/workers/static-assets/)
- [Workers Builds](https://developers.cloudflare.com/workers/ci-cd/builds/)
- [Domínios próprios](https://developers.cloudflare.com/workers/configuration/routing/custom-domains/)
