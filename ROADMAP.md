# Roadmap

[Português](ROADMAP.pt-BR.md)

What is done and what I still want to study, by area. The questions are what I want to be able to answer in my own words.

## Linux

- [x] Services and timers with systemd
- [ ] SSH access to the server from another computer
  - How do I turn off password login and use only keys?
- [ ] Automatic security updates
  - Which updates need a restart, and when should it happen?

## Docker

- [x] Images, containers and volumes
- [x] Compose, health checks and limits
- [x] Ports, networks and reverse proxy
- [ ] Cleaning old images without deleting what is in use

## Deploy

- [x] Automatic deploys with rollback
- [ ] Running the tests before publishing
  - Should a failing test on GitHub stop the deploy on the PC?
- [ ] Migrations that can be undone

## Database

- [x] Daily backup and tested restore
- [x] Moving PostgreSQL from the cloud
- [ ] Backup outside the PC
  - If the disk dies today, how much do I lose?
- [ ] SQLite backup

## Cloudflare

It already works on the server. What is left is studying it properly, with the [study guide](notes/cloudflare/03-study-guide/notes.en.md).

- [ ] Domain and DNS (in use, to study)
- [ ] Tunnel and TLS (in use, to study)
- [x] A static site on Workers, with the main domain
- [ ] Proxy, CDN and cache
- [ ] Cloudflare Access, to ask for a login before the project opens

## Operations

- [x] Deciding what stays at home and what stays in the cloud
- [ ] Alert when a site goes down
- [x] Ethernet cable, with Wi-Fi as a fallback
- [ ] A UPS for the PC and the router
  - How long does the server need to stay on during a power cut?
