resource "azurerm_subnet" "subnet1" {
  name                 = "rgsubnet1"
  resource_group_name  = "rg"
  virtual_network_name = "rgvn1"
  address_prefixes     = ["10.0.2.0/28"]
}