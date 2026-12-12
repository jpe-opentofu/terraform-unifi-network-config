mock_provider "unifi" {}

run "empty_inputs" {
  command = plan

  module {
    source = "./"
  }

  variables {
    firewall_groups = {}
    port_forwards   = {}
    vpn_servers     = {}
    dns = {
      dns_records = {}
      dynamic_dns = {}
    }
  }

  assert {
    condition     = length(output.firewall_group_ids) == 0
    error_message = "Firewall output should be empty when no groups are configured."
  }

  assert {
    condition     = length(output.port_forward_ids) == 0
    error_message = "Port forward output should be empty when no forwards are configured."
  }

  assert {
    condition     = length(output.vpn_server_ids) == 0
    error_message = "VPN output should be empty when no servers are configured."
  }

  assert {
    condition     = length(output.vpn_server_public_keys) == 0
    error_message = "VPN public key output should be empty when no servers are configured."
  }

  assert {
    condition     = length(output.dns_record_ids) == 0
    error_message = "DNS output should be empty when no records are configured."
  }
}

run "one_input_per_submodule" {
  command = plan

  module {
    source = "./"
  }

  variables {
    firewall_groups = {
      lan = {
        name    = "lan"
        type    = "address-group"
        members = ["192.0.2.0/24"]
      }
    }
    port_forwards = {
      guest = {
        name     = "guest"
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
    vpn_servers = {
      iot = {
        name   = "iot"
        subnet = "198.51.100.0/24"
        wireguard = {
          port = 51820
        }
      }
    }
    dns = {
      dns_records = {
        lan = {
          name        = "lan.example.com"
          value       = "203.0.113.10"
          record_type = "A"
        }
      }
      dynamic_dns = {
        iot = {
          service   = "example"
          host_name = "example.net"
        }
      }
    }
  }

  assert {
    condition     = length(output.firewall_group_ids) == 1
    error_message = "Firewall output should include the configured group."
  }

  assert {
    condition     = length(output.port_forward_ids) == 1
    error_message = "Port forward output should include the configured forward."
  }

  assert {
    condition     = length(output.vpn_server_ids) == 1
    error_message = "VPN output should include the configured server."
  }

  assert {
    condition     = length(output.vpn_server_public_keys) == 1
    error_message = "VPN public key output should include the configured server."
  }

  assert {
    condition     = length(output.dns_record_ids) == 1
    error_message = "DNS output should include the configured record."
  }
}
