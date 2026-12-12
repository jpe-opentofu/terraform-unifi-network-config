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
