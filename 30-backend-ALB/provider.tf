terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.68"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }

  backend "s3" {
    # CHANGE THIS to a globally unique bucket you have created in your AWS account
    bucket       = "ecom-terraform-state-unique-dev-1"
    key          = "Ecom-sg-dev-backend-ALB"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "us-east-1"
}