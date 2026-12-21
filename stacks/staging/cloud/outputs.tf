output "cluster_id" {
  value = module.do.cluster_id
}

output "cluster_name" {
  value = module.do.cluster_name
}

output "cluster_endpoint" {
  value = module.do.cluster_endpoint
}

output "kubeconfig" {
  value     = module.do.kubeconfig
  sensitive = true
}

output "cluster_ca" {
  value     = module.do.cluster_ca
  sensitive = true
}

output "cluster_token" {
  value     = module.do.cluster_token
  sensitive = true
}

output "registry_server" {
  value = module.do.registry_server
}

output "spaces_bucket" {
  value = module.do.spaces_bucket
}

output "spaces_endpoint" {
  value = module.do.spaces_endpoint
}

output "tfstate_bucket" {
  value = module.do.tfstate_bucket
}

output "region" {
  value = module.do.region
}

output "app_host" {
  value = module.cloudflare.app_host
}

output "tunnel_id" {
  value = module.cloudflare.tunnel_id
}

output "tunnel_cname" {
  value = module.cloudflare.tunnel_cname
}

output "tunnel_token" {
  value     = module.cloudflare.tunnel_token
  sensitive = true
}

output "origin_service" {
  value = module.cloudflare.origin_service
}
