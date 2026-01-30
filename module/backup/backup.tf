resource "aws_backup_plan" "this" {
  name = var.backup_plan_name

  rule {
    rule_name         = var.rule_name
    target_vault_name = aws_backup_vault.this.name
    schedule          = var.schedule

    lifecycle {
      delete_after = var.delete_after
    }
  }
}
