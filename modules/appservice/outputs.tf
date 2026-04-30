output "frontend_app_name" {
  description = "Frontend App Service name"
  value       = azurerm_linux_web_app.frontend.name
}

output "frontend_app_url" {
  description = "Frontend App Service default URL"
  value       = azurerm_linux_web_app.frontend.default_hostname
}

output "frontend_app_identity" {
  description = "Frontend App Service managed identity principal ID"
  value       = azurerm_linux_web_app.frontend.identity[0].principal_id
}

output "api_app_name" {
  description = "API App Service name"
  value       = azurerm_linux_web_app.api.name
}

output "api_app_url" {
  description = "API App Service default URL"
  value       = azurerm_linux_web_app.api.default_hostname
}

output "api_app_identity" {
  description = "API App Service managed identity principal ID"
  value       = azurerm_linux_web_app.api.identity[0].principal_id
}

output "service_plan_id" {
  description = "App Service Plan ID"
  value       = azurerm_service_plan.main.id
}