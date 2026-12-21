output "cluster_id" {
  value = digitalocean_kubernetes_cluster.this.id
}

output "cluster_name" {
  value = digitalocean_kubernetes_cluster.this.name
}

output "cluster_endpoint" {
  value = digitalocean_kubernetes_cluster.this.endpoint
}

output "kubeconfig" {
  value     = digitalocean_kubernetes_cluster.this.kube_config[0].raw_config
  sensitive = true
}

output "cluster_ca" {
  value     = digitalocean_kubernetes_cluster.this.kube_config[0].cluster_ca_certificate
  sensitive = true
}

output "cluster_token" {
  value     = digitalocean_kubernetes_cluster.this.kube_config[0].token
  sensitive = true
}

output "registry_endpoint" {
  value = digitalocean_container_registry.this.endpoint
}

output "registry_server" {
  value = digitalocean_container_registry.this.server_url
}

output "spaces_bucket" {
  value = digitalocean_spaces_bucket.avatars.name
}

output "spaces_endpoint" {
  value = "${var.spaces_region}.digitaloceanspaces.com"
}

output "tfstate_bucket" {
  value = digitalocean_spaces_bucket.tfstate.name
}

output "vpc_id" {
  value = digitalocean_vpc.this.id
}

output "region" {
  value = var.region
}
