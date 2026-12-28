# Services, timers and what survives a reboot

[Português](notes.pt-BR.md)

Date: 2026-12-27.

A server is a normal PC with one difference: its programs need to start, stay up and come back without anyone clicking anything.

## Service

A service is a program that the system looks after. On Mint, systemd does that. Docker is one: `systemctl enable docker` makes it start with the PC, and `--now` also starts it right away.

I did not create a service for each project. Docker starts with the PC, and each container has `restart: unless-stopped`, so Docker brings the projects back.

## Timer

A timer runs a service at a certain moment. I have two:

- `deploy.timer`: one minute after the last run ends, checks GitHub again. Counting from the end prevents two runs from overlapping.
- `backup.timer`: every day at 03:00. With `Persistent=true`, if the PC was off at that time, it runs when the PC turns on.

`cron` would also work. I chose systemd because it keeps the log of each run, which I read with `journalctl --user -u deploy.service`.

## User service and linger

These timers belong to my user, not to the administrator. A mistake in the script has less room to break the system. But user services normally stop when the user logs out. `loginctl enable-linger` keeps them running from boot, even before anyone logs in.

The files are in [examples/server/systemd](../../../examples/server/systemd).
