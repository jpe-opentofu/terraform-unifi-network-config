output "dns_record_ids" {
  description = "DNS record identifiers keyed by input identifier."
  value       = { for key, record in unifi_dns_record.this : key => record.id }
}
