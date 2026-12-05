# Contributing

## Layout

| Path       | Contents                                                                   |
| ---------- | -------------------------------------------------------------------------- |
| `ansible/` | Playbooks and dev/prod inventories that create VMs and configure services. |
| `k8s/`     | Kustomize manifests for the cluster (`base/` and `dev/`).                  |
| `docker/`  | Jenkins and GitHub Actions runner images.                                  |
| `scripts/` | Host bootstrap and installation.                                           |
| `test/`    | Suite entrypoints (Makefiles) for ansible, terraform, k8s, and deployment. |
| `config/`  | Universal and per-service environment files, plus `config.yml`.            |
| `secrets/` | sops-encrypted secrets (`dev/`, `shared/`).                                |

## Testing

Testing entrypoints are Makefiles under `test/`.

Remember to run `pre-commit install` for pre-commit checks.
