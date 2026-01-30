output "cpu_alarm_name" {
  description = "CPU alarm name"
  value       = aws_cloudwatch_metric_alarm.cpu.alarm_name
}

output "cpu_alarm_arn" {
  description = "CPU alarm ARN"
  value       = aws_cloudwatch_metric_alarm.cpu.arn
}
