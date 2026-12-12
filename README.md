# UniFi Network Configuration

This OpenTofu and Terraform module combines firewall groups, port forwarding, VPN servers, DNS records, and dynamic DNS configuration.
Each root input defaults to an empty collection so configurations can enable only the sections they use.

## Root module usage

```hcl
module "network" {
  source = "git::https://github.com/jpe-opentofu/terraform-unifi-network-config.git?ref=v0"

  providers = {
    unifi = unifi
  }

  firewall_groups = {
    example = {
      name    = "example-group"
      type    = "address-group"
      members = ["192.0.2.0/24"]
    }
  }

  port_forwards = {
    example = {
      name     = "example-forward"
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
    example = {
      name   = "example-vpn"
      subnet = "198.51.100.1/24"
      wireguard = {
        port = 51820
      }
    }
  }

  dns = {
    dns_records = {
      example = {
        name        = "service.example.com"
        value       = "203.0.113.10"
        record_type = "A"
      }
    }
    dynamic_dns = {
      example = {
        service   = "example"
        host_name = "example.net"
      }
    }
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| terraform | >= 1.6 |
| unifi | >= 0.41 |

## Providers

| Name | Version |
| ---- | ------- |
| unifi | >= 0.41 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [unifi_dns_record.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/dns_record) | resource |
| [unifi_dynamic_dns.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/dynamic_dns) | resource |
| [unifi_firewall_group.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/firewall_group) | resource |
| [unifi_port_forward.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/port_forward) | resource |
| [unifi_vpn_server.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/vpn_server) | resource |

## Inputs

| Name | Description | Default | Required |
| ---- | ----------- | ------- | :------: |
| dns | DNS records and dynamic DNS entries keyed by stable identifier. | ```{ "dns_records": {}, "dynamic_dns": {} }``` | no |
| firewall\_groups | Firewall group definitions keyed by stable identifier. | `{}` | no |
| port\_forwards | Port-forwarding rule definitions keyed by stable identifier. | `{}` | no |
| vpn\_servers | VPN server definitions keyed by stable identifier. | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| dns\_record\_ids | DNS record IDs keyed by input identifier. |
| firewall\_group\_ids | Firewall group IDs keyed by input identifier. |
| port\_forward\_ids | Port-forward rule IDs keyed by input identifier. |
| vpn\_server\_ids | VPN server IDs keyed by input identifier. |
| vpn\_server\_public\_keys | WireGuard public keys keyed by input identifier; null for other VPN types. |
<!-- END_TF_DOCS -->
