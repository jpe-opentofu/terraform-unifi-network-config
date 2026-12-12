variable "firewall_groups" {
  description = "Firewall groups keyed by stable identifier."
  type = map(object({
    name    = string
    type    = string
    members = set(string)
  }))
  default = {}

  validation {
    condition = alltrue([
      for k, g in var.firewall_groups :
      contains(["address-group", "port-group", "ipv6-address-group"], g.type)
    ])
    error_message = "firewall_groups[*].type must be one of: address-group, port-group, ipv6-address-group."
  }
}
