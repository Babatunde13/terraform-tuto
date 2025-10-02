terraform {
  backend "s3" {
    bucket         = "tf-state"
    dynamodb_table = "tf-state-lock"
    encrypt        = true
    key            = "root"
    region         = "us-east-2"
  }

  required_providers {
    aws = {
      source                = "hashicorp/aws"
      version               = "~> 3.0"
      configuration_aliases = []
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "example" {
  for_each      = ["instance-a", "instance-b"]
  ami           = "ami-0c2c5a5c24e3e9c09"
  instance_type = "t2.micro"
  tags = {
    "Name" : each.value
  }
}

