# resource "azurerm_network_interface" "nic" {
#   name                = "nic"
#   location            = "East US 2"
#   resource_group_name = "rg"
#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = "/subscriptions/a9076473-03ad-4c76-8993-4edd69689ba6/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/rgvn1/subnets/rgsubnet1"
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = "/subscriptions/a9076473-03ad-4c76-8993-4edd69689ba6/resourceGroups/rg/providers/Microsoft.Network/publicIPAddresses/rgvn1pip
#   }
# }

# resource "azurerm_linux_virtual_machine" "linuxvmrg" {
#   name                            = "linuxvmrg1"
#   resource_group_name             = "rg"
#   location                        = "East US 2"
#   size                            = "Standard_DS1_v2"
#   admin_username                  = "adminuser"
#   disable_password_authentication = false
#   admin_password                  = "StrongPassword@123"
#   network_interface_ids = [azurerm_network_interface.nic.id]

#   #   admin_ssh_key {
#   #     username   = "adminuser"
#   #     public_key = file("~/.ssh/id_rsa.pub")
#   #   }

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }
# }