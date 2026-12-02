module "vpc" {
  source               = "../../Modules/Terraform-Dday-Project/Ecom-VPC-module"
  project              = var.project
  environment          = var.environment
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  database_subnet_cidr = var.database_subnet_cidr
  is_peering_required  = true

}
