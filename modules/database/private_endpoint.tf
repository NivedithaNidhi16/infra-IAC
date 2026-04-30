resource "azurerm_private_endpoint" "sql" {
  name                = "${var.project_name}-pe-sql"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_pe_id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-sql"
    private_connection_resource_id = azurerm_mssql_server.main.id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "pdns-group-sql"
    private_dns_zone_ids = [var.pdns_zone_sql_id]
  }
}