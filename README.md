# Infrastructure for simple VM setup

## Traefik

https://doc.traefik.io/traefik/expose/docker/

## PostgreSQL application databases

Application databases and roles are provisioned explicitly because the shared PostgreSQL volume already exists; Docker's first-run database initialization scripts will not run again.

To provision or rotate the password for Startline, add a generated `STARTLINE_DB_PASSWORD` to the untracked `.env` file, then run from this repository on the VM:

```bash
./scripts/provision-postgres.sh
```

The script is idempotent. It creates the `startline` database and `startline_app` role when absent, and updates that role's password when it already exists.




