data "azurerm_key_vault_secret" "vm_password" {
  count        = var.key_vault_id != null && var.vm_password_secret_name != null ? 1 : 0
  name         = var.vm_password_secret_name
  key_vault_id = var.key_vault_id
}
