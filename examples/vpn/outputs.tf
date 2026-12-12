output "vpn_server_ids" {
  description = "IDs of the configured VPN servers."
  value       = module.vpn.vpn_server_ids
}

output "vpn_server_public_keys" {
  description = "WireGuard public keys returned by the controller."
  value       = module.vpn.vpn_server_public_keys
}
