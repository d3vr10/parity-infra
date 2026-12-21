variable "account_id" {
  type        = string
  description = "Cloudflare account ID. Placeholder is fine until real credentials exist."
}

variable "zone_id" {
  type = string
}

variable "zone_name" {
  type        = string
  description = "Apex domain, e.g. parity.example"
}

variable "app_host" {
  type        = string
  description = "Public hostname, e.g. staging.parity.example"
}

variable "tunnel_name" {
  type    = string
  default = "parity-staging"
}

variable "origin_service" {
  type        = string
  description = "In-cluster origin URL for the tunnel. HTTPS to Traefik websecure."
  default     = "https://traefik.traefik.svc.cluster.local:443"
}
