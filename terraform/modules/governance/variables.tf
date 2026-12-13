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

variable "subscription_id" {
  description = "Azure subscription ID where governance policies are assigned."
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[0-9a-fA-F-]+$", var.subscription_id))
    error_message = "subscription_id must contain a valid Azure subscription ID."
  }
}