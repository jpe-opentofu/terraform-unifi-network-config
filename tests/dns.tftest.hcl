mock_provider "unifi" {}

run "maps_dns_record" {
  command = plan

  module {
    source = "./modules/dns"
  }

  variables {
    dns_records = {
      service = {
        name        = "service.example.com"
        record_type = "A"
        value       = "192.0.2.10"
      }
    }
  }

  assert {
    condition     = unifi_dns_record.this["service"].name == "service.example.com"
    error_message = "The DNS record name should map from its input."
  }

  assert {
    condition     = unifi_dns_record.this["service"].value == "192.0.2.10"
    error_message = "The DNS record value should map from its input."
  }
}

run "maps_dynamic_dns" {
  command = plan

  module {
    source = "./modules/dns"
  }

  variables {
    dynamic_dns = {
      service = {
        service   = "example"
        host_name = "service.example.net"
      }
    }
  }

  assert {
    condition     = unifi_dynamic_dns.this["service"].service == "example"
    error_message = "The Dynamic DNS service should map from its input."
  }

  assert {
    condition     = unifi_dynamic_dns.this["service"].host_name == "service.example.net"
    error_message = "The Dynamic DNS hostname should map from its input."
  }
}
