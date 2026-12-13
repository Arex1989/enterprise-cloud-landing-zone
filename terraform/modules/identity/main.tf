# Creates the core Microsoft Entra ID security groups
# for the enterprise landing-zone operating model.

resource "azuread_group" "platform_roles" {
  for_each = var.groups

  display_name            = "${var.group_prefix}-${each.key}"
  description             = each.value
  security_enabled        = true
  mail_enabled            = false
  prevent_duplicate_names = true
}

resource "azurerm_role_assignment" "landing_zone_roles" {
  for_each = {
    platform = {
      group = "PLATFORM_ADMINISTRATORS"
      role  = "Contributor"
    }

    network = {
      group = "NETWORK_ADMINISTRATORS"
      role  = "Network Contributor"
    }

    security = {
      group = "SECURITY_ADMINISTRATORS"
      role  = "Security Administrator"
    }

    application = {
      group = "APPLICATION_DEVELOPERS"
      role  = "Contributor"
    }

    audit = {
      group = "READONLY_AUDITORS"
      role  = "Reader"
    }
  }

  scope                = var.subscription_scope
  role_definition_name = each.value.role
  principal_id         = azuread_group.platform_roles[each.value.group].object_id
  principal_type       = "Group"
}