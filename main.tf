module "firewall" {
  source = "./modules/firewall"

  providers = {
    unifi = unifi
  }

  firewall_groups = var.firewall_groups
}

module "port_forward" {
  source = "./modules/port-forward"

  providers = {
    unifi = unifi
  }

  port_forwards = var.port_forwards
}

module "vpn" {
  source = "./modules/vpn"

  providers = {
    unifi = unifi
  }

  vpn_servers = var.vpn_servers
}

module "dns" {
  source = "./modules/dns"

  providers = {
    unifi = unifi
  }

  dns_records = var.dns.dns_records
  dynamic_dns = var.dns.dynamic_dns
}
