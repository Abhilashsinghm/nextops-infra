terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "storage-account-rg"
    storage_account_name = "locker30091994"
    container_name       = "tfstate"
    key                  = "dev.tfstate"

  }
}

provider "azurerm" {
  features {}
}
