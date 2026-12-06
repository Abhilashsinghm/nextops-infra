resource "azurerm_network_interface" "nic" {
  for_each            = var.vms
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags

  ip_configuration {
    name                          = "${each.value.vm_name}-ipconfig"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    public_ip_address_id          = each.value.pip_key != null ? var.public_ip_ids[each.value.pip_key] : null
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}

resource "azurerm_network_interface_security_group_association" "nsg_attach" {
  for_each = var.vms

  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = var.nsg_ids[each.value.nsg_key]
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each                        = var.vms
  name                            = each.value.vm_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.disable_password_authentication ? null : try(data.azurerm_key_vault_secret.vm_password[0].value, null)
  disable_password_authentication = each.value.disable_password_authentication
  network_interface_ids           = [azurerm_network_interface.nic[each.key].id]
  tags                            = each.value.tags

  dynamic "admin_ssh_key" {
    for_each = each.value.disable_password_authentication && var.admin_ssh_public_key != null ? [1] : []
    content {
      username   = each.value.admin_username
      public_key = var.admin_ssh_public_key
    }
  }

  os_disk {
    caching              = each.value.caching
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}
