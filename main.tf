locals {
  vpn_server_keys  = keys(var.vpn_servers)
  dns_record_keys  = keys(var.dns.dns_records)
  dynamic_dns_keys = keys(var.dns.dynamic_dns)
}
