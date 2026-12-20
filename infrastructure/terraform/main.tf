terraform {
  required_version = ">= 1.17.0"

  backend "s3" {
    bucket       = "aws-enterprise-web-platform-tfstate-766577085970"
    key          = "enterprise-web-platform/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
} 