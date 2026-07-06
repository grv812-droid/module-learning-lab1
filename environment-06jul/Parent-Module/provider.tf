terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }

  }
  backend "azurerm" {
    resource_group_name  = "rg-backend"
    storage_account_name = "stgbackend1812"
    container_name       = "backend-container"
    key                  = "statefiletf"

  }
}
provider "azurerm" {
  features {

  }
}
