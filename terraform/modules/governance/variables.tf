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