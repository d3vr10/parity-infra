output "app_host" {
  value = local.app_host
}

output "image_registry" {
  value = local.image_registry
}

output "cluster_name" {
  value = data.terraform_remote_state.cloud.outputs.cluster_name
}

output "k8s_repo_path" {
  value = local.k8s_root
}
