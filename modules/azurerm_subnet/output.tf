output "subnet_ids" {
  description = "Map of subnet keys to Azure resource IDs."
  value = {
    for k, v in azurerm_subnet.subnets : k => v.id
  }
}
