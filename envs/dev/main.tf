module "vpc" {
  source   = "../module/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = "${var.project}-${var.env}"
}

module "subnet" {
  source           = "../module/subnet"
  vpc_id           = module.vpc.vpc_id
  public_cidr_azs  = var.public_subnet_cidrs
  private_cidr_azs = var.private_subnet_cidrs
  azs              = var.availability_zones
  igw_id           = module.vpc.internet_gateway_id
}

module "sg" {
  source = "../module/sg"
  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source   = "../module/alb"
  subnets  = module.subnet.public_subnet
  alb_sg   = module.sg.alb_sg
  vpc_id   = module.vpc.vpc_id
}

module "asg" {
  source            = "../module/asg"
  private_subnets   = module.subnet.private_subnets
  ec2_sg            = module.sg.ec2_sg
  target_group_arn  = module.alb.target_group_arn
}

module "monitoring" {
  source = "../module/monitoring"

  alarm_name          = var.alarm_name
  comparison_operator = var.comparison_operator
  threshold           = var.threshold
  evaluation_periods  = var.evaluation_periods
  metric_name         = var.metric_name
  namespace           = var.namespace
  period              = var.period
  statistic           = var.statistic
  alarm_description   = var.alarm_description
  
  project     = var.project
  env         = var.env
  alert_email = var.alert_email
  dimensions  = var.dimensions
}

module "backup" {
  source = "../module/backup"

  backup_vault_name = var.backup_vault_name
  backup_plan_name  = var.backup_plan_name
  rule_name         = var.rule_name
  schedule          = var.schedule
  delete_after      = var.delete_after
}

module "s3" {
  source  = "../module/s3"
  project = var.project
  env     = var.env
}

module "endpoints" {
  source          = "../module/endpoint"
  vpc_id          = module.vpc.vpc_id
  region          = var.region
  route_table_ids = module.subnet.private_route_tables
}
