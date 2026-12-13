terraform {
  backend "azurerm" {
    resource_group_name  = "rg-enterprise-landing-zone-tfstate"
    storage_account_name = "stenterpriselztfstate"
    container_name       = "tfstate"
    key                  = "enterprise-cloud-landing-zone.tfstate"
    use_azuread_auth     = true
  }
}