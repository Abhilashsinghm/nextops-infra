rgs = {
  rg1 = {
    name     = "rg-dev-nextops"
    location = "central India"
  }
}

vnets = {
  vnet1 = {
    name                = "nextops-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "central India"
    resource_group_name = "rg-dev-nextops"
  }
}

subnets = {
  subnet1 = {
    name                 = "FE-subnet"
    resource_group_name  = "rg-dev-nextops"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.0.1.0/24"]

  }
  subnet2 = {
    name                 = "BE-subnet"
    resource_group_name  = "rg-dev-nextops"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
  subnet3 = {
    name                 = "DB-subnet"
    resource_group_name  = "rg-dev-nextops"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.0.3.0/24"]
  }

}

pips = {
  pip1 = {
    name                = "fe-vm-pip"
    resource_group_name = "rg-dev-nextops"
    location            = "central india"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "be-vm-pip"
    resource_group_name = "rg-dev-nextops"
    location            = "central india"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    nic_name                        = "FE-VM-NIC"
    location                        = "central India"
    resource_group_name             = "rg-dev-nextops"
    pip_name                        = "fe-vm-pip"
    private_ip_address_allocation   = "Dynamic"
    vm_name                         = "FE-VM"
    vm_size                         = "Standard_D2s_v3"
    admin_username                  = "aconyx"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    subnet_name                     = "FE-subnet"
    virtual_network_name            = "nextops-vnet"

  }
  vm2 = {
    nic_name                        = "BE-VM-NIC"
    location                        = "central India"
    resource_group_name             = "rg-dev-nextops"
    pip_name                        = "be-vm-pip"
    private_ip_address_allocation   = "Dynamic"
    vm_name                         = "BE-VM"
    vm_size                         = "Standard_D2s_v3"
    admin_username                  = "aconyx"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    subnet_name                     = "BE-subnet"
    virtual_network_name            = "nextops-vnet"
  }
}

kv = {
  kv1 = {
    name                       = "kv-dev-nextops001"
    location                   = "central India"
    resource_group_name        = "rg-dev-nextops"
    sku_name                   = "standard"
    purge_protection_enabled   = false
    soft_delete_retention_days = 7
    rbac_authorization_enabled = true
  }
}

nsg = {
  vm1 = {
    name                = "FE-NSG"
    location            = "central India"
    resource_group_name = "rg-dev-nextops"
  }

  vm2 = {
    name                = "BE-NSG"
    location            = "central India"
    resource_group_name = "rg-dev-nextops"
  }
}