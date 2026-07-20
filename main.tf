provider "aws" {
  region     = "us-east-1"
  access_key = "***************"
  secret_key = "****************"
}

locals {
  instance_name = "${terraform.workspace}-instance" 
}

resource "aws_instance" "ec2_example" {

    ami = "ami-0b6c6ebed2801a5cb" 

    instance_type = var.instance_type

    tags = {
      Name = local.instance_name
    }
}