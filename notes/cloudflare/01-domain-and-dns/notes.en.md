# Domain, nameservers and DNS

[Português](notes.pt-BR.md)

Date: 2026-12-27. Written while setting up the server. I still have to study this topic, with the [study guide](../03-study-guide/notes.en.md).

## Who does what

- **Registrar**: where I bought the domain and where I renew it.
- **Nameservers**: say who answers questions about the domain.
- **DNS records**: the answers. "Where is `woodshop`?"

When I moved to Cloudflare I did not transfer the domain. It stays with the registrar, and I only changed the nameservers. From then on, Cloudflare answers.

## The records I use

- **A**: a name leads to an IP address.
- **CNAME**: a name leads to another name. My subdomains lead to the tunnel.

Subdomains are free. With one domain I can have as many projects as I want: `woodshop.`, `aureaden.` and so on.

## Orange cloud and grey cloud

- **Proxied (orange)**: the visitor talks to Cloudflare, which talks to my server. The address of my home does not appear.
- **DNS only (grey)**: Cloudflare only answers the address, and the visitor goes straight there. I use it for names that lead to other services, such as `www` and the email records.

My main site was grey while it was on Netlify. On 2026-12-29 I [moved it to Cloudflare](../04-static-site-on-workers/notes.en.md).

## Be careful when changing

Before changing the nameservers, compare the imported records with the old ones, one by one. A missing record takes down a site or an email that was working. The change can take from minutes to a day to reach everyone, because the answers are cached along the way.
