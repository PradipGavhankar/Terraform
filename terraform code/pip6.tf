resource "azurerm_public_ip" "piprgvn1" {
  name                = "rgvn1pip"
  resource_group_name = "rg"
  location            = "East US 2"
  allocation_method   = "Static"
}