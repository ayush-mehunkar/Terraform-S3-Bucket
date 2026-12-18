
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.5.0"
}
provider "aws" {
  region  = "ap-south-1"
  profile = "personal-terraform"
} 

resource "aws_s3_bucket" "project_bucket" {
  bucket = "ayush-terraform-s3-demo-2026-unique"

  tags = {
    Name        = "Terraform S3 Demo"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}


resource "aws_s3_bucket_versioning" "project_versioning" {
  bucket = aws_s3_bucket.project_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "project_public_access" {
  bucket = aws_s3_bucket.project_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

