variable "project" {
  default = "Ecom-VPC"
}

variable "environment" {
  default = "dev"
}

variable "frontend_sg_name" {
  default = "frontend"
}

variable "frontend_sg_description" {
  default = "Security group for frontend servers"
}

variable "bastion_sg_name" {
  default = "bastion"
}

variable "bastion_sg_description" {
  default = "Security group for bastion hosts"
}

variable "backend_alb_sg_name" {
  default = "backend-alb"
}

variable "backend_alb_sg_description" {
  default = "Security group for backend ALB"
}

variable "mongodb_sg_name" {
  default = "mongodb"
}

variable "mongodb_sg_description" {
  default = "Security group for MongoDB"
}

variable "mongodb_ports" {
  default = [22, 27017]
}

variable "redis_ports" {
  default = [22, 6379]
}

variable "mysql_ports" {
  default = [22, 3306]
}

variable "rabbitmq_ports" {
  default = [22, 5672]
} 