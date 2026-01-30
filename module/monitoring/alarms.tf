resource "aws_cloudwatch_metric_alarm" "cpu" {
  alarm_name          = var.alarm_name
  comparison_operator = var.comparison_operator
  threshold           = var.threshold
  evaluation_periods  = var.evaluation_periods

  metric_name = var.metric_name
  namespace   = var.namespace
  period      = var.period
  statistic   = var.statistic

  dimensions = var.dimensions

  alarm_description = var.alarm_description
}

