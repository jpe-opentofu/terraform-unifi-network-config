provider "unifi" {
  api_url        = var.unifi_api_url
  api_key        = var.unifi_api_key
  site           = var.unifi_site
  allow_insecure = var.unifi_allow_insecure
}

module "vpn" {
  source      = "../../modules/vpn"
  vpn_servers = var.vpn_servers
}
