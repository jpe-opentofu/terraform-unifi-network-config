output "vpn_server_ids" {
  description = "IDs of the configured VPN servers, keyed by input key."
  value       = { for key, server in unifi_vpn_server.this : key => server.id }
}

output "vpn_server_public_keys" {
  description = "WireGuard public keys keyed by input key; null for other server types."
  value       = { for key, server in unifi_vpn_server.this : key => try(server.wireguard.public_key, null) }
}
