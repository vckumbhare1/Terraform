resource "aws_security_group" "alb" {
  name        = var.alb_sg_name
  description = "Security group for Application Load Balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow inbound traffic on port ${var.alb_ingress_port}"
    from_port   = var.alb_ingress_port
    to_port     = var.alb_ingress_port
    protocol    = var.alb_ingress_protocol
    cidr_blocks = var.alb_ingress_cidr_blocks
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.alb_sg_name
  }
}
