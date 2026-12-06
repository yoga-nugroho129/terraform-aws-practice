terraform {
  backend "s3" {
    bucket = "yoganugroho129-s3-bucket-remote-be"
    key    = "yoganugroho129/terraform.tfstate"
    region = "ap-southeast-2"
    encrypt        = true
    dynamodb_table = "terraform-lock"
  }
}
