rgs = {
  rg1 = {
    name     = "rg-dev-nextops"
    location = "Central India"
    tags = {
      environment = "dev"
      project     = "nextops"
      managed_by  = "terraform"
    }
  }
}

vnets = {
  vnet1 = {
    name                = "nextops-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "Central India"
    resource_group_name = "rg-dev-nextops"
    tags = {
      environment = "dev"
      project     = "nextops"
      managed_by  = "terraform"
    }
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
  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-dev-nextops"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.0.4.0/26"]
  }
}

pips = {
  pip1 = {
    name                = "fe-vm-pip"
    resource_group_name = "rg-dev-nextops"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      environment = "dev"
      project     = "nextops"
      managed_by  = "terraform"
    }
  }
}

nsg = {
  vm1 = {
    name                = "FE-NSG"
    location            = "Central India"
    resource_group_name = "rg-dev-nextops"
    tags = {
      environment = "dev"
      tier        = "frontend"
      managed_by  = "terraform"
    }
    security_rules = [
      {
        name                       = "Allow-HTTPS-Inbound"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "443"
        source_address_prefix      = "Internet"
        destination_address_prefix = "10.0.1.0/24"
      },
      {
        name                       = "Allow-SSH-From-Bastion"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "22"
        source_address_prefix      = "10.0.4.0/26"
        destination_address_prefix = "10.0.1.0/24"
      }
    ]
  }

  vm2 = {
    name                = "BE-NSG"
    location            = "Central India"
    resource_group_name = "rg-dev-nextops"
    tags = {
      environment = "dev"
      tier        = "backend"
      managed_by  = "terraform"
    }
    security_rules = [
      {
        name                       = "Allow-App-From-FE-Subnet"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "8000"
        source_address_prefix      = "10.0.1.0/24"
        destination_address_prefix = "10.0.2.0/24"
      },
      {
        name                       = "Allow-SSH-From-Bastion"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "22"
        source_address_prefix      = "10.0.4.0/26"
        destination_address_prefix = "10.0.2.0/24"
      }
    ]
  }
}

kv = {
  kv1 = {
    name                          = "kv-dev-nextops001"
    location                      = "Central India"
    resource_group_name           = "rg-dev-nextops"
    sku_name                      = "standard"
    purge_protection_enabled      = true
    soft_delete_retention_days    = 90
    rbac_authorization_enabled    = true
    public_network_access_enabled = true
    network_acl_default_action    = "Deny"
    tags = {
      environment = "dev"
      project     = "nextops"
      managed_by  = "terraform"
    }
  }
}

vms = {
  vm1 = {
    nic_name                        = "FE-VM-NIC"
    location                        = "Central India"
    resource_group_name             = "rg-dev-nextops"
    subnet_key                      = "subnet1"
    nsg_key                         = "vm1"
    pip_key                         = "pip1"
    private_ip_address_allocation   = "Dynamic"
    vm_name                         = "FE-VM"
    vm_size                         = "Standard_D2s_v3"
    admin_username                  = "azureops"
    disable_password_authentication = true
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    tags = {
      environment = "dev"
      tier        = "frontend"
      managed_by  = "terraform"
    }
  }
  vm2 = {
    nic_name                        = "BE-VM-NIC"
    location                        = "Central India"
    resource_group_name             = "rg-dev-nextops"
    subnet_key                      = "subnet2"
    nsg_key                         = "vm2"
    pip_key                         = null
    private_ip_address_allocation   = "Dynamic"
    vm_name                         = "BE-VM"
    vm_size                         = "Standard_D2s_v3"
    admin_username                  = "azureops"
    disable_password_authentication = true
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    tags = {
      environment = "dev"
      tier        = "backend"
      managed_by  = "terraform"
    }
  }
}
