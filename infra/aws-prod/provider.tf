terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Real AWS target configuration: no localhost/emulator endpoint overrides;
# authentication comes from IAM roles / AWS CLI profile / environment credentials.
provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "Target AWS region for production deployment"
}
