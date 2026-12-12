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

  firewall_groups = {
    example = {
      name    = "example-group"
      type    = "address-group"
      members = ["192.0.2.0/24"]
    }
  }
}
