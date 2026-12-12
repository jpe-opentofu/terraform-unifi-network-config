variable "firewall_groups" {
  description = "Firewall group definitions keyed by stable identifier."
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

variable "port_forwards" {
  description = "Port-forwarding rule definitions keyed by stable identifier."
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

variable "vpn_servers" {
  description = "VPN server definitions keyed by stable identifier."
  type = map(object({
    name             = string
    subnet           = string
    enabled          = optional(bool)
    radiusprofile_id = optional(string)
    wireguard = optional(object({
      port        = optional(number)
      private_key = optional(string)
    }))
    l2tp = optional(object({
      pre_shared_key     = string
      allow_weak_ciphers = optional(bool)
    }))
    openvpn = optional(object({
      encryption_cipher = optional(string)
      mode              = optional(string)
      port              = optional(number)
    }))
    dns = optional(object({
      enabled = optional(bool)
      servers = optional(list(string))
    }))
    wan = optional(object({
      interface = optional(string)
      ip        = optional(string)
    }))
    site = optional(string)
  }))

  default   = {}
  sensitive = true

  validation {
    condition = alltrue([
      for k, v in var.vpn_servers : v.subnet == null || cidrhost(v.subnet, 0) != split("/", v.subnet)[0]
    ])
    error_message = "VPN server subnets must use the gateway form with the first host address, for example 198.51.100.1/24, rather than the network address."
  }
}

variable "dns" {
  description = "DNS records and dynamic DNS entries keyed by stable identifier."
  type = object({
    dns_records = map(object({
      name        = string
      value       = string
      record_type = string
      enabled     = optional(bool)
      ttl         = optional(string)
      priority    = optional(number)
      port        = optional(number)
      weight      = optional(number)
      site        = optional(string)
    }))
    dynamic_dns = map(object({
      service   = string
      host_name = string
      login     = optional(string)
      password  = optional(string)
      server    = optional(string)
      interface = optional(string)
      site      = optional(string)
    }))
  })

  default = {
    dns_records = {}
    dynamic_dns = {}
  }
  sensitive = true
}
