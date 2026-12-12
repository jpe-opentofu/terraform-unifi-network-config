provider "unifi" {
  api_url        = var.unifi_api_url
  api_key        = var.unifi_api_key
  site           = var.unifi_site
  allow_insecure = var.unifi_allow_insecure
}

module "dns" {
  source = "../../modules/dns"

  dns_records = {
    service = {
      name        = "service.example.com"
      value       = "192.0.2.10"
      record_type = "A"
    }
  }

  dynamic_dns = {
    service = {
      service   = "example"
      host_name = "service.example.net"
    }
  }
}
