variable "required_tags" {
  description = "Tags that must be present on supported Azure resources."
  type        = list(string)

  default = [
    "Environment",
    "Application",
    "BusinessUnit",
    "Owner",
    "CostCenter",
    "DataClassification",
    "ManagedBy"
  ]
}

variable "allowed_locations" {
  description = "Azure regions approved for landing-zone resources."
  type        = list(string)

  default = [
    "germanywestcentral",
    "westeurope",
    "northeurope"
  ]
}

variable "subscription_scope" {
  description = "Full Azure subscription resource scope for policy assignments."
  type        = string

  validation {
    condition     = can(regex("^/subscriptions/[0-9a-fA-F-]+$", var.subscription_scope))
    error_message = "subscription_scope must use the format /subscriptions/<subscription-id>."
  }
}