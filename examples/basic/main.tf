provider "unifi" {
  api_url = var.unifi_api_url
  api_key = var.unifi_api_key
  site    = var.unifi_site
}

module "network" {
  source = "../../"

  providers = {
    unifi = unifi
  }

  firewall_groups = var.firewall_groups
}
