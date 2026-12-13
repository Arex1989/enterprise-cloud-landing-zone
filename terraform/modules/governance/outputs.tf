output "required_tag_policy_ids" {
  description = "IDs of the custom required-tag policy definitions."
  value = {
    for tag, policy in azurerm_policy_definition.required_tags :
    tag => policy.id
  }
}

output "allowed_locations_policy_id" {
  description = "ID of the approved Azure locations policy definition."
  value       = azurerm_policy_definition.allowed_locations.id
}