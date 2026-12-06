variable "subnets" {
  description = "Map of Azure Subnets to provision within a Virtual Network."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}
