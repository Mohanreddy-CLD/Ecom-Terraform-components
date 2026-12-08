module "frontend_security_groups" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = var.frontend_sg_name
  sg_description = var.frontend_sg_description
  vpc_id         = local.vpc_id
}

module "bastion_security_groups" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = var.bastion_sg_name
  sg_description = var.bastion_sg_description
  vpc_id         = local.vpc_id
}

resource "aws_security_group_rule" "bastion_laptop_access" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = [data.aws_subnet.bastion.cidr_block]
  security_group_id = module.bastion_security_groups.sg_id
}

module "backend_alb" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = var.backend_alb_sg_name
  sg_description = var.backend_alb_sg_description
  vpc_id         = local.vpc_id
}

module "vpn" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "vpn"
  sg_description = "for vpn access"
  vpc_id         = local.vpc_id
}

module "mongodb" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "mongodb"
  sg_description = "for mongodb access"
  vpc_id         = local.vpc_id
}

module "redis" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "redis"
  sg_description = "for redis access"
  vpc_id         = local.vpc_id
}

module "mysql" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "mysql"
  sg_description = "for mysql access"
  vpc_id         = local.vpc_id
}

module "rabbitmq" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "rabbitmq"
  sg_description = "for rabbitmq access"
  vpc_id         = local.vpc_id
}

module "catalogue" {
  source         = "../../Modules/Terraform-Dday-Project/Ecom-security-groups"
  project        = var.project
  environment    = var.environment
  sg_name        = "catalogue"
  sg_description = "for catalogue access"
  vpc_id         = local.vpc_id
}

resource "aws_security_group_rule" "backend_alb_bastion_access" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.bastion_security_groups.sg_id
  security_group_id = module.backend_alb.sg_id
}

#ports 1194, 943
resource "aws_security_group_rule" "vpn_ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_https" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_943" {
  type              = "ingress"
  from_port         = 1194
  to_port           = 1194
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "backend_alb_vpn_access" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.backend_alb.sg_id
}



resource "aws_security_group_rule" "redis_access" {
  count             = length(var.redis_ports)
  type              = "ingress"
  from_port         = var.redis_ports[count.index]
  to_port           = var.redis_ports[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "mysql_access" {
  count             = length(var.mysql_ports)
  type              = "ingress"
  from_port         = var.mysql_ports[count.index]
  to_port           = var.mysql_ports[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.mysql.sg_id
}

resource "aws_security_group_rule" "rabbitmq_access" {
  count             = length(var.rabbitmq_ports)
  type              = "ingress"
  from_port         = var.rabbitmq_ports[count.index]
  to_port           = var.rabbitmq_ports[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.rabbitmq.sg_id
}

resource "aws_security_group_rule" "catalogue_backend_alb" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.catalogue.sg_id
}

resource "aws_security_group_rule" "catalogue_alb_vpn_ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.catalogue.sg_id
}

resource "aws_security_group_rule" "catalogue_alb_vpn_http" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.catalogue.sg_id
}

resource "aws_security_group_rule" "catalogue_bastion" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.catalogue.sg_id
}

resource "aws_security_group_rule" "mongodb_catalogue" {
  type              = "ingress"
  from_port         = 27017
  to_port           = 27017
  protocol          = "tcp"
  source_security_group_id = module.catalogue.sg_id
  security_group_id = module.mongodb.sg_id
}