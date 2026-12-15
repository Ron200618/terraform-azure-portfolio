resource "azurerm_resource_group" "lab" {
  name     = "${local.prefix}-rg"
  location = "Sweden Central"
}
module "network" {
  source                  = "./modules/network"
  location                = azurerm_resource_group.lab.location
  resource_group_name     = azurerm_resource_group.lab.name
  prefix                  = local.prefix
  vnet_address_space      = ["10.0.0.0/16"]
  subnet_address_prefixes = ["10.0.1.0/24"]
  ssh_source_ip           = var.ssh_source_ip
}

