output "firewall_group_ids" {
  description = "Firewall group IDs keyed by input identifier."
  value       = module.network.firewall_group_ids
}
