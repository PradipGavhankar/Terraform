resource "azurerm_storage_account" "devops1stg" {
  name                     = "devopsinside"
  resource_group_name      = "rg"
  location                 = "East US 2"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}