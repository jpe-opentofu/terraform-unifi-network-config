locals {
  # Instance keys are identifiers, even when a caller passes the whole input as sensitive.
  vpn_server_keys  = nonsensitive(keys(var.vpn_servers))
  dns_record_keys  = nonsensitive(keys(var.dns.dns_records))
  dynamic_dns_keys = nonsensitive(keys(var.dns.dynamic_dns))
}
