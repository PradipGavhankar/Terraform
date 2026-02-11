module "rsgs" {
  source = "../module/resource_group_01"
  rgs    = var.rgs
}
module "azads" {
  depends_on = [module.rsgs]
  source     = "../module/storage_account_02"
  azads      = var.azads

}
module "vnet" {
  depends_on = [module.rsgs]
  source     = "../module/virtual_network_03"
  vnet001      = var.vnet001
}
module "subnet" {
  depends_on = [module.vnet]
  source     = "../module/subnet_04"
  subnet001    = var.subnet001
}

module "pip" {
  depends_on = [module.subnet]
  source     = "../module/azurerm_pip_4"
  pip001       = var.pip001
}
module "vm" {
  depends_on = [module.subnet, module.pip]
  source     = "../module/virtual_matchine_05"
}

