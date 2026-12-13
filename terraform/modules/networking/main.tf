resource "azurerm_resource_group" "networking" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "networks" {
  for_each = var.networks

  name                = each.value.name
  location            = var.location
  resource_group_name = azurerm_resource_group.networking.name
  address_space       = each.value.address_space
}

resource "azurerm_subnet" "subnets" {
  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = azurerm_resource_group.networking.name
  virtual_network_name = azurerm_virtual_network.networks[each.value.network].name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  for_each = {
    for name, network in var.networks :
    name => network if name != "hub"
  }

  name                      = "hub-to-${each.key}"
  resource_group_name       = azurerm_resource_group.networking.name
  virtual_network_name      = azurerm_virtual_network.networks["hub"].name
  remote_virtual_network_id = azurerm_virtual_network.networks[each.key].id

  allow_forwarded_traffic = true
  allow_gateway_transit   = false
  use_remote_gateways     = false
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  for_each = {
    for name, network in var.networks :
    name => network if name != "hub"
  }

  name                      = "${each.key}-to-hub"
  resource_group_name       = azurerm_resource_group.networking.name
  virtual_network_name      = azurerm_virtual_network.networks[each.key].name
  remote_virtual_network_id = azurerm_virtual_network.networks["hub"].id

  allow_forwarded_traffic = true
  allow_gateway_transit   = false
  use_remote_gateways     = false
}