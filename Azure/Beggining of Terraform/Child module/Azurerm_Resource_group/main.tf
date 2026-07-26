resource "azurerm_resource_group" "Resource-PG" {
    for_each = var.RG
  name     = each.value.name
  location = each.value.location
}
# Resource-PG is the block name, an it is the lable 2
/*
azurerm_resource_group is the resource type ham asure cloude pe resource group create kar rahe hai
azurerm_resouce_group label 1
{ jo bhi {} blacket ke andar ayega we sare arguuments hote hai
name me ham resource group ka name hota hai jo azure pe dikhata hai
*/
