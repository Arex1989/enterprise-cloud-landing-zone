output "group_ids" {
  description = "Object IDs of the landing-zone Entra ID groups."
  value = {
    for name, group in azuread_group.platform_roles :
    name => group.object_id
  }
}

output "group_display_names" {
  description = "Display names of the landing-zone Entra ID groups."
  value = {
    for name, group in azuread_group.platform_roles :
    name => group.display_name
  }
}