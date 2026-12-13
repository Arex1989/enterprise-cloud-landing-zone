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