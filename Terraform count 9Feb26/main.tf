resource "azurerm_resource_group" "rg" {
  count = length(var.name)
  name     = var.name[count.index]  
  location = "west europe"
  
}