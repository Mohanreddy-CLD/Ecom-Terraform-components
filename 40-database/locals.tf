locals {
  ami_id            = data.aws_ami.mongodb.id
  mongodb_sg_id     = data.aws_ssm_parameter.mongodb_sg_id.value
  database_subnet_id = element(split(",", data.aws_ssm_parameter.database_subnet_ids.value), 0)

  common_tags = {
    Project     = var.project
    Environment = var.environment
    terraform   = "true"
  }
}

