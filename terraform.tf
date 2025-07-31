terraform {
  required_version = ">=1.9"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.116, < 5.0"
    }
    azapi = {
      source  = "azure/azapi"
      version = ">= 2.0.1, < 3.0.0"
    }
  }
}
