# Firewall groups

Creates UniFi firewall groups from a keyed map of group definitions.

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
| [unifi_firewall_group.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/firewall_group) | resource |

## Inputs

| Name | Description | Default | Required |
| ---- | ----------- | ------- | :------: |
| firewall\_groups | Firewall groups keyed by stable identifier. | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| firewall\_group\_ids | Identifiers of the configured firewall groups, keyed by input key. |
<!-- END_TF_DOCS -->
