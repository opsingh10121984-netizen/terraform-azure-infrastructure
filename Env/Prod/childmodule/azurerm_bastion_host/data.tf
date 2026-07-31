data "azurerm_subnet" "subnetprod" {
  for_each             = var.bastion
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "pipprod" {
  for_each            = var.bastion
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}