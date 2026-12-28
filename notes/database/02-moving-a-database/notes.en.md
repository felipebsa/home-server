# Moving a database from the cloud

[Português](notes.pt-BR.md)

Date: 2026-12-27.

Two projects had real data in PostgreSQL on Railway. The order I followed:

1. **Match the versions.** The cloud used PostgreSQL 18 and mine was 17. An older `pg_dump` refuses to copy from a newer server, so I moved mine to 18 first.
2. **Copy, only reading.** The databases had no public address, so the copy went through SSH, with `pg_dump` running inside the cloud container. The session was opened as read-only.
3. **Rehearse.** I restored it into a temporary database and counted the rows of each table on both sides.
4. **Copy again and restore for real**, close to the change of address.
5. **Test the new address**, and check that the browser no longer called the old API.
6. **Turn off the old one without deleting it.** I also checked the old logs to see if someone had written anything between the copy and the shutdown.
7. **Delete only days later.**

## Why not delete right away

Turning off can be undone with a click. Deleting cannot. During those days, the old volume is one more backup.

## The danger afterwards

As soon as people use the new address, the old copy is out of date. Running the same copy again would replace new data with old data.

Script: [`copiar-railway`](../../../examples/server/bin/copiar-railway)
