# Backup and restore

[Português](notes.pt-BR.md)

Date: 2026-12-27.

A backup I have never restored is a guess. So I wrote the two scripts together, and tested the second one.

## Backup

[`backup`](../../../examples/server/bin/backup) runs `pg_dump` in every project that has a service called `db`. I do not copy the volume folder, because PostgreSQL is writing to it all the time and the copy could come out broken. `pg_dump` takes a consistent picture with the database running.

The details that matter:

- It writes to a `.parcial` file and only renames it at the end. A copy interrupted halfway never looks like a good one.
- It reads the copy with `pg_restore --list` before accepting it.
- It only deletes copies older than 14 days after the new one works.
- Only my user can read the files, because they hold the data of whoever uses the projects.

## Restore

[`restaurar`](../../../examples/server/bin/restaurar) does not touch the current database until the last moment:

1. Restores into a separate database. If the file is bad, it stops here and nothing changed.
2. Stops the API and makes a copy of the current database.
3. Swaps the names of the two.

It asks me to type the name of the project, because the command replaces all the data.

## A bug worth remembering

The first version decided whether a project had a database with `docker compose config --services | grep -q db`. Once, it skipped a project without any warning. The likely cause: `grep -q` leaves as soon as it finds the word, the command before it fails for writing to nobody, and with `pipefail` the whole line counts as "not found". I could not reproduce it, but I now save the list first and search in it afterwards.

A backup that fails silently is worse than one that fails with an error.

## What is missing

The copies are on the same disk as the databases. They protect me from my own mistakes, not from a dead disk. The common rule is 3-2-1: three copies, on two kinds of storage, one away from home.

Related lab: [lab-03](../../../lab-03-backup-restore/README.md)
