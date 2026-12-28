# lab-02: deploy with rollback

[Português](README.pt-BR.md)

Publishes three versions of a test site with the same `deploy` script that runs on the server. The third one is broken on purpose.

## How to run

```bash
./run.sh
```

It uses a temporary folder and a local repository in the place of GitHub, and deletes everything at the end. It needs Docker, Git and port 8191 free.

## What to look at

- In step 3 the script prints `FALHOU` (failed) and `voltando para` (going back to), and the site still answers `versao 2`.
- In step 4 it does not try the broken commit again.

## Try it

Remove the `healthcheck` block that `run.sh` writes and run it again. The broken version is published, because nobody asks whether the page opens.

## Notes

- [Automatic deploys with rollback](../notes/deploy/01-automatic-deploys/notes.en.md)
- [Compose, health checks and limits](../notes/docker/02-compose-health-limits/notes.en.md)
