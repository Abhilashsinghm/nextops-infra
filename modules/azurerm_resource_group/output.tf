output "resource_group_ids" {
  description = "Map of resource group keys to Azure resource IDs."
  value = {
    for k, v in azurerm_resource_group.resource_group : k => v.id
  }
}
