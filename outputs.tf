output "firewall_group_ids" {
  description = "Firewall group IDs keyed by input identifier."
  value       = module.firewall.firewall_group_ids
}

output "port_forward_ids" {
  description = "Port-forward rule IDs keyed by input identifier."
  value       = module.port_forward.port_forward_ids
}

output "vpn_server_ids" {
  description = "VPN server IDs keyed by input identifier."
  value       = module.vpn.vpn_server_ids
}

output "vpn_server_public_keys" {
  description = "WireGuard public keys keyed by input identifier."
  value       = module.vpn.vpn_server_public_keys
}

output "dns_record_ids" {
  description = "DNS record IDs keyed by input identifier."
  value       = module.dns.dns_record_ids
}
