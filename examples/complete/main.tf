provider "azurerm" {
  features {}
}

module "user_assigned_identity" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  location_short      = "eus"
  instance            = "01"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
  tags                = { ManagedBy = "platform" }
}
