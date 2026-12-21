variable "do_token" {
  type      = string
  sensitive = true
}

variable "spaces_access_id" {
  type      = string
  sensitive = true
  default   = ""
}

variable "spaces_secret_key" {
  type      = string
  sensitive = true
  default   = ""
}

variable "region" {
  type    = string
  default = "nyc3"
}

variable "cluster_name" {
  type    = string
  default = "parity-staging"
}

variable "registry_name" {
  type    = string
  default = "parity-staging"
}

variable "spaces_bucket" {
  type    = string
  default = "parity-staging-avatars"
}

variable "tfstate_bucket" {
  type    = string
  default = "parity-tfstate"
}

variable "node_size" {
  type    = string
  default = "s-4vcpu-8gb"
}

variable "kubernetes_version" {
  type        = string
  description = "Empty picks the latest DOKS slug."
  default     = ""
}

variable "app_host" {
  type        = string
  description = "Public hostname served through Cloudflare Tunnel."
  default     = "staging.parity.example"
}

variable "cloudflare_api_token" {
  type        = string
  sensitive   = true
  description = "Placeholder until real credentials are set."
  default     = "placeholder-replace-me"
}

variable "cloudflare_account_id" {
  type    = string
  default = "00000000000000000000000000000000"
}

variable "cloudflare_zone_id" {
  type    = string
  default = "00000000000000000000000000000000"
}

variable "cloudflare_zone_name" {
  type    = string
  default = "parity.example"
}
