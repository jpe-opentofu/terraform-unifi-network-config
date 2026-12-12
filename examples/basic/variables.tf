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
