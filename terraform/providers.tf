terraform {
  required_version = ">= 1.0"
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
  
  # Optional: Configure backend for remote state
  # backend "azurerm" {
  #   resource_group_name  = "terraform-state-rg"
  #   storage_account_name = "tfstateazuremigrate"
  #   container_name       = "tfstate"
  #   key                  = "azuremigrate.tfstate"
  # }
}

provider "azurerm" {
  features {}
}
