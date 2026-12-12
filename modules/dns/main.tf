resource "unifi_dns_record" "this" {
  for_each = var.dns_records

  name  = each.value.name
  value = each.value.value

  enabled     = each.value.enabled
  record_type = each.value.record_type
  ttl         = each.value.ttl
  priority    = each.value.priority
  port        = each.value.port
  weight      = each.value.weight
  site        = each.value.site
}

resource "unifi_dynamic_dns" "this" {
  for_each  = var.dynamic_dns
  service   = each.value.service
  host_name = each.value.host_name
  login     = each.value.login
  password  = each.value.password
  server    = each.value.server
  interface = each.value.interface
  site      = each.value.site
}
