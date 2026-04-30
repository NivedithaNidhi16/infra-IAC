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

variable "subnet_pe_id" {
  description = "Private endpoint subnet ID from networking module"
  type        = string
}

variable "pdns_zone_sql_id" {
  description = "SQL private DNS zone ID from networking module"
  type        = string
}

variable "sql_admin_username" {
  description = "SQL Server administrator username"
  type        = string
}

variable "sql_admin_password" {
  description = "SQL Server administrator password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}