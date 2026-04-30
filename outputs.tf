output "resource_group_name" {
  value = var.resource_group_name
}

output "location" {
  value = var.location
}

output "project_name" {
  value = var.project_name
}

output "vnet_name" {
  value = module.networking.vnet_name
}

output "frontend_app_url" {
  value = module.appservice.frontend_app_url
}

output "api_app_url" {
  value = module.appservice.api_app_url
}

output "keyvault_name" {
  value = module.keyvault.keyvault_name
}

output "keyvault_uri" {
  value = module.keyvault.keyvault_uri
}