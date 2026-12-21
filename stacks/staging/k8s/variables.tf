variable "kubeconfig_path" {
  type        = string
  description = "Path to a kubeconfig that can reach the staging cluster."
  default     = "~/.kube/config"
}

variable "cluster_name" {
  type    = string
  default = "parity-staging"
}

variable "app_host" {
  type        = string
  description = "Public hostname. Empty reads the cloud stack output."
  default     = ""
}

variable "acme_email" {
  type    = string
  default = "ops@parity.example"
}

variable "image_registry" {
  type        = string
  description = "registry.digitalocean.com/<name>. Empty reads the cloud stack output."
  default     = ""
}

variable "image_tag" {
  type    = string
  default = "staging"
}

variable "spaces_bucket" {
  type    = string
  default = ""
}

variable "spaces_endpoint" {
  type    = string
  default = ""
}

variable "spaces_access_id" {
  type        = string
  sensitive   = true
  description = "Same values as cloud stack terraform.tfvars."
  default     = "placeholder-replace-me"
}

variable "spaces_secret_key" {
  type        = string
  sensitive   = true
  description = "Same values as cloud stack terraform.tfvars."
  default     = "placeholder-replace-me"
}

variable "state_bucket" {
  type    = string
  default = "parity-tfstate"
}

variable "state_region" {
  type    = string
  default = "nyc3"
}

variable "cloud_state_key" {
  type    = string
  default = "staging/cloud.tfstate"
}

variable "k8s_repo_path" {
  type        = string
  description = "Checkout of parity-k8s. Default assumes a sibling directory."
  default     = ""
}

variable "cloudflare_tunnel_token" {
  type        = string
  sensitive   = true
  description = "Override cloud remote-state token. Leave empty to use remote state."
  default     = ""
}
