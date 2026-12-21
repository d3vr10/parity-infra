locals {
  kubeconfig = pathexpand(var.kubeconfig_path)
}

provider "kubernetes" {
  config_path = local.kubeconfig
}

provider "helm" {
  kubernetes {
    config_path = local.kubeconfig
  }
}
