terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      version = "~> 6.0"
      source  = "hashicorp/aws"
    }
  }

  #   backend "s3" {}
}

provider "aws" {
  alias  = "acm"
  region = "us-east-1"
}

provider "aws" {
  region = var.region
  default_tags {
    tags = module.tags.tags
  }
}
