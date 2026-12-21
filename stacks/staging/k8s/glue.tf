# Glue for values Terraform owns that kustomize must render (hostname).
# Secrets stay in Helm/Kubernetes; only non-secret overlays are written, and
# only into a gitignored generated/ directory of a working copy.

resource "kubernetes_secret" "cloudflared_token" {
  metadata {
    name      = "cloudflared-tunnel-token"
    namespace = kubernetes_namespace.this["cloudflared"].metadata[0].name
    labels = {
      "app.kubernetes.io/part-of" = "parity"
    }
  }
  data = {
    tunnelToken = local.tunnel_token
  }
  type = "Opaque"
}

resource "kubernetes_config_map" "edge" {
  metadata {
    name      = "parity-edge"
    namespace = kubernetes_namespace.this["parity"].metadata[0].name
    labels = {
      "app.kubernetes.io/part-of" = "parity"
    }
  }
  data = {
    app_host    = local.app_host
    tunnel_id   = local.tunnel_id
    traefik_svc = "traefik.traefik.svc.cluster.local"
  }
}
