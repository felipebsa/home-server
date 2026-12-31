# Guia de estudo do Cloudflare

[English](notes.en.md)

Status: a estudar. O meu servidor já usa o Cloudflare, mas eu montei antes de estudar direito. Essa página é a minha companhia pros vídeos: as palavras que vão aparecer, as perguntas que eu quero responder e onde conferir.

## Ordem sugerida

1. DNS, nameservers e propagação
2. Proxy, CDN e cache
3. TLS e certificados
4. Túnel
5. Access e o resto do Zero Trust
6. Proteção: WAF, limite de pedidos e Turnstile

## Glossário

| Palavra | Em resumo | No meu servidor |
|---|---|---|
| Zona | Um domínio dentro do Cloudflare, com os registros e configurações | `felipebsa.com.br` |
| TTL | Por quanto tempo uma resposta de DNS pode ser guardada antes de perguntar de novo | Automático |
| Proxy | O Cloudflare fica entre o visitante e o servidor | Ligado nos subdomínios |
| Borda (edge) | O data center do Cloudflare mais perto do visitante | Onde o HTTPS é atendido |
| Origem | O servidor que tem o conteúdo de verdade | O meu PC |
| CDN | Cópias de arquivos guardadas perto dos visitantes | Vem junto com o proxy |
| Cache | A própria cópia. Pode ficar velha depois de um deploy | A estudar |
| Túnel | Conexão que sai da origem até a borda | `cloudflared` num container |
| Regra de ingress | Qual nome vai pra qual serviço | Uma por subdomínio |
| Access | Uma tela de login na frente de um site | Ainda não uso |
| WAF | Filtro que bloqueia pedidos suspeitos | A estudar |
| Rate limiting | Limite de pedidos por visitante | Só dentro das APIs |
| Turnstile | Confere se o visitante não é um robô | Ainda não uso |

## Perguntas pra responder com as minhas palavras

### DNS e proxy

- [ ] O que acontece, passo a passo, quando alguém digita o meu endereço?
- [ ] O que muda quando eu troco um registro de cinza pra laranja?
- [ ] Por que uma mudança de DNS pode demorar pra aparecer?

### Cache

- [ ] Quais arquivos o Cloudflare guarda por padrão?
- [ ] Publiquei uma versão nova e ainda vejo a antiga. É o navegador ou o Cloudflare? Como eu descubro?
- [ ] Por que uma resposta de API com dados privados nunca deve ir pro cache?

### TLS

- [ ] Qual a diferença entre Flexible, Full e Full (strict)?
- [ ] Quem cria e renova o meu certificado?

### Túnel e Access

- [ ] Por que o túnel funciona sem abrir porta?
- [ ] O que acontece com os meus sites se o Cloudflare cair?
- [ ] Como eu colocaria um login na frente de um projeto que não tem?

## Experimente enquanto estuda

Esses comandos só leem, não mudam nada:

```bash
dig +short NS felipebsa.com.br
dig +short aureaden.felipebsa.com.br
curl -sI https://aureaden.felipebsa.com.br
```

- O primeiro mostra quem responde pelo domínio.
- O segundo mostra endereços do Cloudflare, não o da minha casa.
- No terceiro, `server: cloudflare` mostra quem respondeu e `cf-cache-status` diz se veio do cache.

O `dig` vem no pacote `dnsutils`.

## Fontes oficiais

- [Como o Cloudflare funciona](https://developers.cloudflare.com/fundamentals/concepts/how-cloudflare-works/)
- [Conceitos de DNS](https://developers.cloudflare.com/dns/concepts/)
- [Registros com proxy](https://developers.cloudflare.com/dns/proxy-status/)
- [O que vai pro cache por padrão](https://developers.cloudflare.com/cache/concepts/default-cache-behavior/)
- [Modos de SSL/TLS](https://developers.cloudflare.com/ssl/origin-configuration/ssl-modes/)
- [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/)
- [Learning center](https://www.cloudflare.com/learning/), artigos curtos sobre os conceitos (em inglês)

## Minhas anotações dos vídeos

A preencher.
