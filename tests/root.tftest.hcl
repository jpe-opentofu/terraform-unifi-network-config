mock_provider "unifi" {}

run "empty_inputs" {
  command = plan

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
