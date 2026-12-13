output "key_vault_id" {
  description = "Resource ID of the platform Key Vault."
  value       = azurerm_key_vault.platform.id
}

output "key_vault_uri" {
  description = "URI of the platform Key Vault."
  value       = azurerm_key_vault.platform.vault_uri
}

output "private_dns_zone_ids" {
  description = "Resource IDs of the private DNS zones."
  value = {
    for name, zone in azurerm_private_dns_zone.private_dns :
    name => zone.id
  }
}