terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote state in S3 (recommended for Jenkins)
  backend "s3" {
    bucket = "yourterraformstate"   # ← change this
    key    = "eks/terraform.tfstate"
    region = "us-east-1"
  }
}
