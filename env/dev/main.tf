module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  pips       = var.pips
}

module "nsg" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_nsg"
  nsg        = var.nsg
}

module "keyvault" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_key_vault"
  kv         = var.kv
}

module "virtual_machine" {
  depends_on = [module.subnet, module.public_ip, module.nsg, module.keyvault]
  source     = "../../modules/azurerm_linux_virtual_machine"

  vms                  = var.vms
  subnet_ids           = module.subnet.subnet_ids
  public_ip_ids        = module.public_ip.public_ip_ids
  nsg_ids              = module.nsg.nsg_ids
  key_vault_id         = module.keyvault.key_vault_ids["kv1"]
  admin_ssh_public_key = var.admin_ssh_public_key
}
