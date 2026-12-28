# lab-03: backup and restore

[Português](README.pt-BR.md)

Creates a database with three rows, makes a backup, deletes the table and brings it back, with the same scripts that run on the server.

## How to run

```bash
./run.sh
```

It uses a temporary folder and database, and deletes everything at the end. The password in `compose.yaml` is only for this lab.

## What to look at

- In step 3 the table no longer exists.
- In step 4 the current database is copied before the swap, even though it is broken.
- At the end there are three rows again.

## Notes

- [Backup and restore](../notes/database/01-backup-and-restore/notes.en.md)
