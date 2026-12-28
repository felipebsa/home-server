# Tunnel, HTTPS and TLS

[Português](notes.pt-BR.md)

Date: 2026-12-27. Written while setting up the server. I still have to study this topic, with the [study guide](../03-study-guide/notes.en.md).

## Without a tunnel

The usual way to publish from home is to open a port on the router. That shows the home address to everyone, and it does not even work with many providers, which share one address among several customers (CGNAT).

## With a tunnel

A small program, `cloudflared`, runs on the PC and opens a connection **from the inside out** to Cloudflare. The connection stays open, and visitors' requests come down through it. The router does not need any open port.

The path of a request:

1. The browser asks for `woodshop.felipebsa.com.br` and reaches Cloudflare.
2. Cloudflare looks up the rule for that name and sends the request through the tunnel.
3. `cloudflared` delivers it to `http://woodshop:8080`, on the Docker network.

A name with no rule gets a 404.

## TLS and SSL

TLS is what puts the "S" in HTTPS. It does two things: it encrypts the conversation, so nobody on the way can read it, and it proves with a certificate that the site is who it claims to be. SSL is the old name, no longer used in practice, but it stuck.

- Between the visitor and Cloudflare: TLS, with a certificate Cloudflare creates and renews.
- Between Cloudflare and the PC: the tunnel is also encrypted.
- Between `cloudflared` and the container: plain HTTP, but it never leaves the PC.

An honest detail: Cloudflare opens the traffic in the middle in order to deliver it. Using the tunnel means trusting it.

**Always Use HTTPS** sends anyone who types `http://` to `https://`.

## The tunnel is not a login

It protects the door of the house, not the application. Whoever has the address reaches the project. A weak password or an open route stays weak and open.

Files: [examples/server/tunel](../../../examples/server/tunel)
