variable "vpn_servers" {
  description = "VPN servers keyed by a stable identifier."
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
  default = {}
}
