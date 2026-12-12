provider "unifi" {
  api_url        = var.unifi_api_url
  api_key        = var.unifi_api_key
  site           = var.unifi_site
  allow_insecure = var.unifi_allow_insecure
}

module "port_forward" {
  source = "../../modules/port-forward"

  port_forwards = {
    example = {
      name     = "example"
      protocol = "tcp"
      wan = {
        ip_address = "198.51.100.10"
        port       = "443"
      }
      forward = {
        ip   = "192.0.2.10"
        port = "8443"
      }
    }
  }
}
