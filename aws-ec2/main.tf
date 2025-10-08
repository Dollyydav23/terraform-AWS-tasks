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
  region= var.region
}

resource "aws_instance" "Myserver" {
    ami= "ami-0360c520857e3138f"
    instance_type = "t2.micro"

    tags = {
        Name = "SampleSrever"
    }
  
}