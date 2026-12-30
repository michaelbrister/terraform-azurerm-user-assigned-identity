output "id" {
  description = "Id of the user assigned identity."
  value       = azurerm_user_assigned_identity.this.id
}

output "name" {
  description = "Name of the user assigned identity."
  value       = azurerm_user_assigned_identity.this.name
}

output "principal_id" {
  description = "Principal id of the user assigned identity."
  value       = azurerm_user_assigned_identity.this.principal_id
}
output "client_id" {
  description = "Client id for workload sign-in."
  value       = azurerm_user_assigned_identity.this.client_id
}

output "tenant_id" {
  description = "Tenant id for workload sign-in."
  value       = azurerm_user_assigned_identity.this.tenant_id
}
