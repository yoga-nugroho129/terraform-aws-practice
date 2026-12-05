variable "ami_value" {
  description = "value for the ami"
}

variable "instance_type_value" {
  description = "value for the instance_type"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "ec2_example" {
  ami           = var.ami_value
  instance_type = var.instance_type_value

  tags = {
    Name = var.instance_name
  }
}
