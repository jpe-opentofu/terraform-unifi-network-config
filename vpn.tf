resource "unifi_vpn_server" "this" {
  for_each = toset(local.vpn_server_keys)

  name    = var.vpn_servers[each.key].name
  subnet  = var.vpn_servers[each.key].subnet
  enabled = var.vpn_servers[each.key].enabled

  radiusprofile_id = var.vpn_servers[each.key].radiusprofile_id
  wireguard        = var.vpn_servers[each.key].wireguard
  l2tp             = var.vpn_servers[each.key].l2tp
  openvpn          = var.vpn_servers[each.key].openvpn
  dns              = var.vpn_servers[each.key].dns
  wan              = var.vpn_servers[each.key].wan
  site             = var.vpn_servers[each.key].site
}
