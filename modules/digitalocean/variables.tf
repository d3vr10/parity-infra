variable "name" {
  type        = string
  description = "Cluster and resource prefix."
}

variable "region" {
  type    = string
  default = "nyc3"
}

variable "kubernetes_version" {
  type        = string
  description = "DOKS slug, e.g. 1.34.1-do.0. Empty picks the latest."
  default     = ""
}

variable "node_size" {
  type        = string
  description = "Staging cap: keep total RAM at or under 8Gi."
  default     = "s-4vcpu-8gb"
}

variable "node_count" {
  type    = number
  default = 1
}

variable "registry_name" {
  type = string
}

variable "spaces_bucket" {
  type        = string
  description = "Avatar / object bucket."
}

variable "tfstate_bucket" {
  type        = string
  description = "Spaces bucket for Terraform remote state."
  default     = "parity-tfstate"
}

variable "spaces_region" {
  type    = string
  default = "nyc3"
}

variable "tags" {
  type    = list(string)
  default = ["parity", "staging"]
}
