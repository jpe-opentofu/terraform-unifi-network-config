resource "unifi_dns_record" "this" {
  for_each = toset(local.dns_record_keys)

  name        = var.dns.dns_records[each.key].name
  value       = var.dns.dns_records[each.key].value
  record_type = var.dns.dns_records[each.key].record_type

  enabled  = var.dns.dns_records[each.key].enabled
  ttl      = var.dns.dns_records[each.key].ttl
  priority = var.dns.dns_records[each.key].priority
  port     = var.dns.dns_records[each.key].port
  weight   = var.dns.dns_records[each.key].weight
  site     = var.dns.dns_records[each.key].site
}

resource "unifi_dynamic_dns" "this" {
  for_each = toset(local.dynamic_dns_keys)

  service   = var.dns.dynamic_dns[each.key].service
  host_name = var.dns.dynamic_dns[each.key].host_name
  login     = var.dns.dynamic_dns[each.key].login
  password  = var.dns.dynamic_dns[each.key].password
  server    = var.dns.dynamic_dns[each.key].server
  interface = var.dns.dynamic_dns[each.key].interface
  site      = var.dns.dynamic_dns[each.key].site
}
