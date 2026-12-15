moved {
  from = azurerm_virtual_network.lab
  to   = module.network.azurerm_virtual_network.lab
}

moved {
  from = azurerm_subnet.lab
  to   = module.network.azurerm_subnet.lab
}

moved {
  from = azurerm_public_ip.lab
  to   = module.network.azurerm_public_ip.lab
}

moved {
  from = azurerm_network_interface.lab
  to   = module.network.azurerm_network_interface.lab
}

moved {
  from = azurerm_subnet_network_security_group_association.lab
  to   = module.network.azurerm_subnet_network_security_group_association.lab
}

moved {
  from = azurerm_network_security_group.lab
  to   = module.network.azurerm_network_security_group.lab
}
