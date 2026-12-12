output "port_forward_ids" {
  description = "IDs of the created port-forwarding rules, keyed by input."
  value       = { for key, rule in unifi_port_forward.this : key => rule.id }
}
