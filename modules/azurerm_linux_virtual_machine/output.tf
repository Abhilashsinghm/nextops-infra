output "vm_ids" {
  description = "Map of VM keys to Azure Linux Virtual Machine IDs."
  value = {
    for k, v in azurerm_linux_virtual_machine.vm : k => v.id
  }
}
