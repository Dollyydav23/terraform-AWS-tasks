terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.15.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region= "us-east-1"
}

resource "aws_instance" "main" {
   ami                    = "ami-0360c520857e3138f"
  instance_type          = "t2.micro"
}