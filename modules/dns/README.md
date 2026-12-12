# DNS

Creates controller-managed DNS records and Dynamic DNS entries from keyed maps.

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

## Inputs

| Name | Description | Default | Required |
| ---- | ----------- | ------- | :------: |
| dns\_records | DNS records keyed by a stable identifier. | `{}` | no |
| dynamic\_dns | Dynamic DNS entries keyed by a stable identifier. | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| dns\_record\_ids | DNS record identifiers keyed by input identifier. |
<!-- END_TF_DOCS -->
