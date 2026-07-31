variable "bastion" {}

resource "azurerm_bastion_host" "bastion" {
    for_each = var.bastion
  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = data.azurerm_subnet.subnetprod[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pipprod[each.key].id
  }
}