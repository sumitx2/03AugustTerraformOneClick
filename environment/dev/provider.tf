
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.69.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "backend1"
    storage_account_name = "sagsr1"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  
  features {}
}