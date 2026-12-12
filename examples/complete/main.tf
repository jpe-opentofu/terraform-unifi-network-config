provider "unifi" {
  api_url        = var.unifi_api_url
  api_key        = var.unifi_api_key
  site           = var.unifi_site
  allow_insecure = var.unifi_allow_insecure
}

module "network" {
  source = "../../"

  providers = {
    unifi = unifi
  }

  firewall_groups = var.firewall_groups
  port_forwards   = var.port_forwards
  vpn_servers     = var.vpn_servers
  dns             = var.dns
}
