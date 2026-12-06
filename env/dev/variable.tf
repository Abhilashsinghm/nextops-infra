variable "rgs" {
  description = "Resource groups to provision in the dev environment."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnets" {
  description = "Virtual networks to provision in the dev environment."
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Subnets to provision inside the virtual network."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "pips" {
  description = "Public IP addresses for ingress tiers."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = optional(string, "Standard")
    tags                = optional(map(string), {})
  }))
}

variable "nsg" {
  description = "Network Security Groups with least-privilege tier rules."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tags                = optional(map(string), {})
    security_rules = optional(list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string, "*")
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = optional(string, "*")
    })), [])
  }))
}

variable "kv" {
  description = "Azure Key Vault configuration."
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
}

variable "vms" {
  description = "Linux Virtual Machines for frontend and backend tiers."
  type = map(object({
    nic_name                        = string
    location                        = string
    resource_group_name             = string
    subnet_key                      = string
    nsg_key                         = string
    pip_key                         = optional(string)
    private_ip_address_allocation   = optional(string, "Dynamic")
    vm_name                         = string
    vm_size                         = string
    admin_username                  = string
    disable_password_authentication = optional(bool, true)
    caching                         = optional(string, "ReadWrite")
    storage_account_type            = optional(string, "Standard_LRS")
    publisher                       = string
    offer                           = string
    sku                             = string
    version                         = optional(string, "latest")
    tags                            = optional(map(string), {})
  }))
}

variable "admin_ssh_public_key" {
  description = "SSH public key injected via CI/CD variable or TF_VAR_admin_ssh_public_key."
  type        = string
  default     = null
  sensitive   = true
}
