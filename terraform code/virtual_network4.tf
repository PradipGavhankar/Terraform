
resource "azurerm_virtual_network" "rgvn" {
  name                = "rgvn1"
  location            = "East US 2"
  resource_group_name = "rg"
  address_space       = ["10.0.0.0/24"]
}