variable "alb_name" {
  description = "Name of the ALB"
  type        = string
  default     = "app-alb"
}

variable "alb_type" {
  description = "Type of load balancer"
  type        = string
  default     = "application"
}

variable "subnets" {
  description = "Subnets for the ALB"
  type        = list(string)
}

variable "alb_sg" {
  description = "ALB security group ID"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "target_group_name" {
  description = "Target group name"
  type        = string
  default     = "app-tg"
}

variable "target_group_port" {
  description = "Target group port"
  type        = number
  default     = 80
}

variable "target_group_protocol" {
  description = "Target group protocol"
  type        = string
  default     = "HTTP"
}

variable "target_type" {
  description = "Target type (instance, ip, lambda)"
  type        = string
  default     = "instance"
}
