# locals {
#   ami_id = data.aws_ami.openvpn.id
#   vpn_sg_id = data.aws_ssm_parameter.vpn_sg_id.value
#   public_subnet_ids = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]
  

#   common_tags = {
#     Project     = var.project
#     Environment = var.environment
#     terraform   = "true"
#   }
# }
# locals.tf
locals {
  vpn_sg_id     = data.aws_ssm_parameter.vpn_sg_id.value
  vpn_subnet_id = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]

  common_tags = {
    Project     = var.project
    Environment = var.environment
    terraform   = "true"
  }
}
