output "firewall_group_ids" {
  description = "Firewall group IDs keyed by input identifier."
  value       = module.network.firewall_group_ids
}

output "port_forward_ids" {
  description = "Port-forward rule IDs keyed by input identifier."
  value       = module.network.port_forward_ids
}

output "vpn_server_ids" {
  description = "VPN server IDs keyed by input identifier."
  value       = module.network.vpn_server_ids
}

output "vpn_server_public_keys" {
  description = "WireGuard public keys keyed by input identifier."
  value       = module.network.vpn_server_public_keys
}

output "dns_record_ids" {
  description = "DNS record IDs keyed by input identifier."
  value       = module.network.dns_record_ids
}
