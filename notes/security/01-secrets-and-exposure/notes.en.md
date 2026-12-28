# Secrets and what to expose

[Português](notes.pt-BR.md)

Date: 2026-12-27.

## Where secrets live

Passwords and keys stay in a `.env` file next to `compose.yaml`, outside Git and with permission `600`, so only my user reads it. The repository only has `.env.example`, with the names and no values.

- One password for each project, generated with `openssl rand -hex 32`. If one leaks, the others are safe.
- `SECRET_KEY` signs the logins. Whoever has it can pretend to be any user.
- The tunnel token lets anyone connect another machine in the place of mine.

## How they leak without anyone noticing

- **Terminal history**: a command with a password inside stays saved in a file. That is why [`tunel-token`](../../../examples/server/bin/tunel-token) asks for the token without showing it.
- **Error messages**: a program that fails to connect may print the whole address, password included. The copy script hides addresses in the errors.
- **Screenshots** of a settings page.

If a secret appeared where it should not, deleting the message is not enough. The right thing is to create a new one and cancel the old one.

## Before publishing a project

- Does every route that changes or shows private data ask for a login? I test the API directly, because hiding a button does not protect anything.
- Can someone sign up as an administrator?
- Is there a limit on login attempts?
- Is the API documentation page (`/docs`) off?
- Is there test data or a default password?

If a project has no login and lets people delete things, it stays only on this PC.

## The layers here

No open ports on the router, ports only on `127.0.0.1`, databases without ports, a separate network for what is public, `no-new-privileges` and memory limits on the containers. None of them is enough alone.

One thing I keep in mind: being in the `docker` group is almost the same as being the administrator.
