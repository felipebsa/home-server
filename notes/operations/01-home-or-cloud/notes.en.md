# Home or cloud

[Português](notes.pt-BR.md)

Date: 2026-12-27.

The home server did not replace the cloud. It took over the part that did not need it.

## The question I ask

**What happens if this is down for a whole afternoon?**

- "Someone loses money or a customer": cloud.
- "I find out later and fix it": home.

| | Home | Cloud |
|---|---|---|
| Monthly cost | Electricity and internet I already pay for | Charged by use |
| Power or internet goes out | It goes down | It stays up |
| Backup and updates | My job | Partly the provider's |
| What I learn | Almost everything | Less |

So a business system that people depend on stays in the cloud, and portfolio and study projects come home.

## Static sites are a special case

A site without an API or a database can stay up in the cloud for free, so it gains nothing from depending on my PC. I [moved my main site to Cloudflare](../../cloudflare/04-static-site-on-workers/notes.en.md) for that reason. The home server is for what needs a process or a database running.

## What costs money in the cloud

On Railway, memory is charged for the time it is in use, even with no visitors. When I looked at my own usage, sharing a single PostgreSQL among projects would save little, and one failure would take all of them down. Removing whole projects that did not need to be there saved much more.

## What limits my PC

It has an Intel i5-7500T, 11 GB of RAM and a 240 GB SSD. A small project (site, API and database) uses a few hundred MB, so memory should run out before the processor. What fails first is something else: power, the internet connection and the single disk.

On 2026-12-30 I made an Ethernet cable and connected the PC to the router with it. The link runs at 1 Gb/s, and Wi-Fi stays on as a fallback.

What is left, in order of priority: backup outside the PC and a UPS.
