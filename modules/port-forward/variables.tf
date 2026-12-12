variable "port_forwards" {
  description = "Port-forwarding rules keyed by stable identifiers."
  type = map(object({
    name     = string
    protocol = optional(string)
    logging  = optional(bool)
    site     = optional(string)
    wan = optional(object({
      interface  = optional(string)
      ip_address = optional(string)
      port       = optional(string)
    }))
    forward = optional(object({
      ip   = optional(string)
      port = optional(string)
    }))
    source_limiting = optional(object({
      enabled           = optional(bool)
      ip                = optional(string)
      firewall_group_id = optional(string)
      type              = optional(string)
    }))
  }))
  default = {}
}
