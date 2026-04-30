output "appgateway_id" {
  description = "Application Gateway ID"
  value       = azurerm_application_gateway.main.id
}

output "appgateway_name" {
  description = "Application Gateway name"
  value       = azurerm_application_gateway.main.name
}

output "public_ip_address" {
  description = "Public IP address of the Application Gateway"
  value       = azurerm_public_ip.agw.ip_address
}

output "backend_pool_api_name" {
  description = "Backend pool name for API App Service"
  value       = "backend-pool-api"
}

output "backend_pool_web_name" {
  description = "Backend pool name for Frontend App Service"
  value       = "backend-pool-web"
}