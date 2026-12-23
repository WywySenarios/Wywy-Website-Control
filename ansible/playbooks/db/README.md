# Wywy DB Scripts

1. Terraform creates the database template and VM.
2. db.yaml will install postgres
3. seed.yaml will create databases, roles, and extensions. It will also update the superuser password.

## App contracts

- App roles and databases are declared in `roles/db/postgres_seed/defaults/main.yaml`.
- Dev `wc` secrets live in `k8s/dev/wc/secrets/`. `wc-db.sops.yaml` is the
  connection contract for `wc-web`, `wc-harness`, and KEDA: host `db.internal`,
  database `wc`, migrator `wc_migrator`, app role `wc_app`, and both passwords.
- `postgres_seed` extracts `DATABASE_MIGRATOR_PASSWORD` and
  `DATABASE_APP_PASSWORD` via `postgres_seed_secret_extracts`, seeds the `wc`
  database owned by `wc_migrator`, and grants `CONNECT` to `wc_app`.
- Bootstrap or rotate `wc` with `playbooks/apps/secrets/wc/populate.yaml` and
  `playbooks/apps/secrets/wc/rotate.yaml`; `wc/regcred` is derived by
  `playbooks/registry/secrets/derive.yaml`.
- Run `seed.yaml` before Argo CD syncs `dev-wc`. The `wc-web` migration
  initContainer then applies Liquibase as `wc_migrator`; `wc_app` receives its
  table/schema grants from the Liquibase changesets.
