output "firewall_group_ids" {
  description = "Identifiers of the configured firewall groups, keyed by input key."
  value       = { for k, g in unifi_firewall_group.this : k => g.id }
}
