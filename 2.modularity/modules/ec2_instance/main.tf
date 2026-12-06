resource "aws_instance" "ec2_example_2" {
  ami           = var.ami_value
  instance_type = var.instance_type_value

  tags = {
    Name = var.instance_name
  }
}
