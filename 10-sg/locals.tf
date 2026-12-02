locals {
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  bastion_subnet_id = element(split(",", data.aws_ssm_parameter.public_subnet_ids.value), 0)
}