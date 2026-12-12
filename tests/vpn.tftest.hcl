mock_provider "unifi" {}

run "wireguard_server" {
  command = plan

  variables {
    vpn_servers = {
      example = {
        name   = "example-vpn"
        subnet = "192.0.2.1/24"
        wireguard = {
          port = 51820
        }
      }
    }
  }

  assert {
    condition     = unifi_vpn_server.this["example"].name == "example-vpn"
    error_message = "The input VPN server name should be planned on the resource."
  }
}

run "network_address_subnet_rejected" {
  command = plan

  variables {
    vpn_servers = {
      example = {
        name   = "example-vpn"
        subnet = "192.0.2.0/24"
        wireguard = {
          port = 51820
        }
      }
    }
  }

  expect_failures = [var.vpn_servers]
}
