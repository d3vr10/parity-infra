locals {
  zone_id_override = (
    trimspace(var.cloudflare_zone_id) != "" &&
    var.cloudflare_zone_id != "00000000000000000000000000000000"
  )
  account_id_override = (
    trimspace(var.cloudflare_account_id) != "" &&
    var.cloudflare_account_id != "00000000000000000000000000000000"
  )
  lookup_zone     = !local.zone_id_override || !local.account_id_override
  public_app_host = trimspace(var.app_host) != "" ? var.app_host : "app.${var.cloudflare_zone_name}"
}

data "cloudflare_zone" "app" {
  count = local.lookup_zone ? 1 : 0
  filter = {
    name = var.cloudflare_zone_name
  }
}

locals {
  zone_from_api = local.lookup_zone ? coalesce(
    try(data.cloudflare_zone.app[0].zone_id, ""),
    data.cloudflare_zone.app[0].id,
  ) : var.cloudflare_zone_id

  cloudflare_zone_id = local.zone_id_override ? var.cloudflare_zone_id : local.zone_from_api

  cloudflare_account_id = local.account_id_override ? var.cloudflare_account_id : (
    local.lookup_zone ? data.cloudflare_zone.app[0].account.id : var.cloudflare_account_id
  )
}