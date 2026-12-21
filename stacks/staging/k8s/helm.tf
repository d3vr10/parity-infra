resource "helm_release" "cert_manager" {
  name             = "cert-manager"
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  version          = "v1.22.0"
  namespace        = kubernetes_namespace.this["cert-manager"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = true

  values = [yamlencode({
    crds = { enabled = true }
    resources = {
      requests = { cpu = "20m", memory = "64Mi" }
      limits   = { memory = "128Mi" }
    }
    webhook = {
      resources = {
        requests = { cpu = "10m", memory = "32Mi" }
        limits   = { memory = "64Mi" }
      }
    }
    cainjector = {
      resources = {
        requests = { cpu = "10m", memory = "64Mi" }
        limits   = { memory = "128Mi" }
      }
    }
  })]
}

resource "helm_release" "external_secrets" {
  name             = "external-secrets"
  repository       = "https://charts.external-secrets.io"
  chart            = "external-secrets"
  version          = "3.0.0"
  namespace        = kubernetes_namespace.this["external-secrets"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = true

  values = [yamlencode({
    installCRDs  = true
    replicaCount = 1
    resources = {
      requests = { cpu = "20m", memory = "64Mi" }
      limits   = { memory = "128Mi" }
    }
    webhook = {
      resources = {
        requests = { cpu = "10m", memory = "32Mi" }
        limits   = { memory = "64Mi" }
      }
    }
    certController = {
      resources = {
        requests = { cpu = "10m", memory = "32Mi" }
        limits   = { memory = "64Mi" }
      }
    }
  })]

  depends_on = [helm_release.cert_manager]
}

resource "helm_release" "cnpg" {
  name             = "cnpg"
  repository       = "https://cloudnative-pg.github.io/charts"
  chart            = "cloudnative-pg"
  version          = "0.30.0"
  namespace        = kubernetes_namespace.this["cnpg-system"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = true

  values = [yamlencode({
    replicaCount = 1
    resources = {
      requests = { cpu = "50m", memory = "128Mi" }
      limits   = { memory = "256Mi" }
    }
  })]
}

resource "helm_release" "vault" {
  name             = "vault"
  repository       = "https://helm.releases.hashicorp.com"
  chart            = "vault"
  version          = "0.35.0"
  namespace        = kubernetes_namespace.this["vault"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = false

  values = [yamlencode({
    injector = { enabled = false }
    ui       = { enabled = true, serviceType = "ClusterIP" }
    server = {
      ha         = { enabled = false }
      standalone = { enabled = true }
      resources = {
        requests = { cpu = "50m", memory = "128Mi" }
        limits   = { memory = "256Mi" }
      }
      dataStorage    = { enabled = true, size = "2Gi" }
      auditStorage   = { enabled = false }
      serviceAccount = { create = true }
    }
  })]
}

# Traefik + cloudflared Helm live in parity-k8s (values + helmCharts).
# Terraform installs them so CRDs exist before IngressRoute apply, and so the
# tunnel token never sits in git.
resource "helm_release" "traefik" {
  name             = "traefik"
  repository       = "https://traefik.github.io/charts"
  chart            = "traefik"
  version          = "43.3.1"
  namespace        = kubernetes_namespace.this["traefik"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = true
  values           = [file(local.traefik_values)]
}

resource "helm_release" "cloudflared" {
  name             = "cloudflared"
  repository       = "https://cloudflare.github.io/helm-charts"
  chart            = "cloudflare-tunnel-remote"
  version          = "0.1.2"
  namespace        = kubernetes_namespace.this["cloudflared"].metadata[0].name
  create_namespace = false
  timeout          = 600
  wait             = false
  values = [
    file(local.cloudflared_values),
    yamlencode({
      replicaCount = 1
      cloudflare = {
        tunnel_token = local.tunnel_token
      }
    }),
  ]

  depends_on = [helm_release.traefik]
}
