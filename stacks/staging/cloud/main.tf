module "do" {
  source = "../../../modules/digitalocean"

  name               = var.cluster_name
  region             = var.region
  kubernetes_version = var.kubernetes_version
  node_size          = var.node_size
  node_count         = 1
  registry_name      = var.registry_name
  spaces_bucket      = var.spaces_bucket
  tfstate_bucket     = var.tfstate_bucket
  spaces_region      = var.region
  tags               = ["parity", "staging"]
}

module "cloudflare" {
  source = "../../../modules/cloudflare"

  account_id  = local.cloudflare_account_id
  zone_id     = local.cloudflare_zone_id
  zone_name   = var.cloudflare_zone_name
  app_host    = local.public_app_host
  tunnel_name = var.cluster_name
}
