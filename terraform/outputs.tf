output "landing_zone_group_ids" {
  description = "Object IDs of the landing-zone Entra ID groups."
  value       = module.identity.group_ids
  sensitive   = true
}

output "landing_zone_group_names" {
  description = "Display names of the landing-zone Entra ID groups."
  value       = module.identity.group_display_names
}

output "required_tag_policy_ids" {
  description = "IDs of the required-tag policy definitions."
  value       = module.governance.required_tag_policy_ids
}

output "allowed_locations_policy_id" {
  description = "ID of the allowed-locations policy definition."
  value       = module.governance.allowed_locations_policy_id
}