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

resource "aws_s3_bucket" "demo_bucket_s3"{
    bucket = "s3-demo-bucket-1abc-doll"
}

resource "aws_s3_object" "data-bucket" {
    bucket = aws_s3_bucket.demo_bucket_s3.bucket
    source = "./myfile.txt"
    key = "mydata.txt"
  
}

output "name" {
    value = random_id.rando-id.b64_url
  
}