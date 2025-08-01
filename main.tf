terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  access_key = var.access_key
  secret_key = var.secret_key
  region     = var.region
}

resource "aws_s3_bucket" "primary" {
  bucket = var.primary_bucket_name
  
  tags = {
    Name = var.primary_bucket_name
    Environment = var.environment
  }
}

resource "aws_s3_bucket" "secondary" {
  bucket = var.secondary_bucket_name
  
  tags = {
    Name = var.secondary_bucket_name
    Environment = var.environment
  }
}