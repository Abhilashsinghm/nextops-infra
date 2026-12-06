output "key_vault_ids" {
  description = "Map of Key Vault keys to Azure resource IDs."
  value = {
    for k, v in azurerm_key_vault.kv : k => v.id
  }
}
