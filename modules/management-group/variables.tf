variable "resource_group_name" {
  description = "Name of the resource group for the landing zone"
  type        = string
}

variable "location" {
  description = "Azure region for the resource group"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "policy_assignment_name" {
  description = "Name of the policy assignment"
  type        = string
}

variable "policy_definition_id" {
  description = "ID of the Azure Policy definition to assign"
  type        = string
}

variable "policy_description" {
  description = "Description of the policy assignment"
  type        = string
  default     = ""
}

variable "policy_display_name" {
  description = "Display name of the policy assignment"
  type        = string
}

variable "enforcement_mode" {
  description = "Enforcement mode of the policy assignment (Default: 'Default')"
  type        = string
  default     = "Default"
}
