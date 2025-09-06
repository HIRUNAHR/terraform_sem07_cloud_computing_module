provider "azurerm" {
  features {}
  subscription_id = "xxxxx"
  client_id       = "xxxxx"
  client_secret   = "xxxxx"
  tenant_id       = "xxxxx"
}

module "network" {
  source              = "../terraform-modules/network"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "virtual_machine" {
  source              = "../terraform-modules/virtual_machine"
  resource_group_name = var.resource_group_name
  location            = var.location
  subnet_id           = module.network.subnet_id
  public_ip_id        = module.network.public_ip_id
  admin_username      = var.admin_username
  admin_password      = var.admin_password
}
