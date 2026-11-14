-- This script is executed through scripts/provision-postgres.sh.
-- It is intentionally idempotent so it can be re-run after password rotation.

SELECT format('CREATE ROLE %I LOGIN PASSWORD %L', 'startline_app', :'startline_db_password')
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'startline_app')
\gexec

ALTER ROLE startline_app LOGIN PASSWORD :'startline_db_password';

SELECT format('CREATE DATABASE %I OWNER %I', 'startline', 'startline_app')
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'startline')
\gexec

ALTER DATABASE startline OWNER TO startline_app;
