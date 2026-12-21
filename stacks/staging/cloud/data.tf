data "cloudflare_zone" "app" {
  filter = {
    name = var.cloudflare_zone_name
  }
}

locals {
  cloudflare_zone_id = (
    trimspace(var.cloudflare_zone_id) != "" &&
    var.cloudflare_zone_id != "00000000000000000000000000000000"
  ) ? var.cloudflare_zone_id : data.cloudflare_zone.app.zone_id

  cloudflare_account_id = (
    trimspace(var.cloudflare_account_id) != "" &&
    var.cloudflare_account_id != "00000000000000000000000000000000"
  ) ? var.cloudflare_account_id : data.cloudflare_zone.app.account.id

  public_app_host = trimspace(var.app_host) != "" ? var.app_host : "app.${var.cloudflare_zone_name}"
}