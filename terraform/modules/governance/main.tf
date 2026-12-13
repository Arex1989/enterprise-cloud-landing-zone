# Custom Azure Policy definitions for the enterprise landing zone.

resource "azurerm_policy_definition" "required_tags" {
  for_each = toset(var.required_tags)

  name         = "require-tag-${lower(replace(each.value, "_", "-"))}"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Require ${each.value} tag"
  description  = "Requires the ${each.value} tag on supported Azure resources."

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field     = "type"
          notEquals = "Microsoft.Resources/subscriptions"
        },
        {
          field  = "tags[${each.value}]"
          exists = "false"
        }
      ]
    }
    then = {
      effect = "deny"
    }
  })

  parameters = jsonencode({})
}

resource "azurerm_policy_definition" "allowed_locations" {
  name         = "allowed-landing-zone-locations"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Allowed landing-zone locations"
  description  = "Restricts resources to approved Azure regions."

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field = "location"
          notIn = "[parameters('allowedLocations')]"
        },
        {
          field     = "location"
          notEquals = "global"
        }
      ]
    }
    then = {
      effect = "deny"
    }
  })

  parameters = jsonencode({
    allowedLocations = {
      type = "Array"
      metadata = {
        displayName = "Allowed locations"
        description = "Approved Azure regions for landing-zone resources."
      }
      defaultValue = var.allowed_locations
    }
  })
}

resource "azurerm_subscription_policy_assignment" "required_tags" {
  for_each = azurerm_policy_definition.required_tags

  name                 = "assign-${lower(each.key)}"
  subscription_id      = var.subscription_id
  policy_definition_id = each.value.id
  display_name         = "Require ${each.key} tag"
  description          = "Requires the ${each.key} tag on supported Azure resources."
}

resource "azurerm_subscription_policy_assignment" "allowed_locations" {
  name                 = "assign-allowed-locations"
  subscription_id      = var.subscription_id
  policy_definition_id = azurerm_policy_definition.allowed_locations.id
  display_name         = "Allowed landing-zone locations"
  description          = "Restricts resources to approved Azure regions."

  parameters = jsonencode({
    allowedLocations = {
      value = var.allowed_locations
    }
  })
}