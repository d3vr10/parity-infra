output "tunnel_id" {
  value = cloudflare_zero_trust_tunnel_cloudflared.app.id
}

output "tunnel_name" {
  value = cloudflare_zero_trust_tunnel_cloudflared.app.name
}

output "tunnel_cname" {
  value = "${cloudflare_zero_trust_tunnel_cloudflared.app.id}.cfargotunnel.com"
}

output "tunnel_token" {
  value     = data.cloudflare_zero_trust_tunnel_cloudflared_token.app.token
  sensitive = true
}

output "app_host" {
  value = var.app_host
}

output "origin_service" {
  value = var.origin_service
}
