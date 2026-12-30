provider "azurerm" {
  features {}
}

module "user_assigned_identity" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
}
