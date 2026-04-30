output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "vnet_name" {
  value = azurerm_virtual_network.main.name
}

output "subnet_agw_id" {
  value = azurerm_subnet.agw.id
}

output "subnet_app_id" {
  value = azurerm_subnet.app.id
}

output "subnet_pe_id" {
  value = azurerm_subnet.pe.id
}

output "subnet_mgmt_id" {
  value = azurerm_subnet.mgmt.id
}

output "pdns_zone_kv_id" {
  value = azurerm_private_dns_zone.keyvault.id
}

output "pdns_zone_kv_name" {
  value = azurerm_private_dns_zone.keyvault.name
}