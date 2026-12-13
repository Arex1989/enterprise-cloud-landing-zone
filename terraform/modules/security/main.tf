data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "security" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_key_vault" "platform" {
  name                          = var.key_vault_name
  location                      = var.location
  resource_group_name           = azurerm_resource_group.security.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = "standard"
  purge_protection_enabled      = false
  soft_delete_retention_days    = 7
  public_network_access_enabled = false

  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
  }
}

resource "azurerm_private_dns_zone" "private_dns" {
  for_each = toset(var.private_dns_zones)

  name                = each.value
  resource_group_name = azurerm_resource_group.security.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "private_dns_links" {
  for_each = {
    for item in flatten([
      for zone_name in var.private_dns_zones : [
        for network_name in keys(var.virtual_network_ids) : {
          key          = "${zone_name}-${network_name}"
          zone_name    = zone_name
          network_name = network_name
        }
      ]
    ]) : item.key => item
  }

  name                  = "${each.value.network_name}-link"
  resource_group_name   = azurerm_resource_group.security.name
  private_dns_zone_name = azurerm_private_dns_zone.private_dns[each.value.zone_name].name
  virtual_network_id    = var.virtual_network_ids[each.value.network_name]
  registration_enabled  = false
}