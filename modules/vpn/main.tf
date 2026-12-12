resource "unifi_vpn_server" "this" {
  for_each = var.vpn_servers

  name    = each.value.name
  subnet  = each.value.subnet
  enabled = each.value.enabled

  radiusprofile_id = each.value.radiusprofile_id
  wireguard        = each.value.wireguard
  l2tp             = each.value.l2tp
  openvpn          = each.value.openvpn
  dns              = each.value.dns
  wan              = each.value.wan
  site             = each.value.site
}
