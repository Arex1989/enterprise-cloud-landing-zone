module "identity" {
  source = "./modules/identity"

  group_prefix = var.group_prefix
}

module "governance" {
  source = "./modules/governance"
}

module "networking" {
  source = "./modules/networking"
}

module "security" {
  source = "./modules/security"

  virtual_network_ids = module.networking.virtual_network_ids
}