module "azurerm_resource_group" {
    source = "../../../Child module/Azurerm_Resource_group"
    RG = var.RG
  
}
module "azurerm_virtual_network" {
    depends_on=[module.azurerm_resource_group]
    source = "../../../Child module/Azurerm_Vnet"
    Vnet = var.Vnet
}
module "azurerm_subnet" {
    depends_on=[module.azurerm_virtual_network]
    source = "../../../Child module/Azurerm_subnet"
    subnet = var.subnet
}
module "public_ip" {
    depends_on=[module.azurerm_resource_group]
    source = "../../../Child module/Azurerm_PIP"
    pip = var.pip
}
module "azurerm_nic" {
    depends_on=[module.azurerm_subnet,module.public_ip]
    source = "../../../Child module/Azurerm_NIC"
    nic = var.nic
}

module "vm" {
    depends_on=[module.azurerm_nic]
    source = "../../../Child module/Azurerm_VM"
    vm = var.vm
}
