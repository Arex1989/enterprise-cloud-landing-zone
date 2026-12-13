module "identity" {
  source = "./modules/identity"

  group_prefix       = var.group_prefix
  subscription_scope = "/subscriptions/${var.subscription_id}"
}

module "governance" {
  source = "./modules/governance"

  subscription_scope = "/subscriptions/${var.subscription_id}"
}

module "networking" {
  source = "./modules/networking"
}

module "security" {
  source = "./modules/security"

  virtual_network_ids = module.networking.virtual_network_ids
}

module "monitoring" {
  source = "./modules/monitoring"
}