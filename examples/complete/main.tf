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

  firewall_groups = {
    example = {
      name    = "example-group"
      type    = "address-group"
      members = ["192.0.2.0/24"]
    }
  }

  port_forwards = {
    example = {
      name     = "example-forward"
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

  vpn_servers = {
    example = {
      name   = "example-vpn"
      subnet = "198.51.100.1/24"
      wireguard = {
        port        = 51820
        private_key = var.vpn_private_key
      }
    }
  }

  dns = {
    dns_records = {
      example = {
        name        = "service.example.com"
        value       = "203.0.113.10"
        record_type = "A"
      }
    }
    dynamic_dns = {
      example = {
        service   = "example"
        host_name = "example.net"
        password  = var.ddns_password
      }
    }
  }
}
