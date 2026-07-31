module "rgmodule" {
  source = "../childmodule/azurerm_resource_group"
  rg     = var.rgs
}

module "vnetmodule" {
  depends_on = [module.rgmodule]
  source     = "../childmodule/azurerm_virtual_network"
  vnet       = var.vnets
}

module "subnetmodule" {
  depends_on = [module.vnetmodule]
  source     = "../childmodule/azurerm_subnet"
  snet       = var.snets
}

module "pipmodule" {
  depends_on = [module.rgmodule]
  source     = "../childmodule/azurerm_pip"
  pip        = var.pips
}

module "nicmodule" {
  depends_on = [module.subnetmodule, module.pipmodule]
  source     = "../childmodule/azurerm_nic"
  nic        = var.nics
}

module "nsgmodule" {
  depends_on = [module.rgmodule]
  source     = "../childmodule/azurerm_nsg"
  nsg        = var.nsg
}

module "bastionmodule" {
  depends_on = [module.rgmodule, module.pipmodule, module.subnetmodule]
  source     = "../childmodule/azurerm_bastion_host"
  bastion    = var.bastion
}

module "vmmodule" {
  depends_on = [module.subnetmodule, module.pipmodule, module.nicmodule, module.bastionmodule]
  source     = "../childmodule/azurerm_vm"
  vm         = var.vms
}