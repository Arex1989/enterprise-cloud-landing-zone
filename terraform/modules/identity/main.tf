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