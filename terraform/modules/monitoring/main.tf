resource "azurerm_resource_group" "monitoring" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment        = "platform"
    Application        = "landing-zone-monitoring"
    BusinessUnit       = "infrastructure"
    Owner              = "platform-team"
    CostCenter         = "cloud-platform"
    DataClassification = "internal"
    ManagedBy          = "terraform"
  }
}

resource "azurerm_log_analytics_workspace" "platform" {
  name                = var.log_analytics_workspace_name
  location            = azurerm_resource_group.monitoring.location
  resource_group_name = azurerm_resource_group.monitoring.name
  sku                 = "PerGB2018"
  retention_in_days   = var.retention_in_days

  tags = {
    Environment        = "platform"
    Application        = "landing-zone-monitoring"
    BusinessUnit       = "infrastructure"
    Owner              = "platform-team"
    CostCenter         = "cloud-platform"
    DataClassification = "internal"
    ManagedBy          = "terraform"
  }
}