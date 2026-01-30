variable "backup_vault_name" {
  description = "Backup vault name"
  type        = string
}

variable "backup_plan_name" {
  type = string
}

variable "rule_name" {
  type = string
}

variable "schedule" {
  type = string
}

variable "delete_after" {
  type = number
}
