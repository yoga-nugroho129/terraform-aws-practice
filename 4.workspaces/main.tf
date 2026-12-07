variable "ami_value" {
  description = "ami value"
}

variable "instance_type_value" {
  description = "value"
  type = map(string)

  default = {
    "stg" = "t3.micro"
    "uat" = "t3.medium"
    "prod" = "t3.xlarge"
  }
}

module "ec2_instance" {
  source = "./modules/ec_instace"
  ami_value = var.ami_value
  instance_type_value = lookup(var.instance_type_value, terraform.workspace, "t3.micro")
}