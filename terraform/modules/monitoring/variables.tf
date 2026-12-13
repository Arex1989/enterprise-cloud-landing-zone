variable "location" {
  description = "Azure region for monitoring resources."
  type        = string
  default     = "germanywestcentral"
}

variable "resource_group_name" {
  description = "Resource group containing monitoring resources."
  type        = string
  default     = "rg-enterprise-landing-zone-monitoring"
}

variable "log_analytics_workspace_name" {
  description = "Globally unique Log Analytics workspace name."
  type        = string
  default     = "law-enterprise-lz-demo"
}

variable "retention_in_days" {
  description = "Log Analytics retention period."
  type        = number
  default     = 30

  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "retention_in_days must be between 30 and 730 days."
  }
}