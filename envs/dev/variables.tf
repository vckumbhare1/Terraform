variable "vpc_cidr" {
  type = string
}

variable "alarm_name" {
  type = string
}

variable "comparison_operator" {
  type = string
}

variable "threshold" {
  type = number
}

variable "evaluation_periods" {
  type = number
}

variable "metric_name" {
  type = string
}

variable "namespace" {
  type = string
}

variable "period" {
  type = number
}

variable "statistic" {
  type = string
}

variable "alarm_description" {
  type = string
}
variable "backup_vault_name" {
    description = "vault"
    type = string
  
}

variable "backup_plan_name" {
  description = "Backup plan name"
  type        = string
}

variable "rule_name" {
  description = "Backup rule name"
  type        = string
}

variable "schedule" {
  description = "Backup schedule (cron expression)"
  type        = string
}

variable "delete_after" {
  description = "Days after which backups are deleted"
  type        = number
}

variable "key_name" {
  description = "EC2 SSH Key Pair"
  type        = string
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "availability_zones" {
  type = list(string)
}

variable "region" {
  description = "AWS region"
}

variable "aws_profile" {
  description = "AWS CLI profile name"
}

variable "aws_credentials_file" {
  description = "Path to AWS credentials file"
}

variable "project" {
  description = "Project name"
  type        = string
}

variable "env" {
  description = "Environment name"
  type        = string
}

variable "alert_email" {
  description = "Email for alerts"
  type        = string
}

variable "dimensions" {
  description = "Alarm dimensions"
  type        = map(string)
  default     = {}
}
