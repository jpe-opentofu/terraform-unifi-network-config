variable "dns_records" {
  description = "DNS records keyed by a stable identifier."
  type = map(object({
    name        = string
    value       = string
    record_type = optional(string)
    enabled     = optional(bool)
    ttl         = optional(number)
    priority    = optional(number)
    port        = optional(number)
    weight      = optional(number)
    site        = optional(string)
  }))
  default = {}
}

variable "dynamic_dns" {
  description = "Dynamic DNS entries keyed by a stable identifier."
  type = map(object({
    service   = string
    host_name = string
    login     = optional(string)
    password  = optional(string)
    server    = optional(string)
    interface = optional(string)
    site      = optional(string)
  }))
  default = {}
}
