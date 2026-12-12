mock_provider "unifi" {}

run "maps_forward_destination" {
  command = plan

  module {
    source = "./modules/port-forward"
  }

  variables {
    port_forwards = {
      example = {
        name     = "example"
        protocol = "tcp"
        wan = {
          ip_address = "198.51.100.10"
          port       = "443"
        }
        forward = {
          ip   = "192.0.2.10"
          port = "8443"
        }
      }
    }
  }

  assert {
    condition     = unifi_port_forward.this["example"].forward.ip == "192.0.2.10"
    error_message = "The planned rule should use the configured forwarding address."
  }
}
