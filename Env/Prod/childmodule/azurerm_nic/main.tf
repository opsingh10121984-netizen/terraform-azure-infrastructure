variable "nic" {}


resource "azurerm_network_interface" "nicnew" {
  for_each            = var.nic
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
  location            = each.value.location

  ip_configuration {
    name                          = each.value.ip_name
    subnet_id                     = data.azurerm_subnet.subnetprod[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}
