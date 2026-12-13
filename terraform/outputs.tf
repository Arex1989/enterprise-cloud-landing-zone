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

output "virtual_network_ids" {
  description = "Resource IDs of the hub and spoke virtual networks."
  value       = module.networking.virtual_network_ids
}

output "virtual_network_names" {
  description = "Names of the hub and spoke virtual networks."
  value       = module.networking.virtual_network_names
}

output "subnet_ids" {
  description = "Resource IDs of the landing-zone subnets."
  value       = module.networking.subnet_ids
}

output "key_vault_id" {
  description = "Resource ID of the platform Key Vault."
  value       = module.security.key_vault_id
}

output "key_vault_uri" {
  description = "URI of the platform Key Vault."
  value       = module.security.key_vault_uri
}

output "private_dns_zone_ids" {
  description = "Resource IDs of the private DNS zones."
  value       = module.security.private_dns_zone_ids
}

output "monitoring_resource_group_id" {
  description = "Resource ID of the monitoring resource group."
  value       = module.monitoring.resource_group_id
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = module.monitoring.log_analytics_workspace_id
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace."
  value       = module.monitoring.log_analytics_workspace_name
}

output "log_analytics_workspace_workspace_id" {
  description = "Workspace ID used by Log Analytics integrations."
  value       = module.monitoring.log_analytics_workspace_workspace_id
}