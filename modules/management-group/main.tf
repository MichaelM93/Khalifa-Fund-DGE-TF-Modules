resource "azurerm_resource_group" "landingzone_rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_policy_assignment" "landingzone_policy" {
  name                 = var.policy_assignment_name
  scope                = azurerm_resource_group.landingzone_rg.id
  policy_definition_id = var.policy_definition_id
  description          = var.policy_description
  display_name         = var.policy_display_name
  enforcement_mode     = var.enforcement_mode
  depends_on           = [azurerm_resource_group.landingzone_rg]
}
