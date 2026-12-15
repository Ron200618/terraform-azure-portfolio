output "nic_id" {
  value = azurerm_network_interface.lab.id
}
output "public_ip" {
  value = azurerm_public_ip.lab.ip_address
}
