variable "project" {
  description = "Project name used in SSM parameter paths"
  type        = string
  default     = "Ecom-VPC"
}

variable "environment" {
  description = "Deployment environment used in SSM parameter paths"
  type        = string
  default     = "dev"
}

variable "bastion_instance_type" {
  description = "EC2 instance type for the bastion host"
  type        = string
  default     = "t3.micro"
}
