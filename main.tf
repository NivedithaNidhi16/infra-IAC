data "azurerm_client_config" "current" {}

data "azurerm_key_vault" "main" {
  name                = "${var.project_name}-kv"
  resource_group_name = var.resource_group_name
}

data "azurerm_key_vault_secret" "sql_password" {
  name         = "sql-admin-password"
  key_vault_id = data.azurerm_key_vault.main.id
}

locals {
  tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}

module "networking" {
  source = "./modules/networking"

  resource_group_name = var.resource_group_name
  location            = var.location
  project_name        = var.project_name
  tags                = local.tags
}

module "appservice" {
  source = "./modules/appservice"

  resource_group_name = var.resource_group_name
  location            = var.location
  project_name        = var.project_name
  subnet_app_id       = module.networking.subnet_app_id
  tags                = local.tags
}

module "keyvault" {
  source = "./modules/keyvault"

  resource_group_name   = var.resource_group_name
  location              = var.location
  project_name          = var.project_name
  tenant_id             = data.azurerm_client_config.current.tenant_id
  subnet_pe_id          = module.networking.subnet_pe_id
  frontend_app_identity = module.appservice.frontend_app_identity
  api_app_identity      = module.appservice.api_app_identity
  tags                  = local.tags
}