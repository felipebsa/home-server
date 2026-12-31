# Cloudflare study guide

[Português](notes.pt-BR.md)

Status: to study. My server already uses Cloudflare, but I set it up before studying it properly. This page is my companion for the videos: the words that will come up, the questions I want to answer and where to check.

## Suggested order

1. DNS, nameservers and propagation
2. Proxy, CDN and cache
3. TLS and certificates
4. Tunnel
5. Access and the rest of Zero Trust
6. Protection: WAF, rate limiting and Turnstile

## Glossary

| Word | In short | In my server |
|---|---|---|
| Zone | A domain inside Cloudflare, with its records and settings | `felipebsa.com.br` |
| TTL | How long a DNS answer can be kept before asking again | Automatic |
| Proxy | Cloudflare stands between the visitor and the server | On for the subdomains |
| Edge | The Cloudflare data center closest to the visitor | Where HTTPS is answered |
| Origin | The server that has the real content | My PC |
| CDN | Copies of files kept close to visitors | Comes with the proxy |
| Cache | The copy itself. It may be old after a deploy | To study |
| Tunnel | Connection from the origin out to the edge | `cloudflared` in a container |
| Ingress rule | Which name goes to which service | One per subdomain |
| Access | A login screen in front of a site | Not used yet |
| WAF | Filter that blocks suspicious requests | To study |
| Rate limiting | Limit of requests per visitor | Only inside the APIs |
| Turnstile | Checks that the visitor is not a robot | Not used yet |

## Questions to answer in my own words

### DNS and proxy

- [ ] What happens, step by step, when someone types my address?
- [ ] What changes when I switch a record from grey to orange?
- [ ] Why can a DNS change take time to appear?

### Cache

- [ ] Which files does Cloudflare keep by default?
- [ ] I published a new version and still see the old one. Is it the browser or Cloudflare? How do I find out?
- [ ] Why should an API answer with private data never be cached?

### TLS

- [ ] What is the difference between Flexible, Full and Full (strict)?
- [ ] Who creates and renews my certificate?

### Tunnel and Access

- [ ] Why does the tunnel work without opening a port?
- [ ] What happens to my sites if Cloudflare goes down?
- [ ] How would I put a login in front of a project that has none?

## Try it while studying

These commands only read, and change nothing:

```bash
dig +short NS felipebsa.com.br
dig +short aureaden.felipebsa.com.br
curl -sI https://aureaden.felipebsa.com.br
```

- The first shows who answers for the domain.
- The second shows Cloudflare addresses, not my home address.
- In the third, `server: cloudflare` shows who answered and `cf-cache-status` says whether it came from the cache.

`dig` comes from the `dnsutils` package.

## Official sources

- [How Cloudflare works](https://developers.cloudflare.com/fundamentals/concepts/how-cloudflare-works/)
- [DNS concepts](https://developers.cloudflare.com/dns/concepts/)
- [Proxied records](https://developers.cloudflare.com/dns/proxy-status/)
- [Default cache behavior](https://developers.cloudflare.com/cache/concepts/default-cache-behavior/)
- [SSL/TLS encryption modes](https://developers.cloudflare.com/ssl/origin-configuration/ssl-modes/)
- [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/)
- [Learning center](https://www.cloudflare.com/learning/), short articles about the concepts

## My notes from the videos

To be filled in.
