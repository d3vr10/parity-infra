data "terraform_remote_state" "cloud" {
  backend = "s3"
  config = {
    bucket                      = var.state_bucket
    key                         = var.cloud_state_key
    region                      = "us-east-1"
    endpoints                   = { s3 = "https://${var.state_region}.digitaloceanspaces.com" }
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

locals {
  infra_root         = abspath("${path.module}/../../..")
  k8s_root           = var.k8s_repo_path != "" ? abspath(var.k8s_repo_path) : abspath("${local.infra_root}/../parity-k8s")
  spaces_bucket      = var.spaces_bucket != "" ? var.spaces_bucket : data.terraform_remote_state.cloud.outputs.spaces_bucket
  spaces_endpoint    = var.spaces_endpoint != "" ? var.spaces_endpoint : data.terraform_remote_state.cloud.outputs.spaces_endpoint
  image_registry     = var.image_registry != "" ? var.image_registry : data.terraform_remote_state.cloud.outputs.registry_server
  app_host           = var.app_host != "" ? var.app_host : data.terraform_remote_state.cloud.outputs.app_host
  tunnel_token       = var.cloudflare_tunnel_token != "" ? var.cloudflare_tunnel_token : try(data.terraform_remote_state.cloud.outputs.tunnel_token, "placeholder-replace-me")
  tunnel_id          = try(data.terraform_remote_state.cloud.outputs.tunnel_id, "00000000-0000-0000-0000-000000000000")
  traefik_values     = fileexists("${local.k8s_root}/base/infra/traefik/values.yaml") ? "${local.k8s_root}/base/infra/traefik/values.yaml" : "${path.module}/helm-values/traefik.yaml"
  cloudflared_values = fileexists("${local.k8s_root}/base/infra/cloudflared/values.yaml") ? "${local.k8s_root}/base/infra/cloudflared/values.yaml" : "${path.module}/helm-values/cloudflared.yaml"
}
