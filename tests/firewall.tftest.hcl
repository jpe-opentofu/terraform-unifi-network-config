mock_provider "unifi" {}

run "maps_group_name" {
  command = plan

  module {
    source = "./modules/firewall"
  }

  variables {
    firewall_groups = {
      lan = {
        name    = "lan"
        type    = "address-group"
        members = ["192.0.2.0/24"]
      }
    }
  }

  assert {
    condition     = unifi_firewall_group.this["lan"].name == "lan"
    error_message = "The group name should map from its input."
  }
}

run "rejects_invalid_group_type" {
  command = plan

  module {
    source = "./modules/firewall"
  }

  variables {
    firewall_groups = {
      lan = {
        name    = "lan"
        type    = "invalid"
        members = ["192.0.2.0/24"]
      }
    }
  }

  expect_failures = [var.firewall_groups]
}
