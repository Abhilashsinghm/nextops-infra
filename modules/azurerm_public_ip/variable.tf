variable "pips" {
  description = "Map of Azure Public IP resources to provision."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = optional(string, "Standard")
    tags                = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for k, v in var.pips : contains(["Static", "Dynamic"], v.allocation_method)
    ])
    error_message = "Public IP allocation_method must be either Static or Dynamic."
  }
}
