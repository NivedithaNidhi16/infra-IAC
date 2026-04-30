terraform {
  backend "azurerm" {
    resource_group_name  = "niveditha-rg"
    storage_account_name = "tfstateloans8916"
    container_name       = "tfstate"
    key                  = "loans-infra/terraform.tfstate"
  }
}