mock_provider "unifi" {}

run "maps_group_name" {
  command = plan

  variables {
    firewall_groups = {
      example = {
        name    = "example-group"
        type    = "address-group"
        members = ["192.0.2.0/24"]
      }
    }
  }

  assert {
    condition     = unifi_firewall_group.this["example"].name == "example-group"
    error_message = "The group name should map from its input."
  }
}

run "rejects_invalid_group_type" {
  command = plan

  variables {
    firewall_groups = {
      example = {
        name    = "example-group"
        type    = "invalid"
        members = ["192.0.2.0/24"]
      }
    }
  }

  expect_failures = [var.firewall_groups]
}
