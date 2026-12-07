output "landing_zone_group_ids" {
  description = "Object IDs of the landing-zone Entra ID groups."
  value       = module.identity.group_ids
  sensitive   = true
}

output "landing_zone_group_names" {
  description = "Display names of the landing-zone Entra ID groups."
  value       = module.identity.group_display_names
}