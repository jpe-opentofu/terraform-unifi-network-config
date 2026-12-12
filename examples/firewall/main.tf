provider "unifi" {
  api_url        = var.unifi_api_url
  api_key        = var.unifi_api_key
  site           = var.unifi_site
  allow_insecure = var.unifi_allow_insecure
}

module "firewall" {
  source = "../../modules/firewall"

  firewall_groups = {
    lan = {
      name    = "lan"
      type    = "address-group"
      members = ["192.0.2.0/24"]
    }
  }
}
