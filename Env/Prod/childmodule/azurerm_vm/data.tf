data "azurerm_network_interface" "nicprod" {
  for_each            = var.vm
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}

data "azurerm_bastion_host" "bastionprod" {
  for_each            = var.vm
  name                = each.value.bastion_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault" "kv" {
  for_each            = var.vm
  name                = each.value.kv_name
  resource_group_name = each.value.rgname
}

data "azurerm_key_vault_secret" "vm_password" {
  for_each     = var.vm
  name         = each.value.vm_password
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}
