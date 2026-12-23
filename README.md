# parity-infra

Cloud and in-cluster operators. Two states:

| Stack | Path | Owns |
| --- | --- | --- |
| Cloud | `stacks/staging/cloud` | VPC, DOKS, registry, Spaces, Cloudflare Tunnel + DNS |
| Kubernetes | `stacks/staging/k8s` | Namespaces, Helm operators, Traefik, cloudflared, Vault bootstrap, apply `parity-k8s` |

`k8s_repo_path` defaults to a sibling `parity-k8s` checkout.

## Glue (do not write secrets to git)

Values Terraform owns that manifests need:

| Value | How it reaches the cluster |
| --- | --- |
| `app_host` / `APP_HOST` | **Your public FQDN** (e.g. `app.example.com`). Cloud: tunnel ingress + proxied DNS CNAME. K8s: `render-staging.sh` → Traefik `Host()`, Vault CORS/WebAuthn. ConfigMap `parity-edge`. Not a second manual DNS entry in the dashboard. |
| Tunnel token | Cloud output → k8s `helm_release.cloudflared` + Secret `cloudflared-tunnel-token`. Never committed. |
| Traefik chart values | File in `parity-k8s/base/infra/traefik/values.yaml` (this repo reads it). |

Writing generated YAML into the k8s git repo is worse for secrets and races the git history. Non-secret host patches belong in an apply-time working copy (already what `render-staging.sh` does).

Local secrets: copy `stacks/staging/*/terraform.tfvars.example` → `terraform.tfvars` (gitignored; auto-loaded). **Zone ID** is resolved from `cloudflare_zone_name`; optional `app_host` defaults to `app.<zone>`. Wrap `terraform` with `scripts/with-backend-env.sh` so Spaces keys from tfvars feed the S3 backend. See `stacks/staging/README.md`.

Helm: Traefik `43.3.1`, cloudflare-tunnel-remote (token chart), plus cert-manager / ESO / CNPG / Vault.
