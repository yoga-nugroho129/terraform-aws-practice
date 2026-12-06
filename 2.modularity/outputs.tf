output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance created by the module"
  value = module.ec2_instance.public_ip_address
}