# Infrastructure for simple VM setup

## Deployment

Run `./deploy.sh` from the repository on the VM. It fast-forwards the checked-out
branch, pulls the image versions declared in `docker-compose.yaml`, and recreates
only services whose configuration or image changed.

The stack intentionally exposes only HTTP and HTTPS on the VM. PostgreSQL is
available only to containers on the `application` Docker network, and the Traefik
dashboard is disabled. Use `docker compose exec postgres psql ...` for database
administration rather than opening port 5432.

Container image tags are pinned to specific released versions. Renovate checks the
Compose file weekly and opens pull requests for image updates; enable the Renovate
GitHub App for this repository to activate it.

Current images:

- Traefik `v3.8.0`
- PostgreSQL `18.7`
- Keycloak `26.8.2`
- Traefik whoami `v1.12.0`

## Traefik

https://doc.traefik.io/traefik/expose/docker/

## PostgreSQL application databases

Application databases and roles are provisioned explicitly because the shared PostgreSQL volume already exists; Docker's first-run database initialization scripts will not run again.

To provision or rotate the password for Startline, add a generated `STARTLINE_DB_PASSWORD` to the untracked `.env` file, then run from this repository on the VM:

```bash
./scripts/provision-postgres.sh
```

The script is idempotent. It creates the `startline` database and `startline_app` role when absent, and updates that role's password when it already exists.



