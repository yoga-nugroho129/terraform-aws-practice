variable "ami_value" {
  description = "ami value"
}

variable "instance_type_value" {
  description = "instance type value"
}

resource "aws_instance" "instace_example" {
  ami = var.ami_value
  instance_type = var.instance_type_value
}