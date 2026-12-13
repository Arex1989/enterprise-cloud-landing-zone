variable "location" {
  description = "Azure region for security resources."
  type        = string
  default     = "germanywestcentral"
}

variable "resource_group_name" {
  description = "Resource group containing security resources."
  type        = string
  default     = "rg-enterprise-landing-zone-security"
}

variable "key_vault_name" {
  description = "Globally unique Azure Key Vault name."
  type        = string
  default     = "kv-enterprise-lz-demo"
}

variable "private_dns_zones" {
  description = "Private DNS zones used for private Azure service connectivity."
  type        = list(string)

  default = [
    "privatelink.blob.core.windows.net",
    "privatelink.vaultcore.azure.net"
  ]
}

variable "virtual_network_ids" {
  description = "Map of hub-and-spoke virtual network names to resource IDs."
  type        = map(string)
}