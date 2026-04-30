resource "azurerm_linux_web_app" "frontend" {
  name                      = "${var.project_name}-frontend-app"
  location                  = var.location
  resource_group_name       = var.resource_group_name
  service_plan_id           = azurerm_service_plan.main.id
  virtual_network_subnet_id = var.subnet_app_id
  https_only                = false
  tags                      = var.tags

  site_config {
    always_on = false

    application_stack {
      node_version = "18-lts"
    }
  }

  app_settings = {
    "WEBSITE_NODE_DEFAULT_VERSION" = "18-lts"
    "ENVIRONMENT"                  = "sandbox"
  }

  identity {
    type = "SystemAssigned"
  }
}