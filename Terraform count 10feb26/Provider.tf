terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.59.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = "f23c9c27-0c04-409c-8db8-293288622830"

}