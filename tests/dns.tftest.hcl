mock_provider "unifi" {}

run "maps_dns_record" {
  command = plan

  variables {
    dns = {
      dns_records = {
        example = {
          name        = "service.example.com"
          record_type = "A"
          value       = "192.0.2.10"
          ttl         = "300s"
        }
      }
      dynamic_dns = {}
    }
  }

  assert {
    condition     = unifi_dns_record.this["example"].name == "service.example.com"
    error_message = "The DNS record name should map from its input."
  }

  assert {
    condition     = unifi_dns_record.this["example"].value == "192.0.2.10" && unifi_dns_record.this["example"].ttl == "300s"
    error_message = "The DNS record value should map from its input."
  }

  # Marking non-secret attributes sensitive shows every existing record as changed.
  assert {
    condition     = !issensitive(unifi_dns_record.this["example"].name) && !issensitive(unifi_dns_record.this["example"].value)
    error_message = "Non-secret DNS record attributes should not be marked sensitive."
  }
}

run "maps_dynamic_dns" {
  command = plan

  variables {
    dns = {
      dns_records = {}
      dynamic_dns = {
        example = {
          service   = "example"
          host_name = "example.net"
        }
      }
    }
  }

  assert {
    condition     = unifi_dynamic_dns.this["example"].service == "example"
    error_message = "The Dynamic DNS service should map from its input."
  }

  assert {
    condition     = unifi_dynamic_dns.this["example"].host_name == "example.net"
    error_message = "The Dynamic DNS hostname should map from its input."
  }
}

run "complete_example_with_sensitive_secrets" {
  command = plan

  module {
    source = "./examples/complete"
  }

  variables {
    unifi_api_url   = "https://unifi.example.com"
    unifi_api_key   = "x"
    unifi_site      = "default"
    vpn_private_key = "x"
    ddns_password   = "x"
  }

  assert {
    condition     = length(module.network.dns_record_ids) > 0
    error_message = "A caller passing sensitive secrets should still plan its DNS records."
  }
}
