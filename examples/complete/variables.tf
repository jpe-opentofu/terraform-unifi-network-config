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

variable "vpn_private_key" {
  description = "WireGuard private key for the example VPN server."
  type        = string
  sensitive   = true
}

variable "ddns_password" {
  description = "Password for the example dynamic DNS provider."
  type        = string
  sensitive   = true
}
