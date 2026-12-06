variable "kv" {
  description = "Map of Azure Key Vault instances to provision with RBAC and purge protection."
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    sku_name                      = optional(string, "standard")
    purge_protection_enabled      = optional(bool, true)
    soft_delete_retention_days    = optional(number, 90)
    rbac_authorization_enabled    = optional(bool, true)
    public_network_access_enabled = optional(bool, true)
    network_acl_default_action    = optional(string, "Deny")
    tags                          = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for k, v in var.kv : v.soft_delete_retention_days >= 7 && v.soft_delete_retention_days <= 90
    ])
    error_message = "soft_delete_retention_days must be between 7 and 90."
  }
}
