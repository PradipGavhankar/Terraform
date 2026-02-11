resource "azurerm_resource_group" "example" {
  count    = length(var.name)
  name     = var.name[count.index]
  location = "westeurope"
}