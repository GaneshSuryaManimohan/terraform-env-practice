resource "aws_instance" "ec2" {
  ami = "ami-0220d79f3f480ecf5"
  vpc_security_group_ids = ["sg-0bbdd2b154434fbfd"]
  region = "us-east-1"
  instance_type = lookup(var.instance_type, terraform.workspace)
}