
vpc_cidr = "10.0.0.0/16"
availability_zones = [
  "ap-south-1a",
  "ap-south-1b"
]
public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]
private_subnet_cidrs = [
  "10.0.101.0/24",
  "10.0.102.0/24"
]


alarm_name          = "high-cpu"
comparison_operator = "GreaterThanThreshold"
threshold           = 70
evaluation_periods  = 2
metric_name         = "CPUUtilization"
namespace           = "AWS/EC2"
period              = 60
statistic           = "Average"
alarm_description   = "High CPU utilization alarm"

key_name = "vishal-dev-key"

backup_vault_name = "backup-vault"
backup_plan_name = "daily-backup"
rule_name        = "daily"
schedule         = "cron(0 1 * * ? *)"
delete_after     = 7


region = "ap-south-1"
aws_profile = "dev"
aws_credentials_file = "/home/vishal/.aws/credentials"

project     = "Terraform-p"
env         = "dev"
alert_email = "vishal@example.com"
