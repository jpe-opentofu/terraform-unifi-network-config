# UniFi Network Configuration

This OpenTofu and Terraform module combines reusable modules for firewall groups, port forwarding, VPN servers, and DNS configuration.
Each root input defaults to an empty collection so configurations can enable only the sections they use.

## Available submodules

| Submodule | Purpose |
| --- | --- |
| `modules/firewall` | Configure firewall groups. |
| `modules/port-forward` | Configure port forwarding. |
| `modules/vpn` | Configure VPN servers. |
| `modules/dns` | Configure DNS records and dynamic DNS. |

## Root module usage

```hcl
module "network" {
  source = "git::https://github.com/jpe-opentofu/terraform-unifi-network-config.git?ref=v0"

  providers = {
    unifi = unifi
  }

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
```

## Submodule usage

```hcl
module "firewall" {
  source = "git::https://github.com/jpe-opentofu/terraform-unifi-network-config.git//modules/firewall?ref=v0"

  firewall_groups = {
    lan = {
      name    = "lan"
      type    = "address-group"
      members = ["203.0.113.0/24"]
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

No providers.

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| dns | ./modules/dns | n/a |
| firewall | ./modules/firewall | n/a |
| port\_forward | ./modules/port-forward | n/a |
| vpn | ./modules/vpn | n/a |

## Resources

No resources.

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
| vpn\_server\_public\_keys | WireGuard public keys keyed by input identifier. |
<!-- END_TF_DOCS -->
