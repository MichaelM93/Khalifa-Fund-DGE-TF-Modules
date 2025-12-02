output "resource_group_id" {
  description = "ID of the landing zone resource group"
  value       = azurerm_resource_group.landingzone_rg.id
}

output "policy_assignment_id" {
  description = "ID of the policy assignment"
  value       = azurerm_policy_assignment.landingzone_policy.id
}