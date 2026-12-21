data "digitalocean_kubernetes_versions" "current" {}

resource "digitalocean_vpc" "this" {
  name     = "${var.name}-vpc"
  region   = var.region
  ip_range = "10.20.0.0/16"
}

resource "digitalocean_container_registry" "this" {
  name                   = var.registry_name
  subscription_tier_slug = "starter"
  region                 = var.region
}

resource "digitalocean_spaces_bucket" "tfstate" {
  name   = var.tfstate_bucket
  region = var.spaces_region
  acl    = "private"
}

resource "digitalocean_spaces_bucket" "avatars" {
  name   = var.spaces_bucket
  region = var.spaces_region
  acl    = "private"
}

resource "digitalocean_kubernetes_cluster" "this" {
  name                 = var.name
  region               = var.region
  version              = var.kubernetes_version != "" ? var.kubernetes_version : data.digitalocean_kubernetes_versions.current.latest_version
  vpc_uuid             = digitalocean_vpc.this.id
  tags                 = var.tags
  registry_integration = true
  auto_upgrade         = true
  surge_upgrade        = true
  ha                   = false
  depends_on           = [digitalocean_container_registry.this]

  node_pool {
    name       = "${var.name}-pool"
    size       = var.node_size
    node_count = var.node_count
    tags       = var.tags
  }

  maintenance_policy {
    start_time = "04:00"
    day        = "sunday"
  }
}
