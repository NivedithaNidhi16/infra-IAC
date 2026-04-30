variable "resource_group_name" {
  description = "Existing sandbox resource group name"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "centralindia"
}

variable "project_name" {
  description = "Short prefix used in all resource names"
  type        = string
  default     = "loans"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "sandbox"
}

