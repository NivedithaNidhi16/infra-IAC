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

variable "subnet_app_id" {
  description = "App Service subnet ID from networking module"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}