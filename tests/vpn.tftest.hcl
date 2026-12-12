mock_provider "unifi" {}

run "wireguard_server" {
  module {
    source = "./modules/vpn"
  }

  command = plan

  variables {
    vpn_servers = {
      remote-access = {
        name   = "remote-access"
        subnet = "192.0.2.0/24"
        wireguard = {
          port = 51820
        }
      }
    }
  }

  assert {
    condition     = unifi_vpn_server.this["remote-access"].name == "remote-access"
    error_message = "The input VPN server name should be planned on the resource."
  }
}
