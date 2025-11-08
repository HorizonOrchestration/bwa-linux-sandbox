terraform {
  required_version = ">= 1.12"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }

  backend "s3" {
    bucket       = "STATE_BUCKET_NAME" # Replace with S3 bucket name
    key          = "bwa-linux-sandbox/terraform.tfstate"
    region       = "eu-west-2"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  default_tags {
    tags = {
      project     = "bwa-linux-sandbox"
      environment = local.environment
    }
  }
}

locals {
  environment = terraform.workspace
}
