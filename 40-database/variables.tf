variable "project" {
  type        = string
  default     = "Ecom-VPC"
}

variable "environment" {
  type        = string
  default     = "dev"
}

variable "mongodb_instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "route53_zone_id" {
      default = "Z05496083TGA6W64AEKNJ"  # Replace with your actual Route 53 hosted zone ID
}

variable "zone_name" {
      default = "marpukosam.xyz"  # Replace with your actual domain name
}
