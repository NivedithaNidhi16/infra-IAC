variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "project_name" {
  description = "Project prefix for resource names"
  type        = string
}

variable "tenant_id" {
  description = "Azure AD tenant ID"
  type        = string
}

variable "subnet_pe_id" {
  description = "Private endpoint subnet ID from networking module"
  type        = string
}


variable "frontend_app_identity" {
  description = "Frontend app managed identity principal ID"
  type        = string
}

variable "api_app_identity" {
  description = "API app managed identity principal ID"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}