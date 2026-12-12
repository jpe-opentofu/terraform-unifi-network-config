output "firewall_group_ids" {
  description = "Firewall group IDs keyed by input identifier."
  value       = { for key, group in unifi_firewall_group.this : key => group.id }
}

output "port_forward_ids" {
  description = "Port-forward rule IDs keyed by input identifier."
  value       = { for key, rule in unifi_port_forward.this : key => rule.id }
}

output "vpn_server_ids" {
  description = "VPN server IDs keyed by input identifier."
  value       = { for key, server in unifi_vpn_server.this : key => server.id }
}

output "vpn_server_public_keys" {
  description = "WireGuard public keys keyed by input identifier; null for other VPN types."
  value = {
    for key, server in unifi_vpn_server.this : key => try(nonsensitive(server.wireguard.public_key), null)
  }
}

output "dns_record_ids" {
  description = "DNS record IDs keyed by input identifier."
  value       = { for key, record in unifi_dns_record.this : key => record.id }
}
