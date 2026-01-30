output "backup_plan_id" {
  description = "Backup plan ID"
  value       = module.backup.backup_plan_id
}

output "backup_plan_arn" {
  description = "Backup plan ARN"
  value       = module.backup.backup_plan_arn
}
