terraform {
    backend "s3" {
    bucket         = "my-terraform-state-bucket-dolly"   # 👈 use your bucket name
    key            = "global/s3/terraform.tfstate"       # 👈 state file path inside bucket
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"             # 👈 DynamoDB table name
    encrypt        = true
  }
  
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.15.0"
    }
      random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  # Configuration options
  region= "us-east-1"
}

# Create S3 bucket
resource "aws_s3_bucket" "tf-state" {
  bucket = "my-terraform-state-bucket-dolly"
}


# Enable versioning for S3 bucket
resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf-state.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable server-side encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "example" {
  bucket = aws_s3_bucket.tf-state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "AES256"
    }
  }
}


# Creating the DynamoDB table for state locking
resource "aws_dynamodb_table" "tf_Statelock" {
  name         = "terraform-state-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}