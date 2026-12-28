# Automatic deploys with rollback

[Português](notes.pt-BR.md)

Date: 2026-12-27.

## Push or pull

There are two ways to publish after a commit:

- **Push**: GitHub connects to the server and says "update". The server needs to accept connections from outside.
- **Pull**: the server asks GitHub "is there anything new?". Nothing needs to come in.

I chose pull. The PC is at home, and I did not want to open a door or keep a server password on GitHub. The price is waiting up to a minute.

## What the script does

[`deploy`](../../../examples/server/bin/deploy) goes through each project:

1. `git fetch`, and compares the running commit with the one on `main`. If they are equal, it stops there.
2. Switches to the new commit, builds the image and starts it with `--wait`.
3. If everything is healthy, done. If not, it goes back to the previous commit and starts it again.
4. Writes down the commit that failed, so it does not try the same one every minute.

A lock file (`flock`) prevents two deploys of the same project at the same time.

In the first real test, a commit was live 55 seconds after the push.

## What it does not solve

- The rollback brings the code back, not the database. If a migration deleted a column, the old version starts without it.
- There is a short interruption while the container is replaced.
- The health check only knows what I asked it. A page that opens with the wrong price is healthy.

Related lab: [lab-02](../../../lab-02-deploy-rollback/README.md)
