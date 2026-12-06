output "public_ip_ids" {
  description = "Map of public IP keys to Azure resource IDs."
  value = {
    for k, v in azurerm_public_ip.pips : k => v.id
  }
}
