variable "alarm_name" {
  description = "CloudWatch alarm name"
  type        = string
}

variable "comparison_operator" {
  description = "Comparison operator"
  type        = string
}

variable "threshold" {
  description = "Alarm threshold"
  type        = number
}

variable "dimensions" {
  description = "CloudWatch alarm dimensions"
  type        = map(string)
}

variable "evaluation_periods" {
  description = "Number of evaluation periods"
  type        = number
}

variable "metric_name" {
  description = "Metric name"
  type        = string
}

variable "namespace" {
  description = "Metric namespace"
  type        = string
}

variable "period" {
  description = "Metric period in seconds"
  type        = number
}

variable "statistic" {
  description = "Metric statistic"
  type        = string
}

variable "alarm_description" {
  description = "Alarm description"
  type        = string
  default     = "CPU utilization alarm"
}
variable "project" {}
variable "env" {}
variable "alert_email" {}
