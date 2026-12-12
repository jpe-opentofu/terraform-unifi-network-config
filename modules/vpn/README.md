# VPN module

Manages UniFi remote access VPN servers. Set the server name and tunnel subnet,
then configure the appropriate protocol options.

```hcl
module "vpn" {
  source = "./modules/vpn"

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
| [unifi_vpn_server.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/vpn_server) | resource |

## Inputs

| Name | Description | Default | Required |
| ---- | ----------- | ------- | :------: |
| vpn\_servers | VPN servers keyed by a stable identifier. | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| vpn\_server\_ids | IDs of the configured VPN servers, keyed by input key. |
| vpn\_server\_public\_keys | WireGuard public keys keyed by input key; null for other server types. |
<!-- END_TF_DOCS -->
