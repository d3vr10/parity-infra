# Staging stack (production cluster)

## Variables on disk (no `TF_VAR_*` after reboot)

Each subdirectory has a **gitignored** `terraform.tfvars` (auto-loaded). Templates: `terraform.tfvars.example`.

| File | Contents |
|------|----------|
| `cloud/terraform.tfvars` | DO + Cloudflare secrets, `cloudflare_zone_name`, optional `app_host` |
| `k8s/terraform.tfvars` | Spaces keys (same as cloud), image tag, kubeconfig, `acme_email` |

Edit `your-domain.com` and replace `placeholder-replace-me` values before apply.

## Cloudflare zone (Terraform lookup)

You only need **`cloudflare_zone_name`** (apex domain already on your account). On apply, Terraform:

1. Looks up **zone ID** and **account ID** via `data.cloudflare_zone`.
2. Defaults **`app_host`** to `app.<zone_name>` if `app_host` is empty.
3. Creates tunnel, DNS CNAME, and zone settings for that hostname.

Optional overrides: `cloudflare_zone_id`, `cloudflare_account_id`, explicit `app_host`.

## Apply order

Spaces backend credentials come from `spaces_*` in `terraform.tfvars` via `scripts/with-backend-env.sh` (no shell exports after reboot).

1. First time only: create the Spaces state bucket, or comment the `backend "s3"` block, apply once, then migrate state.
2. `cd cloud && ../../../scripts/with-backend-env.sh terraform init -backend-config=backend.hcl.example && ../../../scripts/with-backend-env.sh terraform apply`
3. `cd ../k8s && ../../../scripts/with-backend-env.sh terraform init -backend-config=backend.hcl.example && ../../../scripts/with-backend-env.sh terraform apply`

CI still uses GitHub Actions secrets.