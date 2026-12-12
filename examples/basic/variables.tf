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
