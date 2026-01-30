variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "alb_sg_name" {
  description = "ALB security group name"
  type        = string
  default     = "alb-sg"
}

variable "alb_ingress_port" {
  description = "ALB ingress port"
  type        = number
  default     = 80
}

variable "alb_ingress_protocol" {
  description = "ALB ingress protocol"
  type        = string
  default     = "tcp"
}

variable "alb_ingress_cidr_blocks" {
  description = "CIDR blocks allowed to access ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ec2_sg_name" {
  description = "EC2 security group name"
  type        = string
  default     = "ec2-sg"
}

variable "ec2_ingress_port" {
  description = "EC2 ingress port"
  type        = number
  default     = 80
}

variable "ec2_ingress_protocol" {
  description = "EC2 ingress protocol"
  type        = string
  default     = "tcp"
}
