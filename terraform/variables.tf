variable "subscription_id" {
  description = "Azure subscription ID used for the landing-zone deployment."
  type        = string
  sensitive   = true

  validation {
    condition     = length(trimspace(var.subscription_id)) > 0
    error_message = "The subscription_id variable must not be empty."
  }
}

variable "tenant_id" {
  description = "Microsoft Entra ID tenant ID."
  type        = string
  sensitive   = true

  validation {
    condition     = length(trimspace(var.tenant_id)) > 0
    error_message = "The tenant_id variable must not be empty."
  }
}

variable "group_prefix" {
  description = "Prefix used for landing-zone Entra ID groups."
  type        = string
  default     = "LZ"
}