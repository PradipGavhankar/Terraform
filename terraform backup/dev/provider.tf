
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
   backend "azurerm" {
    resource_group_name  = "azurecicd"
    storage_account_name = "terraformcic"
    container_name       = "terraform"
    key                  = "update.terraform.tfstate"
  }

}
provider "azurerm" {
  features {}
  subscription_id = "your-new-subscription-id"
}
