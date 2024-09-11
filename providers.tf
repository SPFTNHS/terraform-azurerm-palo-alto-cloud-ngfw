terraform {
  required_version = ">=1.7.3"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.115"
    }
    time = {
      source  = "hashicorp/time"
      version = "0.10.0"
    }
    azurecaf = {
      source  = "aztfmod/azurecaf"
      version = "~> 1.2, >= 1.2.22"
    }
    azapi = {
      source  = "Azure/azapi"
      version = "1.12.1"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "azapi" {
}
