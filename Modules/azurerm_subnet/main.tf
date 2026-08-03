resource "azurerm_subnet" "subnet" {
    for_each = var.subnetsm 
  name                 = var.subnetsm.name
  resource_group_name  = var.subnetsm.resource_group_name
  virtual_network_name = var.subnetsm.virtual_network_name
  address_prefixes     = var.subnetsm.address_prefixes
}