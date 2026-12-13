variable "location" {
  description = "Azure region for the networking resources."
  type        = string
  default     = "germanywestcentral"
}

variable "resource_group_name" {
  description = "Resource group containing the landing-zone networking resources."
  type        = string
  default     = "rg-enterprise-landing-zone-networking"
}

variable "networks" {
  description = "Hub-and-spoke virtual network definitions."
  type = map(object({
    name          = string
    address_space = list(string)
  }))

  default = {
    hub = {
      name          = "vnet-enterprise-hub"
      address_space = ["10.50.0.0/16"]
    }

    development = {
      name          = "vnet-enterprise-dev"
      address_space = ["10.60.0.0/16"]
    }

    test = {
      name          = "vnet-enterprise-test"
      address_space = ["10.70.0.0/16"]
    }

    production = {
      name          = "vnet-enterprise-prod"
      address_space = ["10.80.0.0/16"]
    }
  }
}

variable "subnets" {
  description = "Subnet definitions for the hub-and-spoke networks."
  type = map(object({
    name             = string
    network          = string
    address_prefixes = list(string)
  }))

  default = {
    hub_firewall = {
      name             = "AzureFirewallSubnet"
      network          = "hub"
      address_prefixes = ["10.50.1.0/24"]
    }

    hub_bastion = {
      name             = "AzureBastionSubnet"
      network          = "hub"
      address_prefixes = ["10.50.2.0/24"]
    }

    hub_shared_services = {
      name             = "SharedServicesSubnet"
      network          = "hub"
      address_prefixes = ["10.50.10.0/24"]
    }

    dev_application = {
      name             = "ApplicationSubnet"
      network          = "development"
      address_prefixes = ["10.60.10.0/24"]
    }

    dev_data = {
      name             = "DataSubnet"
      network          = "development"
      address_prefixes = ["10.60.20.0/24"]
    }

    test_application = {
      name             = "ApplicationSubnet"
      network          = "test"
      address_prefixes = ["10.70.10.0/24"]
    }

    test_data = {
      name             = "DataSubnet"
      network          = "test"
      address_prefixes = ["10.70.20.0/24"]
    }

    prod_application = {
      name             = "ApplicationSubnet"
      network          = "production"
      address_prefixes = ["10.80.10.0/24"]
    }

    prod_data = {
      name             = "DataSubnet"
      network          = "production"
      address_prefixes = ["10.80.20.0/24"]
    }
  }
}