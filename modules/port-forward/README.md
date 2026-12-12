# Port Forwarding Module

Manage gateway port-forwarding rules with the UniFi provider.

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
| [unifi_port_forward.this](https://registry.terraform.io/providers/ubiquiti-community/unifi/latest/docs/resources/port_forward) | resource |

## Inputs

| Name | Description | Default | Required |
| ---- | ----------- | ------- | :------: |
| port\_forwards | Port-forwarding rules keyed by stable identifiers. | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| port\_forward\_ids | IDs of the created port-forwarding rules, keyed by input. |
<!-- END_TF_DOCS -->
