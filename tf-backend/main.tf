terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.15.0"
    }
  }
  backend "s3" {
    bucket = "s3-demo-bucket-1abc-doll"
    key = "backend.tfstate"
    region = "us-east-1"
    
  }
}

provider "aws" {
  # Configuration options
  region= "us-east-1"
}

resource "aws_instance" "Myserver" {
    ami= "ami-0360c520857e3138f"
    instance_type = "t2.micro"

    tags = {
        Name = "SampleSrever"
    }
  
}