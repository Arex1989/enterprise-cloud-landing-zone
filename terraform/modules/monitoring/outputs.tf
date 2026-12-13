output "resource_group_id" {
  description = "Resource ID of the monitoring resource group."
  value       = azurerm_resource_group.monitoring.id
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.platform.id
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.platform.name
}

output "log_analytics_workspace_workspace_id" {
  description = "Workspace ID used by Log Analytics integrations."
  value       = azurerm_log_analytics_workspace.platform.workspace_id
}