terraform {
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

resource "random_id" "rando-id" {
    byte_length = 8
  
}

resource "aws_s3_bucket" "staticwebapp_bucket_s3"{
    bucket = "staticwebapp-bucket-${random_id.rando-id.hex}"
}

resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.staticwebapp_bucket_s3.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "staticwebapp" {
    bucket = aws_s3_bucket.staticwebapp_bucket_s3.id
    policy = jsonencode(
        {
    Version = "2012-10-17",		 	 	 
    Statement = [
        {
            Sid = "PublicReadGetObject",
            Effect = "Allow",
            Principal = "*",
            Action = "s3:GetObject",
            Resource = "arn:aws:s3:::${aws_s3_bucket.staticwebapp_bucket_s3.id}/*"
        }
      ]
     }
    )
}

resource "aws_s3_bucket_website_configuration" "staticwebapp" {
  bucket = aws_s3_bucket.staticwebapp_bucket_s3.id

  index_document {
    suffix = "index.html"
  }
  
}

resource "aws_s3_object" "index_html" {
    bucket = aws_s3_bucket.staticwebapp_bucket_s3.bucket
    source = "./index.html"
    key = "index.html"
    content_type = "text/html"
  
}

resource "aws_s3_object" "style_css" {
    bucket = aws_s3_bucket.staticwebapp_bucket_s3.bucket
    source = "./style.css"
    key = "style.css"
    content_type = "text/css"
  
}

resource "aws_s3_object" "script_js" {
    bucket = aws_s3_bucket.staticwebapp_bucket_s3.bucket
    source = "./script.js"
    key = "script.js"
    content_type = "text/js"
  
}

output "name" {
    value = aws_s3_bucket_website_configuration.staticwebapp.website_endpoint
  
}