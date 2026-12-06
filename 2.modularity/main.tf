provider "aws" {
  region = "ap-southeast-2"
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami_value = var.ami_value
  instance_name = var.instance_name
  instance_type_value = var.instance_type_value
}