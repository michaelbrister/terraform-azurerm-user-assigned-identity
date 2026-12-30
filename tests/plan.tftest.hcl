mock_provider "azurerm" {}

variables {
  workload            = "Orders"
  environment         = "dev"
  location_short      = "eus"
  instance            = "01"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
  tags                = { ManagedBy = "platform" }
}

run "resolved_name" {
  command = plan
  assert {
    condition     = output.name == "id-orders-dev-eus-01"
    error_message = "Failed resolved name check."
  }
}

run "user_assigned_identity_settings" {
  command = plan
  assert {
    condition     = azurerm_user_assigned_identity.this.resource_group_name == var.resource_group_name && azurerm_user_assigned_identity.this.location == var.location
    error_message = "Failed user assigned identity settings check."
  }
}
run "sign_in_outputs" {
  command = plan
  override_resource {
    target          = azurerm_user_assigned_identity.this
    override_during = plan
    values          = { client_id = "11111111-1111-4111-8111-111111111111", tenant_id = "22222222-2222-4222-8222-222222222222" }
  }
  assert {
    condition     = output.client_id == "11111111-1111-4111-8111-111111111111" && output.tenant_id == "22222222-2222-4222-8222-222222222222"
    error_message = "Check identity sign-in outputs."
  }
}
