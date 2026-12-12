resource "unifi_port_forward" "this" {
  for_each = var.port_forwards

  name     = each.value.name
  protocol = each.value.protocol
  logging  = each.value.logging
  site     = each.value.site

  wan             = each.value.wan
  forward         = each.value.forward
  source_limiting = each.value.source_limiting
}
