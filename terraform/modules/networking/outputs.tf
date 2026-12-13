output "virtual_network_ids" {
  description = "Resource IDs of the hub and spoke virtual networks."
  value = {
    for name, network in azurerm_virtual_network.networks :
    name => network.id
  }
}

output "virtual_network_names" {
  description = "Names of the hub and spoke virtual networks."
  value = {
    for name, network in azurerm_virtual_network.networks :
    name => network.name
  }
}

output "subnet_ids" {
  description = "Resource IDs of the landing-zone subnets."
  value = {
    for name, subnet in azurerm_subnet.subnets :
    name => subnet.id
  }
}