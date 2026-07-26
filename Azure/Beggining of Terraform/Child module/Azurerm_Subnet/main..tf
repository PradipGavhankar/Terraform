resource "azurerm_subnet" "Pradip-Subnet" {
    for_each=var.subnet
  name                 = each.value.subnet_name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes 
}
#subnet.subnet1.subnet_name
#subnet.subnet2.subnet_name