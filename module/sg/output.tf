output "alb_sg" {
  description = "ALB security group ID"
  value       = aws_security_group.alb.id
}

output "ec2_sg" {
  description = "EC2 security group ID"
  value       = aws_security_group.ec2.id
}
