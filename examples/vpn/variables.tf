variable "unifi_api_url" {
  description = "UniFi controller API URL."
  type        = string
}

variable "unifi_api_key" {
  description = "UniFi API key."
  type        = string
  sensitive   = true
}

variable "unifi_site" {
  description = "UniFi site name."
  type        = string
  default     = "default"
}

variable "unifi_allow_insecure" {
  description = "Whether to allow an insecure TLS connection."
  type        = bool
  default     = false
}

variable "vpn_servers" {
  description = "VPN servers to configure."
  type = map(object({
    name      = string
    subnet    = string
    wireguard = optional(object({ port = optional(number) }))
  }))
  default = {
    remote-access = {
      name   = "remote-access"
      subnet = "192.0.2.0/24"
      wireguard = {
        port = 51820
      }
    }
  }
}
