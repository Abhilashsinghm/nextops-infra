variable "vms" {
  description = "Map of Linux Virtual Machines to provision."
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

variable "subnet_ids" {
  description = "Map of subnet keys to Azure subnet IDs."
  type        = map(string)
}

variable "public_ip_ids" {
  description = "Map of public IP keys to Azure public IP IDs."
  type        = map(string)
  default     = {}
}

variable "nsg_ids" {
  description = "Map of NSG keys to Azure Network Security Group IDs."
  type        = map(string)
}

variable "key_vault_id" {
  description = "Optional Key Vault ID used when password authentication is enabled."
  type        = string
  default     = null
}

variable "vm_password_secret_name" {
  description = "Optional Key Vault secret name storing the VM admin password."
  type        = string
  default     = null
}

variable "admin_ssh_public_key" {
  description = "SSH public key for Linux VM authentication when password auth is disabled."
  type        = string
  default     = null
  sensitive   = true
}
