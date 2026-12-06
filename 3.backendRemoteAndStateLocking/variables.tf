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

variable "s3_bucket_remote_be_name" {
  description = "Name for s3 bucket remote backend tfstate"
  type        = string
}