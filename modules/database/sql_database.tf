resource "azurerm_mssql_database" "main" {
  name         = "${var.project_name}-sqldb"
  server_id    = azurerm_mssql_server.main.id
  sku_name     = "Basic"
  max_size_gb  = 2
  tags         = var.tags
}