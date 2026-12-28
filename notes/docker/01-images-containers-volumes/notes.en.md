# Images, containers and volumes

[Português](notes.pt-BR.md)

Date: 2026-12-27.

## The problem Docker solves

Each project needs its own versions of things: one uses Python 3.12, another uses 3.13, another needs Node. Installing everything on the same system becomes a mess. Docker packs each project with what it needs.

## The words

- **Dockerfile**: the recipe. It says which system to start from, what to install and what to run.
- **Image**: the result of the recipe. It does not change.
- **Container**: an image running. I can delete and create it again at any time.
- **Volume**: a storage area outside the container. What is saved there survives when the container is replaced.

A container is not a virtual machine: it uses the Linux kernel of the PC itself, so it starts fast and uses little memory.

## The rule I took from this

Containers are disposable, volumes are not. Every deploy throws the old container away. If the database wrote inside it, every deploy would erase the data. That is why PostgreSQL has a volume, and why `docker compose down -v` is dangerous: the `-v` deletes volumes.

## PostgreSQL 18

From version 18 on, the official image expects the volume at `/var/lib/postgresql`. Until 17 it was `/var/lib/postgresql/data`. Data from one major version also does not open in another: I changed versions by copying the database, not by reusing the volume.

Related lab: [lab-01](../../../lab-01-first-container/README.md)
