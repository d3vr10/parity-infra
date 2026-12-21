locals {
  namespaces = {
    traefik          = "infra"
    cloudflared      = "infra"
    cert-manager     = "infra"
    external-secrets = "infra"
    cnpg-system      = "infra"
    vault            = "infra"
    postgres         = "state"
    valkey           = "state"
    coturn           = "state"
    parity           = "app"
  }
}

resource "kubernetes_namespace" "this" {
  for_each = local.namespaces
  metadata {
    name = each.key
    labels = {
      "app.kubernetes.io/part-of" = "parity"
      "parity.dev/tier"           = each.value
    }
  }
}
