provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "test_instance" {
  ami = var.ami_value
  instance_type = var.instance_type_value

  tags = {
    Name = var.instance_name
  }
}

resource "aws_s3_bucket" "s3_bucket_remote_be" {
  bucket = var.s3_bucket_remote_be_name
}

resource "aws_dynamodb_table" "terraform_lock" {
  name           = "terraform-lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}