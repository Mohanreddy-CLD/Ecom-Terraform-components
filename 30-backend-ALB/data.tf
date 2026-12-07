data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.environment}/vpc_id"
}

data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project}/${var.environment}/private_subnet_ids"
}

data "aws_ssm_parameter" "backend_alb_sg_id" {
  name = "/${var.project}/${var.environment}/backend_alb_sg_id"
}

# data "aws_ssm_parameter" "route53_zone_id" {
#   name = "/${var.project}/${var.environment}/route53_zone_id"
# }
# data "aws_subnet" "bastion" {
#   id = local.bastion_subnet_id
# }


