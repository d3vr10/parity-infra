locals {
  apply_env = {
    KUBECONFIG        = local.kubeconfig
    APP_HOST          = local.app_host
    ACME_EMAIL        = var.acme_email
    IMAGE_REGISTRY    = local.image_registry
    IMAGE_TAG         = var.image_tag
    SPACES_BUCKET     = local.spaces_bucket
    SPACES_ENDPOINT   = local.spaces_endpoint
    SPACES_ACCESS_ID  = var.spaces_access_id
    SPACES_SECRET_KEY = var.spaces_secret_key
  }
}

resource "terraform_data" "vault_bootstrap" {
  depends_on = [helm_release.vault, helm_release.external_secrets]

  triggers_replace = [
    helm_release.vault.metadata[0].revision,
    local.app_host,
  ]

  provisioner "local-exec" {
    command     = "bash ${local.k8s_root}/scripts/vault-bootstrap.sh"
    working_dir = local.k8s_root
    environment = merge(local.apply_env, {
      ALLOWLIST_PATH = "${local.infra_root}/../parity/deploy/compose/service-keys/allowlist.yaml"
    })
  }
}

resource "terraform_data" "kustomize" {
  depends_on = [
    terraform_data.vault_bootstrap,
    helm_release.traefik,
    helm_release.cloudflared,
    helm_release.cert_manager,
    helm_release.cnpg,
    kubernetes_secret.cloudflared_token,
    kubernetes_config_map.edge,
    kubernetes_namespace.this,
  ]

  triggers_replace = [
    var.image_tag,
    local.app_host,
    var.acme_email,
    local.image_registry,
    filesha256("${local.k8s_root}/overlays/environments/staging/kustomization.yaml"),
  ]

  provisioner "local-exec" {
    command     = <<-EOT
      set -euo pipefail
      work="$(mktemp -d)"
      trap 'rm -rf "$work"' EXIT
      cp -a "${local.k8s_root}" "$work/k8s"
      export K8S_ROOT="$work/k8s"
      bash "${local.k8s_root}/scripts/vault-unseal.sh"
      bash "${local.k8s_root}/scripts/render-staging.sh"
      kubectl apply -k "$work/k8s/overlays/environments/staging"
    EOT
    working_dir = local.k8s_root
    environment = local.apply_env
  }
}

resource "terraform_data" "migrate" {
  depends_on = [terraform_data.kustomize]

  triggers_replace = [
    var.image_tag,
    terraform_data.kustomize.id,
  ]

  provisioner "local-exec" {
    command     = "bash ${local.k8s_root}/scripts/run-migrate.sh"
    working_dir = local.k8s_root
    environment = local.apply_env
  }
}
