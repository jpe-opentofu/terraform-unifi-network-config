variable "unifi_api_url" {
  description = "API URL for the UniFi controller."
  type        = string
}

variable "unifi_api_key" {
  description = "API key for the UniFi controller."
  type        = string
  sensitive   = true
}

variable "unifi_site" {
  description = "UniFi site to configure."
  type        = string
}

variable "unifi_allow_insecure" {
  description = "Whether to allow insecure TLS connections."
  type        = bool
  default     = false
}

variable "firewall_groups" {
  description = "Firewall group definitions keyed by stable identifier."
  type = map(object({
    name    = string
    type    = string
    members = set(string)
  }))

  default = {
    example = {
      name    = "example-group"
      type    = "address-group"
      members = ["192.0.2.0/24"]
    }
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

  default = {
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

  default = {
    example = {
      name   = "example-vpn"
      subnet = "198.51.100.0/24"
      wireguard = {
        port = 51820
      }
    }
  }
  sensitive = true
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
  sensitive = true
}
