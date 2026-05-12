terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.66.0"
    }
  }
}

provider "azurerm" {
 features { }
 subscription_id = "34840edf-7a37-4fab-986f-a5c8e0dbe3f9"
}